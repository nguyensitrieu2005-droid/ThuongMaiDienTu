// Kiem tra quyen truy cap
const sellerShopService = require('../services/seller-shop.service');
const authService = require('../services/auth.service');

// Phai dang nhap (nguoi mua)
function requireLogin(req, res, next) {
  if (!req.session.user) return res.redirect('/login');
  next();
}

// Phai co shop; gan shop vao req.shop de cac ham sau dung
async function requireSeller(req, res, next) {
  if (!req.session.user) return res.redirect('/login');
  const shop = await sellerShopService.findByUserId(req.session.user.id);
  if (!shop) return res.redirect('/seller/register');
  req.shop = shop;
  res.locals.shop = shop;
  next();
}

// Shop phai duoc admin duyet moi duoc ban hang
function requireApprovedShop(req, res, next) {
  if (req.shop.status !== 'approved') return res.redirect('/seller');
  next();
}

// Phai la admin (dung phien rieng req.session.admin, kiem tra lai trong database)
async function requireAdmin(req, res, next) {
  if (!req.session.admin) return res.redirect('/admin/login');
  const admin = await authService.findActiveAdmin(req.session.admin.id);
  if (!admin) {
    delete req.session.admin;
    return res.redirect('/admin/login');
  }
  res.locals.admin = req.session.admin;
  next();
}

module.exports = { requireLogin, requireSeller, requireApprovedShop, requireAdmin };
