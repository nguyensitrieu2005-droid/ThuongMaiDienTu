/* Hanh vi chung cua giao dien cua hang */
(function () {
  // Nut ve dau trang
  var top = document.getElementById('spToTop');
  if (top) {
    window.addEventListener('scroll', function () { top.classList.toggle('show', window.scrollY > 400); });
    top.addEventListener('click', function () { window.scrollTo({ top: 0, behavior: 'smooth' }); });
  }

  // Thong bao (toast)
  if (window.bootstrap) {
    document.querySelectorAll('.toast').forEach(function (el) { new bootstrap.Toast(el, { delay: 5000 }).show(); });
  }

  // O so luong: bam - / + de doi, tu gui form khi o trong gio hang
  document.querySelectorAll('.sp-qty').forEach(function (box) {
    var input = box.querySelector('input');
    var form = box.closest('form.qty-form');
    function clamp(v) {
      var max = parseInt(input.getAttribute('max')) || 9999;
      v = parseInt(v) || 1;
      return Math.max(1, Math.min(max, v));
    }
    function apply(v) {
      var nv = clamp(v);
      if (nv !== parseInt(input.value)) { input.value = nv; if (form) form.submit(); }
      else input.value = nv;
    }
    var minus = box.querySelector('[data-step="-1"]');
    var plus = box.querySelector('[data-step="1"]');
    if (minus) minus.addEventListener('click', function () { apply((parseInt(input.value) || 1) - 1); });
    if (plus) plus.addEventListener('click', function () { apply((parseInt(input.value) || 1) + 1); });
    input.addEventListener('change', function () { apply(input.value); });
  });

  // Trang san pham: chon phien ban -> doi gia, ton kho, anh
  var picker = document.querySelector('[data-variant-picker]');
  if (picker) {
    var priceEl = document.getElementById('spPrice');
    var stockEl = document.getElementById('spStock');
    var qty = document.getElementById('spQty');
    var buy = document.querySelectorAll('[data-needs-stock]');
    var main = document.getElementById('spMainImg');
    var radios = picker.querySelectorAll('input[name="variant_id"]');
    function sync() {
      var r = picker.querySelector('input[name="variant_id"]:checked');
      if (!r) {
        if (stockEl) stockEl.textContent = 'Sản phẩm đã hết hàng';
        buy.forEach(function (b) { b.setAttribute('disabled', 'disabled'); });
        return;
      }
      if (priceEl) priceEl.textContent = r.getAttribute('data-price');
      if (stockEl) stockEl.textContent = r.getAttribute('data-stock') + ' sản phẩm có sẵn';
      if (qty) {
        qty.setAttribute('max', r.getAttribute('data-stock'));
        if (parseInt(qty.value) > parseInt(r.getAttribute('data-stock'))) qty.value = r.getAttribute('data-stock');
      }
      var img = r.getAttribute('data-image');
      if (img && main && main.tagName === 'IMG') {
        main.src = img;
        document.querySelectorAll('.sp-thumbs img').forEach(function (t) { t.classList.toggle('active', t.getAttribute('src') === img); });
      }
    }
    radios.forEach(function (r) { r.addEventListener('change', sync); });
    sync();
  }

  // Anh nho: bam de doi anh lon
  document.querySelectorAll('.sp-thumbs img').forEach(function (t) {
    t.addEventListener('click', function () {
      var main = document.getElementById('spMainImg');
      if (main && main.tagName === 'IMG') main.src = t.getAttribute('src');
      document.querySelectorAll('.sp-thumbs img').forEach(function (x) { x.classList.toggle('active', x === t); });
    });
  });
})();
