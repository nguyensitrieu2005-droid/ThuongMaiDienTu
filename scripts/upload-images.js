// Gan anh cho san pham tu thu muc anh (ten file = slug san pham, vd: ao-thun-nam-co-tron-basic.jpg).
// Chay tu thu muc goc project:
//   node scripts/upload-images.js                 (chi gan cho phien ban chua co anh)
//   node scripts/upload-images.js --force         (thay ca anh da co)
//   node scripts/upload-images.js duong_dan_thu_muc
// Muon dung anh that: chep anh vao thu muc, dat TEN FILE = slug san pham roi chay lai voi --force.
require('dotenv').config();
const fs = require('fs');
const path = require('path');
const pool = require('../db');
const imageService = require('../services/image.service');

const MAX = 4 * 1024 * 1024;
const args = process.argv.slice(2);
const force = args.includes('--force');
const dir = path.resolve(args.find((a) => !a.startsWith('--')) || path.join(__dirname, '..', 'anh-san-pham'));

(async () => {
  if (!fs.existsSync(dir)) throw new Error('Khong thay thu muc anh: ' + dir);
  const files = fs.readdirSync(dir).filter((f) => /\.(jpe?g|png|webp|gif)$/i.test(f));
  console.log(`Tim thay ${files.length} anh trong ${dir}${force ? ' (che do --force)' : ''}`);
  let ok = 0, skipped = 0, missing = [], tooBig = [];

  for (const f of files) {
    const slug = f.replace(/\.[^.]+$/, '');
    const [[p]] = await pool.query('SELECT id FROM products WHERE slug = ?', [slug]);
    if (!p) { missing.push(f); continue; }

    const [variants] = await pool.query('SELECT id, image_url FROM product_variants WHERE product_id = ?', [p.id]);
    const targets = variants.filter((v) => force || !v.image_url);
    if (!targets.length) { skipped++; continue; }

    const buffer = fs.readFileSync(path.join(dir, f));
    if (buffer.length > MAX) { tooBig.push(f); continue; }
    const url = await imageService.save({ buffer }); // 1 anh dung chung cho cac phien ban cua san pham
    await pool.query('UPDATE product_variants SET image_url = ? WHERE id IN (?)', [url, targets.map((v) => v.id)]);

    // Don anh cu da tai len (/img/<id>) neu khong con phien ban nao dung
    const old = [...new Set(targets.map((v) => v.image_url).filter((u) => /^\/img\/\d+$/.test(u || '')))];
    for (const u of old) {
      const [[used]] = await pool.query('SELECT COUNT(*) AS n FROM product_variants WHERE image_url = ?', [u]);
      if (!used.n) await pool.query('DELETE FROM product_images WHERE id = ?', [Number(u.split('/')[2])]);
    }
    ok++;
  }

  console.log(`Da gan anh cho ${ok} san pham; bo qua ${skipped} (da co anh, dung --force de thay).`);
  if (missing.length) console.log('Khong co san pham tuong ung (sai ten file?):', missing.join(', '));
  if (tooBig.length) console.log('Anh qua lon (>4MB), da bo qua:', tooBig.join(', '));
  await pool.end();
})().catch((e) => { console.error('Loi:', e.message); process.exit(1); });
