// San pham cua shop (nguoi ban). Moi ham deu loc theo shop_id nen
// shop nay khong the xem hay sua san pham cua shop khac.
const pool = require('../db');
const categoryService = require('./category.service');
const { slugify, uniqueSuffix } = require('../utils/slugify');
const { UserError } = require('../utils/errors');
const imageService = require('./image.service');

// Thuoc tinh phien ban: size, mau (tuy chon) hoac ten tuy chon tu do
function buildAttributes(option, size, color) {
  const attrs = {};
  const sz = (size || '').trim().slice(0, 30);
  const co = (color || '').trim().slice(0, 50);
  const op = (option || '').trim().slice(0, 100);
  if (sz) attrs.size = sz;
  if (co) attrs.color = co;
  if (op) attrs.option = op;
  return Object.keys(attrs).length ? JSON.stringify(attrs) : null;
}

async function listForShop(shopId) {
  const [rows] = await pool.query(`
    SELECT p.id, p.name, p.status, p.approval_status, p.reject_reason,
           c.name AS category, c.approval_status AS category_status,
           COUNT(v.id) AS variant_count,
           GROUP_CONCAT(DISTINCT JSON_UNQUOTE(JSON_EXTRACT(v.attributes, '$.size')) ORDER BY v.id SEPARATOR ',') AS sizes,
           MIN(v.price) AS min_price, COALESCE(SUM(v.stock_quantity), 0) AS stock,
           (SELECT image_url FROM product_variants
              WHERE product_id = p.id AND image_url IS NOT NULL ORDER BY id LIMIT 1) AS image_url
    FROM products p
    JOIN categories c ON c.id = p.category_id
    LEFT JOIN product_variants v ON v.product_id = p.id
    WHERE p.shop_id = ?
    GROUP BY p.id, p.name, p.status, p.approval_status, p.reject_reason, c.name, c.approval_status
    ORDER BY p.created_at DESC`, [shopId]);
  return rows;
}

// Them san pham moi + phien ban dau tien; san pham o trang thai cho admin duyet
async function create(shop, body, file) {
  const { name, category_id, brand, description, option, size, color, sku } = body;
  const price = parseInt(body.price);
  const stock = parseInt(body.stock_quantity);

  if (!name || !name.trim()) throw new UserError('Vui lòng nhập tên sản phẩm.');
  if (!price || price < 1) throw new UserError('Giá bán phải lớn hơn 0.');
  if (isNaN(stock) || stock < 0) throw new UserError('Số lượng tồn kho không hợp lệ.');
  const cat = await categoryService.findSelectableForShop(shop.id, Number(category_id));
  if (!cat) throw new UserError('Vui lòng chọn danh mục.');
  const imageUrl = await imageService.save(file);

  const conn = await pool.getConnection();
  try {
    await conn.beginTransaction();
    const [pr] = await conn.query(
      `INSERT INTO products (shop_id, category_id, name, slug, description, brand, base_price, approval_status)
       VALUES (?, ?, ?, ?, ?, ?, ?, 'pending')`,
      [shop.id, cat.id, name.trim().slice(0, 255), slugify(name) + '-' + uniqueSuffix(),
       (description || '').trim() || null, (brand || '').trim() || null, price]);
    const finalSku = (sku || '').trim() || `S${shop.id}-${uniqueSuffix().toUpperCase()}`;
    await conn.query(
      `INSERT INTO product_variants (product_id, sku, attributes, price, stock_quantity, image_url)
       VALUES (?, ?, ?, ?, ?, ?)`,
      [pr.insertId, finalSku, buildAttributes(option, size, color), price, stock, imageUrl]);
    await conn.commit();
    return pr.insertId;
  } catch (err) {
    await conn.rollback();
    if (err.code === 'ER_DUP_ENTRY') throw new UserError('Mã SKU đã tồn tại, vui lòng chọn mã khác.');
    throw err;
  } finally {
    conn.release();
  }
}

// Lay san pham cua shop; null neu san pham khong thuoc shop nay
async function getOwned(shopId, productId) {
  const [[product]] = await pool.query(`
    SELECT p.*, c.name AS category, c.approval_status AS category_status
    FROM products p JOIN categories c ON c.id = p.category_id
    WHERE p.id = ? AND p.shop_id = ?`, [productId, shopId]);
  if (!product) return null;
  const [variants] = await pool.query(
    'SELECT * FROM product_variants WHERE product_id = ? ORDER BY id', [product.id]);
  return { product, variants };
}

async function ownsProduct(shopId, productId) {
  const [[p]] = await pool.query('SELECT id FROM products WHERE id = ? AND shop_id = ?', [productId, shopId]);
  return !!p;
}

// Sua thong tin -> san pham quay ve cho duyet
async function edit(shop, productId, body) {
  const name = (body.name || '').trim();
  if (!name) throw new UserError('Tên sản phẩm không được để trống.');
  const cat = await categoryService.findSelectableForShop(shop.id, Number(body.category_id));
  if (!cat) throw new UserError('Danh mục không hợp lệ.');
  await pool.query(
    `UPDATE products SET name = ?, category_id = ?, brand = ?, description = ?,
            approval_status = 'pending', reject_reason = NULL, reviewed_at = NULL
     WHERE id = ? AND shop_id = ?`,
    [name.slice(0, 255), cat.id, (body.brand || '').trim() || null,
     (body.description || '').trim() || null, productId, shop.id]);
}

async function resubmit(shopId, productId) {
  await pool.query(
    `UPDATE products SET approval_status = 'pending', reject_reason = NULL
     WHERE id = ? AND shop_id = ? AND approval_status = 'rejected'`, [productId, shopId]);
}

async function toggleStatus(shopId, productId) {
  await pool.query(
    `UPDATE products SET status = IF(status = 'active', 'hidden', 'active')
     WHERE id = ? AND shop_id = ? AND status IN ('active','hidden')`, [productId, shopId]);
}

async function addVariant(shop, productId, body, file) {
  const price = parseInt(body.price);
  const stock = parseInt(body.stock_quantity);
  if (!price || price < 1) throw new UserError('Giá bán phải lớn hơn 0.');
  if (isNaN(stock) || stock < 0) throw new UserError('Số lượng tồn kho không hợp lệ.');

  const sku = (body.sku || '').trim() || `S${shop.id}-${uniqueSuffix().toUpperCase()}`;
  const imageUrl = await imageService.save(file);
  try {
    await pool.query(
      `INSERT INTO product_variants (product_id, sku, attributes, price, stock_quantity, image_url)
       VALUES (?, ?, ?, ?, ?, ?)`,
      [productId, sku, buildAttributes(body.option, body.size, body.color), price, stock, imageUrl]);
  } catch (err) {
    if (err.code === 'ER_DUP_ENTRY') throw new UserError('Mã SKU đã tồn tại.');
    throw err;
  }
}

async function updateVariant(shopId, variantId, body) {
  const price = parseInt(body.price);
  const stock = parseInt(body.stock_quantity);
  if (!(price >= 1 && stock >= 0)) return;
  await pool.query(
    `UPDATE product_variants v JOIN products p ON p.id = v.product_id
     SET v.price = ?, v.stock_quantity = ? WHERE v.id = ? AND p.shop_id = ?`,
    [price, stock, variantId, shopId]);
}

// Xoa san pham cua shop. Khong xoa duoc neu da co don hang (de giu lich su don) -> nen chuyen sang An.
async function remove(shopId, productId) {
  const conn = await pool.getConnection();
  try {
    await conn.beginTransaction();
    const [[p]] = await conn.query('SELECT id FROM products WHERE id = ? AND shop_id = ? FOR UPDATE', [productId, shopId]);
    if (!p) throw new UserError('Không tìm thấy sản phẩm.');
    const [variants] = await conn.query('SELECT id, image_url FROM product_variants WHERE product_id = ?', [productId]);
    const ids = variants.map((v) => v.id);
    if (ids.length) {
      const [[used]] = await conn.query('SELECT COUNT(*) AS n FROM order_items WHERE variant_id IN (?)', [ids]);
      if (used.n > 0) {
        throw new UserError('Sản phẩm đã có đơn hàng nên không thể xóa. Hãy chọn "Ẩn" để ngừng bán.');
      }
      await conn.query('DELETE FROM cart_items WHERE variant_id IN (?)', [ids]);
    }
    await conn.query('DELETE FROM products WHERE id = ? AND shop_id = ?', [productId, shopId]); // phien ban, danh gia xoa theo
    // Don anh da tai len cua cac phien ban vua xoa (/img/<id>)
    const imgIds = variants.map((v) => /^\/img\/(\d+)$/.exec(v.image_url || '')).filter(Boolean).map((m) => Number(m[1]));
    if (imgIds.length) await conn.query('DELETE FROM product_images WHERE id IN (?)', [imgIds]);
    await conn.commit();
  } catch (err) {
    await conn.rollback();
    throw err;
  } finally {
    conn.release();
  }
}

// Doi anh cua 1 phien ban (chi phien ban thuoc shop nay)
async function updateVariantImage(shopId, variantId, file) {
  if (!file) throw new UserError('Vui lòng chọn ảnh.');
  const [[v]] = await pool.query(
    `SELECT v.id FROM product_variants v JOIN products p ON p.id = v.product_id
     WHERE v.id = ? AND p.shop_id = ?`, [variantId, shopId]);
  if (!v) throw new UserError('Không tìm thấy phiên bản.');
  const imageUrl = await imageService.save(file);
  await pool.query('UPDATE product_variants SET image_url = ? WHERE id = ?', [imageUrl, variantId]);
}

module.exports = {
  remove, updateVariantImage, listForShop, create, getOwned, ownsProduct, edit, resubmit, toggleStatus, addVariant, updateVariant,
};
