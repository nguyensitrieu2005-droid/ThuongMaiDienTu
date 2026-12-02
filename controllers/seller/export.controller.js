// Xuat file CSV cho kenh nguoi ban: /seller/export/:type (chi du lieu cua shop dang dang nhap)
const { builders } = require('../../services/seller-export.service');
const { sendCsv } = require('../../utils/csv');

async function download(req, res) {
  const build = builders[req.params.type];
  if (!build) return res.status(404).send('Loại báo cáo không hợp lệ.');
  const { name, columns, rows } = await build(req.shop, req.query);
  sendCsv(res, name, columns, rows);
}

module.exports = { download };
