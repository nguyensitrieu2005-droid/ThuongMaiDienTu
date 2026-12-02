// Bien rieng cho trang quan tri: so muc dang cho duyet + thong bao tren thanh dia chi
const adminDashboardService = require('../services/admin-dashboard.service');

module.exports = async function adminContext(req, res, next) {
  res.locals.pending = await adminDashboardService.countPending();
  res.locals.msg = req.query.msg || null;
  res.locals.err = req.query.err || null;
  // Bo loc hien tai (bo so trang) de nut "Xuat file" xuat dung du lieu dang xem
  const keep = new URLSearchParams(req.query);
  keep.delete('page'); keep.delete('msg'); keep.delete('err'); keep.delete('error');
  res.locals.exportQs = keep.toString() ? '?' + keep.toString() : '';
  next();
};
