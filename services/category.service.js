// Danh muc (loai san pham): dung chung, danh cho nguoi ban (de xuat) va admin (duyet)
const pool = require('../db');
const { slugify, uniqueSuffix } = require('../utils/slugify');
const { UserError } = require('../utils/errors');

// ---------- Dung chung ----------
async function listMenuCategories() {
  const [rows] = await pool.query(
    "SELECT id, name, slug FROM categories WHERE parent_id IS NULL AND approval_status = 'approved' ORDER BY name");
  return rows;
}

// Chen danh muc, neu trung slug thi them hau to
async function insertCategory(parentId, name, status, shopId) {
  const sql = `INSERT INTO categories (parent_id, name, slug, approval_status, proposed_by_shop_id)
               VALUES (?, ?, ?, ?, ?)`;
  const slug = slugify(name);
  try {
    await pool.query(sql, [parentId, name, slug, status, shopId]);
  } catch (err) {
    if (err.code !== 'ER_DUP_ENTRY') throw err;
    await pool.query(sql, [parentId, name, slug + '-' + uniqueSuffix(), status, shopId]);
  }
}

// ---------- Nguoi ban ----------
// Danh muc shop duoc chon: da duyet, hoac do chinh shop de xuat (dang cho duyet)
async function listSelectableForShop(shopId) {
  const [rows] = await pool.query(
    `SELECT id, name, approval_status FROM categories
     WHERE approval_status = 'approved' OR (approval_status = 'pending' AND proposed_by_shop_id = ?)
     ORDER BY name`, [shopId]);
  return rows;
}

async function findSelectableForShop(shopId, categoryId) {
  const [rows] = await pool.query(
    `SELECT id, approval_status FROM categories
     WHERE id = ? AND (approval_status = 'approved' OR (approval_status = 'pending' AND proposed_by_shop_id = ?))`,
    [categoryId, shopId]);
  return rows[0] || null;
}

async function listApprovedWithParent() {
  const [rows] = await pool.query(`
    SELECT c.id, c.name, p.name AS parent_name
    FROM categories c LEFT JOIN categories p ON p.id = c.parent_id
    WHERE c.approval_status = 'approved'
    ORDER BY c.parent_id IS NOT NULL, c.name`);
  return rows;
}

async function listProposedBy(shopId) {
  const [rows] = await pool.query(`
    SELECT c.id, c.name, c.approval_status, c.reject_reason, c.created_at, p.name AS parent_name,
           (SELECT COUNT(*) FROM products WHERE category_id = c.id) AS product_count
    FROM categories c LEFT JOIN categories p ON p.id = c.parent_id
    WHERE c.proposed_by_shop_id = ? ORDER BY c.created_at DESC`, [shopId]);
  return rows;
}

async function propose(shopId, { name, parent_id }) {
  const clean = (name || '').trim().slice(0, 150);
  if (clean.length < 2) throw new UserError('Tên danh mục phải có ít nhất 2 ký tự.');

  const [dup] = await pool.query(
    `SELECT id FROM categories WHERE LOWER(name) = LOWER(?)
     AND (approval_status = 'approved' OR proposed_by_shop_id = ?)`, [clean, shopId]);
  if (dup[0]) throw new UserError(`Danh mục "${clean}" đã tồn tại. Hãy chọn danh mục đó khi thêm sản phẩm.`);

  const [[cnt]] = await pool.query(
    "SELECT COUNT(*) AS n FROM categories WHERE proposed_by_shop_id = ? AND approval_status = 'pending'", [shopId]);
  if (Number(cnt.n) >= 10) throw new UserError('Bạn đang có quá nhiều đề xuất chờ duyệt (tối đa 10).');

  let parentId = Number(parent_id) || null;
  if (parentId) {
    const [r] = await pool.query(
      "SELECT id FROM categories WHERE id = ? AND approval_status = 'approved'", [parentId]);
    if (!r[0]) parentId = null;
  }
  await insertCategory(parentId, clean, 'pending', shopId);
}

async function deleteProposal(shopId, id) {
  try {
    const [r] = await pool.query(
      `DELETE FROM categories WHERE id = ? AND proposed_by_shop_id = ?
       AND approval_status IN ('pending','rejected')`, [id, shopId]);
    if (!r.affectedRows) throw new UserError('Không thể xóa danh mục này.');
  } catch (err) {
    if (err.code === 'ER_ROW_IS_REFERENCED_2') throw new UserError('Danh mục đang có sản phẩm nên không thể xóa.');
    throw err;
  }
}

// ---------- Admin ----------
async function listAllForAdmin() {
  const [rows] = await pool.query(`
    SELECT c.id, c.name, c.slug, c.approval_status, c.reject_reason, c.created_at,
           p.name AS parent_name, s.shop_name AS proposer,
           (SELECT COUNT(*) FROM products WHERE category_id = c.id) AS product_count
    FROM categories c
    LEFT JOIN categories p ON p.id = c.parent_id
    LEFT JOIN shops s ON s.id = c.proposed_by_shop_id
    ORDER BY FIELD(c.approval_status, 'pending', 'rejected', 'approved'), c.parent_id IS NOT NULL, c.name`);
  return rows;
}

async function listApprovedParents() {
  const [rows] = await pool.query(
    "SELECT id, name FROM categories WHERE parent_id IS NULL AND approval_status = 'approved' ORDER BY name");
  return rows;
}

async function createByAdmin({ name, parent_id }) {
  const clean = (name || '').trim().slice(0, 150);
  if (!clean) throw new UserError('Vui lòng nhập tên danh mục.');
  let parentId = Number(parent_id) || null;
  if (parentId) {
    const [r] = await pool.query('SELECT id FROM categories WHERE id = ?', [parentId]);
    if (!r[0]) parentId = null;
  }
  await insertCategory(parentId, clean, 'approved', null);
}

async function approve(id) {
  const [r] = await pool.query(
    "UPDATE categories SET approval_status = 'approved', reject_reason = NULL WHERE id = ? AND approval_status <> 'approved'",
    [id]);
  if (!r.affectedRows) throw new UserError('Không thể duyệt danh mục này.');
}

async function reject(id, reason) {
  const clean = (reason || '').trim().slice(0, 255);
  if (clean.length < 3) throw new UserError('Vui lòng nhập lý do từ chối (ít nhất 3 ký tự).');
  const [r] = await pool.query(
    "UPDATE categories SET approval_status = 'rejected', reject_reason = ? WHERE id = ? AND approval_status = 'pending'",
    [clean, id]);
  if (!r.affectedRows) throw new UserError('Chỉ từ chối được đề xuất đang chờ duyệt.');
}

async function remove(id) {
  try {
    await pool.query('DELETE FROM categories WHERE id = ?', [id]);
  } catch (err) {
    if (err.code === 'ER_ROW_IS_REFERENCED_2') throw new UserError('Danh mục đang có sản phẩm nên không thể xóa.');
    throw err;
  }
}

module.exports = {
  listMenuCategories,
  listSelectableForShop, findSelectableForShop, listApprovedWithParent, listProposedBy, propose, deleteProposal,
  listAllForAdmin, listApprovedParents, createByAdmin, approve, reject, remove,
};
