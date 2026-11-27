// Quan ly don hang toan san (admin)
const pool = require('../db');
const { UserError } = require('../utils/errors');
const bankPayment = require('./bank-payment.service');

const PAGE_SIZE = 20;
const PAY_STATUS = ['unpaid', 'paid', 'refunded', 'failed'];
const SUB_STATUS = ['pending', 'confirmed', 'shipping', 'completed', 'cancelled'];

// Danh sach don: loc theo thanh toan, trang thai don con, cua hang, tu khoa; co phan trang
async function list({ pay, sub, shopId, keyword, page }) {
  const payFilter = PAY_STATUS.includes(pay) ? pay : '';
  const subFilter = SUB_STATUS.includes(sub) ? sub : '';
  const shop = Number(shopId) || 0;
  const kw = (keyword || '').trim();
  const pageNo = Math.max(1, parseInt(page) || 1);

  // Dieu kien chung (khong gom trang thai thanh toan) de dem tung tab
  const base = ['1 = 1'];
  const baseParams = [];
  if (subFilter) {
    base.push('EXISTS (SELECT 1 FROM suborders x WHERE x.order_id = o.id AND x.status = ?)');
    baseParams.push(subFilter);
  }
  if (shop) {
    base.push('EXISTS (SELECT 1 FROM suborders x WHERE x.order_id = o.id AND x.shop_id = ?)');
    baseParams.push(shop);
  }
  if (kw) {
    base.push('(o.order_code LIKE ? OR u.email LIKE ? OR u.full_name LIKE ?)');
    baseParams.push(`%${kw}%`, `%${kw}%`, `%${kw}%`);
  }
  const where = [...base];
  const params = [...baseParams];
  if (payFilter) { where.push('pay.status = ?'); params.push(payFilter); }

  const FROM = `FROM orders o
    JOIN users u ON u.id = o.user_id
    LEFT JOIN payments pay ON pay.order_id = o.id`;

  const [[{ total }]] = await pool.query(
    `SELECT COUNT(*) AS total ${FROM} WHERE ${where.join(' AND ')}`, params);
  const totalPages = Math.max(1, Math.ceil(Number(total) / PAGE_SIZE));
  const current = Math.min(pageNo, totalPages);

  const [orders] = await pool.query(`
    SELECT o.id, o.order_code, o.total_amount, o.created_at,
           u.full_name, u.email, pay.method, pay.status AS pay_status,
           (SELECT COUNT(*) FROM suborders WHERE order_id = o.id) AS shop_count,
           (SELECT GROUP_CONCAT(DISTINCT s2.shop_name ORDER BY s2.shop_name SEPARATOR ', ')
              FROM suborders so2 JOIN shops s2 ON s2.id = so2.shop_id WHERE so2.order_id = o.id) AS shop_names,
           (SELECT GROUP_CONCAT(so3.status ORDER BY so3.id) FROM suborders so3 WHERE so3.order_id = o.id) AS sub_statuses
    ${FROM}
    WHERE ${where.join(' AND ')}
    ORDER BY o.created_at DESC
    LIMIT ? OFFSET ?`, [...params, PAGE_SIZE, (current - 1) * PAGE_SIZE]);

  const [cnt] = await pool.query(
    `SELECT COALESCE(pay.status, 'unpaid') AS st, COUNT(*) AS n ${FROM}
     WHERE ${base.join(' AND ')} GROUP BY COALESCE(pay.status, 'unpaid')`, baseParams);
  const counts = { unpaid: 0, paid: 0, refunded: 0, failed: 0, all: 0 };
  cnt.forEach((r) => { counts[r.st] = Number(r.n); counts.all += Number(r.n); });

  const [shops] = await pool.query('SELECT id, shop_name FROM shops ORDER BY shop_name');

  return {
    orders, pay: payFilter, sub: subFilter, shopId: shop, keyword: kw,
    page: current, totalPages, total: Number(total), counts, shops,
  };
}

// Toan bo thong tin 1 don: nguoi mua, dia chi, thanh toan, tung don con cua tung shop
async function getDetail(id) {
  const [orders] = await pool.query(`
    SELECT o.*, u.full_name AS buyer_name, u.email AS buyer_email, u.phone AS buyer_phone,
           a.recipient_name, a.phone AS recipient_phone, a.street, a.ward, a.district, a.province,
           pay.method, pay.status AS pay_status, pay.transaction_code, pay.paid_at
    FROM orders o
    JOIN users u ON u.id = o.user_id
    JOIN addresses a ON a.id = o.address_id
    LEFT JOIN payments pay ON pay.order_id = o.id
    WHERE o.id = ?`, [id]);
  const order = orders[0];
  if (!order) return null;

  const [subs] = await pool.query(`
    SELECT so.id, so.status, so.subtotal, so.commission_rate, so.commission_amount,
           so.pay_code, so.pay_amount, so.pay_status, so.paid_at, so.pay_channel,
           s.id AS shop_id, s.shop_name,
           sh.carrier, sh.tracking_number, sh.status AS ship_status,
           p.status AS payout_status, p.amount AS payout_amount
    FROM suborders so
    JOIN shops s ON s.id = so.shop_id
    LEFT JOIN shipments sh ON sh.suborder_id = so.id
    LEFT JOIN payouts p ON p.suborder_id = so.id
    WHERE so.order_id = ? ORDER BY so.id`, [id]);
  const [items] = await pool.query(`
    SELECT oi.*, v.product_id
    FROM order_items oi
    JOIN suborders so ON so.id = oi.suborder_id
    JOIN product_variants v ON v.id = oi.variant_id
    WHERE so.order_id = ?`, [id]);
  subs.forEach((s) => { s.items = items.filter((i) => i.suborder_id === s.id); });
  return { order, subs };
}

// Ghi nhan da thu tien (don chua thanh toan hoac thanh toan that bai)
async function markPaid(orderId, transactionCode) {
  const code = (transactionCode || '').trim().slice(0, 100) || null;
  const [r] = await pool.query(
    `UPDATE payments SET status = 'paid', paid_at = NOW(), transaction_code = COALESCE(?, transaction_code)
     WHERE order_id = ? AND status IN ('unpaid', 'failed')`, [code, orderId]);
  if (!r.affectedRows) throw new UserError('Chỉ ghi nhận được cho đơn đang chưa thanh toán hoặc thanh toán thất bại.');
}

// Ghi nhan da hoan tien cho khach (chi khi da thanh toan)
async function refund(orderId) {
  const [r] = await pool.query(
    "UPDATE payments SET status = 'refunded' WHERE order_id = ? AND status = 'paid'", [orderId]);
  if (!r.affectedRows) throw new UserError('Chỉ hoàn tiền được cho đơn đã thanh toán.');
}

// Admin huy 1 don con (chi khi shop chua giao di), hoan lai ton kho
async function cancelSuborder(orderId, suborderId) {
  const conn = await pool.getConnection();
  try {
    await conn.beginTransaction();
    const [rows] = await conn.query(
      'SELECT id, status FROM suborders WHERE id = ? AND order_id = ? FOR UPDATE', [suborderId, orderId]);
    if (!rows[0]) throw new UserError('Không tìm thấy đơn con.');
    if (!['pending', 'confirmed'].includes(rows[0].status)) {
      throw new UserError('Chỉ hủy được đơn con đang chờ xác nhận hoặc đã xác nhận.');
    }
    await conn.query(
      `UPDATE product_variants v JOIN order_items oi ON oi.variant_id = v.id
       SET v.stock_quantity = v.stock_quantity + oi.quantity WHERE oi.suborder_id = ?`, [suborderId]);
    await conn.query("UPDATE suborders SET status = 'cancelled' WHERE id = ?", [suborderId]);
    await conn.commit();
  } catch (err) {
    await conn.rollback();
    throw err;
  } finally {
    conn.release();
  }
}

// Admin ghi nhan 1 shop da nhan tien chuyen khoan cua khach
async function confirmSuborderPayment(orderId, suborderId) {
  const [rows] = await pool.query('SELECT id FROM suborders WHERE id = ? AND order_id = ?', [suborderId, orderId]);
  if (!rows[0]) throw new UserError('Không tìm thấy đơn con.');
  await bankPayment.markSuborderPaid(suborderId, { channel: 'admin' });
}

module.exports = { list, getDetail, markPaid, refund, cancelSuborder, confirmSuborderPayment };
