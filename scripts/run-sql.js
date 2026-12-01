require('dotenv').config();
const fs = require('fs');
const mysql = require('mysql2/promise');

(async () => {
  const file = process.argv[2];
  if (!file || !fs.existsSync(file)) throw new Error('Cách dùng: node scripts\\run-sql.js duong_dan_file.sql');
  // Bỏ dòng USE để dùng đúng database trong DB_NAME của .env
  const sql = fs.readFileSync(file, 'utf8').replace(/^USE .*;$/m, '');
  const conn = await mysql.createConnection({
    host: process.env.DB_HOST, port: process.env.DB_PORT,
    user: process.env.DB_USER, password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME, multipleStatements: true, charset: 'utf8mb4',
    ssl: fs.existsSync(process.env.DB_CA || '')
      ? { ca: fs.readFileSync(process.env.DB_CA) }
      : { rejectUnauthorized: false },
  });
  try {
    const [results] = await conn.query(sql);
    (Array.isArray(results) ? results : [results]).forEach((r) => { if (Array.isArray(r) && r.length) console.table(r); });
    console.log('Xong:', file);
  } catch (e) {
    console.error('Lỗi:', e.message);
  }
  await conn.end();
})();