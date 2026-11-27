// Don hang toan san (admin)
const orderService = require('../../services/admin-order.service');
const { UserError } = require('../../utils/errors');
const { redirectWith } = require('../../utils/flash');

async function list(req, res) {
  const data = await orderService.list({
    pay: req.query.pay, sub: req.query.sub, shopId: req.query.shop,
    keyword: req.query.q, page: req.query.page,
  });
  res.render('admin/orders', data);
}

async function detail(req, res) {
  const data = await orderService.getDetail(Number(req.params.id));
  if (!data) return res.status(404).send('Không tìm thấy đơn hàng.');
  res.render('admin/order', data);
}

// Chay 1 thao tac tren don roi quay lai trang chi tiet don kem thong bao
async function run(res, orderId, action, successText) {
  try {
    await action();
    redirectWith(res, `/admin/orders/${orderId}`, 'msg', successText);
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    redirectWith(res, `/admin/orders/${orderId}`, 'err', err.message);
  }
}

function markPaid(req, res) {
  const id = Number(req.params.id);
  return run(res, id, () => orderService.markPaid(id, req.body.transaction_code), 'Đã ghi nhận thanh toán cho đơn hàng.');
}

function refund(req, res) {
  const id = Number(req.params.id);
  return run(res, id, () => orderService.refund(id), 'Đã ghi nhận hoàn tiền cho khách.');
}

function cancelSuborder(req, res) {
  const id = Number(req.params.id);
  return run(res, id, () => orderService.cancelSuborder(id, Number(req.params.sid)),
    'Đã hủy đơn của shop và hoàn lại tồn kho. Nếu khách đã thanh toán, hãy ghi nhận hoàn tiền.');
}

function confirmSuborderPayment(req, res) {
  const id = Number(req.params.id);
  return run(res, id, () => orderService.confirmSuborderPayment(id, Number(req.params.sid)),
    'Đã ghi nhận cửa hàng nhận được tiền chuyển khoản.');
}

module.exports = { list, detail, markPaid, refund, cancelSuborder, confirmSuborderPayment };
