// Trang cua hang: trang chu, chi tiet san pham, danh gia, trang shop
const productService = require('../services/product.service');
const { UserError } = require('../utils/errors');
const { enc } = require('../utils/flash');

async function home(req, res) {
  const q = (req.query.q || '').trim();
  const cat = (req.query.cat || '').trim();
  const min = parseInt(req.query.min) || 0;
  const max = parseInt(req.query.max) || 0;
  const page = Math.max(1, parseInt(req.query.page) || 1);
  const filtering = !!(q || cat || min || max || req.query.sort);

  const result = await productService.search({ q, cat, sort: req.query.sort, min, max, page });

  // Trang chu (khong loc): them hang "ban chay"
  let bestSellers = [];
  if (!filtering && page === 1) {
    const best = await productService.search({ q: '', cat: '', sort: 'sold', min: 0, max: 0, page: 1, perPage: 6 });
    bestSellers = best.products.filter((p) => Number(p.sold) > 0);
  }

  // Tao link phan trang giu nguyen bo loc hien tai
  const keep = { q, cat, sort: result.sort === 'new' ? '' : result.sort, min: min || '', max: max || '' };
  const pageUrl = (n) => {
    const sp = new URLSearchParams();
    Object.entries(keep).forEach(([k, v]) => { if (v) sp.set(k, v); });
    if (n > 1) sp.set('page', n);
    const s = sp.toString();
    return '/' + (s ? '?' + s : '');
  };

  res.render('index', {
    products: result.products, q, cat, sort: result.sort, min, max, page, filtering, bestSellers,
    total: result.total, totalPages: result.totalPages, pageUrl,
  });
}

async function productDetail(req, res) {
  const id = Number(req.params.id);
  const product = await productService.getDetail(id);
  if (!product) return res.status(404).send('Không tìm thấy sản phẩm.');

  const star = [1, 2, 3, 4, 5].includes(Number(req.query.star)) ? Number(req.query.star) : 0;
  const [variants, stats, breakdown, reviews, related, shopSummary] = await Promise.all([
    productService.getVariants(id),
    productService.getReviewStats(id),
    productService.getReviewBreakdown(id),
    productService.getReviews(id, star),
    productService.getRelated(product.category_id, id),
    productService.getShopSummary(product.shop_id),
  ]);
  let canReview = false;
  if (req.session.user) {
    canReview = !!(await productService.findReviewableItem(req.session.user.id, id));
  }
  res.render('product', {
    product, variants, stats, breakdown, star, reviews, canReview, related, shopSummary,
    msg: req.query.msg || null,
  });
}

async function submitReview(req, res) {
  const id = Number(req.params.id);
  let text = 'Cảm ơn bạn đã đánh giá!';
  try {
    await productService.addReview(req.session.user.id, id, req.body);
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    text = err.message;
  }
  res.redirect(`/product/${id}?msg=${enc(text)}#reviews`);
}

async function shopPage(req, res) {
  const data = await productService.getShopPage(req.params.slug);
  if (!data) return res.status(404).send('Không tìm thấy shop.');
  res.render('shop', data);
}

module.exports = { home, productDetail, submitReview, shopPage };
