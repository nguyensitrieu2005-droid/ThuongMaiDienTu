// Duyet san pham (admin)
const productService = require('../../services/admin-product.service');
const { UserError } = require('../../utils/errors');
const { redirectWith } = require('../../utils/flash');

async function list(req, res) {
  const data = await productService.list({
    status: req.query.status, keyword: req.query.q, shopId: req.query.shop, page: req.query.page,
  });
  res.render('admin/products', data);
}

async function detail(req, res) {
  const data = await productService.getDetail(Number(req.params.id));
  if (!data) return res.status(404).send('Không tìm thấy sản phẩm.');
  res.render('admin/product', data);
}

async function approve(req, res) {
  const id = Number(req.params.id);
  const back = req.body.back === 'list' ? '/admin/products' : `/admin/products/${id}`;
  try {
    const categoryNotApproved = await productService.approve(id);
    let text = 'Đã duyệt sản phẩm.';
    if (categoryNotApproved) {
      text += ' Lưu ý: danh mục của sản phẩm chưa được duyệt nên sản phẩm chưa hiển thị cho khách.';
    }
    redirectWith(res, back, 'msg', text);
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    redirectWith(res, '/admin/products', 'err', err.message);
  }
}

async function reject(req, res) {
  const id = Number(req.params.id);
  try {
    await productService.reject(id, req.body.reason);
    redirectWith(res, `/admin/products/${id}`, 'msg', 'Đã từ chối sản phẩm. Sản phẩm không còn hiển thị cho khách.');
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    redirectWith(res, `/admin/products/${id}`, 'err', err.message);
  }
}

module.exports = { list, detail, approve, reject };
