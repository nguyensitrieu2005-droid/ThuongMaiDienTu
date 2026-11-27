// Bien dung chung cho moi trang: nguoi dung, so luong gio hang, menu danh muc
const categoryService = require('../services/category.service');
const cartService = require('../services/cart.service');

module.exports = async function sharedLocals(req, res, next) {
  res.locals.user = req.session.user || null;
  res.locals.cartCount = 0;
  res.locals.q = '';
  res.locals.navCategories = [];
  try {
    res.locals.navCategories = await categoryService.listMenuCategories();
    if (req.session.user) {
      res.locals.cartCount = await cartService.countItems(req.session.user.id);
    }
  } catch (e) {
    console.error(e);
  }
  next();
};
