// Phuc vu anh san pham da tai len (cong khai). Id anh khong bao gio doi noi dung nen cache lau.
const router = require('express').Router();
const imageService = require('../services/image.service');

router.get('/img/:id', async (req, res) => {
  if (!/^\d+$/.test(req.params.id)) return res.status(404).send('Không tìm thấy ảnh.');
  const img = await imageService.get(Number(req.params.id));
  if (!img) return res.status(404).send('Không tìm thấy ảnh.');
  res.set('Content-Type', img.mime);
  res.set('Cache-Control', 'public, max-age=31536000, immutable');
  res.send(img.data);
});

module.exports = router;
