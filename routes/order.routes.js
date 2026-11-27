// Dat hang va don hang cua toi (gan tai /)
const router = require('express').Router();
const { requireLogin } = require('../middleware/auth');
const order = require('../controllers/order.controller');

router.get('/checkout', requireLogin, order.checkoutPage);
router.post('/checkout', requireLogin, order.placeOrder);
router.get('/orders', requireLogin, order.list);
router.get('/orders/:id', requireLogin, order.detail);
router.post('/orders/:id/suborders/:sid/cancel', requireLogin, order.cancelSuborder);

module.exports = router;
