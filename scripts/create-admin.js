// Tao (hoac cap nhat) tai khoan admin truc tiep trong database.
// Chay tu thu muc goc project:
//   node scripts/create-admin.js admin@gmail.com MatKhau123 "Quan tri vien"
require('dotenv').config();
const bcrypt = require('bcrypt');
const pool = require('../db');

(async () => {
  const [email, password, name] = process.argv.slice(2);
  if (!email || !password || password.length < 6) {
    console.log('Cach dung: node scripts/create-admin.js email matkhau "Ho ten"  (mat khau toi thieu 6 ky tu)');
    process.exit(1);
  }
  const hash = await bcrypt.hash(password, 10);
  await pool.query(
    `INSERT INTO users (email, password_hash, full_name, role) VALUES (?, ?, ?, 'admin') AS new
     ON DUPLICATE KEY UPDATE password_hash = new.password_hash, role = 'admin', is_active = 1`,
    [email.trim().toLowerCase(), hash, name || 'Quan tri vien']);
  console.log('Da tao/cap nhat tai khoan admin:', email);
  console.log('Dang nhap tai: http://localhost:3000/admin/login');
  await pool.end();
})().catch((e) => { console.error('Loi:', e.message); process.exit(1); });
