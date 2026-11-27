// Shop cua nguoi ban: tim shop, mo shop, so lieu tong quan
const pool = require('../db');
const { slugify, uniqueSuffix } = require('../utils/slugify');
const { UserError } = require('../utils/errors');
const banks = require('../config/banks');
const { toBankName } = require('../utils/payCode');

async function findByUserId(userId) {
  const [rows] = await pool.query('SELECT * FROM shops WHERE user_id = ?', [userId]);
  return rows[0] || null;
}

// Mo shop moi. Tra ve { roleChanged } cho biet vai tro tai khoan co doi sang seller khong
async function register(userId, { shop_name, description, pickup_address }) {
  if (!shop_name || shop_name.trim().length < 3) throw new UserError('Tên shop phải có ít nhất 3 ký tự.');

  await pool.query(
    'INSERT INTO shops (user_id, shop_name, slug, description, pickup_address) VALUES (?, ?, ?, ?, ?)',
    [userId, shop_name.trim(), slugify(shop_name) + '-' + uniqueSuffix(),
     (description || '').trim() || null, (pickup_address || '').trim() || null]);

  const [r] = await pool.query("UPDATE users SET role = 'seller' WHERE id = ? AND role = 'customer'", [userId]);
  return { roleChanged: r.affectedRows > 0 };
}

async function getDashboardStats(shopId) {
  const [[prod]] = await pool.query(`
    SELECT COUNT(*) AS n,
           COALESCE(SUM(approval_status = 'pending'), 0) AS pending,
           COALESCE(SUM(approval_status = 'rejected'), 0) AS rejected
    FROM products WHERE shop_id = ?`, [shopId]);
  const [[ord]] = await pool.query(`
    SELECT COALESCE(SUM(status = 'pending'), 0) AS pending,
           COALESCE(SUM(status IN ('confirmed','shipping')), 0) AS processing,
           COALESCE(SUM(CASE WHEN status = 'completed' THEN subtotal END), 0) AS revenue,
           COALESCE(SUM(CASE WHEN status = 'completed' THEN commission_amount END), 0) AS commission
    FROM suborders WHERE shop_id = ?`, [shopId]);
  const [[pay]] = await pool.query(`
    SELECT COALESCE(SUM(CASE WHEN direction = 'pay' THEN amount END), 0) AS owed,
           COALESCE(SUM(CASE WHEN direction = 'collect' THEN amount END), 0) AS due
    FROM payouts WHERE shop_id = ? AND status = 'pending'`, [shopId]);
  return {
    products: Number(prod.n), productsPending: Number(prod.pending), productsRejected: Number(prod.rejected),
    pending: Number(ord.pending), processing: Number(ord.processing),
    revenue: Number(ord.revenue), commission: Number(ord.commission), pendingPayout: Number(pay.owed), commissionDue: Number(pay.due),
  };
}

// Luu tai khoan ngan hang nhan tien chuyen khoan QR
async function saveBank(shopId, { bank_bin, bank_account_no, bank_account_name }) {
  const bank = banks.find((b) => b.bin === String(bank_bin || ''));
  if (!bank) throw new UserError('Vui lòng chọn ngân hàng.');
  const no = String(bank_account_no || '').replace(/\s/g, '');
  if (!/^\d{6,20}$/.test(no)) throw new UserError('Số tài khoản chỉ gồm chữ số (từ 6 đến 20 số).');
  const name = toBankName(bank_account_name);
  if (name.length < 2) throw new UserError('Vui lòng nhập tên chủ tài khoản.');
  await pool.query(
    'UPDATE shops SET bank_bin = ?, bank_name = ?, bank_account_no = ?, bank_account_name = ? WHERE id = ?',
    [bank.bin, bank.name, no, name.slice(0, 100), shopId]);
}

// So hien tren menu ben: don cho xac nhan, san pham bi tu choi
async function getBadges(shopId) {
  const [[o]] = await pool.query(
    "SELECT COUNT(*) AS n FROM suborders WHERE shop_id = ? AND status = 'pending'", [shopId]);
  const [[p]] = await pool.query(
    "SELECT COUNT(*) AS n FROM products WHERE shop_id = ? AND approval_status = 'rejected'", [shopId]);
  return { pendingOrders: Number(o.n), rejected: Number(p.n) };
}

// Don va tien hang cua shop theo tung ngay (khong tinh don da huy)
async function getOrdersByDay(shopId, days = 14) {
  const n = Math.max(1, Math.min(60, parseInt(days) || 14)) - 1;
  const [rows] = await pool.query(`
    WITH RECURSIVE d AS (
      SELECT CURDATE() - INTERVAL ${n} DAY AS day
      UNION ALL SELECT day + INTERVAL 1 DAY FROM d WHERE day < CURDATE()
    )
    SELECT DATE_FORMAT(d.day, '%d/%m') AS label,
           COUNT(so.id) AS orders, COALESCE(SUM(so.subtotal), 0) AS revenue
    FROM d LEFT JOIN suborders so
      ON DATE(so.created_at) = d.day AND so.shop_id = ? AND so.status <> 'cancelled'
    GROUP BY d.day ORDER BY d.day`, [shopId]);
  return {
    labels: rows.map((r) => r.label),
    orders: rows.map((r) => Number(r.orders)),
    revenue: rows.map((r) => Number(r.revenue)),
  };
}

async function getRecentOrders(shopId, limit = 6) {
  const [rows] = await pool.query(`
    SELECT so.id, so.status, so.subtotal, so.created_at, o.order_code, a.recipient_name
    FROM suborders so
    JOIN orders o ON o.id = so.order_id
    JOIN addresses a ON a.id = o.address_id
    WHERE so.shop_id = ? ORDER BY so.created_at DESC LIMIT ?`, [shopId, Number(limit) || 6]);
  return rows;
}

// Phien ban sap het hang (con 5 san pham tro xuong)
async function getLowStock(shopId, limit = 6) {
  const [rows] = await pool.query(`
    SELECT p.id AS product_id, p.name, v.sku, v.attributes, v.stock_quantity
    FROM product_variants v JOIN products p ON p.id = v.product_id
    WHERE p.shop_id = ? AND p.status <> 'discontinued' AND v.stock_quantity <= 5
    ORDER BY v.stock_quantity, p.name LIMIT ?`, [shopId, Number(limit) || 6]);
  return rows;
}

module.exports = {
  findByUserId, register, getDashboardStats, saveBank, getBadges, getOrdersByDay, getRecentOrders, getLowStock,
};
