// Gia lap "ngan hang bao co tien vao tai khoan" de chay thu thanh toan QR ma khong can ngan hang that.
// Cach dung (chay tu thu muc goc project, server dang chay):
//   node scripts/simulate-bank-webhook.js MP00000001            -> chuyen dung so tien cua don
//   node scripts/simulate-bank-webhook.js MP00000001 50000      -> chuyen so tien khac (thieu thi he thong bo qua)
// Can dat BANK_WEBHOOK_SECRET trong .env. Co the doi dia chi bang bien WEBHOOK_URL.
require('dotenv').config();
const pool = require('../db');

(async () => {
  const [codeArg, amountArg] = process.argv.slice(2);
  if (!codeArg) {
    console.log('Cach dung: node scripts/simulate-bank-webhook.js <MA_DON> [so_tien]   vd: MP00000001');
    process.exit(1);
  }
  if (!process.env.BANK_WEBHOOK_SECRET) {
    console.log('Chua co BANK_WEBHOOK_SECRET trong .env. Hay them dong nay roi khoi dong lai server.');
    process.exit(1);
  }
  const code = codeArg.toUpperCase();
  const [rows] = await pool.query(
    `SELECT so.id, so.pay_amount, so.pay_status, s.shop_name, s.bank_name, s.bank_account_no
     FROM suborders so JOIN shops s ON s.id = so.shop_id WHERE so.pay_code = ?`, [code]);
  const so = rows[0];
  if (!so) { console.log('Khong tim thay don co ma', code); await pool.end(); process.exit(1); }

  const amount = amountArg ? Number(amountArg) : Number(so.pay_amount);
  const url = process.env.WEBHOOK_URL || `http://localhost:${process.env.PORT || 3000}/webhooks/bank`;
  const now = new Date().toISOString().slice(0, 19).replace('T', ' ');
  // Dinh dang giong thong bao cua SePay
  const payload = {
    id: Date.now(), gateway: so.bank_name || 'Bank', transactionDate: now,
    accountNumber: so.bank_account_no, code: null,
    content: `KHACH CHUYEN TIEN ${code}`, transferType: 'in', transferAmount: amount,
    accumulated: 0, subAccount: null, referenceCode: 'SIM' + Date.now(), description: '',
  };
  console.log(`Gia lap: ${so.shop_name} nhan ${amount.toLocaleString('vi-VN')}d, noi dung "${payload.content}"`);
  const res = await fetch(url, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Authorization: 'Apikey ' + process.env.BANK_WEBHOOK_SECRET },
    body: JSON.stringify(payload),
  });
  console.log('Phan hoi:', res.status, await res.text());
  console.log('Neu "matched":1 thi don da duoc ghi nhan thanh toan; trang thanh toan cua khach se tu doi sang "Thanh toan thanh cong".');
  await pool.end();
})().catch((e) => { console.error('Loi:', e.message); process.exit(1); });
