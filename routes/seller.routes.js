// Kenh nguoi ban (gan tai /seller)
const router = require('express').Router();
const { requireLogin, requireSeller, requireApprovedShop } = require('../middleware/auth');
const sellerContext = require('../middleware/sellerContext');
const shop = require('../controllers/seller/shop.controller');
const product = require('../controllers/seller/product.controller');
const category = require('../controllers/seller/category.controller');
const order = require('../controllers/seller/order.controller');
const payment = require('../controllers/seller/payment.controller');
const exporter = require('../controllers/seller/export.controller');
const uploadImage = require('../middleware/upload');

// Mo shop: chi can dang nhap
router.get('/register', requireLogin, shop.showRegister);
router.post('/register', requireLogin, shop.register);

// Tong quan: can co shop (ke ca shop dang cho duyet)
router.get('/', requireSeller, sellerContext, shop.dashboard);

// Tu day tro xuong: can co shop va shop da duoc admin duyet
router.use(requireSeller, requireApprovedShop, sellerContext);

// Xuat file CSV: orders, products
router.get('/export/:type', exporter.download);

router.get('/payment', payment.show);
router.post('/payment', payment.save);

router.get('/categories', category.index);
router.post('/categories', category.propose);
router.post('/categories/:id/delete', category.remove);

router.get('/products', product.list);
router.get('/products/new', product.showNew);
router.post('/products', uploadImage, product.create);
router.get('/products/:id', product.show);
router.post('/products/:id/edit', product.edit);
router.post('/products/:id/resubmit', product.resubmit);
router.post('/products/:id/status', product.toggleStatus);
router.post('/products/:id/delete', product.remove);
router.post('/products/:id/variants', uploadImage, product.addVariant);
router.post('/variants/:id', product.updateVariant);
router.post('/variants/:id/image', uploadImage, product.updateVariantImage);

router.get('/orders', order.list);
router.post('/orders/:id/:action', order.process);

module.exports = router;
