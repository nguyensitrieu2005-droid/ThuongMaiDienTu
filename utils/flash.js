// Chuyen trang kem thong bao: redirectWith(res, '/admin/shops', 'msg', 'Da duyet shop.')
const enc = encodeURIComponent;

function redirectWith(res, path, kind, text) {
  res.redirect(`${path}?${kind}=${enc(text)}`);
}

module.exports = { redirectWith, enc };
