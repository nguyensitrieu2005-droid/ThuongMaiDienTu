// Dat hang, danh sach don, chi tiet don, huy don (nguoi mua)
const orderService = require('../services/order.service');
const { UserError } = require('../utils/errors');
const { enc } = require('../utils/flash');

async function renderCheckout(res, userId, error, form = {}) {
  const data = await orderService.getCheckoutData(userId);
  if (!data) return res.redirect('/cart');
  res.render('checkout', { ...data, error, form });
}

async function checkoutPage(req, res) {
  await renderCheckout(res, req.session.user.id, null);
}

async function placeOrder(req, res) {
  const userId = req.session.user.id;
  try {
    const orderId = await orderService.placeOrder(userId, req.body);
    // Chuyen khoan QR: sang trang quet ma; cac cach khac: xem don vua dat
    if (req.body.payment_method === 'bank_transfer') return res.redirect(`/pay/${orderId}`);
    res.redirect(`/orders/${orderId}?success=1`);
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    await renderCheckout(res, userId, err.message, req.body);
  }
}

async function list(req, res) {
  const data = await orderService.listOrders(req.session.user.id, req.query.status);
  res.render('orders', data);
}

async function detail(req, res) {
  const data = await orderService.getOrder(req.session.user.id, Number(req.params.id));
  if (!data) return res.status(404).send('Không tìm thấy đơn hàng.');
  res.render('order', {
    ...data, success: req.query.success === '1',
    ok: req.query.ok || null, err: req.query.err || null,
  });
}

async function cancelSuborder(req, res) {
  const orderId = Number(req.params.id);
  let key = 'ok';
  let msg = 'Đã hủy đơn hàng của shop. Hàng được hoàn lại kho.';
  try {
    await orderService.cancelSuborder(req.session.user.id, orderId, Number(req.params.sid));
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    key = 'err';
    msg = err.message;
  }
  res.redirect(`/orders/${orderId}?${key}=${enc(msg)}`);
}

module.exports = { checkoutPage, placeOrder, list, detail, cancelSuborder };
