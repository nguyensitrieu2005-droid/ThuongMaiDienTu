// Dang ky / dang nhap / dang xuat cua nguoi mua
const authService = require('../services/auth.service');
const { UserError } = require('../utils/errors');

// Doi session ghi xong vao MySQL roi moi chuyen trang, tranh truong hop
// trang ke tiep doc session truoc khi no kip duoc luu
function saveAndRedirect(req, res, url) {
  req.session.save((err) => {
    if (err) console.error(err);
    res.redirect(url);
  });
}

function showRegister(req, res) {
  res.render('register', { error: null, form: {} });
}

async function register(req, res) {
  const { full_name, email, phone } = req.body;
  try {
    req.session.user = await authService.register(req.body);
    saveAndRedirect(req, res, '/');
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
  saveAndRedirect(req, res, '/');
}

// Chi xoa phien nguoi mua, giu nguyen phien admin (neu co) trong cung trinh duyet
function logout(req, res) {
  delete req.session.user;
  req.session.save(() => res.redirect('/'));
}

module.exports = { showRegister, register, showLogin, login, logout };
