// Trang quan tri (gan tai /admin)
const router = require('express').Router();
const { requireAdmin } = require('../middleware/auth');
const adminContext = require('../middleware/adminContext');
const auth = require('../controllers/admin/auth.controller');
const dashboard = require('../controllers/admin/dashboard.controller');
const shop = require('../controllers/admin/shop.controller');
const user = require('../controllers/admin/user.controller');
const product = require('../controllers/admin/product.controller');
const category = require('../controllers/admin/category.controller');
const payout = require('../controllers/admin/payout.controller');
const order = require('../controllers/admin/order.controller');
const review = require('../controllers/admin/review.controller');
const exporter = require('../controllers/admin/export.controller');

// Dang nhap rieng cua admin (khong can dang nhap truoc)
router.get('/login', auth.showLogin);
router.post('/login', auth.login);
router.post('/logout', auth.logout);

// Tu day tro xuong: bat buoc la admin
router.use(requireAdmin, adminContext);

router.get('/', dashboard.index);

// Xuat file CSV: orders, products, shops, users, payouts, reviews, summary
router.get('/export/:type', exporter.download);

router.get('/products', product.list);
router.get('/products/:id', product.detail);
router.post('/products/:id/approve', product.approve);
router.post('/products/:id/reject', product.reject);

router.get('/categories', category.list);
router.post('/categories', category.create);
router.post('/categories/:id/approve', category.approve);
router.post('/categories/:id/reject', category.reject);
router.post('/categories/:id/delete', category.remove);

router.get('/shops', shop.list);
router.post('/shops/:id/status', shop.setStatus);
router.post('/shops/:id/commission', shop.setCommission);

router.get('/orders', order.list);
router.get('/orders/:id', order.detail);
router.post('/orders/:id/payment/paid', order.markPaid);
router.post('/orders/:id/payment/refund', order.refund);
router.post('/orders/:id/suborders/:sid/cancel', order.cancelSuborder);
router.post('/orders/:id/suborders/:sid/paid', order.confirmSuborderPayment);

router.get('/reviews', review.list);
router.post('/reviews/:id/delete', review.remove);

router.get('/payouts', payout.list);
router.post('/payouts/shop/:shopId/pay-all', payout.payAll);
router.post('/payouts/:id/pay', payout.pay);

router.get('/users', user.list);
router.post('/users/:id/active', user.toggleActive);

module.exports = router;
