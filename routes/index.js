// Gom tat ca cac nhom route
const router = require('express').Router();

router.use('/', require('./image.routes'));
router.use('/', require('./store.routes'));
router.use('/', require('./auth.routes'));
router.use('/cart', require('./cart.routes'));
router.use('/pay', require('./payment.routes'));
router.use('/webhooks', require('./webhook.routes'));
router.use('/', require('./order.routes'));
router.use('/account', require('./account.routes'));
router.use('/seller', require('./seller.routes'));
router.use('/admin', require('./admin.routes'));

module.exports = router;
