// Thanh toan chuyen khoan QR truc tiep cho tung cua hang:
//  - tao ma QR (VietQR) cho tung don con
//  - nhan thong bao "tien da vao tai khoan" tu dich vu bao bien dong so du (SePay, Casso, ...)
//  - ghi nhan da thanh toan (tu dong qua webhook, hoac shop bam "Da nhan tien")
const pool = require('../db');
const { UserError } = require('../utils/errors');
const { findPayCode } = require('../utils/payCode');

// Duong dan anh QR theo chuan VietQR (dich vu img.vietqr.io, khong can khoa)
function buildQrUrl(shop, amount, code) {
  const name = encodeURIComponent(shop.bank_account_name || '');
  return `https://img.vietqr.io/image/${shop.bank_bin}-${shop.bank_account_no}-compact2.png`
    + `?amount=${Math.round(Number(amount))}&addInfo=${encodeURIComponent(code)}&accountName=${name}`;
}

const digits = (s) => String(s || '').replace(/\D/g, '');

// ---------- Trang thanh toan cua khach ----------
async function getPaymentPage(userId, orderId) {
  const [orders] = await pool.query(`
    SELECT o.id, o.order_code, o.total_amount, o.created_at, pay.method, pay.status AS pay_status
    FROM orders o LEFT JOIN payments pay ON pay.order_id = o.id
    WHERE o.id = ? AND o.user_id = ?`, [orderId, userId]);
  const order = orders[0];
  if (!order) return null;

  const [subs] = await pool.query(`
    SELECT so.id, so.status, so.pay_code, so.pay_amount, so.pay_status, so.paid_at,
           s.id AS shop_id, s.shop_name, s.slug AS shop_slug,
           s.bank_bin, s.bank_name, s.bank_account_no, s.bank_account_name
    FROM suborders so JOIN shops s ON s.id = so.shop_id
    WHERE so.order_id = ? AND so.pay_code IS NOT NULL ORDER BY so.id`, [orderId]);
  if (!subs.length) return null;
  subs.forEach((s) => { s.qr_url = buildQrUrl(s, s.pay_amount, s.pay_code); });
  return { order, subs };
}

// Trang thai thanh toan (trang thanh toan goi dinh ky de biet da nhan tien chua)
async function getStatus(userId, orderId) {
  const [rows] = await pool.query(`
    SELECT so.id, so.status, so.pay_status
    FROM suborders so JOIN orders o ON o.id = so.order_id
    WHERE o.id = ? AND o.user_id = ? AND so.pay_code IS NOT NULL ORDER BY so.id`, [orderId, userId]);
  const active = rows.filter((r) => r.status !== 'cancelled');
  return {
    allPaid: active.length > 0 && active.every((r) => r.pay_status === 'paid'),
    subs: rows.map((r) => ({ id: r.id, paid: r.pay_status === 'paid', cancelled: r.status === 'cancelled' })),
  };
}

// Neu moi don con (chua huy) da thanh toan thi danh dau don cha da thanh toan
async function syncOrderPayment(conn, orderId) {
  const [[c]] = await conn.query(
    `SELECT COUNT(*) AS total, COALESCE(SUM(pay_status = 'unpaid'), 0) AS unpaid
     FROM suborders WHERE order_id = ? AND status <> 'cancelled'`, [orderId]);
  if (Number(c.total) > 0 && Number(c.unpaid) === 0) {
    await conn.query(
      "UPDATE payments SET status = 'paid', paid_at = COALESCE(paid_at, NOW()) WHERE order_id = ? AND status IN ('unpaid', 'failed')",
      [orderId]);
  }
}

// Ghi nhan 1 don con da duoc thanh toan. Goi nhieu lan van an toan (khong ghi trung).
async function markSuborderPaid(suborderId, { ref = null, channel = 'manual' } = {}) {
  const conn = await pool.getConnection();
  try {
    await conn.beginTransaction();
    const [rows] = await conn.query(
      'SELECT id, order_id, status, pay_status, pay_code FROM suborders WHERE id = ? FOR UPDATE', [suborderId]);
    const so = rows[0];
    if (!so || !so.pay_code) throw new UserError('Đơn này không thanh toán bằng chuyển khoản.');
    if (so.status === 'cancelled') throw new UserError('Đơn hàng đã bị hủy.');
    if (so.pay_status === 'paid') {
      await conn.commit();
      return { already: true, orderId: so.order_id };
    }
    await conn.query(
      "UPDATE suborders SET pay_status = 'paid', paid_at = NOW(), pay_ref = ?, pay_channel = ? WHERE id = ?",
      [ref ? String(ref).slice(0, 100) : null, channel, suborderId]);
    await syncOrderPayment(conn, so.order_id);
    await conn.commit();
    return { already: false, orderId: so.order_id };
  } catch (err) {
    await conn.rollback();
    throw err;
  } finally {
    conn.release();
  }
}

// ---------- Webhook: nhan thong bao bien dong so du ----------
// Ho tro 2 dinh dang pho bien:
//  - SePay: { transferType, transferAmount, content, accountNumber, referenceCode, ... }
//  - Casso: { error, data: [ { tid, amount, description, ... } ] }
function normalizeTransactions(body) {
  const out = [];
  if (!body || typeof body !== 'object') return out;
  if (Array.isArray(body.data)) {
    body.data.forEach((t) => out.push({
      ref: String(t.tid || t.id || ''), amount: Number(t.amount), content: String(t.description || ''),
      account: '', incoming: Number(t.amount) > 0,
    }));
  } else if (body.transferAmount !== undefined || body.content !== undefined) {
    out.push({
      ref: String(body.referenceCode || body.id || ''), amount: Number(body.transferAmount),
      content: [body.content, body.description, body.code].filter(Boolean).join(' '),
      account: String(body.accountNumber || ''),
      incoming: body.transferType ? body.transferType === 'in' : Number(body.transferAmount) > 0,
    });
  }
  return out;
}

async function handleWebhook(body) {
  const txs = normalizeTransactions(body);
  const result = { received: txs.length, matched: 0, ignored: [] };
  const skip = (t, reason) => result.ignored.push({ ref: t.ref, reason });

  for (const t of txs) {
    if (!t.incoming) { skip(t, 'không phải tiền vào'); continue; }
    const code = findPayCode(t.content);
    if (!code) { skip(t, 'không có mã đơn trong nội dung'); continue; }

    const [rows] = await pool.query(
      `SELECT so.id, so.status, so.pay_status, so.pay_amount, s.bank_account_no
       FROM suborders so JOIN shops s ON s.id = so.shop_id WHERE so.pay_code = ?`, [code]);
    const so = rows[0];
    if (!so) { skip(t, 'không tìm thấy đơn ' + code); continue; }
    if (so.pay_status === 'paid') { skip(t, 'đơn đã được thanh toán trước đó'); continue; }
    if (so.status === 'cancelled') { skip(t, 'đơn đã bị hủy'); continue; }
    if (t.amount + 0.5 < Number(so.pay_amount)) { skip(t, 'số tiền chưa đủ'); continue; }
    if (t.account && so.bank_account_no && digits(t.account) !== digits(so.bank_account_no)) {
      skip(t, 'sai tài khoản nhận tiền'); continue;
    }
    try {
      const r = await markSuborderPaid(so.id, { ref: t.ref, channel: 'webhook' });
      if (r.already) skip(t, 'đơn đã được thanh toán trước đó'); else result.matched += 1;
    } catch (err) {
      if (!(err instanceof UserError)) throw err;
      skip(t, err.message);
    }
  }
  return result;
}

module.exports = {
  buildQrUrl, getPaymentPage, getStatus, markSuborderPaid, syncOrderPayment,
  normalizeTransactions, handleWebhook,
};
