// Dang ky, dang nhap
const bcrypt = require('bcrypt');
const pool = require('../db');
const { UserError } = require('../utils/errors');

async function register({ full_name, email, phone, password, confirm }) {
  if (!full_name || !email || !password) throw new UserError('Vui lòng nhập đủ họ tên, email và mật khẩu.');
  if (password.length < 6) throw new UserError('Mật khẩu phải có ít nhất 6 ký tự.');
  if (password !== confirm) throw new UserError('Mật khẩu nhập lại không khớp.');

  const cleanEmail = email.trim().toLowerCase();
  const hash = await bcrypt.hash(password, 10);
  try {
    const [result] = await pool.query(
      'INSERT INTO users (email, password_hash, full_name, phone) VALUES (?, ?, ?, ?)',
      [cleanEmail, hash, full_name.trim(), phone || null]);
    return { id: result.insertId, full_name: full_name.trim(), email: cleanEmail, role: 'customer' };
  } catch (err) {
    if (err.code === 'ER_DUP_ENTRY') throw new UserError('Email này đã được đăng ký.');
    throw err;
  }
}

// Tra ve ban ghi nguoi dung neu dung email + mat khau, nguoc lai tra ve null
async function authenticate(email, password) {
  const [rows] = await pool.query(
    'SELECT id, email, password_hash, full_name, role FROM users WHERE email = ? AND is_active = 1',
    [(email || '').trim().toLowerCase()]);
  const u = rows[0];
  if (!u) return null;
  const ok = await bcrypt.compare(password || '', u.password_hash);
  return ok ? u : null;
}

async function findActiveAdmin(id) {
  const [rows] = await pool.query(
    "SELECT id, full_name FROM users WHERE id = ? AND role = 'admin' AND is_active = 1", [id]);
  return rows[0] || null;
}

module.exports = { register, authenticate, findActiveAdmin };
