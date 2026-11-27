// Trang cua hang (ai cung xem duoc)
const router = require('express').Router();
const { requireLogin } = require('../middleware/auth');
const store = require('../controllers/store.controller');

router.get('/', store.home);
router.get('/product/:id', store.productDetail);
router.post('/product/:id/review', requireLogin, store.submitReview);
router.get('/shop/:slug', store.shopPage);

module.exports = router;
