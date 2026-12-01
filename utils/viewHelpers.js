// Ham tien ich cho giao dien (EJS)
const PLACE_COLORS = ['#0d6efd', '#6f42c1', '#d63384', '#fd7e14', '#198754', '#20c997', '#0dcaf0', '#6610f2'];

// Doc thuoc tinh phien ban (JSON object hoac chuoi JSON) -> object
function parseAttrs(a) {
  if (!a) return {};
  if (typeof a === 'string') { try { a = JSON.parse(a); } catch (e) { return {}; } }
  return a && typeof a === 'object' ? a : {};
}

module.exports = {
  // Size / mau / ten tuy chon cua phien ban (de hien rieng tung cot trong trang quan ly)
  variantAttrs: (v) => parseAttrs(v && v.attributes),
  variantSize: (v) => parseAttrs(v && v.attributes).size || '',
  variantColor: (v) => parseAttrs(v && v.attributes).color || '',
  variantOption: (v) => parseAttrs(v && v.attributes).option || '',
  variantLabel: (v) => Object.values(parseAttrs(v && v.attributes)).join(' / '),
  vnd: (n) => Number(n).toLocaleString('vi-VN') + ' đ',
  placeColor: (id) => PLACE_COLORS[Number(id) % PLACE_COLORS.length],
  placeClass: (id) => 'ph-' + (Number(id) % 8),
  stars: (n) => {
    const r = Math.round(Number(n) || 0);
    return '★'.repeat(r) + '☆'.repeat(5 - r);
  },
  initial: (s) => (String(s || '?').trim().charAt(0) || '?').toUpperCase(),
  money: (n) => '₫' + Number(n).toLocaleString('vi-VN'),
  soldText: (n) => {
    const v = Number(n) || 0;
    return v >= 1000 ? (Math.round(v / 100) / 10).toString().replace('.', ',') + 'k' : String(v);
  },
  starsHtml: (n) => {
    const r = Math.max(0, Math.min(5, Math.round(Number(n) || 0)));
    return '<i class="bi bi-star-fill"></i>'.repeat(r) + '<i class="bi bi-star"></i>'.repeat(5 - r);
  },
  isNewProduct: (d) => d && (Date.now() - new Date(d).getTime()) < 7 * 24 * 3600 * 1000,
  categoryIcon: (name) => {
    const s = String(name || '').normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/g, 'd').toLowerCase();
    const map = [
      [/thoi trang|ao |quan |vay|do nam|do nu/, 'bi-handbag'], [/dien thoai|phu kien|tai nghe|sac/, 'bi-phone'],
      [/may tinh|laptop|may vi tinh/, 'bi-laptop'], [/giay|dep|tui|balo/, 'bi-bag-heart'],
      [/nha cua|noi that|gia dung|bep/, 'bi-house-heart'], [/me va be|tre em|do choi/, 'bi-balloon-heart'],
      [/sach|van phong|van phong pham/, 'bi-book'], [/the thao|du lich|gym/, 'bi-trophy'],
      [/lam dep|my pham|cham soc/, 'bi-stars'], [/do an|thuc pham|do uong|thuc uong/, 'bi-cup-hot'],
      [/dong ho|trang suc|phu kien thoi trang/, 'bi-watch'], [/xe|o to|may bay/, 'bi-bicycle'],
    ];
    for (const [re, icon] of map) if (re.test(s)) return icon;
    const fallback = ['bi-grid', 'bi-gem', 'bi-box2-heart', 'bi-lightning-charge', 'bi-tag', 'bi-stars'];
    let h = 0; for (const c of s) h = (h * 31 + c.charCodeAt(0)) >>> 0;
    return fallback[h % fallback.length];
  },
  maskName: (name) => {
    const s = String(name || '').trim();
    return s ? s.charAt(0) + '***' : 'Ẩn danh';
  },
};
