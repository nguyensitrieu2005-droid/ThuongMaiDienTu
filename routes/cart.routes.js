// Gio hang (gan tai /cart)
const router = require('express').Router();
const { requireLogin } = require('../middleware/auth');
const cart = require('../controllers/cart.controller');

router.use(requireLogin);
router.get('/', cart.show);
router.post('/add', cart.add);
router.post('/update', cart.update);
router.post('/remove', cart.remove);

module.exports = router;
