// Thanh toan cho shop (payouts)
//  direction = 'pay'     : san phai tra tien cho shop (khach tra cho san, vd COD qua san)
//  direction = 'collect' : shop phai nop hoa hong cho san (khach da chuyen khoan thang cho shop)
const pool = require('../db');
const { UserError } = require('../utils/errors');

async function list(status, dir) {
  const direction = dir === 'collect' ? 'collect' : 'pay';
  const filter = ['pending', 'paid'].includes(status) ? status : '';
  const params = [direction];
  let where = 'p.direction = ?';
  if (filter) { where += ' AND p.status = ?'; params.push(filter); }

  const [payouts] = await pool.query(`
    SELECT p.id, p.amount, p.status, p.created_at, p.paid_at,
           s.id AS shop_id, s.shop_name, o.id AS order_id, o.order_code
    FROM payouts p
    JOIN shops s ON s.id = p.shop_id
    JOIN suborders so ON so.id = p.suborder_id
    JOIN orders o ON o.id = so.order_id
    WHERE ${where}
    ORDER BY p.status = 'paid', p.created_at DESC LIMIT 300`, params);

  const [owed] = await pool.query(`
    SELECT s.id, s.shop_name, COUNT(*) AS n, SUM(p.amount) AS total
    FROM payouts p JOIN shops s ON s.id = p.shop_id
    WHERE p.status = 'pending' AND p.direction = ?
    GROUP BY s.id, s.shop_name ORDER BY total DESC`, [direction]);
  return { payouts, owed, filter, direction };
}

async function pay(id) {
  const [r] = await pool.query(
    "UPDATE payouts SET status = 'paid', paid_at = NOW() WHERE id = ? AND status = 'pending'", [id]);
  if (!r.affectedRows) throw new UserError('Khoản này đã được xử lý trước đó.');
}

async function payAllForShop(shopId, dir) {
  const direction = dir === 'collect' ? 'collect' : 'pay';
  const [r] = await pool.query(
    "UPDATE payouts SET status = 'paid', paid_at = NOW() WHERE shop_id = ? AND status = 'pending' AND direction = ?",
    [shopId, direction]);
  return r.affectedRows;
}

module.exports = { list, pay, payAllForShop };
