// Quan ly va duyet danh muc (admin)
const categoryService = require('../../services/category.service');
const { UserError } = require('../../utils/errors');
const { redirectWith } = require('../../utils/flash');

async function list(req, res) {
  const [categories, parents] = await Promise.all([
    categoryService.listAllForAdmin(), categoryService.listApprovedParents(),
  ]);
  res.render('admin/categories', { categories, parents });
}

async function run(res, action, successText) {
  try {
    await action();
    redirectWith(res, '/admin/categories', 'msg', successText);
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    redirectWith(res, '/admin/categories', 'err', err.message);
  }
}

function create(req, res) {
  return run(res, () => categoryService.createByAdmin(req.body), 'Đã thêm danh mục.');
}

function approve(req, res) {
  return run(res, () => categoryService.approve(Number(req.params.id)),
    'Đã duyệt danh mục. Các sản phẩm thuộc danh mục này (nếu đã được duyệt) sẽ hiển thị cho khách.');
}

function reject(req, res) {
  return run(res, () => categoryService.reject(Number(req.params.id), req.body.reason),
    'Đã từ chối đề xuất danh mục.');
}

function remove(req, res) {
  return run(res, () => categoryService.remove(Number(req.params.id)), 'Đã xóa danh mục.');
}

module.exports = { list, create, approve, reject, remove };
