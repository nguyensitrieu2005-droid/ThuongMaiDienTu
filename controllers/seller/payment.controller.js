// Kenh nguoi ban: tai khoan ngan hang nhan tien chuyen khoan QR
const sellerShopService = require('../../services/seller-shop.service');
const bankPayment = require('../../services/bank-payment.service');
const banks = require('../../config/banks');
const { UserError } = require('../../utils/errors');
const { redirectWith } = require('../../utils/flash');

function show(req, res) {
  const shop = req.shop;
  const ready = !!(shop.bank_bin && shop.bank_account_no);
  // Ma QR thu 10.000d de shop kiem tra tai khoan da dung chua
  const previewUrl = ready ? bankPayment.buildQrUrl(shop, 10000, 'MP00000000') : null;
  res.render('seller/payment', {
    banks, previewUrl, ready, msg: req.query.msg || null, error: req.query.error || null,
  });
}

async function save(req, res) {
  try {
    await sellerShopService.saveBank(req.shop.id, req.body);
    redirectWith(res, '/seller/payment', 'msg', 'Đã lưu tài khoản nhận tiền. Khách đã có thể thanh toán bằng chuyển khoản QR.');
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    redirectWith(res, '/seller/payment', 'error', err.message);
  }
}

module.exports = { show, save };
