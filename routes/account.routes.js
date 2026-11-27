// Tai khoan nguoi mua (gan tai /account)
const router = require('express').Router();
const { requireLogin } = require('../middleware/auth');
const account = require('../controllers/account.controller');

router.use(requireLogin);
router.get('/', account.show);
router.post('/profile', account.updateProfile);
router.post('/password', account.changePassword);
router.post('/addresses', account.addAddress);
router.post('/addresses/:id/default', account.setDefaultAddress);
router.post('/addresses/:id/delete', account.deleteAddress);

module.exports = router;
