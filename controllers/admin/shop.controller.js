// Quan ly shop (admin)
const shopService = require('../../services/admin-shop.service');
const { UserError } = require('../../utils/errors');
const { redirectWith } = require('../../utils/flash');

async function list(req, res) {
  const data = await shopService.list(req.query.status);
  res.render('admin/shops', data);
}

async function run(res, action, successText) {
  try {
    await action();
    redirectWith(res, '/admin/shops', 'msg', successText);
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    redirectWith(res, '/admin/shops', 'err', err.message);
  }
}

function setStatus(req, res) {
  const status = req.body.status;
  return run(res, () => shopService.setStatus(Number(req.params.id), status),
    status === 'approved' ? 'Đã duyệt shop.' : 'Đã khóa shop. Sản phẩm của shop sẽ không còn hiển thị.');
}

function setCommission(req, res) {
  return run(res, () => shopService.setCommission(Number(req.params.id), req.body.commission_rate),
    'Đã cập nhật hoa hồng. Mức mới chỉ áp dụng cho các đơn đặt sau này.');
}

module.exports = { list, setStatus, setCommission };
