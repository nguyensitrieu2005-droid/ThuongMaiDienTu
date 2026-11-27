// Gio hang
const cartService = require('../services/cart.service');
const { UserError } = require('../utils/errors');

async function show(req, res) {
  const { groups, total } = await cartService.getCart(req.session.user.id);
  res.render('cart', { groups, total });
}

async function add(req, res) {
  try {
    await cartService.addItem(req.session.user.id, Number(req.body.variant_id), req.body.quantity);
    res.redirect(req.body.buy_now === '1' ? '/checkout' : '/cart');
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    res.status(400).send(err.message);
  }
}

async function update(req, res) {
  await cartService.updateQuantity(req.session.user.id, Number(req.body.item_id), req.body.quantity);
  res.redirect('/cart');
}

async function remove(req, res) {
  await cartService.removeItem(req.session.user.id, Number(req.body.item_id));
  res.redirect('/cart');
}

module.exports = { show, add, update, remove };
