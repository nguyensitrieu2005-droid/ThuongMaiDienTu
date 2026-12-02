// Bien rieng cho kenh nguoi ban: so hien tren menu ben (don cho xac nhan, san pham bi tu choi)
const sellerShopService = require('../services/seller-shop.service');

module.exports = async function sellerContext(req, res, next) {
  res.locals.sellerBadges = await sellerShopService.getBadges(req.shop.id);
  // Bo loc hien tai (bo so trang) de nut "Xuat file" xuat dung du lieu dang xem
  const keep = new URLSearchParams(req.query);
  keep.delete('page'); keep.delete('msg'); keep.delete('err'); keep.delete('error');
  res.locals.exportQs = keep.toString() ? '?' + keep.toString() : '';
  next();
};
