// Dang ky, dang nhap, dang xuat
const router = require('express').Router();
const auth = require('../controllers/auth.controller');

router.get('/register', auth.showRegister);
router.post('/register', auth.register);
router.get('/login', auth.showLogin);
router.post('/login', auth.login);
router.post('/logout', auth.logout);

module.exports = router;
