// Kenh nguoi ban: don hang cua shop
const orderService = require('../../services/seller-order.service');
const { UserError } = require('../../utils/errors');
const { redirectWith } = require('../../utils/flash');

async function list(req, res) {
  const { subs, filter } = await orderService.listForShop(req.shop.id, req.query.status);
  res.render('seller/orders', { subs, filter, error: req.query.error || null });
}

async function process(req, res) {
  try {
    await orderService.process(req.shop, Number(req.params.id), req.params.action, req.body);
    res.redirect('/seller/orders');
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    redirectWith(res, '/seller/orders', 'error', err.message);
  }
}

module.exports = { list, process };
