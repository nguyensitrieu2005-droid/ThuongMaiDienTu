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

  // Trang san pham: chon rieng tung thuoc tinh (mau, size...) -> tim phien ban phu hop
  var split = document.querySelector('[data-variant-split]');
  if (split) {
    var data = JSON.parse(document.getElementById('spVariantData').textContent);
    var idInput = document.getElementById('spVariantId');
    var chips = split.querySelectorAll('.sp-chip');
    var dimKeys = [];
    chips.forEach(function (c) { var k = c.getAttribute('data-dim'); if (dimKeys.indexOf(k) < 0) dimKeys.push(k); });
    var sel = {};
    chips.forEach(function (c) { if (c.classList.contains('active')) sel[c.getAttribute('data-dim')] = c.getAttribute('data-val'); });

    var sPrice = document.getElementById('spPrice');
    var sStock = document.getElementById('spStock');
    var sQty = document.getElementById('spQty');
    var sMain = document.getElementById('spMainImg');

    function valOf(v, k) { return v.a[k] == null ? '' : String(v.a[k]); }
    // Co phien ban con hang voi gia tri val cua thuoc tinh dim, khop cac thuoc tinh khac dang chon?
    function available(dim, val) {
      return data.some(function (v) {
        if (v.stock < 1 || valOf(v, dim) !== val) return false;
        return dimKeys.every(function (k) { return k === dim || sel[k] == null || valOf(v, k) === sel[k]; });
      });
    }
    // Gia tri nay con hang o it nhat 1 phien ban nao khong (bo qua lua chon khac)?
    function anyStock(dim, val) {
      return data.some(function (v) { return v.stock > 0 && valOf(v, dim) === val; });
    }
    function render() {
      chips.forEach(function (c) {
        var k = c.getAttribute('data-dim'), val = c.getAttribute('data-val');
        c.classList.toggle('active', sel[k] === val);
        c.classList.toggle('is-off', !anyStock(k, val));
      });
      var cur = data.filter(function (v) {
        return v.stock > 0 && dimKeys.every(function (k) { return sel[k] == null || valOf(v, k) === sel[k]; });
      })[0];
      if (!cur) return;
      idInput.value = cur.id;
      if (sPrice) sPrice.textContent = cur.price;
      if (sStock) sStock.textContent = cur.stock + ' sản phẩm có sẵn';
      if (sQty) {
        sQty.setAttribute('max', cur.stock);
        if (parseInt(sQty.value) > cur.stock) sQty.value = cur.stock;
      }
      if (cur.image && sMain && sMain.tagName === 'IMG') {
        sMain.src = cur.image;
        document.querySelectorAll('.sp-thumbs img').forEach(function (t) { t.classList.toggle('active', t.getAttribute('src') === cur.image); });
      }
    }
    chips.forEach(function (c) {
      c.addEventListener('click', function () {
        if (c.classList.contains('is-off')) return;
        sel[c.getAttribute('data-dim')] = c.getAttribute('data-val');
        // Thuoc tinh khac khong con hop le voi lua chon moi -> chuyen sang gia tri con hang dau tien
        for (var pass = 0; pass < 2; pass++) {
          dimKeys.forEach(function (k) {
            if (k === c.getAttribute('data-dim')) return;
            if (sel[k] != null && available(k, sel[k])) return;
            var next = Array.prototype.filter.call(chips, function (x) { return x.getAttribute('data-dim') === k; })
              .map(function (x) { return x.getAttribute('data-val'); })
              .filter(function (val) { return available(k, val); })[0];
            if (next != null) sel[k] = next;
          });
        }
        render();
      });
    });
    render();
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
