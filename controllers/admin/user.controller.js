// Quan ly nguoi dung (admin)
const userService = require('../../services/admin-user.service');
const { UserError } = require('../../utils/errors');
const { redirectWith } = require('../../utils/flash');

async function list(req, res) {
  const users = await userService.list();
  res.render('admin/users', { users, meId: req.session.admin.id });
}

async function toggleActive(req, res) {
  try {
    await userService.toggleActive(Number(req.params.id), req.session.admin.id);
    redirectWith(res, '/admin/users', 'msg', 'Đã cập nhật trạng thái tài khoản.');
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    redirectWith(res, '/admin/users', 'err', err.message);
  }
}

module.exports = { list, toggleActive };
