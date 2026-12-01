// Them 200 san pham mau: dam bao 2 shop ton tai, roi chay seed_200_san_pham.sql
// Chay tu thu muc goc project:  node scripts/seed-200.js
require('dotenv').config();
const fs = require('fs');
const path = require('path');
const mysql = require('mysql2/promise');

const FASHION = 'nguyensitrieu2005@gmail.com';
const OTHER = 'nguyensitrieu5@gmail.com';

(async () => {
  const conn = await mysql.createConnection({
    host: process.env.DB_HOST, port: process.env.DB_PORT,
    user: process.env.DB_USER, password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME, multipleStatements: true, charset: 'utf8mb4',
    ssl: fs.existsSync(process.env.DB_CA || '')
      ? { ca: fs.readFileSync(process.env.DB_CA) }
      : { rejectUnauthorized: false },
  });
  try {
    const [users] = await conn.query('SELECT id, email, role FROM users WHERE email IN (?, ?)', [FASHION, OTHER]);
    const missing = [FASHION, OTHER].filter((e) => !users.find((u) => u.email === e));
    if (missing.length) {
      console.log('Chua co tai khoan:', missing.join(', '), '- hay dang ky tren web truoc roi chay lai.');
      return;
    }
    const admin = users.find((u) => u.role === 'admin');
    if (admin) { console.log('Tai khoan', admin.email, 'la admin, khong the lam nguoi ban. Hay dung email khac.'); return; }

    await conn.query("UPDATE users SET role = 'seller' WHERE email IN (?, ?) AND role = 'customer'", [FASHION, OTHER]);
    const shops = [[FASHION, 'Shop Thời Trang', 'shop-thoi-trang'], [OTHER, 'Shop Tổng Hợp', 'shop-tong-hop']];
    for (const [email, name, slug] of shops) {
      await conn.query(
        `INSERT INTO shops (user_id, shop_name, slug, status)
         SELECT u.id, ?, ?, 'approved' FROM users u
         WHERE u.email = ? AND NOT EXISTS (SELECT 1 FROM shops s WHERE s.user_id = u.id)`, [name, slug, email]);
    }
    await conn.query(
      "UPDATE shops s JOIN users u ON u.id = s.user_id SET s.status = 'approved' WHERE u.email IN (?, ?)", [FASHION, OTHER]);

    const sql = fs.readFileSync(path.join(__dirname, '..', 'seed_200_san_pham.sql'), 'utf8').replace(/^USE .*;$/m, '');
    await conn.query(sql);

    const [rows] = await conn.query(
      `SELECT u.email, COUNT(p.id) AS so_san_pham FROM shops s JOIN users u ON u.id = s.user_id
       LEFT JOIN products p ON p.shop_id = s.id GROUP BY u.email`);
    console.table(rows);
    const [[v]] = await conn.query('SELECT COUNT(*) AS so_bien_the FROM product_variants');
    console.log('Tong so bien the:', v.so_bien_the, '- Xong.');
  } catch (e) {
    console.error('Loi:', e.message);
  } finally {
    await conn.end();
  }
})();
