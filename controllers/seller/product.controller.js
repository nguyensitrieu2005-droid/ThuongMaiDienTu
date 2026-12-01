// Kenh nguoi ban: san pham va phien ban
const productService = require('../../services/seller-product.service');
const categoryService = require('../../services/category.service');
const { UserError } = require('../../utils/errors');
const { enc } = require('../../utils/flash');

async function list(req, res) {
  const products = await productService.listForShop(req.shop.id);
  res.render('seller/products', { products });
}

async function renderNew(res, shopId, error, form = {}) {
  const categories = await categoryService.listSelectableForShop(shopId);
  res.render('seller/product-new', { categories, error, form });
}

function showNew(req, res) {
  return renderNew(res, req.shop.id, null);
}

async function create(req, res) {
  try {
    if (req.uploadError) throw new UserError(req.uploadError);
    const id = await productService.create(req.shop, req.body, req.file);
    res.redirect(`/seller/products/${id}?msg=${enc('Đã gửi sản phẩm cho quản trị viên duyệt.')}`);
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    await renderNew(res, req.shop.id, err.message, req.body);
  }
}

async function show(req, res) {
  const data = await productService.getOwned(req.shop.id, Number(req.params.id));
  if (!data) return res.status(404).send('Không tìm thấy sản phẩm.');
  const categories = await categoryService.listSelectableForShop(req.shop.id);
  res.render('seller/product', {
    ...data, categories, error: req.query.error || null, msg: req.query.msg || null,
  });
}

// Chay 1 thao tac tren san pham roi quay lai trang san pham kem thong bao
async function act(req, res, action, successText) {
  const id = Number(req.params.id);
  if (!(await productService.ownsProduct(req.shop.id, id))) {
    return res.status(404).send('Không tìm thấy sản phẩm.');
  }
  let kind = 'msg';
  let text = successText;
  try {
    await action(id);
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    kind = 'error';
    text = err.message;
  }
  const suffix = text ? `?${kind}=${enc(text)}` : '';
  res.redirect(`/seller/products/${id}${suffix}`);
}

function edit(req, res) {
  return act(req, res, (id) => productService.edit(req.shop, id, req.body),
    'Đã lưu thay đổi. Sản phẩm được gửi lại cho quản trị viên duyệt.');
}

function resubmit(req, res) {
  return act(req, res, (id) => productService.resubmit(req.shop.id, id), 'Đã gửi lại cho quản trị viên duyệt.');
}

function toggleStatus(req, res) {
  return act(req, res, (id) => productService.toggleStatus(req.shop.id, id), '');
}

function addVariant(req, res) {
  return act(req, res, (id) => {
    if (req.uploadError) throw new UserError(req.uploadError);
    return productService.addVariant(req.shop, id, req.body, req.file);
  }, '');
}

async function updateVariant(req, res) {
  await productService.updateVariant(req.shop.id, Number(req.params.id), req.body);
  res.redirect(req.get('Referer') || '/seller/products');
}

// Doi anh phien ban: quay lai trang san pham kem thong bao
async function updateVariantImage(req, res) {
  const back = (req.get('Referer') || '/seller/products').split('?')[0];
  try {
    if (req.uploadError) throw new UserError(req.uploadError);
    await productService.updateVariantImage(req.shop.id, Number(req.params.id), req.file);
    res.redirect(back + '?msg=' + enc('Đã cập nhật ảnh.'));
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    res.redirect(back + '?error=' + enc(err.message));
  }
}

module.exports = {
  updateVariantImage, list, showNew, create, show, edit, resubmit, toggleStatus, addVariant, updateVariant,
};
