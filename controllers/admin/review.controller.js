// Kiem duyet danh gia (admin)
const reviewService = require('../../services/admin-review.service');
const { UserError } = require('../../utils/errors');
const { enc } = require('../../utils/flash');

async function list(req, res) {
  const data = await reviewService.list({
    rating: req.query.rating, shopId: req.query.shop, productId: req.query.product,
    keyword: req.query.q, page: req.query.page,
  });
  res.render('admin/reviews', data);
}

// Xoa xong quay lai dung trang loc dang xem (chi chap nhan dia chi trong /admin/reviews)
async function remove(req, res) {
  const back = String(req.body.back || '');
  const target = back.startsWith('/admin/reviews') ? back : '/admin/reviews';
  let kind = 'msg';
  let text = 'Đã xóa đánh giá.';
  try {
    await reviewService.remove(Number(req.params.id));
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    kind = 'err';
    text = err.message;
  }
  res.redirect(`${target}${target.includes('?') ? '&' : '?'}${kind}=${enc(text)}`);
}

module.exports = { list, remove };
