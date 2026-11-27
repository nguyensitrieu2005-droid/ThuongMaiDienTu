// Gio hang
const pool = require('../db');
const { UserError } = require('../utils/errors');

async function countItems(userId) {
  const [[row]] = await pool.query(
    `SELECT COALESCE(SUM(ci.quantity), 0) AS n
     FROM carts c JOIN cart_items ci ON ci.cart_id = c.id
     WHERE c.user_id = ?`, [userId]);
  return Number(row.n);
}

async function addItem(userId, variantId, quantity) {
  const [[variant]] = await pool.query(
    `SELECT v.id, v.stock_quantity FROM product_variants v
     JOIN products p ON p.id = v.product_id
     WHERE v.id = ? AND p.status = 'active' AND p.approval_status = 'approved'`, [variantId]);
  if (!variant) throw new UserError('Sản phẩm không còn được bán.');
  if (variant.stock_quantity < 1) throw new UserError('Sản phẩm đã hết hàng.');

  const qty = Math.min(Math.max(1, parseInt(quantity) || 1), variant.stock_quantity);
  await pool.query('INSERT IGNORE INTO carts (user_id) VALUES (?)', [userId]);
  const [[cart]] = await pool.query('SELECT id FROM carts WHERE user_id = ?', [userId]);
  await pool.query(
    `INSERT INTO cart_items (cart_id, variant_id, quantity) VALUES (?, ?, ?) AS new
     ON DUPLICATE KEY UPDATE quantity = LEAST(cart_items.quantity + new.quantity, ?)`,
    [cart.id, variantId, qty, variant.stock_quantity]);
}

// Lay cac dong trong gio (conn co the la pool hoac ket noi dang trong transaction)
async function loadItems(conn, userId, lock = false) {
  const sql = `
    SELECT ci.id, ci.quantity, v.id AS variant_id, v.price, v.stock_quantity,
           v.attributes, v.sku, v.image_url, p.id AS product_id, p.name,
           p.status AS product_status, p.approval_status,
           s.id AS shop_id, s.shop_name, s.slug AS shop_slug, s.commission_rate, s.status AS shop_status,
           s.bank_bin, s.bank_account_no
    FROM carts c
    JOIN cart_items ci ON ci.cart_id = c.id
    JOIN product_variants v ON v.id = ci.variant_id
    JOIN products p ON p.id = v.product_id
    JOIN shops s ON s.id = p.shop_id
    WHERE c.user_id = ?
    ORDER BY s.id, ci.id` + (lock ? ' FOR UPDATE OF v' : '');
  const [rows] = await conn.query(sql, [userId]);
  return rows;
}

// Gom cac dong theo shop, tinh tien tung dong
function groupByShop(items) {
  const map = new Map();
  let subtotal = 0;
  items.forEach((i) => {
    i.line_total = Number(i.price) * i.quantity;
    subtotal += i.line_total;
    if (!map.has(i.shop_id)) {
      map.set(i.shop_id, {
        shop_id: i.shop_id, shop_name: i.shop_name, shop_slug: i.shop_slug,
        commission_rate: Number(i.commission_rate), items: [], subtotal: 0,
        bank_ready: !!(i.bank_bin && i.bank_account_no),
      });
    }
    const g = map.get(i.shop_id);
    g.items.push(i);
    g.subtotal += i.line_total;
  });
  return { groups: [...map.values()], subtotal };
}

async function getCart(userId) {
  const items = await loadItems(pool, userId);
  const { groups, subtotal } = groupByShop(items);
  return { groups, total: subtotal };
}

async function updateQuantity(userId, itemId, quantity) {
  const qty = parseInt(quantity);
  if (!qty || qty < 1) return removeItem(userId, itemId);
  await pool.query(
    `UPDATE cart_items ci
     JOIN carts c ON c.id = ci.cart_id
     JOIN product_variants v ON v.id = ci.variant_id
     SET ci.quantity = LEAST(?, v.stock_quantity)
     WHERE ci.id = ? AND c.user_id = ?`, [qty, itemId, userId]);
}

async function removeItem(userId, itemId) {
  await pool.query(
    `DELETE ci FROM cart_items ci JOIN carts c ON c.id = ci.cart_id
     WHERE ci.id = ? AND c.user_id = ?`, [itemId, userId]);
}

async function clear(conn, userId) {
  await conn.query(
    'DELETE ci FROM cart_items ci JOIN carts c ON c.id = ci.cart_id WHERE c.user_id = ?', [userId]);
}

module.exports = { countItems, addItem, loadItems, groupByShop, getCart, updateQuantity, removeItem, clear };
