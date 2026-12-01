// Nhan 1 file anh tu form (truong "image"), giu trong bo nho.
// Loi (qua lon, sai loai) khong lam hong request: ghi vao req.uploadError de controller hien thong bao.
const multer = require('multer');

const MAX_MB = 4; // Vercel gioi han body ~4.5MB; trinh duyet se nen anh truoc khi gui
const parser = multer({
  storage: multer.memoryStorage(),
  limits: { fileSize: MAX_MB * 1024 * 1024, files: 1 },
  fileFilter(req, file, cb) {
    if (/^image\/(jpeg|png|webp|gif)$/.test(file.mimetype)) return cb(null, true);
    req.uploadError = 'Chỉ nhận ảnh JPG, PNG, WEBP hoặc GIF.';
    cb(null, false);
  },
}).single('image');

function uploadImage(req, res, next) {
  parser(req, res, (err) => {
    if (err) {
      req.uploadError = err.code === 'LIMIT_FILE_SIZE'
        ? `Ảnh quá lớn (tối đa ${MAX_MB}MB). Hãy chọn ảnh nhỏ hơn.`
        : 'Không tải được ảnh, vui lòng thử lại.';
    }
    next();
  });
}

module.exports = uploadImage;
