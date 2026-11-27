// San pham phia nguoi mua: tim kiem, chi tiet, danh gia, trang shop
// Chi hien san pham da duoc admin duyet, dang ban, thuoc shop va danh muc da duyet.
const pool = require('../db');
const { PER_PAGE } = require('../config/constants');
const { UserError } = require('../utils/errors');

const SORTS = {
  new: 'created_at DESC',
  price_asc: 'price IS NULL, price ASC',
  price_desc: 'price DESC',
  rating: 'avg_rating DESC, review_count DESC',
  sold: 'sold DESC',
};

// Cot dung chung cho the san pham
const CARD_COLS = `
  p.id, p.name, p.created_at, s.shop_name, s.slug AS shop_slug,
  (SELECT MIN(price) FROM product_variants WHERE product_id = p.id) AS price,
  (SELECT image_url FROM product_variants
     WHERE product_id = p.id AND image_url IS NOT NULL ORDER BY id LIMIT 1) AS image_url,
  (SELECT ROUND(AVG(rating), 1) FROM reviews WHERE product_id = p.id) AS avg_rating,
  (SELECT COUNT(*) FROM reviews WHERE product_id = p.id) AS review_count,
  (SELECT COALESCE(SUM(oi.quantity), 0) FROM order_items oi
     JOIN suborders so ON so.id = oi.suborder_id
     JOIN product_variants pv ON pv.id = oi.variant_id
   WHERE pv.product_id = p.id AND so.status = 'completed') AS sold`;

// Dong hang cua user da giao xong va chua danh gia
const ELIGIBLE_SQL = `
  SELECT oi.id FROM order_items oi
  JOIN suborders so ON so.id = oi.suborder_id
  JOIN orders o ON o.id = so.order_id
  JOIN product_variants v ON v.id = oi.variant_id
  LEFT JOIN reviews r ON r.order_item_id = oi.id
  WHERE o.user_id = ? AND v.product_id = ? AND so.status = 'completed' AND r.id IS NULL
  ORDER BY oi.id LIMIT 1`;

async function search({ q, cat, sort, min, max, page, perPage = PER_PAGE }) {
  const sortKey = SORTS[sort] ? sort : 'new';
  const where = ["p.status = 'active'", "p.approval_status = 'approved'",
    "c.approval_status = 'approved'", "s.status = 'approved'"];
  const params = [];
  if (q) { where.push('p.name LIKE ?'); params.push(`%${q}%`); }
  if (cat) { where.push('c.slug = ?'); params.push(cat); }

  const outer = ['1 = 1'];
  const outerParams = [];
  if (min > 0) { outer.push('price >= ?'); outerParams.push(min); }
  if (max > 0) { outer.push('price <= ?'); outerParams.push(max); }

  const base = `
    SELECT ${CARD_COLS}, c.name AS category
    FROM products p
    JOIN shops s ON s.id = p.shop_id
    JOIN categories c ON c.id = p.category_id
    WHERE ${where.join(' AND ')}`;

  const [[{ total }]] = await pool.query(
    `SELECT COUNT(*) AS total FROM (${base}) t WHERE ${outer.join(' AND ')}`,
    [...params, ...outerParams]);
  const [products] = await pool.query(
    `SELECT * FROM (${base}) t WHERE ${outer.join(' AND ')}
     ORDER BY ${SORTS[sortKey]} LIMIT ? OFFSET ?`,
    [...params, ...outerParams, perPage, (page - 1) * perPage]);

  return {
    products, total: Number(total), sort: sortKey,
    totalPages: Math.max(1, Math.ceil(Number(total) / perPage)),
  };
}

async function getDetail(id) {
  const [[product]] = await pool.query(`
    SELECT p.id, p.name, p.description, p.brand, p.category_id,
           s.id AS shop_id, s.shop_name, s.slug AS shop_slug, s.created_at AS shop_created_at,
           c.name AS category, c.slug AS category_slug,
           (SELECT COALESCE(SUM(oi.quantity), 0) FROM order_items oi
              JOIN suborders so ON so.id = oi.suborder_id
              JOIN product_variants pv ON pv.id = oi.variant_id
            WHERE pv.product_id = p.id AND so.status = 'completed') AS sold
    FROM products p
    JOIN shops s ON s.id = p.shop_id
    JOIN categories c ON c.id = p.category_id
    WHERE p.id = ? AND p.status = 'active' AND p.approval_status = 'approved'
      AND c.approval_status = 'approved' AND s.status = 'approved'`, [id]);
  return product || null;
}

async function getVariants(productId) {
  const [rows] = await pool.query(
    'SELECT id, sku, attributes, price, stock_quantity, image_url FROM product_variants WHERE product_id = ? ORDER BY id',
    [productId]);
  return rows;
}

async function getReviewStats(productId) {
  const [[stats]] = await pool.query(
    'SELECT COUNT(*) AS n, ROUND(AVG(rating), 1) AS avg FROM reviews WHERE product_id = ?', [productId]);
  return stats;
}

// Danh gia cua san pham; star (1-5) de loc theo so sao
async function getReviews(productId, star = 0) {
  const params = [productId];
  let extra = '';
  if (star >= 1 && star <= 5) { extra = ' AND r.rating = ?'; params.push(star); }
  const [rows] = await pool.query(`
    SELECT r.rating, r.comment, r.created_at, u.full_name
    FROM reviews r JOIN users u ON u.id = r.user_id
    WHERE r.product_id = ?${extra} ORDER BY r.created_at DESC LIMIT 30`, params);
  return rows;
}

// So danh gia theo tung muc sao: { 1: n, 2: n, ... 5: n }
async function getReviewBreakdown(productId) {
  const [rows] = await pool.query(
    'SELECT rating, COUNT(*) AS n FROM reviews WHERE product_id = ? GROUP BY rating', [productId]);
  const out = { 1: 0, 2: 0, 3: 0, 4: 0, 5: 0 };
  rows.forEach((r) => { out[r.rating] = Number(r.n); });
  return out;
}

// Thong tin tom tat cua shop hien tren trang san pham
async function getShopSummary(shopId) {
  const [[row]] = await pool.query(`
    SELECT (SELECT COUNT(*) FROM products WHERE shop_id = ? AND status = 'active' AND approval_status = 'approved') AS product_count,
           (SELECT ROUND(AVG(r.rating), 1) FROM reviews r JOIN products p ON p.id = r.product_id WHERE p.shop_id = ?) AS rating_avg,
           (SELECT COUNT(*) FROM reviews r JOIN products p ON p.id = r.product_id WHERE p.shop_id = ?) AS review_count`,
    [shopId, shopId, shopId]);
  return row;
}

async function findReviewableItem(userId, productId) {
  const [rows] = await pool.query(ELIGIBLE_SQL, [userId, productId]);
  return rows[0] || null;
}

async function getRelated(categoryId, productId) {
  const [rows] = await pool.query(`
    SELECT ${CARD_COLS} FROM products p JOIN shops s ON s.id = p.shop_id
    WHERE p.category_id = ? AND p.id <> ? AND p.status = 'active'
      AND p.approval_status = 'approved' AND s.status = 'approved'
    ORDER BY p.created_at DESC LIMIT 4`, [categoryId, productId]);
  return rows;
}

async function addReview(userId, productId, { rating, comment }) {
  const stars = parseInt(rating);
  if (!(stars >= 1 && stars <= 5)) throw new UserError('Vui lòng chọn số sao từ 1 đến 5.');
  const item = await findReviewableItem(userId, productId);
  if (!item) throw new UserError('Bạn chỉ có thể đánh giá sản phẩm đã mua và nhận hàng.');
  const text = (comment || '').trim().slice(0, 1000);
  await pool.query(
    'INSERT INTO reviews (product_id, user_id, order_item_id, rating, comment) VALUES (?, ?, ?, ?, ?)',
    [productId, userId, item.id, stars, text || null]);
}

// Trang shop: thong tin shop + san pham da duyet + diem danh gia
async function getShopPage(slug) {
  const [[shop]] = await pool.query(
    "SELECT id, shop_name, description, created_at FROM shops WHERE slug = ? AND status = 'approved'", [slug]);
  if (!shop) return null;

  const [[rv]] = await pool.query(`
    SELECT COUNT(*) AS n, ROUND(AVG(r.rating), 1) AS avg
    FROM reviews r JOIN products p ON p.id = r.product_id WHERE p.shop_id = ?`, [shop.id]);
  const [products] = await pool.query(`
    SELECT ${CARD_COLS} FROM products p
    JOIN shops s ON s.id = p.shop_id
    JOIN categories c ON c.id = p.category_id
    WHERE p.shop_id = ? AND p.status = 'active' AND p.approval_status = 'approved'
      AND c.approval_status = 'approved'
    ORDER BY p.created_at DESC LIMIT 48`, [shop.id]);
  return { shop, products, rv };
}

module.exports = {
  search, getDetail, getVariants, getReviewStats, getReviews, getReviewBreakdown, getShopSummary,
  findReviewableItem, getRelated, addReview, getShopPage,
};
