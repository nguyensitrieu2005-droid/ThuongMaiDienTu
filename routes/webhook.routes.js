// Webhook nhan thong bao tien vao tai khoan (gan tai /webhooks)
const router = require('express').Router();
const webhook = require('../controllers/webhook.controller');

router.post('/bank', webhook.bank);

module.exports = router;
