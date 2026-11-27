// Thanh toan chuyen khoan QR (gan tai /pay)
const router = require('express').Router();
const { requireLogin } = require('../middleware/auth');
const payment = require('../controllers/payment.controller');

router.use(requireLogin);
router.get('/:id', payment.show);
router.get('/:id/status', payment.status);

module.exports = router;
