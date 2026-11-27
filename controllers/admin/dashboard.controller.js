// Tong quan quan tri
const dashboardService = require('../../services/admin-dashboard.service');

async function index(req, res) {
  const [stats, topShops, chart, recentOrders] = await Promise.all([
    dashboardService.getStats(), dashboardService.getTopShops(),
    dashboardService.getOrdersByDay(14), dashboardService.getRecentOrders(6),
  ]);
  res.render('admin/index', { stats, topShops, chart, recentOrders });
}

module.exports = { index };
