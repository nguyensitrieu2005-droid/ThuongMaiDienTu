// Dang ky / dang nhap / dang xuat cua nguoi mua
const authService = require('../services/auth.service');
const { UserError } = require('../utils/errors');

function showRegister(req, res) {
  res.render('register', { error: null, form: {} });
}

async function register(req, res) {
  const { full_name, email, phone } = req.body;
  try {
    req.session.user = await authService.register(req.body);
    res.redirect('/');
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    res.render('register', { error: err.message, form: { full_name, email, phone } });
  }
}

function showLogin(req, res) {
  res.render('login', { error: null, email: '' });
}

async function login(req, res) {
  const { email, password } = req.body;
  const u = await authService.authenticate(email, password);
  if (!u) return res.render('login', { error: 'Email hoặc mật khẩu không đúng.', email });

  // Tai khoan quan tri phai dang nhap o trang rieng
  if (u.role === 'admin') {
    return res.render('login', {
      error: 'Tài khoản quản trị vui lòng đăng nhập tại trang quản trị (/admin/login).', email,
    });
  }
  req.session.user = { id: u.id, full_name: u.full_name, email: u.email, role: u.role };
  res.redirect('/');
}

function logout(req, res) {
  req.session.destroy(() => res.redirect('/'));
}

module.exports = { showRegister, register, showLogin, login, logout };
