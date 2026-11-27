// Kiem duyet danh gia (admin): xem tat ca, xoa danh gia vi pham
const pool = require('../db');
const { UserError } = require('../utils/errors');

const PAGE_SIZE = 20;

async function list({ rating, shopId, productId, keyword, page }) {
  const stars = [1, 2, 3, 4, 5].includes(Number(rating)) ? Number(rating) : 0;
  const shop = Number(shopId) || 0;
  const product = Number(productId) || 0;
  const kw = (keyword || '').trim();
  const pageNo = Math.max(1, parseInt(page) || 1);

  const where = ['1 = 1'];
  const params = [];
  if (stars) { where.push('r.rating = ?'); params.push(stars); }
  if (shop) { where.push('p.shop_id = ?'); params.push(shop); }
  if (product) { where.push('r.product_id = ?'); params.push(product); }
  if (kw) {
    where.push('(r.comment LIKE ? OR p.name LIKE ? OR u.full_name LIKE ? OR u.email LIKE ?)');
    params.push(`%${kw}%`, `%${kw}%`, `%${kw}%`, `%${kw}%`);
  }

  const FROM = `FROM reviews r
    JOIN users u ON u.id = r.user_id
    JOIN products p ON p.id = r.product_id
    JOIN shops s ON s.id = p.shop_id`;

  const [[{ total }]] = await pool.query(
    `SELECT COUNT(*) AS total ${FROM} WHERE ${where.join(' AND ')}`, params);
  const totalPages = Math.max(1, Math.ceil(Number(total) / PAGE_SIZE));
  const current = Math.min(pageNo, totalPages);

  const [reviews] = await pool.query(`
    SELECT r.id, r.rating, r.comment, r.created_at, u.full_name, u.email,
           p.id AS product_id, p.name AS product_name, s.id AS shop_id, s.shop_name
    ${FROM}
    WHERE ${where.join(' AND ')}
    ORDER BY r.created_at DESC
    LIMIT ? OFFSET ?`, [...params, PAGE_SIZE, (current - 1) * PAGE_SIZE]);

  const [shops] = await pool.query('SELECT id, shop_name FROM shops ORDER BY shop_name');

  return {
    reviews, rating: stars, shopId: shop, productId: product, keyword: kw,
    page: current, totalPages, total: Number(total), shops,
  };
}

async function remove(id) {
  const [r] = await pool.query('DELETE FROM reviews WHERE id = ?', [id]);
  if (!r.affectedRows) throw new UserError('Không tìm thấy đánh giá.');
}

module.exports = { list, remove };
