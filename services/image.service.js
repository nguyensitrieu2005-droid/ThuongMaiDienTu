// Luu anh nguoi ban tai len vao database va doc lai de hien thi.
// Anh duoc kiem tra bang "chu ky" dau file (khong tin ten file hay mime do trinh duyet gui).
const pool = require('../db');

function sniffMime(buf) {
  if (!buf || buf.length < 12) return null;
  if (buf[0] === 0xff && buf[1] === 0xd8 && buf[2] === 0xff) return 'image/jpeg';
  if (buf.slice(0, 8).equals(Buffer.from([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a]))) return 'image/png';
  if (buf.slice(0, 4).toString('ascii') === 'GIF8') return 'image/gif';
  if (buf.slice(0, 4).toString('ascii') === 'RIFF' && buf.slice(8, 12).toString('ascii') === 'WEBP') return 'image/webp';
  return null;
}

// Luu 1 file (multer memoryStorage). Tra ve duong dan /img/<id>, hoac null neu khong co file.
// Nem Error co message tieng Viet neu file khong phai anh hop le.
async function save(file) {
  if (!file) return null;
  const mime = sniffMime(file.buffer);
  if (!mime) {
    const { UserError } = require('../utils/errors');
    throw new UserError('Tệp tải lên không phải ảnh hợp lệ (chỉ nhận JPG, PNG, WEBP, GIF).');
  }
  const [r] = await pool.query('INSERT INTO product_images (mime, data) VALUES (?, ?)', [mime, file.buffer]);
  return '/img/' + r.insertId;
}

async function get(id) {
  const [[row]] = await pool.query('SELECT mime, data FROM product_images WHERE id = ?', [id]);
  return row || null;
}

module.exports = { save, get };
