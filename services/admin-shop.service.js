// Quan ly shop (admin)
const pool = require('../db');
const { UserError } = require('../utils/errors');

async function list(status) {
  const valid = ['pending', 'approved', 'suspended'];
  const filter = valid.includes(status) ? status : '';
  const params = [];
  let where = '1 = 1';
  if (filter) { where = 's.status = ?'; params.push(filter); }

  const [shops] = await pool.query(`
    SELECT s.id, s.shop_name, s.slug, s.status, s.commission_rate, s.created_at,
           s.bank_name, s.bank_account_no, s.bank_account_name,
           u.email, u.full_name,
           (SELECT COUNT(*) FROM products WHERE shop_id = s.id) AS product_count,
           (SELECT COALESCE(SUM(subtotal), 0) FROM suborders
              WHERE shop_id = s.id AND status = 'completed') AS revenue
    FROM shops s JOIN users u ON u.id = s.user_id
    WHERE ${where}
    ORDER BY FIELD(s.status, 'pending', 'approved', 'suspended'), s.created_at DESC`, params);
  const [cnt] = await pool.query('SELECT status AS st, COUNT(*) AS n FROM shops GROUP BY status');
  const counts = { pending: 0, approved: 0, suspended: 0, all: 0 };
  cnt.forEach((r) => { counts[r.st] = Number(r.n); counts.all += Number(r.n); });
  return { shops, filter, counts };
}

async function setStatus(id, status) {
  if (!['approved', 'suspended'].includes(status)) throw new UserError('Trạng thái không hợp lệ.');
  const [r] = await pool.query('UPDATE shops SET status = ? WHERE id = ?', [status, id]);
  if (!r.affectedRows) throw new UserError('Không tìm thấy shop.');
}

async function setCommission(id, rate) {
  const value = parseFloat(rate);
  if (!(value >= 0 && value <= 50)) throw new UserError('Hoa hồng phải từ 0 đến 50%.');
  await pool.query('UPDATE shops SET commission_rate = ? WHERE id = ?', [value, id]);
}

module.exports = { list, setStatus, setCommission };
