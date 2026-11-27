// Tai khoan nguoi mua
const accountService = require('../services/account.service');
const { UserError } = require('../utils/errors');
const { redirectWith } = require('../utils/flash');

// Chay 1 thao tac, bao ket qua (ok / err) tren trang tai khoan
async function run(res, action, successText) {
  try {
    await action();
    redirectWith(res, '/account', 'ok', successText);
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    redirectWith(res, '/account', 'err', err.message);
  }
}

async function show(req, res) {
  const userId = req.session.user.id;
  const [me, addresses] = await Promise.all([
    accountService.getProfile(userId), accountService.listAddresses(userId),
  ]);
  res.render('account', { me, addresses, ok: req.query.ok || null, err: req.query.err || null });
}

function updateProfile(req, res) {
  return run(res, async () => {
    req.session.user.full_name = await accountService.updateProfile(req.session.user.id, req.body);
  }, 'Đã cập nhật thông tin.');
}

function changePassword(req, res) {
  return run(res, () => accountService.changePassword(req.session.user.id, req.body), 'Đã đổi mật khẩu.');
}

function addAddress(req, res) {
  return run(res, () => accountService.addAddress(req.session.user.id, req.body), 'Đã thêm địa chỉ.');
}

async function setDefaultAddress(req, res) {
  await accountService.setDefaultAddress(req.session.user.id, Number(req.params.id));
  res.redirect('/account');
}

function deleteAddress(req, res) {
  return run(res, () => accountService.deleteAddress(req.session.user.id, Number(req.params.id)), 'Đã xóa địa chỉ.');
}

module.exports = { show, updateProfile, changePassword, addAddress, setDefaultAddress, deleteAddress };
