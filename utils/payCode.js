// Ma noi dung chuyen khoan cua tung don con: MP + 8 chu so, vd MP00000123.
// Chi gom chu va so de ngan hang khong lam mat ky tu.
function payCodeFor(suborderId) {
  return 'MP' + String(suborderId).padStart(8, '0');
}

// Tim ma trong noi dung chuyen khoan (bo dau cach, ky tu dac biet, khong phan biet hoa thuong)
function findPayCode(text) {
  const s = String(text || '').toUpperCase().replace(/[^A-Z0-9]/g, '');
  const m = s.match(/MP(\d{8})/);
  return m ? 'MP' + m[1] : null;
}

// Bo dau tieng Viet va viet hoa: ten chu tai khoan trong VietQR
function toBankName(text) {
  return String(text || '').normalize('NFD').replace(/[\u0300-\u036f]/g, '')
    .replace(/đ/g, 'd').replace(/Đ/g, 'D').toUpperCase().replace(/[^A-Z0-9 ]/g, ' ').replace(/\s+/g, ' ').trim();
}

module.exports = { payCodeFor, findPayCode, toBankName };
