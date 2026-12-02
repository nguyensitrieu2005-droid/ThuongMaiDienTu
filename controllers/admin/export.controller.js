// Xuat file CSV cho trang quan tri: /admin/export/:type
const { builders } = require('../../services/admin-export.service');
const { sendCsv } = require('../../utils/csv');

async function download(req, res) {
  const build = builders[req.params.type];
  if (!build) return res.status(404).send('Loại báo cáo không hợp lệ.');
  const { name, columns, rows } = await build(req.query);
  sendCsv(res, name, columns, rows);
}

module.exports = { download };
