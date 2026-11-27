// Kenh nguoi ban: de xuat danh muc (loai san pham) moi
const categoryService = require('../../services/category.service');
const { UserError } = require('../../utils/errors');
const { redirectWith } = require('../../utils/flash');

async function index(req, res) {
  const [approved, mine] = await Promise.all([
    categoryService.listApprovedWithParent(), categoryService.listProposedBy(req.shop.id),
  ]);
  const parents = approved.filter((c) => !c.parent_name);
  res.render('seller/categories', {
    approved, mine, parents, msg: req.query.msg || null, error: req.query.error || null,
  });
}

async function run(res, action, successText) {
  try {
    await action();
    redirectWith(res, '/seller/categories', 'msg', successText);
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    redirectWith(res, '/seller/categories', 'error', err.message);
  }
}

function propose(req, res) {
  return run(res, () => categoryService.propose(req.shop.id, req.body),
    'Đã gửi đề xuất danh mục. Quản trị viên sẽ xem và duyệt.');
}

function remove(req, res) {
  return run(res, () => categoryService.deleteProposal(req.shop.id, Number(req.params.id)),
    'Đã xóa đề xuất danh mục.');
}

module.exports = { index, propose, remove };
