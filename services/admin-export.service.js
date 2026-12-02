// Du lieu de xuat file (admin): lay TOAN BO ban ghi theo bo loc, khong phan trang
const pool = require('../db');
const { viewLabels } = require('../config/constants');

const L = viewLabels;
const PAY = ['unpaid', 'paid', 'refunded', 'failed'];
const SUB = ['pending', 'confirmed', 'shipping', 'completed', 'cancelled'];

async function orders({ pay, sub, shop, q }) {
  const where = ['1 = 1'];
  const params = [];
  if (PAY.includes(pay)) { where.push('pay.status = ?'); params.push(pay); }
  if (SUB.includes(sub)) { where.push('so.status = ?'); params.push(sub); }
  if (Number(shop)) { where.push('so.shop_id = ?'); params.push(Number(shop)); }
  const kw = (q || '').trim();
  if (kw) {
    where.push('(o.order_code LIKE ? OR u.email LIKE ? OR u.full_name LIKE ?)');
    params.push(`%${kw}%`, `%${kw}%`, `%${kw}%`);
  }
  // Moi dong = 1 don con cua 1 shop (de doi chieu doanh so, hoa hong)
  const [rows] = await pool.query(`
    SELECT o.order_code, o.created_at, u.full_name, u.email, s.shop_name,
           so.status AS sub_status, so.subtotal, so.commission_rate, so.commission_amount,
           o.shipping_fee, o.total_amount, pay.method, pay.status AS pay_status,
           pay.transaction_code, sh.carrier, sh.tracking_number,
           (SELECT GROUP_CONCAT(CONCAT(oi.product_name_snapshot, ' x', oi.quantity) SEPARATOR '; ')
              FROM order_items oi WHERE oi.suborder_id = so.id) AS items
    FROM suborders so
    JOIN orders o ON o.id = so.order_id
    JOIN users u ON u.id = o.user_id
    JOIN shops s ON s.id = so.shop_id
    LEFT JOIN payments pay ON pay.order_id = o.id
    LEFT JOIN shipments sh ON sh.suborder_id = so.id
    WHERE ${where.join(' AND ')}
    ORDER BY o.created_at DESC, so.id`, params);
  const columns = [
    { header: 'Mã đơn', key: 'order_code' },
    { header: 'Ngày đặt', key: 'created_at' },
    { header: 'Khách hàng', key: 'full_name' },
    { header: 'Email', key: 'email' },
    { header: 'Cửa hàng', key: 'shop_name' },
    { header: 'Sản phẩm', key: 'items' },
    { header: 'Trạng thái giao hàng', get: (r) => L.suborderStatus[r.sub_status] },
    { header: 'Tiền hàng (VND)', key: 'subtotal' },
    { header: 'Hoa hồng (%)', key: 'commission_rate' },
    { header: 'Hoa hồng (VND)', key: 'commission_amount' },
    { header: 'Tổng đơn gốc (VND)', key: 'total_amount' },
    { header: 'Phương thức thanh toán', get: (r) => L.paymentMethod[r.method] || r.method },
    { header: 'Trạng thái thanh toán', get: (r) => L.paymentStatus[r.pay_status || 'unpaid'] },
    { header: 'Mã giao dịch', key: 'transaction_code' },
    { header: 'Đơn vị vận chuyển', key: 'carrier' },
    { header: 'Mã vận đơn', key: 'tracking_number' },
  ];
  return { name: 'don-hang', columns, rows };
}

async function products({ status, shop, q }) {
  const where = ['1 = 1'];
  const params = [];
  if (['pending', 'approved', 'rejected'].includes(status)) { where.push('p.approval_status = ?'); params.push(status); }
  if (Number(shop)) { where.push('p.shop_id = ?'); params.push(Number(shop)); }
  const kw = (q || '').trim();
  if (kw) { where.push('(p.name LIKE ? OR s.shop_name LIKE ?)'); params.push(`%${kw}%`, `%${kw}%`); }
  const [rows] = await pool.query(`
    SELECT p.id, p.name, s.shop_name, c.name AS category, p.brand, p.approval_status, p.reject_reason,
           p.status, p.created_at, COUNT(v.id) AS variant_count,
           MIN(v.price) AS min_price, MAX(v.price) AS max_price,
           COALESCE(SUM(v.stock_quantity), 0) AS stock
    FROM products p
    JOIN shops s ON s.id = p.shop_id
    JOIN categories c ON c.id = p.category_id
    LEFT JOIN product_variants v ON v.product_id = p.id
    WHERE ${where.join(' AND ')}
    GROUP BY p.id, p.name, s.shop_name, c.name, p.brand, p.approval_status, p.reject_reason, p.status, p.created_at
    ORDER BY p.created_at DESC`, params);
  const columns = [
    { header: 'ID', key: 'id' },
    { header: 'Tên sản phẩm', key: 'name' },
    { header: 'Cửa hàng', key: 'shop_name' },
    { header: 'Danh mục', key: 'category' },
    { header: 'Thương hiệu', key: 'brand' },
    { header: 'Số phiên bản', key: 'variant_count' },
    { header: 'Giá thấp nhất (VND)', key: 'min_price' },
    { header: 'Giá cao nhất (VND)', key: 'max_price' },
    { header: 'Tồn kho', key: 'stock' },
    { header: 'Admin duyệt', get: (r) => L.approvalLabel[r.approval_status] },
    { header: 'Lý do từ chối', key: 'reject_reason' },
    { header: 'Hiển thị', get: (r) => L.productStatus[r.status] || r.status },
    { header: 'Ngày tạo', key: 'created_at' },
  ];
  return { name: 'san-pham', columns, rows };
}

async function shops({ status }) {
  const params = [];
  let where = '1 = 1';
  if (['pending', 'approved', 'suspended'].includes(status)) { where = 's.status = ?'; params.push(status); }
  const [rows] = await pool.query(`
    SELECT s.id, s.shop_name, u.full_name, u.email, s.status, s.commission_rate, s.created_at,
           s.bank_name, s.bank_account_no, s.bank_account_name,
           (SELECT COUNT(*) FROM products WHERE shop_id = s.id) AS product_count,
           (SELECT COUNT(*) FROM suborders WHERE shop_id = s.id AND status = 'completed') AS completed_orders,
           (SELECT COALESCE(SUM(subtotal), 0) FROM suborders WHERE shop_id = s.id AND status = 'completed') AS revenue
    FROM shops s JOIN users u ON u.id = s.user_id
    WHERE ${where} ORDER BY s.created_at DESC`, params);
  const columns = [
    { header: 'ID', key: 'id' },
    { header: 'Cửa hàng', key: 'shop_name' },
    { header: 'Chủ shop', key: 'full_name' },
    { header: 'Email', key: 'email' },
    { header: 'Trạng thái', get: (r) => L.shopStatusLabel[r.status] },
    { header: 'Hoa hồng (%)', key: 'commission_rate' },
    { header: 'Số sản phẩm', key: 'product_count' },
    { header: 'Đơn hoàn thành', key: 'completed_orders' },
    { header: 'Doanh số (VND)', key: 'revenue' },
    { header: 'Ngân hàng', key: 'bank_name' },
    { header: 'Số tài khoản', key: 'bank_account_no' },
    { header: 'Chủ tài khoản', key: 'bank_account_name' },
    { header: 'Ngày tạo', key: 'created_at' },
  ];
  return { name: 'cua-hang', columns, rows };
}

async function users() {
  const [rows] = await pool.query(
    'SELECT id, email, full_name, phone, role, is_active, created_at FROM users ORDER BY created_at DESC');
  const roles = { customer: 'Khách hàng', seller: 'Người bán', admin: 'Quản trị' };
  const columns = [
    { header: 'ID', key: 'id' },
    { header: 'Họ tên', key: 'full_name' },
    { header: 'Email', key: 'email' },
    { header: 'Số điện thoại', key: 'phone' },
    { header: 'Vai trò', get: (r) => roles[r.role] || r.role },
    { header: 'Trạng thái', get: (r) => (r.is_active ? 'Hoạt động' : 'Đã khóa') },
    { header: 'Ngày tạo', key: 'created_at' },
  ];
  return { name: 'nguoi-dung', columns, rows };
}

async function payouts({ status, dir }) {
  const direction = dir === 'collect' ? 'collect' : 'pay';
  const params = [direction];
  let where = 'p.direction = ?';
  if (['pending', 'paid'].includes(status)) { where += ' AND p.status = ?'; params.push(status); }
  const [rows] = await pool.query(`
    SELECT p.id, s.shop_name, o.order_code, p.amount, p.status, p.created_at, p.paid_at
    FROM payouts p
    JOIN shops s ON s.id = p.shop_id
    JOIN suborders so ON so.id = p.suborder_id
    JOIN orders o ON o.id = so.order_id
    WHERE ${where} ORDER BY p.created_at DESC`, params);
  const done = direction === 'collect' ? 'Đã thu' : 'Đã trả';
  const todo = direction === 'collect' ? 'Chờ thu' : 'Chờ trả';
  const columns = [
    { header: 'ID', key: 'id' },
    { header: 'Chiều thanh toán', get: () => (direction === 'collect' ? 'Shop nộp hoa hồng cho sàn' : 'Sàn trả cho shop') },
    { header: 'Cửa hàng', key: 'shop_name' },
    { header: 'Mã đơn', key: 'order_code' },
    { header: 'Số tiền (VND)', key: 'amount' },
    { header: 'Trạng thái', get: (r) => (r.status === 'paid' ? done : todo) },
    { header: 'Ngày phát sinh', key: 'created_at' },
    { header: 'Ngày xử lý', key: 'paid_at' },
  ];
  return { name: direction === 'collect' ? 'thu-hoa-hong' : 'tra-cho-shop', columns, rows };
}

async function reviews({ rating, shop, q }) {
  const where = ['1 = 1'];
  const params = [];
  if ([1, 2, 3, 4, 5].includes(Number(rating))) { where.push('r.rating = ?'); params.push(Number(rating)); }
  if (Number(shop)) { where.push('p.shop_id = ?'); params.push(Number(shop)); }
  const kw = (q || '').trim();
  if (kw) {
    where.push('(r.comment LIKE ? OR p.name LIKE ? OR u.full_name LIKE ? OR u.email LIKE ?)');
    params.push(`%${kw}%`, `%${kw}%`, `%${kw}%`, `%${kw}%`);
  }
  const [rows] = await pool.query(`
    SELECT r.id, r.rating, r.comment, r.created_at, u.full_name, u.email, p.name AS product_name, s.shop_name
    FROM reviews r
    JOIN users u ON u.id = r.user_id
    JOIN products p ON p.id = r.product_id
    JOIN shops s ON s.id = p.shop_id
    WHERE ${where.join(' AND ')} ORDER BY r.created_at DESC`, params);
  const columns = [
    { header: 'ID', key: 'id' },
    { header: 'Sản phẩm', key: 'product_name' },
    { header: 'Cửa hàng', key: 'shop_name' },
    { header: 'Người đánh giá', key: 'full_name' },
    { header: 'Email', key: 'email' },
    { header: 'Số sao', key: 'rating' },
    { header: 'Nội dung', key: 'comment' },
    { header: 'Ngày', key: 'created_at' },
  ];
  return { name: 'danh-gia', columns, rows };
}

// Bao cao tong quan: moi dong la 1 chi so
async function summary() {
  const dashboard = require('./admin-dashboard.service');
  const s = await dashboard.getStats();
  const rows = [
    ['Doanh số (đơn hoàn thành)', s.gmv], ['Hoa hồng sàn thu được', s.commission],
    ['Tổng đơn hàng', s.orders], ['Người dùng', s.users], ['Tổng số cửa hàng', s.shops],
    ['Cửa hàng đang hoạt động', s.shopsApproved], ['Cửa hàng bị khóa', s.shopsSuspended],
    ['Sản phẩm', s.products], ['Đơn chưa thu tiền', s.unpaidOrders],
    ['Chờ trả cho shop', s.payoutPending], ['Đã trả cho shop', s.payoutPaid],
    ['Hoa hồng chờ thu từ shop', s.commissionToCollect],
  ].map(([label, value]) => ({ label, value }));
  return { name: 'tong-quan', columns: [{ header: 'Chỉ số', key: 'label' }, { header: 'Giá trị', key: 'value' }], rows };
}

const builders = { orders, products, shops, users, payouts, reviews, summary };
module.exports = { builders };
