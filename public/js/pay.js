/* Trang thanh toan QR: tu dong cap nhat khi cua hang nhan duoc tien */
(function () {
  var root = document.getElementById('spPay');
  if (!root) return;
  var orderId = root.getAttribute('data-order');
  var started = Date.now();
  var timer = null;

  function toast(text) {
    var box = document.getElementById('spPayToasts');
    if (!box) {
      box = document.createElement('div');
      box.id = 'spPayToasts';
      box.className = 'toast-container position-fixed top-0 end-0 p-3';
      box.style.zIndex = 1100; box.style.marginTop = '70px';
      document.body.appendChild(box);
    }
    var el = document.createElement('div');
    el.className = 'toast align-items-center text-bg-success border-0';
    el.setAttribute('role', 'alert');
    el.innerHTML = '<div class="d-flex"><div class="toast-body"><i class="bi bi-check-circle-fill me-2"></i><span></span></div>' +
      '<button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button></div>';
    el.querySelector('span').textContent = text;
    box.appendChild(el);
    if (window.bootstrap) new bootstrap.Toast(el, { delay: 9000 }).show(); else el.classList.add('show');
  }

  // Nut "Sao chep"
  root.addEventListener('click', function (e) {
    var b = e.target.closest('[data-copy]');
    if (!b) return;
    var text = b.getAttribute('data-copy');
    var done = function () { var old = b.textContent; b.textContent = 'Đã chép'; setTimeout(function () { b.textContent = old; }, 1400); };
    if (navigator.clipboard && navigator.clipboard.writeText) navigator.clipboard.writeText(text).then(done, function () {});
    else { var t = document.createElement('textarea'); t.value = text; document.body.appendChild(t); t.select(); try { document.execCommand('copy'); done(); } catch (x) {} document.body.removeChild(t); }
  });

  function apply(data) {
    (data.subs || []).forEach(function (s) {
      var card = root.querySelector('.sp-paycard[data-sub="' + s.id + '"]');
      if (!card || !s.paid || card.classList.contains('is-paid')) return;
      card.classList.add('is-paid');
      var st = card.querySelector('[data-state]');
      if (st) st.textContent = 'Đã thanh toán';
      toast('Cửa hàng ' + (card.getAttribute('data-shop') || '') + ' đã nhận được thanh toán của bạn.');
    });
    if (data.allPaid) {
      var w = document.getElementById('spWaiting'), ok = document.getElementById('spAllPaid');
      if (w) w.classList.add('d-none');
      if (ok) { ok.classList.remove('d-none'); ok.scrollIntoView({ behavior: 'smooth', block: 'center' }); }
      toast('Thanh toán thành công!');
      clearInterval(timer);
    }
  }

  function check() {
    if (Date.now() - started > 30 * 60 * 1000) { clearInterval(timer); return; }
    fetch('/pay/' + orderId + '/status', { headers: { Accept: 'application/json' }, credentials: 'same-origin' })
      .then(function (r) { return r.json(); }).then(apply).catch(function () {});
  }
  timer = setInterval(check, 3000);
  check();
})();
