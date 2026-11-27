// Don hang cua shop (don con - suborders)
const pool = require('../db');
const { UserError } = require('../utils/errors');
const bankPayment = require('./bank-payment.service');

const VALID_STATUS = ['pending', 'confirmed', 'shipping', 'completed', 'cancelled'];

async function listForShop(shopId, status) {
  const filter = VALID_STATUS.includes(status) ? status : '';
  const params = [shopId];
  let where = 'so.shop_id = ?';
  if (filter) { where += ' AND so.status = ?'; params.push(filter); }

  const [subs] = await pool.query(`
    SELECT so.id, so.status, so.subtotal, so.commission_amount, so.created_at, o.order_code,
           a.recipient_name, a.phone, a.street, a.ward, a.district, a.province,
           so.pay_code, so.pay_amount, so.pay_status, so.paid_at,
           pay.method, sh.carrier, sh.tracking_number
    FROM suborders so
    JOIN orders o ON o.id = so.order_id
    JOIN addresses a ON a.id = o.address_id
    LEFT JOIN payments pay ON pay.order_id = o.id
    LEFT JOIN shipments sh ON sh.suborder_id = so.id
    WHERE ${where} ORDER BY so.created_at DESC`, params);

  if (subs.length) {
    const [items] = await pool.query(
      'SELECT * FROM order_items WHERE suborder_id IN (?)', [subs.map((s) => s.id)]);
    subs.forEach((s) => { s.items = items.filter((i) => i.suborder_id === s.id); });
  }
  return { subs, filter };
}

// Xu ly don: confirm -> ship -> complete, hoac cancel
async function process(shop, suborderId, action, body) {
  // Shop xac nhan da nhan tien chuyen khoan (dung khi chua noi webhook ngan hang)
  if (action === 'receive') {
    const [own] = await pool.query('SELECT id FROM suborders WHERE id = ? AND shop_id = ?', [suborderId, shop.id]);
    if (!own[0]) throw new UserError('Không tìm thấy đơn hàng.');
    await bankPayment.markSuborderPaid(suborderId, { channel: 'manual' });
    return;
  }
  const conn = await pool.getConnection();
  try {
    await conn.beginTransaction();
    const [rows] = await conn.query(
      'SELECT * FROM suborders WHERE id = ? AND shop_id = ? FOR UPDATE', [suborderId, shop.id]);
    const so = rows[0];
    if (!so) throw new UserError('Không tìm thấy đơn hàng.');
    const need = (...allowed) => {
      if (!allowed.includes(so.status)) throw new UserError('Trạng thái đơn hàng không cho phép thao tác này.');
    };

    if (action === 'confirm') {
      need('pending');
      await conn.query("UPDATE suborders SET status = 'confirmed' WHERE id = ?", [suborderId]);
    } else if (action === 'ship') {
      need('confirmed');
      if (so.pay_code && so.pay_status !== 'paid') {
        throw new UserError('Đơn chuyển khoản chưa nhận được tiền. Hãy đợi khách thanh toán, hoặc bấm "Đã nhận tiền" nếu bạn đã nhận.');
      }
      const carrier = (body.carrier || '').trim();
      const tracking = (body.tracking_number || '').trim();
      if (!carrier) throw new UserError('Vui lòng nhập đơn vị vận chuyển.');
      await conn.query("UPDATE suborders SET status = 'shipping' WHERE id = ?", [suborderId]);
      await conn.query(
        `INSERT INTO shipments (suborder_id, carrier, tracking_number, status)
         VALUES (?, ?, ?, 'in_transit') AS new
         ON DUPLICATE KEY UPDATE carrier = new.carrier, tracking_number = new.tracking_number, status = 'in_transit'`,
        [suborderId, carrier, tracking || null]);
    } else if (action === 'complete') {
      need('shipping');
      await conn.query("UPDATE suborders SET status = 'completed' WHERE id = ?", [suborderId]);
      await conn.query("UPDATE shipments SET status = 'delivered' WHERE suborder_id = ?", [suborderId]);
      // Khach da tra thang cho shop (chuyen khoan QR): shop phai nop hoa hong cho san.
      // Nguoc lai: san giu tien, phai tra shop = tien hang - hoa hong.
      const direct = so.pay_status === 'paid';
      const amount = direct ? Number(so.commission_amount) : Number(so.subtotal) - Number(so.commission_amount);
      if (amount > 0) {
        await conn.query(
          'INSERT IGNORE INTO payouts (shop_id, suborder_id, amount, direction) VALUES (?, ?, ?, ?)',
          [so.shop_id, suborderId, amount, direct ? 'collect' : 'pay']);
      }
    } else if (action === 'cancel') {
      need('pending', 'confirmed');
      await conn.query(
        `UPDATE product_variants v JOIN order_items oi ON oi.variant_id = v.id
         SET v.stock_quantity = v.stock_quantity + oi.quantity WHERE oi.suborder_id = ?`, [suborderId]);
      await conn.query("UPDATE suborders SET status = 'cancelled' WHERE id = ?", [suborderId]);
    } else {
      throw new UserError('Thao tác không hợp lệ.');
    }
    await conn.commit();
  } catch (err) {
    await conn.rollback();
    throw err;
  } finally {
    conn.release();
  }
}

module.exports = { listForShop, process };
