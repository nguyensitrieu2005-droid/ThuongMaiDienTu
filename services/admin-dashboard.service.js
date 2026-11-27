// Tong quan trang quan tri
const pool = require('../db');

// So muc dang cho admin duyet (hien thanh so do tren menu)
async function countPending() {
  const [[c]] = await pool.query(`
    SELECT (SELECT COUNT(*) FROM shops WHERE status = 'pending') AS shops,
           (SELECT COUNT(*) FROM products WHERE approval_status = 'pending') AS products,
           (SELECT COUNT(*) FROM categories WHERE approval_status = 'pending') AS categories`);
  return { shops: Number(c.shops), products: Number(c.products), categories: Number(c.categories) };
}

async function getStats() {
  const [[u]] = await pool.query('SELECT COUNT(*) AS n FROM users');
  const [[s]] = await pool.query(`
    SELECT COUNT(*) AS total,
           COALESCE(SUM(status = 'approved'), 0) AS approved,
           COALESCE(SUM(status = 'suspended'), 0) AS suspended
    FROM shops`);
  const [[p]] = await pool.query('SELECT COUNT(*) AS n FROM products');
  const [[o]] = await pool.query('SELECT COUNT(*) AS n FROM orders');
  const [[f]] = await pool.query(`
    SELECT COALESCE(SUM(subtotal), 0) AS gmv, COALESCE(SUM(commission_amount), 0) AS commission
    FROM suborders WHERE status = 'completed'`);
  const [[pay]] = await pool.query(`
    SELECT COALESCE(SUM(CASE WHEN status = 'pending' THEN amount END), 0) AS pending,
           COALESCE(SUM(CASE WHEN status = 'paid' THEN amount END), 0) AS paid
    FROM payouts WHERE direction = 'pay'`);
  const [[due]] = await pool.query(
    "SELECT COALESCE(SUM(amount), 0) AS n FROM payouts WHERE direction = 'collect' AND status = 'pending'");
  const [[unpaid]] = await pool.query(
    "SELECT COUNT(*) AS n FROM payments WHERE status IN ('unpaid', 'failed')");
  const [[payCount]] = await pool.query("SELECT COUNT(*) AS n FROM payouts WHERE status = 'pending'");
  return {
    commissionToCollect: Number(due.n), unpaidOrders: Number(unpaid.n), payoutPendingCount: Number(payCount.n),
    users: Number(u.n), products: Number(p.n), orders: Number(o.n),
    shops: Number(s.total), shopsApproved: Number(s.approved), shopsSuspended: Number(s.suspended),
    gmv: Number(f.gmv), commission: Number(f.commission),
    payoutPending: Number(pay.pending), payoutPaid: Number(pay.paid),
  };
}

async function getTopShops() {
  const [rows] = await pool.query(`
    SELECT s.id, s.shop_name, COUNT(so.id) AS orders,
           COALESCE(SUM(so.subtotal), 0) AS revenue,
           COALESCE(SUM(so.commission_amount), 0) AS commission
    FROM shops s
    JOIN suborders so ON so.shop_id = s.id AND so.status = 'completed'
    GROUP BY s.id, s.shop_name
    ORDER BY revenue DESC LIMIT 5`);
  return rows;
}

// So don va tien hang theo tung ngay trong N ngay gan nhat (du ngay, ke ca ngay khong co don).
// Cac ngay duoc tao ngay trong MySQL de cung mot mui gio voi created_at.
async function getOrdersByDay(days = 14) {
  const n = Math.max(1, Math.min(60, parseInt(days) || 14)) - 1;
  const [rows] = await pool.query(`
    WITH RECURSIVE d AS (
      SELECT CURDATE() - INTERVAL ${n} DAY AS day
      UNION ALL SELECT day + INTERVAL 1 DAY FROM d WHERE day < CURDATE()
    )
    SELECT DATE_FORMAT(d.day, '%d/%m') AS label,
           COUNT(o.id) AS orders, COALESCE(SUM(o.subtotal), 0) AS revenue
    FROM d LEFT JOIN orders o ON DATE(o.created_at) = d.day
    GROUP BY d.day ORDER BY d.day`);
  return {
    labels: rows.map((r) => r.label),
    orders: rows.map((r) => Number(r.orders)),
    revenue: rows.map((r) => Number(r.revenue)),
  };
}

async function getRecentOrders(limit = 6) {
  const [rows] = await pool.query(`
    SELECT o.id, o.order_code, o.total_amount, o.created_at, u.full_name,
           pay.status AS pay_status
    FROM orders o
    JOIN users u ON u.id = o.user_id
    LEFT JOIN payments pay ON pay.order_id = o.id
    ORDER BY o.created_at DESC LIMIT ?`, [Number(limit) || 6]);
  return rows;
}

module.exports = { countPending, getStats, getTopShops, getOrdersByDay, getRecentOrders };
