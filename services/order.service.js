// Dat hang (checkout), xem don, huy don
const pool = require('../db');
const cartService = require('./cart.service');
const { SHIPPING_FEE_PER_SHOP, PAYMENT_METHODS } = require('../config/constants');
const { UserError } = require('../utils/errors');
const { payCodeFor } = require('../utils/payCode');

// Du lieu trang dat hang; tra ve null neu gio hang trong
async function getCheckoutData(userId) {
  const items = await cartService.loadItems(pool, userId);
  if (!items.length) return null;
  const { groups, subtotal } = cartService.groupByShop(items);
  const shippingFee = groups.length * SHIPPING_FEE_PER_SHOP;
  const [addresses] = await pool.query(
    'SELECT * FROM addresses WHERE user_id = ? ORDER BY is_default DESC, id DESC', [userId]);
  return {
    groups, addresses, subtotal, shippingFee, total: subtotal + shippingFee,
    methods: PAYMENT_METHODS,
    bankReady: groups.every((g) => g.bank_ready),
    shopsNoBank: groups.filter((g) => !g.bank_ready).map((g) => g.shop_name),
  };
}

async function resolveAddress(conn, userId, addressId, body) {
  if (addressId === 'new') {
    const { recipient_name, phone, province, district, ward, street } = body;
    if (![recipient_name, phone, province, district, ward, street].every((v) => v && v.trim())) {
      throw new UserError('Vui lòng nhập đầy đủ địa chỉ giao hàng.');
    }
    const [r] = await conn.query(
      `INSERT INTO addresses (user_id, recipient_name, phone, province, district, ward, street)
       VALUES (?, ?, ?, ?, ?, ?, ?)`,
      [userId, recipient_name.trim(), phone.trim(), province.trim(), district.trim(), ward.trim(), street.trim()]);
    return r.insertId;
  }
  const [rows] = await conn.query(
    'SELECT id FROM addresses WHERE id = ? AND user_id = ?', [Number(addressId), userId]);
  if (!rows[0]) throw new UserError('Vui lòng chọn địa chỉ giao hàng.');
  return rows[0].id;
}

// Tao don: don cha (orders) -> don con theo shop (suborders) -> dong hang (order_items)
// Lam trong 1 transaction: hoac thanh cong het, hoac huy het.
async function placeOrder(userId, body) {
  const { address_id, payment_method } = body;
  if (!PAYMENT_METHODS[payment_method]) throw new UserError('Vui lòng chọn phương thức thanh toán.');

  const conn = await pool.getConnection();
  try {
    await conn.beginTransaction();

    const addressId = await resolveAddress(conn, userId, address_id, body);

    const items = await cartService.loadItems(conn, userId, true);
    if (!items.length) throw new UserError('Giỏ hàng đang trống.');
    for (const i of items) {
      if (i.product_status !== 'active' || i.approval_status !== 'approved' || i.shop_status !== 'approved') {
        throw new UserError(`"${i.name}" hiện không còn được bán. Vui lòng xóa khỏi giỏ hàng.`);
      }
      if (i.quantity > i.stock_quantity) {
        throw new UserError(`"${i.name}" chỉ còn ${i.stock_quantity} sản phẩm trong kho. Vui lòng cập nhật giỏ hàng.`);
      }
    }

    const { groups, subtotal } = cartService.groupByShop(items);
    // Chuyen khoan QR: tien di thang vao tai khoan cua tung shop nen shop phai co tai khoan nhan tien
    if (payment_method === 'bank_transfer') {
      const missing = groups.filter((g) => !g.bank_ready).map((g) => g.shop_name);
      if (missing.length) {
        throw new UserError(`Cửa hàng ${missing.join(', ')} chưa hỗ trợ chuyển khoản. Vui lòng chọn thanh toán khi nhận hàng hoặc bỏ sản phẩm của shop này khỏi giỏ.`);
      }
    }
    const shippingFee = groups.length * SHIPPING_FEE_PER_SHOP;
    const total = subtotal + shippingFee;
    const orderCode = 'DH' + Date.now() + Math.floor(Math.random() * 90 + 10);

    const [orderRes] = await conn.query(
      `INSERT INTO orders (user_id, address_id, order_code, subtotal, shipping_fee, discount, total_amount)
       VALUES (?, ?, ?, ?, ?, 0, ?)`,
      [userId, addressId, orderCode, subtotal, shippingFee, total]);
    const orderId = orderRes.insertId;

    for (const g of groups) {
      const commissionAmount = Math.round((g.subtotal * g.commission_rate) / 100);
      const [subRes] = await conn.query(
        `INSERT INTO suborders (order_id, shop_id, subtotal, commission_rate, commission_amount)
         VALUES (?, ?, ?, ?, ?)`,
        [orderId, g.shop_id, g.subtotal, g.commission_rate, commissionAmount]);
      if (payment_method === 'bank_transfer') {
        // Moi shop co ma QR va so tien rieng: tien hang cua shop + phi van chuyen cua shop
        await conn.query('UPDATE suborders SET pay_code = ?, pay_amount = ? WHERE id = ?',
          [payCodeFor(subRes.insertId), g.subtotal + SHIPPING_FEE_PER_SHOP, subRes.insertId]);
      }

      for (const i of g.items) {
        const attrText = Object.values(i.attributes || {}).join(' / ');
        const nameSnapshot = (i.name + (attrText ? ' - ' + attrText : '')).slice(0, 255);
        await conn.query(
          `INSERT INTO order_items (suborder_id, variant_id, product_name_snapshot, unit_price, quantity, line_total)
           VALUES (?, ?, ?, ?, ?, ?)`,
          [subRes.insertId, i.variant_id, nameSnapshot, i.price, i.quantity, i.line_total]);
        await conn.query(
          'UPDATE product_variants SET stock_quantity = stock_quantity - ? WHERE id = ?',
          [i.quantity, i.variant_id]);
      }
    }

    await conn.query('INSERT INTO payments (order_id, method) VALUES (?, ?)', [orderId, payment_method]);
    await cartService.clear(conn, userId);

    await conn.commit();
    return orderId;
  } catch (err) {
    await conn.rollback();
    throw err;
  } finally {
    conn.release();
  }
}

const ORDER_TABS = ['pending', 'confirmed', 'shipping', 'completed', 'cancelled'];

// Danh sach don cua toi: loc theo trang thai don con, kem cac shop va san pham trong don
async function listOrders(userId, status) {
  const filter = ORDER_TABS.includes(status) ? status : '';
  const params = [userId];
  let where = 'o.user_id = ?';
  if (filter) {
    where += ' AND EXISTS (SELECT 1 FROM suborders x WHERE x.order_id = o.id AND x.status = ?)';
    params.push(filter);
  }
  const [orders] = await pool.query(`
    SELECT o.id, o.order_code, o.total_amount, o.created_at,
           pay.method, pay.status AS pay_status
    FROM orders o LEFT JOIN payments pay ON pay.order_id = o.id
    WHERE ${where} ORDER BY o.created_at DESC LIMIT 50`, params);

  if (orders.length) {
    const ids = orders.map((o) => o.id);
    const [subs] = await pool.query(`
      SELECT so.id, so.order_id, so.status, so.subtotal, s.shop_name, s.slug AS shop_slug
      FROM suborders so JOIN shops s ON s.id = so.shop_id
      WHERE so.order_id IN (?) ORDER BY so.id`, [ids]);
    const [items] = subs.length ? await pool.query(`
      SELECT oi.suborder_id, oi.product_name_snapshot, oi.unit_price, oi.quantity, oi.line_total,
             v.product_id, v.image_url
      FROM order_items oi JOIN product_variants v ON v.id = oi.variant_id
      WHERE oi.suborder_id IN (?)`, [subs.map((s) => s.id)]) : [[]];
    subs.forEach((s) => { s.items = items.filter((i) => i.suborder_id === s.id); });
    orders.forEach((o) => { o.subs = subs.filter((s) => s.order_id === o.id); });
  }

  // So don o tung tab
  const [cnt] = await pool.query(`
    SELECT so.status AS st, COUNT(DISTINCT so.order_id) AS n
    FROM suborders so JOIN orders o ON o.id = so.order_id
    WHERE o.user_id = ? GROUP BY so.status`, [userId]);
  const [[all]] = await pool.query('SELECT COUNT(*) AS n FROM orders WHERE user_id = ?', [userId]);
  const counts = { all: Number(all.n), pending: 0, confirmed: 0, shipping: 0, completed: 0, cancelled: 0 };
  cnt.forEach((r) => { counts[r.st] = Number(r.n); });
  return { orders, filter, counts };
}

// Chi tiet 1 don cua nguoi mua; tra ve null neu khong phai don cua ho
async function getOrder(userId, orderId) {
  const [orders] = await pool.query(`
    SELECT o.*, a.recipient_name, a.phone, a.street, a.ward, a.district, a.province,
           pay.method, pay.status AS pay_status
    FROM orders o
    JOIN addresses a ON a.id = o.address_id
    LEFT JOIN payments pay ON pay.order_id = o.id
    WHERE o.id = ? AND o.user_id = ?`, [orderId, userId]);
  const order = orders[0];
  if (!order) return null;

  const [subs] = await pool.query(`
    SELECT so.id, so.status, so.subtotal, so.pay_code, so.pay_amount, so.pay_status, so.paid_at,
           s.shop_name, s.slug AS shop_slug, sh.carrier, sh.tracking_number
    FROM suborders so
    JOIN shops s ON s.id = so.shop_id
    LEFT JOIN shipments sh ON sh.suborder_id = so.id
    WHERE so.order_id = ? ORDER BY so.id`, [order.id]);
  const [items] = await pool.query(`
    SELECT oi.*, v.product_id
    FROM order_items oi
    JOIN suborders so ON so.id = oi.suborder_id
    JOIN product_variants v ON v.id = oi.variant_id
    WHERE so.order_id = ?`, [order.id]);
  subs.forEach((s) => { s.items = items.filter((i) => i.suborder_id === s.id); });
  return { order, subs };
}

// Nguoi mua huy phan don cua 1 shop (chi khi shop chua xac nhan), hoan lai ton kho
async function cancelSuborder(userId, orderId, suborderId) {
  const conn = await pool.getConnection();
  try {
    await conn.beginTransaction();
    const [rows] = await conn.query(`
      SELECT so.id, so.status FROM suborders so JOIN orders o ON o.id = so.order_id
      WHERE so.id = ? AND so.order_id = ? AND o.user_id = ? FOR UPDATE`,
      [suborderId, orderId, userId]);
    if (!rows[0]) throw new UserError('Không tìm thấy đơn hàng.');
    if (rows[0].status !== 'pending') throw new UserError('Chỉ hủy được đơn khi shop chưa xác nhận.');
    await conn.query(
      `UPDATE product_variants v JOIN order_items oi ON oi.variant_id = v.id
       SET v.stock_quantity = v.stock_quantity + oi.quantity WHERE oi.suborder_id = ?`, [suborderId]);
    await conn.query("UPDATE suborders SET status = 'cancelled' WHERE id = ?", [suborderId]);
    await conn.commit();
  } catch (err) {
    await conn.rollback();
    throw err;
  } finally {
    conn.release();
  }
}

module.exports = { getCheckoutData, placeOrder, listOrders, getOrder, cancelSuborder };
