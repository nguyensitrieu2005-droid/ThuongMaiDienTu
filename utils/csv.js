// Xuat file CSV (mo duoc bang Excel): co BOM UTF-8 de khong loi font tieng Viet
function cell(v) {
  if (v === null || v === undefined) return '';
  if (v instanceof Date) v = v.toLocaleString('vi-VN');
  let s = String(v);
  // Chong "CSV injection": o bat dau bang = + - @ se bi Excel hieu la cong thuc
  if (/^[=+@]/.test(s) || (/^-/.test(s) && !/^-?\d+([.,]\d+)?$/.test(s))) s = "'" + s;
  return /[",\r\n;]/.test(s) ? '"' + s.replace(/"/g, '""') + '"' : s;
}

// columns: [{ header: 'Ma don', key: 'order_code' }, ...] hoac get: (row) => ...
function toCsv(columns, rows) {
  const head = columns.map((c) => cell(c.header)).join(',');
  const body = rows.map((r) => columns.map((c) => cell(c.get ? c.get(r) : r[c.key])).join(','));
  return '\uFEFF' + [head, ...body].join('\r\n') + '\r\n';
}

function stamp() {
  const d = new Date();
  const p = (n) => String(n).padStart(2, '0');
  return `${d.getFullYear()}${p(d.getMonth() + 1)}${p(d.getDate())}-${p(d.getHours())}${p(d.getMinutes())}`;
}

function sendCsv(res, name, columns, rows) {
  res.set({
    'Content-Type': 'text/csv; charset=utf-8',
    'Content-Disposition': `attachment; filename="${name}-${stamp()}.csv"`,
  });
  res.send(toCsv(columns, rows));
}

module.exports = { toCsv, sendCsv };
