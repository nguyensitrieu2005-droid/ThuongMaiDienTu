// Kenh nguoi ban: mo shop, tong quan
const sellerShopService = require('../../services/seller-shop.service');
const { UserError } = require('../../utils/errors');

async function showRegister(req, res) {
  if (await sellerShopService.findByUserId(req.session.user.id)) return res.redirect('/seller');
  res.render('seller/register', { error: null, form: {} });
}

async function register(req, res) {
  const userId = req.session.user.id;
  if (await sellerShopService.findByUserId(userId)) return res.redirect('/seller');
  const { shop_name, description, pickup_address } = req.body;
  try {
    const { roleChanged } = await sellerShopService.register(userId, req.body);
    if (roleChanged) req.session.user.role = 'seller';
    res.redirect('/seller');
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    res.render('seller/register', { error: err.message, form: { shop_name, description, pickup_address } });
  }
}

async function dashboard(req, res) {
  const id = req.shop.id;
  const [stats, chart, recentOrders, lowStock] = await Promise.all([
    sellerShopService.getDashboardStats(id), sellerShopService.getOrdersByDay(id, 14),
    sellerShopService.getRecentOrders(id, 6), sellerShopService.getLowStock(id, 6),
  ]);
  res.render('seller/dashboard', { stats, chart, recentOrders, lowStock });
}

module.exports = { showRegister, register, dashboard };
