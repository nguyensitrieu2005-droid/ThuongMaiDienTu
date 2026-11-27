// Hang so va nhan hien thi dung chung toan he thong
const SHIPPING_FEE_PER_SHOP = 20000;
const PER_PAGE = 12;

const PAYMENT_METHODS = {
  cod: 'Thanh toán khi nhận hàng (COD)',
  bank_transfer: 'Chuyển khoản ngân hàng (quét mã QR)',
  e_wallet: 'Ví điện tử',
};

// Cac bien nay duoc gan vao app.locals nen view nao cung dung duoc
const viewLabels = {
  paymentMethod: PAYMENT_METHODS,
  paymentStatus: { unpaid: 'Chưa thanh toán', paid: 'Đã thanh toán', refunded: 'Đã hoàn tiền', failed: 'Thất bại' },
  suborderStatus: {
    pending: 'Chờ xác nhận', confirmed: 'Đã xác nhận', shipping: 'Đang giao',
    completed: 'Hoàn thành', cancelled: 'Đã hủy',
  },
  statusBadge: {
    pending: 'warning', confirmed: 'info', shipping: 'primary',
    completed: 'success', cancelled: 'danger',
  },
  productStatus: { active: 'Đang bán', hidden: 'Đang ẩn', discontinued: 'Ngừng kinh doanh' },
  approvalLabel: { pending: 'Chờ duyệt', approved: 'Đã duyệt', rejected: 'Bị từ chối' },
  approvalBadge: { pending: 'warning', approved: 'success', rejected: 'danger' },
  shopStatusLabel: { pending: 'Chờ duyệt', approved: 'Đã duyệt', suspended: 'Bị khóa' },
  shopBadge: { pending: 'warning', approved: 'success', suspended: 'danger' },
};

module.exports = { SHIPPING_FEE_PER_SHOP, PER_PAGE, PAYMENT_METHODS, viewLabels };
