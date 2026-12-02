// Du lieu xuat file (nguoi ban): luon loc theo shop_id nen chi xuat duoc du lieu cua shop minh
const pool = require('../db');
const { viewLabels } = require('../config/constants');

const L = viewLabels;
const SUB = ['pending', 'confirmed', 'shipping', 'completed', 'cancelled'];

// Moi dong = 1 san pham trong 1 don con
async function orders(shop, { status }) {
  const params = [shop.id];
  let where = 'so.shop_id = ?';
  if (SUB.includes(status)) { where += ' AND so.status = ?'; params.push(status); }
  const [rows] = await pool.query(`
    SELECT o.order_code, so.created_at, so.status, a.recipient_name, a.phone, a.street, a.ward, a.district, a.province,
           oi.product_name_snapshot, oi.unit_price, oi.quantity, oi.line_total,
           so.subtotal, so.commission_amount, pay.method, so.pay_status, sh.carrier, sh.tracking_number
    FROM suborders so
    JOIN orders o ON o.id = so.order_id
    JOIN addresses a ON a.id = o.address_id
    JOIN order_items oi ON oi.suborder_id = so.id
    LEFT JOIN payments pay ON pay.order_id = o.id
    LEFT JOIN shipments sh ON sh.suborder_id = so.id
    WHERE ${where}
    ORDER BY so.created_at DESC, so.id, oi.id`, params);
  const columns = [
    { header: 'Mã đơn', key: 'order_code' },
    { header: 'Ngày đặt', key: 'created_at' },
    { header: 'Trạng thái', get: (r) => L.suborderStatus[r.status] },
    { header: 'Sản phẩm', key: 'product_name_snapshot' },
    { header: 'Đơn giá (VND)', key: 'unit_price' },
    { header: 'Số lượng', key: 'quantity' },
    { header: 'Thành tiền (VND)', key: 'line_total' },
    { header: 'Tiền hàng cả đơn (VND)', key: 'subtotal' },
    { header: 'Hoa hồng sàn (VND)', key: 'commission_amount' },
    { header: 'Người nhận', key: 'recipient_name' },
    { header: 'Số điện thoại', key: 'phone' },
    { header: 'Địa chỉ', get: (r) => [r.street, r.ward, r.district, r.province].filter(Boolean).join(', ') },
    { header: 'Thanh toán', get: (r) => L.paymentMethod[r.method] || r.method },
    { header: 'Đã nhận tiền chuyển khoản', get: (r) => (r.pay_status === 'paid' ? 'Có' : '') },
    { header: 'Đơn vị vận chuyển', key: 'carrier' },
    { header: 'Mã vận đơn', key: 'tracking_number' },
  ];
  return { name: 'don-hang-shop', columns, rows };
}

// Moi dong = 1 phien ban san pham
async function products(shop) {
  const [rows] = await pool.query(`
    SELECT p.id, p.name, c.name AS category, p.brand, p.approval_status, p.reject_reason, p.status,
           v.sku, v.attributes, v.price, v.stock_quantity, p.created_at
    FROM products p
    JOIN categories c ON c.id = p.category_id
    LEFT JOIN product_variants v ON v.product_id = p.id
    WHERE p.shop_id = ?
    ORDER BY p.created_at DESC, p.id, v.id`, [shop.id]);
  const attr = (r, k) => {
    try { const a = typeof r.attributes === 'string' ? JSON.parse(r.attributes) : r.attributes; return (a && a[k]) || ''; } catch (e) { return ''; }
  };
  const columns = [
    { header: 'ID sản phẩm', key: 'id' },
    { header: 'Tên sản phẩm', key: 'name' },
    { header: 'Danh mục', key: 'category' },
    { header: 'Thương hiệu', key: 'brand' },
    { header: 'SKU', key: 'sku' },
    { header: 'Size', get: (r) => attr(r, 'size') },
    { header: 'Màu', get: (r) => attr(r, 'color') },
    { header: 'Tùy chọn', get: (r) => attr(r, 'option') },
    { header: 'Giá (VND)', key: 'price' },
    { header: 'Tồn kho', key: 'stock_quantity' },
    { header: 'Admin duyệt', get: (r) => L.approvalLabel[r.approval_status] },
    { header: 'Lý do từ chối', key: 'reject_reason' },
    { header: 'Hiển thị', get: (r) => L.productStatus[r.status] || r.status },
    { header: 'Ngày tạo', key: 'created_at' },
  ];
  return { name: 'san-pham-shop', columns, rows };
}

const builders = { orders, products };
module.exports = { builders };
