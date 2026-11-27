// Thanh toan cho shop (admin)
const payoutService = require('../../services/admin-payout.service');
const { UserError } = require('../../utils/errors');
const { redirectWith } = require('../../utils/flash');

async function list(req, res) {
  const data = await payoutService.list(req.query.status, req.query.dir);
  // Thong tin ket noi tu dong xac nhan chuyen khoan (webhook)
  const webhook = {
    url: `${req.protocol}://${req.get('host')}/webhooks/bank`,
    enabled: !!process.env.BANK_WEBHOOK_SECRET,
  };
  res.render('admin/payouts', { ...data, webhook });
}

function back(req) {
  return req.body.dir === 'collect' ? '/admin/payouts?dir=collect' : '/admin/payouts';
}
function withMsg(url, kind, text) {
  return `${url}${url.includes('?') ? '&' : '?'}${kind}=${encodeURIComponent(text)}`;
}

async function pay(req, res) {
  try {
    await payoutService.pay(Number(req.params.id));
    res.redirect(withMsg(back(req), 'msg', 'Đã ghi nhận khoản này.'));
  } catch (err) {
    if (!(err instanceof UserError)) throw err;
    res.redirect(withMsg(back(req), 'err', err.message));
  }
}

async function payAll(req, res) {
  const n = await payoutService.payAllForShop(Number(req.params.shopId), req.body.dir);
  res.redirect(withMsg(back(req), 'msg', `Đã ghi nhận ${n} khoản cho cửa hàng.`));
}

module.exports = { list, pay, payAll };
