// Dang nhap rieng cho admin (phien rieng: req.session.admin)
const authService = require('../../services/auth.service');

function showLogin(req, res) {
  if (req.session.admin) return res.redirect('/admin');
  res.render('admin/login', { error: null, email: '' });
}

async function login(req, res) {
  const email = (req.body.email || '').trim().toLowerCase();
  const u = await authService.authenticate(email, req.body.password);
  if (!u || u.role !== 'admin') {
    return res.render('admin/login', {
      error: 'Thông tin đăng nhập không đúng hoặc tài khoản không có quyền quản trị.', email,
    });
  }
  req.session.admin = { id: u.id, full_name: u.full_name, email: u.email };
  res.redirect('/admin');
}

function logout(req, res) {
  delete req.session.admin;
  res.redirect('/admin/login');
}

module.exports = { showLogin, login, logout };
