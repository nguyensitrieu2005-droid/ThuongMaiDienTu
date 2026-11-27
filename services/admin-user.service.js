// Quan ly nguoi dung (admin)
const pool = require('../db');
const { UserError } = require('../utils/errors');

async function list() {
  const [rows] = await pool.query(`
    SELECT id, email, full_name, role, is_active, created_at
    FROM users ORDER BY created_at DESC LIMIT 200`);
  return rows;
}

async function toggleActive(id, adminId) {
  if (id === adminId) throw new UserError('Bạn không thể khóa chính mình.');
  const [r] = await pool.query(
    "UPDATE users SET is_active = 1 - is_active WHERE id = ? AND role <> 'admin'", [id]);
  if (!r.affectedRows) throw new UserError('Không thể thay đổi tài khoản này.');
}

module.exports = { list, toggleActive };
