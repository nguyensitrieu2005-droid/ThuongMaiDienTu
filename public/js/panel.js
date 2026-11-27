/* Hanh vi chung cua trang quan tri va kenh nguoi ban */
(function () {
  // Menu ben (man hinh nho)
  var sb = document.getElementById('sidebar');
  var bd = document.getElementById('sidebarBackdrop');
  var tg = document.getElementById('sideToggle');
  function setOpen(open) {
    if (!sb || !bd) return;
    sb.classList.toggle('open', open);
    bd.classList.toggle('show', open);
  }
  if (tg) tg.addEventListener('click', function () { setOpen(!sb.classList.contains('open')); });
  if (bd) bd.addEventListener('click', function () { setOpen(false); });

  // Thong bao dang toast tu dong an
  if (window.bootstrap) {
    document.querySelectorAll('.toast').forEach(function (el) {
      new bootstrap.Toast(el, { delay: 5000 }).show();
    });
  }

  // Hop xac nhan thay cho confirm(): form co thuoc tinh data-confirm="..."
  var modalEl = document.getElementById('confirmModal');
  if (modalEl && window.bootstrap) {
    var modal = new bootstrap.Modal(modalEl);
    var textEl = document.getElementById('confirmText');
    var okBtn = document.getElementById('confirmOk');
    var target = null;
    document.addEventListener('submit', function (e) {
      var f = e.target;
      if (!(f instanceof HTMLFormElement) || f.__confirmed) return;
      var msg = f.getAttribute('data-confirm');
      if (!msg) return;
      e.preventDefault();
      target = f;
      textEl.textContent = msg;
      okBtn.textContent = f.getAttribute('data-confirm-label') || 'Xác nhận';
      modal.show();
    });
    okBtn.addEventListener('click', function () {
      if (!target) return;
      target.__confirmed = true;
      modal.hide();
      HTMLFormElement.prototype.submit.call(target);
    });
  }

  // Bieu do: <canvas data-chart='{"labels":[],"orders":[],"revenue":[]}'>
  if (window.Chart) {
    var accent = (getComputedStyle(document.body).getPropertyValue('--pn-accent') || '#4f46e5').trim();
    var money = function (v) { return Number(v).toLocaleString('vi-VN') + ' đ'; };
    document.querySelectorAll('canvas[data-chart]').forEach(function (cv) {
      var d = JSON.parse(cv.getAttribute('data-chart'));
      new Chart(cv, {
        data: {
          labels: d.labels,
          datasets: [
            { type: 'bar', label: 'Số đơn', data: d.orders, yAxisID: 'y', backgroundColor: accent + '40', borderRadius: 6, maxBarThickness: 28 },
            { type: 'line', label: 'Doanh số', data: d.revenue, yAxisID: 'y1', borderColor: accent, backgroundColor: accent, tension: 0.35, pointRadius: 3, borderWidth: 2 }
          ]
        },
        options: {
          responsive: true, maintainAspectRatio: false,
          interaction: { mode: 'index', intersect: false },
          scales: {
            x: { grid: { display: false } },
            y: { beginAtZero: true, ticks: { precision: 0 }, grid: { color: '#eef0f5' } },
            y1: { position: 'right', beginAtZero: true, grid: { drawOnChartArea: false },
                  ticks: { callback: function (v) { return v >= 1e6 ? (v / 1e6) + ' tr' : v >= 1e3 ? (v / 1e3) + 'k' : v; } } }
          },
          plugins: {
            legend: { position: 'bottom', labels: { usePointStyle: true, boxWidth: 8 } },
            tooltip: { callbacks: { label: function (c) { return c.dataset.label + ': ' + (c.dataset.yAxisID === 'y1' ? money(c.parsed.y) : c.parsed.y); } } }
          }
        }
      });
    });
  }
})();
