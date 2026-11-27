// Nhan thong bao bien dong so du (webhook) tu dich vu SePay / Casso / ...
// Cau hinh: dat BANK_WEBHOOK_SECRET trong file .env. Chua dat thi webhook bi tat.
const crypto = require('crypto');
const bankPayment = require('../services/bank-payment.service');

function sameSecret(a, b) {
  const x = Buffer.from(String(a || ''));
  const y = Buffer.from(String(b || ''));
  return x.length === y.length && crypto.timingSafeEqual(x, y);
}

// Lay khoa tu header: SePay gui "Authorization: Apikey <khoa>", Casso gui "secure-token: <khoa>"
function presentedSecret(req) {
  const auth = req.get('authorization') || '';
  const m = auth.match(/^(?:Apikey|Bearer)\s+(.+)$/i);
  return (m && m[1]) || req.get('secure-token') || req.get('x-webhook-secret') || '';
}

async function bank(req, res) {
  const secret = process.env.BANK_WEBHOOK_SECRET;
  if (!secret) return res.status(503).json({ success: false, error: 1, message: 'Webhook chưa được cấu hình.' });
  if (!sameSecret(presentedSecret(req), secret)) {
    return res.status(401).json({ success: false, error: 1, message: 'Sai khóa xác thực.' });
  }
  const result = await bankPayment.handleWebhook(req.body);
  // success: true cho SePay, error: 0 cho Casso
  res.status(200).json({ success: true, error: 0, matched: result.matched, ignored: result.ignored.length });
}

module.exports = { bank };
