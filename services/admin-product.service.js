// Xem va duyet san pham (admin) - xem duoc san pham cua tat ca cua hang
const pool = require('../db');
const { UserError } = require('../utils/errors');

const PAGE_SIZE = 20;

// Danh sach san pham: loc theo trang thai duyet, cua hang, tu khoa; co phan trang
async function list({ status, keyword, shopId, page }) {
  const filter = ['pending', 'approved', 'rejected'].includes(status) ? status : '';
  const kw = (keyword || '').trim();
  const shop = Number(shopId) || 0;
  const pageNo = Math.max(1, parseInt(page) || 1);

  // Dieu kien chung (khong gom trang thai duyet) dung de dem tung tab
  const base = ['1 = 1'];
  const baseParams = [];
  if (shop) { base.push('p.shop_id = ?'); baseParams.push(shop); }
  if (kw) {
    base.push('(p.name LIKE ? OR s.shop_name LIKE ?)');
    baseParams.push(`%${kw}%`, `%${kw}%`);
  }
  const where = [...base];
  const params = [...baseParams];
  if (filter) { where.push('p.approval_status = ?'); params.push(filter); }

  const [[{ total }]] = await pool.query(
    `SELECT COUNT(*) AS total FROM products p JOIN shops s ON s.id = p.shop_id WHERE ${where.join(' AND ')}`,
    params);
  const totalPages = Math.max(1, Math.ceil(Number(total) / PAGE_SIZE));
  const current = Math.min(pageNo, totalPages);

  const [products] = await pool.query(`
    SELECT p.id, p.shop_id, p.name, p.approval_status, p.reject_reason, p.status, p.created_at,
           s.shop_name, c.name AS category, c.approval_status AS category_status,
           (SELECT COUNT(*) FROM product_variants WHERE product_id = p.id) AS variant_count,
           (SELECT GROUP_CONCAT(DISTINCT JSON_UNQUOTE(JSON_EXTRACT(attributes, '$.size')) ORDER BY id SEPARATOR ',')
              FROM product_variants WHERE product_id = p.id) AS sizes,
           (SELECT MIN(price) FROM product_variants WHERE product_id = p.id) AS min_price,
           (SELECT MAX(price) FROM product_variants WHERE product_id = p.id) AS max_price,
           (SELECT COALESCE(SUM(stock_quantity), 0) FROM product_variants WHERE product_id = p.id) AS stock,
           (SELECT image_url FROM product_variants
              WHERE product_id = p.id AND image_url IS NOT NULL ORDER BY id LIMIT 1) AS image_url
    FROM products p
    JOIN shops s ON s.id = p.shop_id
    JOIN categories c ON c.id = p.category_id
    WHERE ${where.join(' AND ')}
    ORDER BY FIELD(p.approval_status, 'pending', 'rejected', 'approved'), p.created_at DESC
    LIMIT ? OFFSET ?`, [...params, PAGE_SIZE, (current - 1) * PAGE_SIZE]);

  const [cnt] = await pool.query(
    `SELECT p.approval_status AS st, COUNT(*) AS n
     FROM products p JOIN shops s ON s.id = p.shop_id
     WHERE ${base.join(' AND ')} GROUP BY p.approval_status`, baseParams);
  const counts = { pending: 0, approved: 0, rejected: 0, all: 0 };
  cnt.forEach((r) => { counts[r.st] = Number(r.n); counts.all += Number(r.n); });

  const [shops] = await pool.query('SELECT id, shop_name FROM shops ORDER BY shop_name');

  return {
    products, filter, keyword: kw, shopId: shop, page: current,
    totalPages, total: Number(total), counts, shops,
  };
}

// Toan bo thong tin cua 1 san pham de admin xem truoc khi duyet
async function getDetail(id) {
  const [[product]] = await pool.query(`
    SELECT p.*, s.shop_name, s.status AS shop_status,
           c.name AS category, c.approval_status AS category_status
    FROM products p
    JOIN shops s ON s.id = p.shop_id
    JOIN categories c ON c.id = p.category_id
    WHERE p.id = ?`, [id]);
  if (!product) return null;

  const [variants] = await pool.query('SELECT * FROM product_variants WHERE product_id = ? ORDER BY id', [id]);
  const [[rv]] = await pool.query(
    'SELECT COUNT(*) AS n, ROUND(AVG(rating), 1) AS avg FROM reviews WHERE product_id = ?', [id]);
  const [reviews] = await pool.query(`
    SELECT r.rating, r.comment, r.created_at, u.full_name
    FROM reviews r JOIN users u ON u.id = r.user_id
    WHERE r.product_id = ? ORDER BY r.created_at DESC LIMIT 10`, [id]);
  const [[sold]] = await pool.query(`
    SELECT COALESCE(SUM(oi.quantity), 0) AS n
    FROM order_items oi
    JOIN suborders so ON so.id = oi.suborder_id
    JOIN product_variants pv ON pv.id = oi.variant_id
    WHERE pv.product_id = ? AND so.status = 'completed'`, [id]);

  return { product, variants, rv, reviews, sold: Number(sold.n) };
}

// Duyet; tra ve true neu danh muc cua san pham chua duoc duyet (de canh bao)
async function approve(id) {
  const [[p]] = await pool.query(`
    SELECT c.approval_status AS category_status
    FROM products p JOIN categories c ON c.id = p.category_id WHERE p.id = ?`, [id]);
  if (!p) throw new UserError('Không tìm thấy sản phẩm.');
  await pool.query(
    "UPDATE products SET approval_status = 'approved', reject_reason = NULL, reviewed_at = NOW() WHERE id = ?", [id]);
  return p.category_status !== 'approved';
}

async function reject(id, reason) {
  const clean = (reason || '').trim().slice(0, 255);
  if (clean.length < 3) throw new UserError('Vui lòng nhập lý do từ chối (ít nhất 3 ký tự).');
  const [r] = await pool.query(
    "UPDATE products SET approval_status = 'rejected', reject_reason = ?, reviewed_at = NOW() WHERE id = ?",
    [clean, id]);
  if (!r.affectedRows) throw new UserError('Không tìm thấy sản phẩm.');
}

module.exports = { list, getDetail, approve, reject };
