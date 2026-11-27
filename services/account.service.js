// Tai khoan nguoi mua: ho so, mat khau, so dia chi
const bcrypt = require('bcrypt');
const pool = require('../db');
const { UserError } = require('../utils/errors');

async function getProfile(userId) {
  const [[me]] = await pool.query(
    'SELECT id, email, full_name, phone, created_at FROM users WHERE id = ?', [userId]);
  return me;
}

async function updateProfile(userId, { full_name, phone }) {
  const name = (full_name || '').trim();
  if (!name) throw new UserError('Họ tên không được để trống.');
  await pool.query('UPDATE users SET full_name = ?, phone = ? WHERE id = ?',
    [name, (phone || '').trim() || null, userId]);
  return name;
}

async function changePassword(userId, { old_password, new_password, confirm }) {
  if (!new_password || new_password.length < 6) throw new UserError('Mật khẩu mới phải có ít nhất 6 ký tự.');
  if (new_password !== confirm) throw new UserError('Mật khẩu nhập lại không khớp.');
  const [[u]] = await pool.query('SELECT password_hash FROM users WHERE id = ?', [userId]);
  if (!(await bcrypt.compare(old_password || '', u.password_hash))) {
    throw new UserError('Mật khẩu hiện tại không đúng.');
  }
  await pool.query('UPDATE users SET password_hash = ? WHERE id = ?',
    [await bcrypt.hash(new_password, 10), userId]);
}

async function listAddresses(userId) {
  const [rows] = await pool.query(
    'SELECT * FROM addresses WHERE user_id = ? ORDER BY is_default DESC, id DESC', [userId]);
  return rows;
}

async function addAddress(userId, body) {
  const { recipient_name, phone, province, district, ward, street } = body;
  if (![recipient_name, phone, province, district, ward, street].every((v) => v && v.trim())) {
    throw new UserError('Vui lòng nhập đầy đủ thông tin địa chỉ.');
  }
  const [[{ n }]] = await pool.query('SELECT COUNT(*) AS n FROM addresses WHERE user_id = ?', [userId]);
  const isDefault = body.is_default === '1' || n === 0 ? 1 : 0;
  if (isDefault) await pool.query('UPDATE addresses SET is_default = 0 WHERE user_id = ?', [userId]);
  await pool.query(
    `INSERT INTO addresses (user_id, recipient_name, phone, province, district, ward, street, is_default)
     VALUES (?, ?, ?, ?, ?, ?, ?, ?)`,
    [userId, recipient_name.trim(), phone.trim(), province.trim(), district.trim(), ward.trim(), street.trim(), isDefault]);
}

async function setDefaultAddress(userId, addressId) {
  const [rows] = await pool.query('SELECT id FROM addresses WHERE id = ? AND user_id = ?', [addressId, userId]);
  if (rows[0]) await pool.query('UPDATE addresses SET is_default = (id = ?) WHERE user_id = ?', [rows[0].id, userId]);
}

async function deleteAddress(userId, addressId) {
  try {
    await pool.query('DELETE FROM addresses WHERE id = ? AND user_id = ?', [addressId, userId]);
  } catch (err) {
    if (err.code === 'ER_ROW_IS_REFERENCED_2') {
      throw new UserError('Địa chỉ này đã dùng cho đơn hàng nên không thể xóa.');
    }
    throw err;
  }
}

module.exports = {
  getProfile, updateProfile, changePassword,
  listAddresses, addAddress, setDefaultAddress, deleteAddress,
};
