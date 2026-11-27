// Trang thanh toan chuyen khoan QR cua khach hang
const bankPayment = require('../services/bank-payment.service');

async function show(req, res) {
  const data = await bankPayment.getPaymentPage(req.session.user.id, Number(req.params.id));
  if (!data) return res.redirect(`/orders/${Number(req.params.id)}`);
  res.render('pay', data);
}

// Trang thanh toan goi dinh ky de biet shop da nhan tien chua
async function status(req, res) {
  const s = await bankPayment.getStatus(req.session.user.id, Number(req.params.id));
  res.json(s);
}

module.exports = { show, status };
