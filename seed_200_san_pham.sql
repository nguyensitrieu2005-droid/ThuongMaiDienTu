-- ============================================================================
-- 200 san pham mau cho du an Marketplace (kem bien the, ton kho, mo ta)
-- Moi cau lenh cach nhau bang mot dong trong, co the chay ca file hoac chay tung cau.
-- Yeu cau: da chay marketplace_schema.sql va database/migration_bank_qr.sql, co it nhat 1 cua hang.
-- File chay lai duoc nhieu lan (INSERT IGNORE theo slug va SKU, khong tao trung).
-- ============================================================================
SET NAMES utf8mb4;

USE marketplace_db;

-- Danh muc (bo qua neu da ton tai)
INSERT IGNORE INTO categories (name, slug, approval_status) VALUES
  ('Thời trang nam', 'thoi-trang-nam', 'approved'),
  ('Thời trang nữ', 'thoi-trang-nu', 'approved'),
  ('Phụ kiện điện thoại', 'phu-kien-dien-thoai', 'approved'),
  ('Thiết bị âm thanh', 'thiet-bi-am-thanh', 'approved'),
  ('Đồ gia dụng', 'do-gia-dung', 'approved'),
  ('Sách và văn phòng phẩm', 'sach-van-phong-pham', 'approved'),
  ('Giày dép', 'giay-dep', 'approved'),
  ('Túi xách và balo', 'tui-xach-va-balo', 'approved'),
  ('Làm đẹp và chăm sóc cá nhân', 'lam-dep-va-cham-soc-ca-nhan', 'approved'),
  ('Thể thao và dã ngoại', 'the-thao-va-da-ngoai', 'approved');

-- Dam bao cac danh muc dung cho san pham mau deu da duoc duyet
UPDATE categories SET approval_status = 'approved' WHERE slug IN ('thoi-trang-nam', 'thoi-trang-nu', 'phu-kien-dien-thoai', 'thiet-bi-am-thanh', 'do-gia-dung', 'sach-van-phong-pham', 'giay-dep', 'tui-xach-va-balo', 'lam-dep-va-cham-soc-ca-nhan', 'the-thao-va-da-ngoai');

-- ---------------- Thời trang nam (20 san pham) ----------------
INSERT IGNORE INTO products (shop_id, category_id, name, slug, description, brand, base_price, status, approval_status, reviewed_at, created_at) VALUES
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Áo thun nam cổ tròn basic', 'ao-thun-nam-co-tron-basic', 'Áo thun nam cổ tròn basic - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Giặt máy được, ít nhăn và giữ màu tốt sau nhiều lần giặt.', 'Urban Men', 149000, 'active', 'approved', NOW(), NOW() - INTERVAL 999 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Áo polo nam cá sấu', 'ao-polo-nam-ca-sau', 'Áo polo nam cá sấu - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Phù hợp đi làm, đi chơi và mặc hằng ngày.', 'Local Brand', 249000, 'active', 'approved', NOW(), NOW() - INTERVAL 998 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Áo sơ mi nam dài tay công sở', 'ao-so-mi-nam-dai-tay-cong-so', 'Áo sơ mi nam dài tay công sở - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Giặt máy được, ít nhăn và giữ màu tốt sau nhiều lần giặt.', 'Basic Wear', 299000, 'active', 'approved', NOW(), NOW() - INTERVAL 997 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Áo sơ mi nam caro flannel', 'ao-so-mi-nam-caro-flannel', 'Áo sơ mi nam caro flannel - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Phù hợp đi làm, đi chơi và mặc hằng ngày.', 'Urban Men', 279000, 'active', 'approved', NOW(), NOW() - INTERVAL 996 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Áo khoác bomber nam', 'ao-khoac-bomber-nam', 'Áo khoác bomber nam - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Giặt máy được, ít nhăn và giữ màu tốt sau nhiều lần giặt.', 'Local Brand', 459000, 'active', 'approved', NOW(), NOW() - INTERVAL 995 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Áo hoodie nam nỉ bông', 'ao-hoodie-nam-ni-bong', 'Áo hoodie nam nỉ bông - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Phù hợp đi làm, đi chơi và mặc hằng ngày.', 'Basic Wear', 389000, 'active', 'approved', NOW(), NOW() - INTERVAL 994 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Áo len nam cổ lọ', 'ao-len-nam-co-lo', 'Áo len nam cổ lọ - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Giặt máy được, ít nhăn và giữ màu tốt sau nhiều lần giặt.', 'Urban Men', 329000, 'active', 'approved', NOW(), NOW() - INTERVAL 993 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Áo ba lỗ nam thể thao', 'ao-ba-lo-nam-the-thao', 'Áo ba lỗ nam thể thao - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Phù hợp đi làm, đi chơi và mặc hằng ngày.', 'Local Brand', 99000, 'active', 'approved', NOW(), NOW() - INTERVAL 992 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Quần jean nam ống đứng', 'quan-jean-nam-ong-dung', 'Quần jean nam ống đứng - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Giặt máy được, ít nhăn và giữ màu tốt sau nhiều lần giặt.', 'Basic Wear', 399000, 'active', 'approved', NOW(), NOW() - INTERVAL 991 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Quần kaki nam slimfit', 'quan-kaki-nam-slimfit', 'Quần kaki nam slimfit - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Phù hợp đi làm, đi chơi và mặc hằng ngày.', 'Urban Men', 329000, 'active', 'approved', NOW(), NOW() - INTERVAL 990 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Quần short nam thun thể thao', 'quan-short-nam-thun-the-thao', 'Quần short nam thun thể thao - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Giặt máy được, ít nhăn và giữ màu tốt sau nhiều lần giặt.', 'Local Brand', 169000, 'active', 'approved', NOW(), NOW() - INTERVAL 989 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Quần jogger nam', 'quan-jogger-nam', 'Quần jogger nam - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Phù hợp đi làm, đi chơi và mặc hằng ngày.', 'Basic Wear', 259000, 'active', 'approved', NOW(), NOW() - INTERVAL 988 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Quần tây nam công sở', 'quan-tay-nam-cong-so', 'Quần tây nam công sở - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Giặt máy được, ít nhăn và giữ màu tốt sau nhiều lần giặt.', 'Urban Men', 359000, 'active', 'approved', NOW(), NOW() - INTERVAL 987 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Áo vest nam phong cách Hàn Quốc', 'ao-vest-nam-phong-cach-han-quoc', 'Áo vest nam phong cách Hàn Quốc - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Phù hợp đi làm, đi chơi và mặc hằng ngày.', 'Local Brand', 899000, 'active', 'approved', NOW(), NOW() - INTERVAL 986 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Áo khoác gió nam 2 lớp', 'ao-khoac-gio-nam-2-lop', 'Áo khoác gió nam 2 lớp - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Giặt máy được, ít nhăn và giữ màu tốt sau nhiều lần giặt.', 'Basic Wear', 349000, 'active', 'approved', NOW(), NOW() - INTERVAL 985 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Áo thun nam tay dài giữ nhiệt', 'ao-thun-nam-tay-dai-giu-nhiet', 'Áo thun nam tay dài giữ nhiệt - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Phù hợp đi làm, đi chơi và mặc hằng ngày.', 'Urban Men', 189000, 'active', 'approved', NOW(), NOW() - INTERVAL 984 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Bộ đồ ngủ nam cotton', 'bo-do-ngu-nam-cotton', 'Bộ đồ ngủ nam cotton - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Giặt máy được, ít nhăn và giữ màu tốt sau nhiều lần giặt.', 'Local Brand', 229000, 'active', 'approved', NOW(), NOW() - INTERVAL 983 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Quần lót nam boxer (hộp 3 chiếc)', 'quan-lot-nam-boxer-hop-3-chiec', 'Quần lót nam boxer (hộp 3 chiếc) - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Phù hợp đi làm, đi chơi và mặc hằng ngày.', 'Basic Wear', 149000, 'active', 'approved', NOW(), NOW() - INTERVAL 982 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Áo gile nam len', 'ao-gile-nam-len', 'Áo gile nam len - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Giặt máy được, ít nhăn và giữ màu tốt sau nhiều lần giặt.', 'Urban Men', 289000, 'active', 'approved', NOW(), NOW() - INTERVAL 981 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nam'), 'Áo khoác jean nam', 'ao-khoac-jean-nam', 'Áo khoác jean nam - Chất liệu thoáng mát, đường may chắc chắn, form dáng dễ phối đồ. Phù hợp đi làm, đi chơi và mặc hằng ngày.', 'Local Brand', 499000, 'active', 'approved', NOW(), NOW() - INTERVAL 980 SECOND);

-- Thời trang nam: bien the cua "Áo thun nam cổ tròn basic"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-thun-nam-co-tron-basic'), 'TFN-001-M-TRANG', '{"size": "M", "color": "trắng"}', 149000, 50),
  ((SELECT id FROM products WHERE slug = 'ao-thun-nam-co-tron-basic'), 'TFN-001-L-TRANG', '{"size": "L", "color": "trắng"}', 149000, 50),
  ((SELECT id FROM products WHERE slug = 'ao-thun-nam-co-tron-basic'), 'TFN-001-L-XANHNAVY', '{"size": "L", "color": "xanh navy"}', 149000, 80),
  ((SELECT id FROM products WHERE slug = 'ao-thun-nam-co-tron-basic'), 'TFN-001-XL-XANHNAVY', '{"size": "XL", "color": "xanh navy"}', 149000, 8);

-- Thời trang nam: bien the cua "Áo polo nam cá sấu"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-polo-nam-ca-sau'), 'TFN-002-M-XAM', '{"size": "M", "color": "xám"}', 249000, 60),
  ((SELECT id FROM products WHERE slug = 'ao-polo-nam-ca-sau'), 'TFN-002-L-XAM', '{"size": "L", "color": "xám"}', 249000, 50),
  ((SELECT id FROM products WHERE slug = 'ao-polo-nam-ca-sau'), 'TFN-002-L-BE', '{"size": "L", "color": "be"}', 249000, 30),
  ((SELECT id FROM products WHERE slug = 'ao-polo-nam-ca-sau'), 'TFN-002-XL-BE', '{"size": "XL", "color": "be"}', 249000, 120);

-- Thời trang nam: bien the cua "Áo sơ mi nam dài tay công sở"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-so-mi-nam-dai-tay-cong-so'), 'TFN-003-M-HONGPASTEL', '{"size": "M", "color": "hồng pastel"}', 299000, 120),
  ((SELECT id FROM products WHERE slug = 'ao-so-mi-nam-dai-tay-cong-so'), 'TFN-003-L-HONGPASTEL', '{"size": "L", "color": "hồng pastel"}', 299000, 60),
  ((SELECT id FROM products WHERE slug = 'ao-so-mi-nam-dai-tay-cong-so'), 'TFN-003-L-XANHREU', '{"size": "L", "color": "xanh rêu"}', 299000, 40),
  ((SELECT id FROM products WHERE slug = 'ao-so-mi-nam-dai-tay-cong-so'), 'TFN-003-XL-XANHREU', '{"size": "XL", "color": "xanh rêu"}', 299000, 15);

-- Thời trang nam: bien the cua "Áo sơ mi nam caro flannel"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-so-mi-nam-caro-flannel'), 'TFN-004-M-DEN', '{"size": "M", "color": "đen"}', 279000, 8),
  ((SELECT id FROM products WHERE slug = 'ao-so-mi-nam-caro-flannel'), 'TFN-004-L-DEN', '{"size": "L", "color": "đen"}', 279000, 8),
  ((SELECT id FROM products WHERE slug = 'ao-so-mi-nam-caro-flannel'), 'TFN-004-L-BE', '{"size": "L", "color": "be"}', 279000, 20),
  ((SELECT id FROM products WHERE slug = 'ao-so-mi-nam-caro-flannel'), 'TFN-004-XL-BE', '{"size": "XL", "color": "be"}', 279000, 8);

-- Thời trang nam: bien the cua "Áo khoác bomber nam"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-khoac-bomber-nam'), 'TFN-005-M-HONGPASTEL', '{"size": "M", "color": "hồng pastel"}', 459000, 80),
  ((SELECT id FROM products WHERE slug = 'ao-khoac-bomber-nam'), 'TFN-005-L-HONGPASTEL', '{"size": "L", "color": "hồng pastel"}', 459000, 40),
  ((SELECT id FROM products WHERE slug = 'ao-khoac-bomber-nam'), 'TFN-005-L-DEN', '{"size": "L", "color": "đen"}', 459000, 80),
  ((SELECT id FROM products WHERE slug = 'ao-khoac-bomber-nam'), 'TFN-005-XL-DEN', '{"size": "XL", "color": "đen"}', 459000, 25);

-- Thời trang nam: bien the cua "Áo hoodie nam nỉ bông"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-hoodie-nam-ni-bong'), 'TFN-006-M-XAM', '{"size": "M", "color": "xám"}', 389000, 20),
  ((SELECT id FROM products WHERE slug = 'ao-hoodie-nam-ni-bong'), 'TFN-006-L-XAM', '{"size": "L", "color": "xám"}', 389000, 25),
  ((SELECT id FROM products WHERE slug = 'ao-hoodie-nam-ni-bong'), 'TFN-006-L-HONGPASTEL', '{"size": "L", "color": "hồng pastel"}', 389000, 25),
  ((SELECT id FROM products WHERE slug = 'ao-hoodie-nam-ni-bong'), 'TFN-006-XL-HONGPASTEL', '{"size": "XL", "color": "hồng pastel"}', 389000, 120);

-- Thời trang nam: bien the cua "Áo len nam cổ lọ"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-len-nam-co-lo'), 'TFN-007-M-XANHREU', '{"size": "M", "color": "xanh rêu"}', 329000, 50),
  ((SELECT id FROM products WHERE slug = 'ao-len-nam-co-lo'), 'TFN-007-L-XANHREU', '{"size": "L", "color": "xanh rêu"}', 329000, 80),
  ((SELECT id FROM products WHERE slug = 'ao-len-nam-co-lo'), 'TFN-007-L-DODO', '{"size": "L", "color": "đỏ đô"}', 329000, 8),
  ((SELECT id FROM products WHERE slug = 'ao-len-nam-co-lo'), 'TFN-007-XL-DODO', '{"size": "XL", "color": "đỏ đô"}', 329000, 100);

-- Thời trang nam: bien the cua "Áo ba lỗ nam thể thao"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-ba-lo-nam-the-thao'), 'TFN-008-M-DODO', '{"size": "M", "color": "đỏ đô"}', 99000, 50),
  ((SELECT id FROM products WHERE slug = 'ao-ba-lo-nam-the-thao'), 'TFN-008-L-DODO', '{"size": "L", "color": "đỏ đô"}', 99000, 50),
  ((SELECT id FROM products WHERE slug = 'ao-ba-lo-nam-the-thao'), 'TFN-008-L-DEN', '{"size": "L", "color": "đen"}', 99000, 20),
  ((SELECT id FROM products WHERE slug = 'ao-ba-lo-nam-the-thao'), 'TFN-008-XL-DEN', '{"size": "XL", "color": "đen"}', 99000, 20);

-- Thời trang nam: bien the cua "Quần jean nam ống đứng"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'quan-jean-nam-ong-dung'), 'TFN-009-29-HONGPASTEL', '{"size": "29", "color": "hồng pastel"}', 399000, 80),
  ((SELECT id FROM products WHERE slug = 'quan-jean-nam-ong-dung'), 'TFN-009-30-HONGPASTEL', '{"size": "30", "color": "hồng pastel"}', 399000, 100),
  ((SELECT id FROM products WHERE slug = 'quan-jean-nam-ong-dung'), 'TFN-009-31-TRANG', '{"size": "31", "color": "trắng"}', 399000, 100),
  ((SELECT id FROM products WHERE slug = 'quan-jean-nam-ong-dung'), 'TFN-009-32-TRANG', '{"size": "32", "color": "trắng"}', 399000, 60);

-- Thời trang nam: bien the cua "Quần kaki nam slimfit"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'quan-kaki-nam-slimfit'), 'TFN-010-29-BE', '{"size": "29", "color": "be"}', 329000, 100),
  ((SELECT id FROM products WHERE slug = 'quan-kaki-nam-slimfit'), 'TFN-010-30-BE', '{"size": "30", "color": "be"}', 329000, 25),
  ((SELECT id FROM products WHERE slug = 'quan-kaki-nam-slimfit'), 'TFN-010-31-DEN', '{"size": "31", "color": "đen"}', 329000, 25),
  ((SELECT id FROM products WHERE slug = 'quan-kaki-nam-slimfit'), 'TFN-010-32-DEN', '{"size": "32", "color": "đen"}', 329000, 40);

-- Thời trang nam: bien the cua "Quần short nam thun thể thao"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'quan-short-nam-thun-the-thao'), 'TFN-011-M-XANHREU', '{"size": "M", "color": "xanh rêu"}', 169000, 30),
  ((SELECT id FROM products WHERE slug = 'quan-short-nam-thun-the-thao'), 'TFN-011-L-XANHREU', '{"size": "L", "color": "xanh rêu"}', 169000, 60),
  ((SELECT id FROM products WHERE slug = 'quan-short-nam-thun-the-thao'), 'TFN-011-L-DEN', '{"size": "L", "color": "đen"}', 169000, 50),
  ((SELECT id FROM products WHERE slug = 'quan-short-nam-thun-the-thao'), 'TFN-011-XL-DEN', '{"size": "XL", "color": "đen"}', 169000, 40);

-- Thời trang nam: bien the cua "Quần jogger nam"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'quan-jogger-nam'), 'TFN-012-29-TRANG', '{"size": "29", "color": "trắng"}', 259000, 50),
  ((SELECT id FROM products WHERE slug = 'quan-jogger-nam'), 'TFN-012-30-TRANG', '{"size": "30", "color": "trắng"}', 259000, 120),
  ((SELECT id FROM products WHERE slug = 'quan-jogger-nam'), 'TFN-012-31-XAM', '{"size": "31", "color": "xám"}', 259000, 120),
  ((SELECT id FROM products WHERE slug = 'quan-jogger-nam'), 'TFN-012-32-XAM', '{"size": "32", "color": "xám"}', 259000, 60);

-- Thời trang nam: bien the cua "Quần tây nam công sở"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'quan-tay-nam-cong-so'), 'TFN-013-29-HONGPASTEL', '{"size": "29", "color": "hồng pastel"}', 359000, 50),
  ((SELECT id FROM products WHERE slug = 'quan-tay-nam-cong-so'), 'TFN-013-30-HONGPASTEL', '{"size": "30", "color": "hồng pastel"}', 359000, 20),
  ((SELECT id FROM products WHERE slug = 'quan-tay-nam-cong-so'), 'TFN-013-31-XAM', '{"size": "31", "color": "xám"}', 359000, 30),
  ((SELECT id FROM products WHERE slug = 'quan-tay-nam-cong-so'), 'TFN-013-32-XAM', '{"size": "32", "color": "xám"}', 359000, 60);

-- Thời trang nam: bien the cua "Áo vest nam phong cách Hàn Quốc"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-vest-nam-phong-cach-han-quoc'), 'TFN-014-M-HONGPASTEL', '{"size": "M", "color": "hồng pastel"}', 899000, 50),
  ((SELECT id FROM products WHERE slug = 'ao-vest-nam-phong-cach-han-quoc'), 'TFN-014-L-HONGPASTEL', '{"size": "L", "color": "hồng pastel"}', 899000, 120),
  ((SELECT id FROM products WHERE slug = 'ao-vest-nam-phong-cach-han-quoc'), 'TFN-014-L-BE', '{"size": "L", "color": "be"}', 899000, 5),
  ((SELECT id FROM products WHERE slug = 'ao-vest-nam-phong-cach-han-quoc'), 'TFN-014-XL-BE', '{"size": "XL", "color": "be"}', 899000, 60);

-- Thời trang nam: bien the cua "Áo khoác gió nam 2 lớp"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-khoac-gio-nam-2-lop'), 'TFN-015-M-XAM', '{"size": "M", "color": "xám"}', 349000, 12),
  ((SELECT id FROM products WHERE slug = 'ao-khoac-gio-nam-2-lop'), 'TFN-015-L-XAM', '{"size": "L", "color": "xám"}', 349000, 5),
  ((SELECT id FROM products WHERE slug = 'ao-khoac-gio-nam-2-lop'), 'TFN-015-L-XANHREU', '{"size": "L", "color": "xanh rêu"}', 349000, 100),
  ((SELECT id FROM products WHERE slug = 'ao-khoac-gio-nam-2-lop'), 'TFN-015-XL-XANHREU', '{"size": "XL", "color": "xanh rêu"}', 349000, 50);

-- Thời trang nam: bien the cua "Áo thun nam tay dài giữ nhiệt"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-thun-nam-tay-dai-giu-nhiet'), 'TFN-016-M-TRANG', '{"size": "M", "color": "trắng"}', 189000, 60),
  ((SELECT id FROM products WHERE slug = 'ao-thun-nam-tay-dai-giu-nhiet'), 'TFN-016-L-TRANG', '{"size": "L", "color": "trắng"}', 189000, 30),
  ((SELECT id FROM products WHERE slug = 'ao-thun-nam-tay-dai-giu-nhiet'), 'TFN-016-L-DODO', '{"size": "L", "color": "đỏ đô"}', 189000, 40),
  ((SELECT id FROM products WHERE slug = 'ao-thun-nam-tay-dai-giu-nhiet'), 'TFN-016-XL-DODO', '{"size": "XL", "color": "đỏ đô"}', 189000, 12);

-- Thời trang nam: bien the cua "Bộ đồ ngủ nam cotton"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'bo-do-ngu-nam-cotton'), 'TFN-017-M-HONGPASTEL', '{"size": "M", "color": "hồng pastel"}', 229000, 8),
  ((SELECT id FROM products WHERE slug = 'bo-do-ngu-nam-cotton'), 'TFN-017-L-HONGPASTEL', '{"size": "L", "color": "hồng pastel"}', 229000, 80),
  ((SELECT id FROM products WHERE slug = 'bo-do-ngu-nam-cotton'), 'TFN-017-L-TRANG', '{"size": "L", "color": "trắng"}', 229000, 100),
  ((SELECT id FROM products WHERE slug = 'bo-do-ngu-nam-cotton'), 'TFN-017-XL-TRANG', '{"size": "XL", "color": "trắng"}', 229000, 40);

-- Thời trang nam: bien the cua "Quần lót nam boxer (hộp 3 chiếc)"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'quan-lot-nam-boxer-hop-3-chiec'), 'TFN-018-M-HONGPASTEL', '{"size": "M", "color": "hồng pastel"}', 149000, 50),
  ((SELECT id FROM products WHERE slug = 'quan-lot-nam-boxer-hop-3-chiec'), 'TFN-018-L-HONGPASTEL', '{"size": "L", "color": "hồng pastel"}', 149000, 20),
  ((SELECT id FROM products WHERE slug = 'quan-lot-nam-boxer-hop-3-chiec'), 'TFN-018-L-DODO', '{"size": "L", "color": "đỏ đô"}', 149000, 50),
  ((SELECT id FROM products WHERE slug = 'quan-lot-nam-boxer-hop-3-chiec'), 'TFN-018-XL-DODO', '{"size": "XL", "color": "đỏ đô"}', 149000, 30);

-- Thời trang nam: bien the cua "Áo gile nam len"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-gile-nam-len'), 'TFN-019-M-BE', '{"size": "M", "color": "be"}', 289000, 120),
  ((SELECT id FROM products WHERE slug = 'ao-gile-nam-len'), 'TFN-019-L-BE', '{"size": "L", "color": "be"}', 289000, 80),
  ((SELECT id FROM products WHERE slug = 'ao-gile-nam-len'), 'TFN-019-L-HONGPASTEL', '{"size": "L", "color": "hồng pastel"}', 289000, 50),
  ((SELECT id FROM products WHERE slug = 'ao-gile-nam-len'), 'TFN-019-XL-HONGPASTEL', '{"size": "XL", "color": "hồng pastel"}', 289000, 100);

-- Thời trang nam: bien the cua "Áo khoác jean nam"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-khoac-jean-nam'), 'TFN-020-M-HONGPASTEL', '{"size": "M", "color": "hồng pastel"}', 499000, 30),
  ((SELECT id FROM products WHERE slug = 'ao-khoac-jean-nam'), 'TFN-020-L-HONGPASTEL', '{"size": "L", "color": "hồng pastel"}', 499000, 30),
  ((SELECT id FROM products WHERE slug = 'ao-khoac-jean-nam'), 'TFN-020-L-XANHREU', '{"size": "L", "color": "xanh rêu"}', 499000, 15),
  ((SELECT id FROM products WHERE slug = 'ao-khoac-jean-nam'), 'TFN-020-XL-XANHREU', '{"size": "XL", "color": "xanh rêu"}', 499000, 20);

-- ---------------- Thời trang nữ (20 san pham) ----------------
INSERT IGNORE INTO products (shop_id, category_id, name, slug, description, brand, base_price, status, approval_status, reviewed_at, created_at) VALUES
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Áo thun nữ croptop', 'ao-thun-nu-croptop', 'Áo thun nữ croptop - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Đường may tỉ mỉ, màu sắc bền đẹp sau khi giặt.', 'Muse Studio', 129000, 'active', 'approved', NOW(), NOW() - INTERVAL 979 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Áo sơ mi nữ cổ tròn tay phồng', 'ao-so-mi-nu-co-tron-tay-phong', 'Áo sơ mi nữ cổ tròn tay phồng - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Thiết kế trẻ trung, tôn dáng, phù hợp đi làm và đi chơi.', 'Local Brand', 249000, 'active', 'approved', NOW(), NOW() - INTERVAL 978 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Áo kiểu nữ voan hoa', 'ao-kieu-nu-voan-hoa', 'Áo kiểu nữ voan hoa - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Đường may tỉ mỉ, màu sắc bền đẹp sau khi giặt.', 'Lady Basic', 219000, 'active', 'approved', NOW(), NOW() - INTERVAL 977 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Áo len nữ dáng rộng', 'ao-len-nu-dang-rong', 'Áo len nữ dáng rộng - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Thiết kế trẻ trung, tôn dáng, phù hợp đi làm và đi chơi.', 'Muse Studio', 299000, 'active', 'approved', NOW(), NOW() - INTERVAL 976 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Áo khoác cardigan nữ', 'ao-khoac-cardigan-nu', 'Áo khoác cardigan nữ - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Đường may tỉ mỉ, màu sắc bền đẹp sau khi giặt.', 'Local Brand', 329000, 'active', 'approved', NOW(), NOW() - INTERVAL 975 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Áo hoodie nữ form rộng', 'ao-hoodie-nu-form-rong', 'Áo hoodie nữ form rộng - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Thiết kế trẻ trung, tôn dáng, phù hợp đi làm và đi chơi.', 'Lady Basic', 359000, 'active', 'approved', NOW(), NOW() - INTERVAL 974 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Áo blazer nữ công sở', 'ao-blazer-nu-cong-so', 'Áo blazer nữ công sở - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Đường may tỉ mỉ, màu sắc bền đẹp sau khi giặt.', 'Muse Studio', 499000, 'active', 'approved', NOW(), NOW() - INTERVAL 973 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Áo hai dây nữ lụa', 'ao-hai-day-nu-lua', 'Áo hai dây nữ lụa - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Thiết kế trẻ trung, tôn dáng, phù hợp đi làm và đi chơi.', 'Local Brand', 159000, 'active', 'approved', NOW(), NOW() - INTERVAL 972 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Đầm midi họa tiết hoa nhí dáng xòe', 'dam-midi-hoa-tiet-hoa-nhi-dang-xoe', 'Đầm midi họa tiết hoa nhí dáng xòe - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Đường may tỉ mỉ, màu sắc bền đẹp sau khi giặt.', 'Lady Basic', 329000, 'active', 'approved', NOW(), NOW() - INTERVAL 971 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Đầm body dự tiệc', 'dam-body-du-tiec', 'Đầm body dự tiệc - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Thiết kế trẻ trung, tôn dáng, phù hợp đi làm và đi chơi.', 'Muse Studio', 459000, 'active', 'approved', NOW(), NOW() - INTERVAL 970 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Đầm suông cổ vuông', 'dam-suong-co-vuong', 'Đầm suông cổ vuông - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Đường may tỉ mỉ, màu sắc bền đẹp sau khi giặt.', 'Local Brand', 349000, 'active', 'approved', NOW(), NOW() - INTERVAL 969 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Chân váy chữ A', 'chan-vay-chu-a', 'Chân váy chữ A - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Thiết kế trẻ trung, tôn dáng, phù hợp đi làm và đi chơi.', 'Lady Basic', 229000, 'active', 'approved', NOW(), NOW() - INTERVAL 968 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Chân váy jean ngắn', 'chan-vay-jean-ngan', 'Chân váy jean ngắn - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Đường may tỉ mỉ, màu sắc bền đẹp sau khi giặt.', 'Muse Studio', 249000, 'active', 'approved', NOW(), NOW() - INTERVAL 967 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Quần jean nữ ống rộng', 'quan-jean-nu-ong-rong', 'Quần jean nữ ống rộng - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Thiết kế trẻ trung, tôn dáng, phù hợp đi làm và đi chơi.', 'Local Brand', 389000, 'active', 'approved', NOW(), NOW() - INTERVAL 966 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Quần culottes nữ', 'quan-culottes-nu', 'Quần culottes nữ - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Đường may tỉ mỉ, màu sắc bền đẹp sau khi giặt.', 'Lady Basic', 279000, 'active', 'approved', NOW(), NOW() - INTERVAL 965 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Quần legging nữ tập gym', 'quan-legging-nu-tap-gym', 'Quần legging nữ tập gym - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Thiết kế trẻ trung, tôn dáng, phù hợp đi làm và đi chơi.', 'Muse Studio', 199000, 'active', 'approved', NOW(), NOW() - INTERVAL 964 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Quần short nữ kaki', 'quan-short-nu-kaki', 'Quần short nữ kaki - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Đường may tỉ mỉ, màu sắc bền đẹp sau khi giặt.', 'Local Brand', 189000, 'active', 'approved', NOW(), NOW() - INTERVAL 963 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Set bộ nữ thể thao', 'set-bo-nu-the-thao', 'Set bộ nữ thể thao - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Thiết kế trẻ trung, tôn dáng, phù hợp đi làm và đi chơi.', 'Lady Basic', 399000, 'active', 'approved', NOW(), NOW() - INTERVAL 962 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Áo dài cách tân', 'ao-dai-cach-tan', 'Áo dài cách tân - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Đường may tỉ mỉ, màu sắc bền đẹp sau khi giặt.', 'Muse Studio', 599000, 'active', 'approved', NOW(), NOW() - INTERVAL 961 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thoi-trang-nu'), 'Đồ ngủ nữ lụa satin', 'do-ngu-nu-lua-satin', 'Đồ ngủ nữ lụa satin - Chất vải mềm mại, thoải mái khi mặc cả ngày, dễ phối với nhiều kiểu trang phục. Thiết kế trẻ trung, tôn dáng, phù hợp đi làm và đi chơi.', 'Local Brand', 289000, 'active', 'approved', NOW(), NOW() - INTERVAL 960 SECOND);

-- Thời trang nữ: bien the cua "Áo thun nữ croptop"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-thun-nu-croptop'), 'TFW-001-M-BE', '{"size": "M", "color": "be"}', 129000, 5),
  ((SELECT id FROM products WHERE slug = 'ao-thun-nu-croptop'), 'TFW-001-L-BE', '{"size": "L", "color": "be"}', 129000, 12),
  ((SELECT id FROM products WHERE slug = 'ao-thun-nu-croptop'), 'TFW-001-L-DEN', '{"size": "L", "color": "đen"}', 129000, 80),
  ((SELECT id FROM products WHERE slug = 'ao-thun-nu-croptop'), 'TFW-001-XL-DEN', '{"size": "XL", "color": "đen"}', 129000, 60);

-- Thời trang nữ: bien the cua "Áo sơ mi nữ cổ tròn tay phồng"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-so-mi-nu-co-tron-tay-phong'), 'TFW-002-M-HONGPASTEL', '{"size": "M", "color": "hồng pastel"}', 249000, 50),
  ((SELECT id FROM products WHERE slug = 'ao-so-mi-nu-co-tron-tay-phong'), 'TFW-002-L-HONGPASTEL', '{"size": "L", "color": "hồng pastel"}', 249000, 40),
  ((SELECT id FROM products WHERE slug = 'ao-so-mi-nu-co-tron-tay-phong'), 'TFW-002-L-XANHREU', '{"size": "L", "color": "xanh rêu"}', 249000, 25),
  ((SELECT id FROM products WHERE slug = 'ao-so-mi-nu-co-tron-tay-phong'), 'TFW-002-XL-XANHREU', '{"size": "XL", "color": "xanh rêu"}', 249000, 15);

-- Thời trang nữ: bien the cua "Áo kiểu nữ voan hoa"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-kieu-nu-voan-hoa'), 'TFW-003-M-BE', '{"size": "M", "color": "be"}', 219000, 40),
  ((SELECT id FROM products WHERE slug = 'ao-kieu-nu-voan-hoa'), 'TFW-003-L-BE', '{"size": "L", "color": "be"}', 219000, 40),
  ((SELECT id FROM products WHERE slug = 'ao-kieu-nu-voan-hoa'), 'TFW-003-L-DODO', '{"size": "L", "color": "đỏ đô"}', 219000, 50),
  ((SELECT id FROM products WHERE slug = 'ao-kieu-nu-voan-hoa'), 'TFW-003-XL-DODO', '{"size": "XL", "color": "đỏ đô"}', 219000, 120);

-- Thời trang nữ: bien the cua "Áo len nữ dáng rộng"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-len-nu-dang-rong'), 'TFW-004-M-HONGPASTEL', '{"size": "M", "color": "hồng pastel"}', 299000, 30),
  ((SELECT id FROM products WHERE slug = 'ao-len-nu-dang-rong'), 'TFW-004-L-HONGPASTEL', '{"size": "L", "color": "hồng pastel"}', 299000, 50),
  ((SELECT id FROM products WHERE slug = 'ao-len-nu-dang-rong'), 'TFW-004-L-XANHREU', '{"size": "L", "color": "xanh rêu"}', 299000, 80),
  ((SELECT id FROM products WHERE slug = 'ao-len-nu-dang-rong'), 'TFW-004-XL-XANHREU', '{"size": "XL", "color": "xanh rêu"}', 299000, 5);

-- Thời trang nữ: bien the cua "Áo khoác cardigan nữ"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-khoac-cardigan-nu'), 'TFW-005-M-BE', '{"size": "M", "color": "be"}', 329000, 40),
  ((SELECT id FROM products WHERE slug = 'ao-khoac-cardigan-nu'), 'TFW-005-L-BE', '{"size": "L", "color": "be"}', 329000, 120),
  ((SELECT id FROM products WHERE slug = 'ao-khoac-cardigan-nu'), 'TFW-005-L-XANHNAVY', '{"size": "L", "color": "xanh navy"}', 329000, 8),
  ((SELECT id FROM products WHERE slug = 'ao-khoac-cardigan-nu'), 'TFW-005-XL-XANHNAVY', '{"size": "XL", "color": "xanh navy"}', 329000, 40);

-- Thời trang nữ: bien the cua "Áo hoodie nữ form rộng"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-hoodie-nu-form-rong'), 'TFW-006-M-BE', '{"size": "M", "color": "be"}', 359000, 12),
  ((SELECT id FROM products WHERE slug = 'ao-hoodie-nu-form-rong'), 'TFW-006-L-BE', '{"size": "L", "color": "be"}', 359000, 30),
  ((SELECT id FROM products WHERE slug = 'ao-hoodie-nu-form-rong'), 'TFW-006-L-XAM', '{"size": "L", "color": "xám"}', 359000, 100),
  ((SELECT id FROM products WHERE slug = 'ao-hoodie-nu-form-rong'), 'TFW-006-XL-XAM', '{"size": "XL", "color": "xám"}', 359000, 40);

-- Thời trang nữ: bien the cua "Áo blazer nữ công sở"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-blazer-nu-cong-so'), 'TFW-007-M-TRANG', '{"size": "M", "color": "trắng"}', 499000, 20),
  ((SELECT id FROM products WHERE slug = 'ao-blazer-nu-cong-so'), 'TFW-007-L-TRANG', '{"size": "L", "color": "trắng"}', 499000, 40),
  ((SELECT id FROM products WHERE slug = 'ao-blazer-nu-cong-so'), 'TFW-007-L-DODO', '{"size": "L", "color": "đỏ đô"}', 499000, 25),
  ((SELECT id FROM products WHERE slug = 'ao-blazer-nu-cong-so'), 'TFW-007-XL-DODO', '{"size": "XL", "color": "đỏ đô"}', 499000, 8);

-- Thời trang nữ: bien the cua "Áo hai dây nữ lụa"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-hai-day-nu-lua'), 'TFW-008-M-XAM', '{"size": "M", "color": "xám"}', 159000, 30),
  ((SELECT id FROM products WHERE slug = 'ao-hai-day-nu-lua'), 'TFW-008-L-XAM', '{"size": "L", "color": "xám"}', 159000, 12),
  ((SELECT id FROM products WHERE slug = 'ao-hai-day-nu-lua'), 'TFW-008-L-DODO', '{"size": "L", "color": "đỏ đô"}', 159000, 40),
  ((SELECT id FROM products WHERE slug = 'ao-hai-day-nu-lua'), 'TFW-008-XL-DODO', '{"size": "XL", "color": "đỏ đô"}', 159000, 5);

-- Thời trang nữ: bien the cua "Đầm midi họa tiết hoa nhí dáng xòe"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'dam-midi-hoa-tiet-hoa-nhi-dang-xoe'), 'TFW-009-M-TRANG', '{"size": "M", "color": "trắng"}', 329000, 40),
  ((SELECT id FROM products WHERE slug = 'dam-midi-hoa-tiet-hoa-nhi-dang-xoe'), 'TFW-009-L-TRANG', '{"size": "L", "color": "trắng"}', 329000, 60),
  ((SELECT id FROM products WHERE slug = 'dam-midi-hoa-tiet-hoa-nhi-dang-xoe'), 'TFW-009-L-DEN', '{"size": "L", "color": "đen"}', 329000, 50),
  ((SELECT id FROM products WHERE slug = 'dam-midi-hoa-tiet-hoa-nhi-dang-xoe'), 'TFW-009-XL-DEN', '{"size": "XL", "color": "đen"}', 329000, 8);

-- Thời trang nữ: bien the cua "Đầm body dự tiệc"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'dam-body-du-tiec'), 'TFW-010-M-XAM', '{"size": "M", "color": "xám"}', 459000, 8),
  ((SELECT id FROM products WHERE slug = 'dam-body-du-tiec'), 'TFW-010-L-XAM', '{"size": "L", "color": "xám"}', 459000, 60),
  ((SELECT id FROM products WHERE slug = 'dam-body-du-tiec'), 'TFW-010-L-TRANG', '{"size": "L", "color": "trắng"}', 459000, 5),
  ((SELECT id FROM products WHERE slug = 'dam-body-du-tiec'), 'TFW-010-XL-TRANG', '{"size": "XL", "color": "trắng"}', 459000, 120);

-- Thời trang nữ: bien the cua "Đầm suông cổ vuông"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'dam-suong-co-vuong'), 'TFW-011-M-BE', '{"size": "M", "color": "be"}', 349000, 120),
  ((SELECT id FROM products WHERE slug = 'dam-suong-co-vuong'), 'TFW-011-L-BE', '{"size": "L", "color": "be"}', 349000, 80),
  ((SELECT id FROM products WHERE slug = 'dam-suong-co-vuong'), 'TFW-011-L-DODO', '{"size": "L", "color": "đỏ đô"}', 349000, 25),
  ((SELECT id FROM products WHERE slug = 'dam-suong-co-vuong'), 'TFW-011-XL-DODO', '{"size": "XL", "color": "đỏ đô"}', 349000, 12);

-- Thời trang nữ: bien the cua "Chân váy chữ A"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'chan-vay-chu-a'), 'TFW-012-M-DEN', '{"size": "M", "color": "đen"}', 229000, 80),
  ((SELECT id FROM products WHERE slug = 'chan-vay-chu-a'), 'TFW-012-L-DEN', '{"size": "L", "color": "đen"}', 229000, 60),
  ((SELECT id FROM products WHERE slug = 'chan-vay-chu-a'), 'TFW-012-L-XANHNAVY', '{"size": "L", "color": "xanh navy"}', 229000, 60),
  ((SELECT id FROM products WHERE slug = 'chan-vay-chu-a'), 'TFW-012-XL-XANHNAVY', '{"size": "XL", "color": "xanh navy"}', 229000, 120);

-- Thời trang nữ: bien the cua "Chân váy jean ngắn"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'chan-vay-jean-ngan'), 'TFW-013-M-HONGPASTEL', '{"size": "M", "color": "hồng pastel"}', 249000, 100),
  ((SELECT id FROM products WHERE slug = 'chan-vay-jean-ngan'), 'TFW-013-L-HONGPASTEL', '{"size": "L", "color": "hồng pastel"}', 249000, 12),
  ((SELECT id FROM products WHERE slug = 'chan-vay-jean-ngan'), 'TFW-013-L-DODO', '{"size": "L", "color": "đỏ đô"}', 249000, 50),
  ((SELECT id FROM products WHERE slug = 'chan-vay-jean-ngan'), 'TFW-013-XL-DODO', '{"size": "XL", "color": "đỏ đô"}', 249000, 15);

-- Thời trang nữ: bien the cua "Quần jean nữ ống rộng"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'quan-jean-nu-ong-rong'), 'TFW-014-29-HONGPASTEL', '{"size": "29", "color": "hồng pastel"}', 389000, 12),
  ((SELECT id FROM products WHERE slug = 'quan-jean-nu-ong-rong'), 'TFW-014-30-HONGPASTEL', '{"size": "30", "color": "hồng pastel"}', 389000, 60),
  ((SELECT id FROM products WHERE slug = 'quan-jean-nu-ong-rong'), 'TFW-014-31-BE', '{"size": "31", "color": "be"}', 389000, 100),
  ((SELECT id FROM products WHERE slug = 'quan-jean-nu-ong-rong'), 'TFW-014-32-BE', '{"size": "32", "color": "be"}', 389000, 50);

-- Thời trang nữ: bien the cua "Quần culottes nữ"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'quan-culottes-nu'), 'TFW-015-M-BE', '{"size": "M", "color": "be"}', 279000, 30),
  ((SELECT id FROM products WHERE slug = 'quan-culottes-nu'), 'TFW-015-L-BE', '{"size": "L", "color": "be"}', 279000, 80),
  ((SELECT id FROM products WHERE slug = 'quan-culottes-nu'), 'TFW-015-L-DEN', '{"size": "L", "color": "đen"}', 279000, 12),
  ((SELECT id FROM products WHERE slug = 'quan-culottes-nu'), 'TFW-015-XL-DEN', '{"size": "XL", "color": "đen"}', 279000, 12);

-- Thời trang nữ: bien the cua "Quần legging nữ tập gym"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'quan-legging-nu-tap-gym'), 'TFW-016-M-BE', '{"size": "M", "color": "be"}', 199000, 30),
  ((SELECT id FROM products WHERE slug = 'quan-legging-nu-tap-gym'), 'TFW-016-L-BE', '{"size": "L", "color": "be"}', 199000, 30),
  ((SELECT id FROM products WHERE slug = 'quan-legging-nu-tap-gym'), 'TFW-016-L-HONGPASTEL', '{"size": "L", "color": "hồng pastel"}', 199000, 120),
  ((SELECT id FROM products WHERE slug = 'quan-legging-nu-tap-gym'), 'TFW-016-XL-HONGPASTEL', '{"size": "XL", "color": "hồng pastel"}', 199000, 12);

-- Thời trang nữ: bien the cua "Quần short nữ kaki"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'quan-short-nu-kaki'), 'TFW-017-M-XAM', '{"size": "M", "color": "xám"}', 189000, 5),
  ((SELECT id FROM products WHERE slug = 'quan-short-nu-kaki'), 'TFW-017-L-XAM', '{"size": "L", "color": "xám"}', 189000, 8),
  ((SELECT id FROM products WHERE slug = 'quan-short-nu-kaki'), 'TFW-017-L-HONGPASTEL', '{"size": "L", "color": "hồng pastel"}', 189000, 30),
  ((SELECT id FROM products WHERE slug = 'quan-short-nu-kaki'), 'TFW-017-XL-HONGPASTEL', '{"size": "XL", "color": "hồng pastel"}', 189000, 8);

-- Thời trang nữ: bien the cua "Set bộ nữ thể thao"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'set-bo-nu-the-thao'), 'TFW-018-M-DEN', '{"size": "M", "color": "đen"}', 399000, 25),
  ((SELECT id FROM products WHERE slug = 'set-bo-nu-the-thao'), 'TFW-018-L-DEN', '{"size": "L", "color": "đen"}', 399000, 80),
  ((SELECT id FROM products WHERE slug = 'set-bo-nu-the-thao'), 'TFW-018-L-XANHREU', '{"size": "L", "color": "xanh rêu"}', 399000, 25),
  ((SELECT id FROM products WHERE slug = 'set-bo-nu-the-thao'), 'TFW-018-XL-XANHREU', '{"size": "XL", "color": "xanh rêu"}', 399000, 120);

-- Thời trang nữ: bien the cua "Áo dài cách tân"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-dai-cach-tan'), 'TFW-019-M-DEN', '{"size": "M", "color": "đen"}', 599000, 50),
  ((SELECT id FROM products WHERE slug = 'ao-dai-cach-tan'), 'TFW-019-L-DEN', '{"size": "L", "color": "đen"}', 599000, 40),
  ((SELECT id FROM products WHERE slug = 'ao-dai-cach-tan'), 'TFW-019-L-HONGPASTEL', '{"size": "L", "color": "hồng pastel"}', 599000, 25),
  ((SELECT id FROM products WHERE slug = 'ao-dai-cach-tan'), 'TFW-019-XL-HONGPASTEL', '{"size": "XL", "color": "hồng pastel"}', 599000, 80);

-- Thời trang nữ: bien the cua "Đồ ngủ nữ lụa satin"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'do-ngu-nu-lua-satin'), 'TFW-020-M-BE', '{"size": "M", "color": "be"}', 289000, 25),
  ((SELECT id FROM products WHERE slug = 'do-ngu-nu-lua-satin'), 'TFW-020-L-BE', '{"size": "L", "color": "be"}', 289000, 8),
  ((SELECT id FROM products WHERE slug = 'do-ngu-nu-lua-satin'), 'TFW-020-L-XAM', '{"size": "L", "color": "xám"}', 289000, 40),
  ((SELECT id FROM products WHERE slug = 'do-ngu-nu-lua-satin'), 'TFW-020-XL-XAM', '{"size": "XL", "color": "xám"}', 289000, 40);

-- ---------------- Phụ kiện điện thoại (20 san pham) ----------------
INSERT IGNORE INTO products (shop_id, category_id, name, slug, description, brand, base_price, status, approval_status, reviewed_at, created_at) VALUES
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Ốp lưng iPhone trong suốt chống sốc', 'op-lung-iphone-trong-suot-chong-soc', 'Ốp lưng iPhone trong suốt chống sốc - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Bảo hành đổi mới trong 7 ngày nếu lỗi do nhà sản xuất.', 'Mobi Plus', 99000, 'active', 'approved', NOW(), NOW() - INTERVAL 959 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Ốp lưng Samsung silicon dẻo', 'op-lung-samsung-silicon-deo', 'Ốp lưng Samsung silicon dẻo - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Sản phẩm bền bỉ, dễ sử dụng, phù hợp mang theo hằng ngày.', 'Aura Tech', 89000, 'active', 'approved', NOW(), NOW() - INTERVAL 958 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Kính cường lực full màn hình', 'kinh-cuong-luc-full-man-hinh', 'Kính cường lực full màn hình - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Bảo hành đổi mới trong 7 ngày nếu lỗi do nhà sản xuất.', 'TechGo', 79000, 'active', 'approved', NOW(), NOW() - INTERVAL 957 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Cáp sạc Type-C bọc dù 1m', 'cap-sac-type-c-boc-du-1m', 'Cáp sạc Type-C bọc dù 1m - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Sản phẩm bền bỉ, dễ sử dụng, phù hợp mang theo hằng ngày.', 'Mobi Plus', 79000, 'active', 'approved', NOW(), NOW() - INTERVAL 956 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Cáp sạc Lightning bọc dù', 'cap-sac-lightning-boc-du', 'Cáp sạc Lightning bọc dù - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Bảo hành đổi mới trong 7 ngày nếu lỗi do nhà sản xuất.', 'Aura Tech', 119000, 'active', 'approved', NOW(), NOW() - INTERVAL 955 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Củ sạc nhanh 20W', 'cu-sac-nhanh-20w', 'Củ sạc nhanh 20W - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Sản phẩm bền bỉ, dễ sử dụng, phù hợp mang theo hằng ngày.', 'TechGo', 199000, 'active', 'approved', NOW(), NOW() - INTERVAL 954 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Củ sạc nhanh 65W GaN', 'cu-sac-nhanh-65w-gan', 'Củ sạc nhanh 65W GaN - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Bảo hành đổi mới trong 7 ngày nếu lỗi do nhà sản xuất.', 'Mobi Plus', 459000, 'active', 'approved', NOW(), NOW() - INTERVAL 953 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Sạc dự phòng 10000mAh', 'sac-du-phong-10000mah', 'Sạc dự phòng 10000mAh - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Sản phẩm bền bỉ, dễ sử dụng, phù hợp mang theo hằng ngày.', 'Aura Tech', 349000, 'active', 'approved', NOW(), NOW() - INTERVAL 952 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Sạc dự phòng 20000mAh', 'sac-du-phong-20000mah', 'Sạc dự phòng 20000mAh - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Bảo hành đổi mới trong 7 ngày nếu lỗi do nhà sản xuất.', 'TechGo', 549000, 'active', 'approved', NOW(), NOW() - INTERVAL 951 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Sạc không dây 15W', 'sac-khong-day-15w', 'Sạc không dây 15W - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Sản phẩm bền bỉ, dễ sử dụng, phù hợp mang theo hằng ngày.', 'Mobi Plus', 299000, 'active', 'approved', NOW(), NOW() - INTERVAL 950 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Giá đỡ điện thoại để bàn', 'gia-do-dien-thoai-de-ban', 'Giá đỡ điện thoại để bàn - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Bảo hành đổi mới trong 7 ngày nếu lỗi do nhà sản xuất.', 'Aura Tech', 129000, 'active', 'approved', NOW(), NOW() - INTERVAL 949 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Giá đỡ điện thoại trên ô tô', 'gia-do-dien-thoai-tren-o-to', 'Giá đỡ điện thoại trên ô tô - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Sản phẩm bền bỉ, dễ sử dụng, phù hợp mang theo hằng ngày.', 'TechGo', 169000, 'active', 'approved', NOW(), NOW() - INTERVAL 948 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Gậy chụp ảnh tripod Bluetooth', 'gay-chup-anh-tripod-bluetooth', 'Gậy chụp ảnh tripod Bluetooth - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Bảo hành đổi mới trong 7 ngày nếu lỗi do nhà sản xuất.', 'Mobi Plus', 249000, 'active', 'approved', NOW(), NOW() - INTERVAL 947 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Móc dán lưng điện thoại', 'moc-dan-lung-dien-thoai', 'Móc dán lưng điện thoại - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Sản phẩm bền bỉ, dễ sử dụng, phù hợp mang theo hằng ngày.', 'Aura Tech', 59000, 'active', 'approved', NOW(), NOW() - INTERVAL 946 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Dây đeo điện thoại chéo người', 'day-deo-dien-thoai-cheo-nguoi', 'Dây đeo điện thoại chéo người - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Bảo hành đổi mới trong 7 ngày nếu lỗi do nhà sản xuất.', 'TechGo', 89000, 'active', 'approved', NOW(), NOW() - INTERVAL 945 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Túi chống nước điện thoại', 'tui-chong-nuoc-dien-thoai', 'Túi chống nước điện thoại - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Sản phẩm bền bỉ, dễ sử dụng, phù hợp mang theo hằng ngày.', 'Mobi Plus', 69000, 'active', 'approved', NOW(), NOW() - INTERVAL 944 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Hub chuyển Type-C đa cổng', 'hub-chuyen-type-c-da-cong', 'Hub chuyển Type-C đa cổng - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Bảo hành đổi mới trong 7 ngày nếu lỗi do nhà sản xuất.', 'Aura Tech', 389000, 'active', 'approved', NOW(), NOW() - INTERVAL 943 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Thẻ nhớ microSD 64GB', 'the-nho-microsd-64gb', 'Thẻ nhớ microSD 64GB - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Sản phẩm bền bỉ, dễ sử dụng, phù hợp mang theo hằng ngày.', 'TechGo', 159000, 'active', 'approved', NOW(), NOW() - INTERVAL 942 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Đầu đọc thẻ nhớ OTG', 'dau-doc-the-nho-otg', 'Đầu đọc thẻ nhớ OTG - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Bảo hành đổi mới trong 7 ngày nếu lỗi do nhà sản xuất.', 'Mobi Plus', 99000, 'active', 'approved', NOW(), NOW() - INTERVAL 941 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'phu-kien-dien-thoai'), 'Miếng dán camera điện thoại', 'mieng-dan-camera-dien-thoai', 'Miếng dán camera điện thoại - Thiết kế gọn nhẹ, chất lượng ổn định, tương thích với hầu hết các dòng điện thoại phổ biến. Sản phẩm bền bỉ, dễ sử dụng, phù hợp mang theo hằng ngày.', 'Aura Tech', 49000, 'active', 'approved', NOW(), NOW() - INTERVAL 940 SECOND);

-- Phụ kiện điện thoại: bien the cua "Ốp lưng iPhone trong suốt chống sốc"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'op-lung-iphone-trong-suot-chong-soc'), 'PKD-001-IPHONE14', '{"model": "iPhone 14"}', 99000, 40),
  ((SELECT id FROM products WHERE slug = 'op-lung-iphone-trong-suot-chong-soc'), 'PKD-001-SAMSUNGA54', '{"model": "Samsung A54"}', 99000, 60),
  ((SELECT id FROM products WHERE slug = 'op-lung-iphone-trong-suot-chong-soc'), 'PKD-001-SAMSUNGS24', '{"model": "Samsung S24"}', 99000, 15);

-- Phụ kiện điện thoại: bien the cua "Ốp lưng Samsung silicon dẻo"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'op-lung-samsung-silicon-deo'), 'PKD-002-SAMSUNGA54', '{"model": "Samsung A54"}', 89000, 80),
  ((SELECT id FROM products WHERE slug = 'op-lung-samsung-silicon-deo'), 'PKD-002-IPHONE15', '{"model": "iPhone 15"}', 89000, 12),
  ((SELECT id FROM products WHERE slug = 'op-lung-samsung-silicon-deo'), 'PKD-002-SAMSUNGS24', '{"model": "Samsung S24"}', 89000, 5);

-- Phụ kiện điện thoại: bien the cua "Kính cường lực full màn hình"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'kinh-cuong-luc-full-man-hinh'), 'PKD-003-IPHONE14', '{"model": "iPhone 14"}', 79000, 12),
  ((SELECT id FROM products WHERE slug = 'kinh-cuong-luc-full-man-hinh'), 'PKD-003-SAMSUNGA54', '{"model": "Samsung A54"}', 79000, 80),
  ((SELECT id FROM products WHERE slug = 'kinh-cuong-luc-full-man-hinh'), 'PKD-003-IPHONE15', '{"model": "iPhone 15"}', 79000, 50);

-- Phụ kiện điện thoại: bien the cua "Cáp sạc Type-C bọc dù 1m"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'cap-sac-type-c-boc-du-1m'), 'PKD-004-1M', '{"length": "1m"}', 79000, 50),
  ((SELECT id FROM products WHERE slug = 'cap-sac-type-c-boc-du-1m'), 'PKD-004-2M', '{"length": "2m"}', 111000, 12);

-- Phụ kiện điện thoại: bien the cua "Cáp sạc Lightning bọc dù"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'cap-sac-lightning-boc-du'), 'PKD-005-1M', '{"length": "1m"}', 119000, 12),
  ((SELECT id FROM products WHERE slug = 'cap-sac-lightning-boc-du'), 'PKD-005-2M', '{"length": "2m"}', 167000, 30);

-- Phụ kiện điện thoại: bien the cua "Củ sạc nhanh 20W"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'cu-sac-nhanh-20w'), 'PKD-006-BE', '{"color": "be"}', 199000, 50),
  ((SELECT id FROM products WHERE slug = 'cu-sac-nhanh-20w'), 'PKD-006-XAM', '{"color": "xám"}', 199000, 30);

-- Phụ kiện điện thoại: bien the cua "Củ sạc nhanh 65W GaN"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'cu-sac-nhanh-65w-gan'), 'PKD-007-TRANG', '{"color": "trắng"}', 459000, 20),
  ((SELECT id FROM products WHERE slug = 'cu-sac-nhanh-65w-gan'), 'PKD-007-XAM', '{"color": "xám"}', 459000, 12);

-- Phụ kiện điện thoại: bien the cua "Sạc dự phòng 10000mAh"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'sac-du-phong-10000mah'), 'PKD-008-DODO', '{"color": "đỏ đô"}', 349000, 20),
  ((SELECT id FROM products WHERE slug = 'sac-du-phong-10000mah'), 'PKD-008-TRANG', '{"color": "trắng"}', 349000, 40);

-- Phụ kiện điện thoại: bien the cua "Sạc dự phòng 20000mAh"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'sac-du-phong-20000mah'), 'PKD-009-HONGPASTEL', '{"color": "hồng pastel"}', 549000, 30),
  ((SELECT id FROM products WHERE slug = 'sac-du-phong-20000mah'), 'PKD-009-XANHREU', '{"color": "xanh rêu"}', 549000, 20);

-- Phụ kiện điện thoại: bien the cua "Sạc không dây 15W"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'sac-khong-day-15w'), 'PKD-010-HONGPASTEL', '{"color": "hồng pastel"}', 299000, 25),
  ((SELECT id FROM products WHERE slug = 'sac-khong-day-15w'), 'PKD-010-TRANG', '{"color": "trắng"}', 299000, 50);

-- Phụ kiện điện thoại: bien the cua "Giá đỡ điện thoại để bàn"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'gia-do-dien-thoai-de-ban'), 'PKD-011-HONGPASTEL', '{"color": "hồng pastel"}', 129000, 8),
  ((SELECT id FROM products WHERE slug = 'gia-do-dien-thoai-de-ban'), 'PKD-011-XAM', '{"color": "xám"}', 129000, 50);

-- Phụ kiện điện thoại: bien the cua "Giá đỡ điện thoại trên ô tô"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'gia-do-dien-thoai-tren-o-to'), 'PKD-012-BE', '{"color": "be"}', 169000, 8),
  ((SELECT id FROM products WHERE slug = 'gia-do-dien-thoai-tren-o-to'), 'PKD-012-XANHREU', '{"color": "xanh rêu"}', 169000, 15);

-- Phụ kiện điện thoại: bien the cua "Gậy chụp ảnh tripod Bluetooth"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'gay-chup-anh-tripod-bluetooth'), 'PKD-013-XAM', '{"color": "xám"}', 249000, 8),
  ((SELECT id FROM products WHERE slug = 'gay-chup-anh-tripod-bluetooth'), 'PKD-013-DEN', '{"color": "đen"}', 249000, 40);

-- Phụ kiện điện thoại: bien the cua "Móc dán lưng điện thoại"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'moc-dan-lung-dien-thoai'), 'PKD-014-DODO', '{"color": "đỏ đô"}', 59000, 50),
  ((SELECT id FROM products WHERE slug = 'moc-dan-lung-dien-thoai'), 'PKD-014-XAM', '{"color": "xám"}', 59000, 120);

-- Phụ kiện điện thoại: bien the cua "Dây đeo điện thoại chéo người"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'day-deo-dien-thoai-cheo-nguoi'), 'PKD-015-XANHNAVY', '{"color": "xanh navy"}', 89000, 25),
  ((SELECT id FROM products WHERE slug = 'day-deo-dien-thoai-cheo-nguoi'), 'PKD-015-DEN', '{"color": "đen"}', 89000, 12);

-- Phụ kiện điện thoại: bien the cua "Túi chống nước điện thoại"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tui-chong-nuoc-dien-thoai'), 'PKD-016-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 69000, 80);

-- Phụ kiện điện thoại: bien the cua "Hub chuyển Type-C đa cổng"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'hub-chuyen-type-c-da-cong'), 'PKD-017-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 389000, 60);

-- Phụ kiện điện thoại: bien the cua "Thẻ nhớ microSD 64GB"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'the-nho-microsd-64gb'), 'PKD-018-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 159000, 120);

-- Phụ kiện điện thoại: bien the cua "Đầu đọc thẻ nhớ OTG"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'dau-doc-the-nho-otg'), 'PKD-019-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 99000, 20);

-- Phụ kiện điện thoại: bien the cua "Miếng dán camera điện thoại"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'mieng-dan-camera-dien-thoai'), 'PKD-020-IPHONE14', '{"model": "iPhone 14"}', 49000, 8),
  ((SELECT id FROM products WHERE slug = 'mieng-dan-camera-dien-thoai'), 'PKD-020-IPHONE15', '{"model": "iPhone 15"}', 49000, 30),
  ((SELECT id FROM products WHERE slug = 'mieng-dan-camera-dien-thoai'), 'PKD-020-SAMSUNGA54', '{"model": "Samsung A54"}', 49000, 12);

-- ---------------- Thiết bị âm thanh (20 san pham) ----------------
INSERT IGNORE INTO products (shop_id, category_id, name, slug, description, brand, base_price, status, approval_status, reviewed_at, created_at) VALUES
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Tai nghe Bluetooth TWS chống ồn', 'tai-nghe-bluetooth-tws-chong-on', 'Tai nghe Bluetooth TWS chống ồn - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Bảo hành 6 tháng, hỗ trợ đổi trả trong 7 ngày nếu lỗi.', 'Aura Audio', 599000, 'active', 'approved', NOW(), NOW() - INTERVAL 939 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Tai nghe Bluetooth TWS cơ bản', 'tai-nghe-bluetooth-tws-co-ban', 'Tai nghe Bluetooth TWS cơ bản - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Thiết kế nhỏ gọn, pin dùng lâu, phù hợp nghe nhạc, học tập và giải trí.', 'BeatLab', 349000, 'active', 'approved', NOW(), NOW() - INTERVAL 938 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Tai nghe chụp tai không dây', 'tai-nghe-chup-tai-khong-day', 'Tai nghe chụp tai không dây - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Bảo hành 6 tháng, hỗ trợ đổi trả trong 7 ngày nếu lỗi.', 'SoundMax', 799000, 'active', 'approved', NOW(), NOW() - INTERVAL 937 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Tai nghe có dây in-ear', 'tai-nghe-co-day-in-ear', 'Tai nghe có dây in-ear - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Thiết kế nhỏ gọn, pin dùng lâu, phù hợp nghe nhạc, học tập và giải trí.', 'Aura Audio', 129000, 'active', 'approved', NOW(), NOW() - INTERVAL 936 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Tai nghe gaming có mic', 'tai-nghe-gaming-co-mic', 'Tai nghe gaming có mic - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Bảo hành 6 tháng, hỗ trợ đổi trả trong 7 ngày nếu lỗi.', 'BeatLab', 449000, 'active', 'approved', NOW(), NOW() - INTERVAL 935 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Tai nghe thể thao quàng cổ', 'tai-nghe-the-thao-quang-co', 'Tai nghe thể thao quàng cổ - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Thiết kế nhỏ gọn, pin dùng lâu, phù hợp nghe nhạc, học tập và giải trí.', 'SoundMax', 299000, 'active', 'approved', NOW(), NOW() - INTERVAL 934 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Loa Bluetooth mini', 'loa-bluetooth-mini', 'Loa Bluetooth mini - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Bảo hành 6 tháng, hỗ trợ đổi trả trong 7 ngày nếu lỗi.', 'Aura Audio', 299000, 'active', 'approved', NOW(), NOW() - INTERVAL 933 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Loa Bluetooth chống nước', 'loa-bluetooth-chong-nuoc', 'Loa Bluetooth chống nước - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Thiết kế nhỏ gọn, pin dùng lâu, phù hợp nghe nhạc, học tập và giải trí.', 'BeatLab', 549000, 'active', 'approved', NOW(), NOW() - INTERVAL 932 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Loa vi tính 2.1', 'loa-vi-tinh-2-1', 'Loa vi tính 2.1 - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Bảo hành 6 tháng, hỗ trợ đổi trả trong 7 ngày nếu lỗi.', 'SoundMax', 799000, 'active', 'approved', NOW(), NOW() - INTERVAL 931 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Loa kéo karaoke di động', 'loa-keo-karaoke-di-dong', 'Loa kéo karaoke di động - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Thiết kế nhỏ gọn, pin dùng lâu, phù hợp nghe nhạc, học tập và giải trí.', 'Aura Audio', 1490000, 'active', 'approved', NOW(), NOW() - INTERVAL 930 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Micro thu âm USB', 'micro-thu-am-usb', 'Micro thu âm USB - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Bảo hành 6 tháng, hỗ trợ đổi trả trong 7 ngày nếu lỗi.', 'BeatLab', 699000, 'active', 'approved', NOW(), NOW() - INTERVAL 929 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Micro không dây cài áo', 'micro-khong-day-cai-ao', 'Micro không dây cài áo - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Thiết kế nhỏ gọn, pin dùng lâu, phù hợp nghe nhạc, học tập và giải trí.', 'SoundMax', 899000, 'active', 'approved', NOW(), NOW() - INTERVAL 928 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Soundbar TV 2.0', 'soundbar-tv-2-0', 'Soundbar TV 2.0 - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Bảo hành 6 tháng, hỗ trợ đổi trả trong 7 ngày nếu lỗi.', 'Aura Audio', 1290000, 'active', 'approved', NOW(), NOW() - INTERVAL 927 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Bộ chia cổng tai nghe', 'bo-chia-cong-tai-nghe', 'Bộ chia cổng tai nghe - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Thiết kế nhỏ gọn, pin dùng lâu, phù hợp nghe nhạc, học tập và giải trí.', 'BeatLab', 59000, 'active', 'approved', NOW(), NOW() - INTERVAL 926 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Dây cáp Aux 3.5mm', 'day-cap-aux-3-5mm', 'Dây cáp Aux 3.5mm - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Bảo hành 6 tháng, hỗ trợ đổi trả trong 7 ngày nếu lỗi.', 'SoundMax', 49000, 'active', 'approved', NOW(), NOW() - INTERVAL 925 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Đầu thu Bluetooth cho loa', 'dau-thu-bluetooth-cho-loa', 'Đầu thu Bluetooth cho loa - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Thiết kế nhỏ gọn, pin dùng lâu, phù hợp nghe nhạc, học tập và giải trí.', 'Aura Audio', 199000, 'active', 'approved', NOW(), NOW() - INTERVAL 924 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Giá treo loa treo tường', 'gia-treo-loa-treo-tuong', 'Giá treo loa treo tường - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Bảo hành 6 tháng, hỗ trợ đổi trả trong 7 ngày nếu lỗi.', 'BeatLab', 149000, 'active', 'approved', NOW(), NOW() - INTERVAL 923 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Đệm tai nghe thay thế', 'dem-tai-nghe-thay-the', 'Đệm tai nghe thay thế - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Thiết kế nhỏ gọn, pin dùng lâu, phù hợp nghe nhạc, học tập và giải trí.', 'SoundMax', 79000, 'active', 'approved', NOW(), NOW() - INTERVAL 922 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Amply mini Bluetooth', 'amply-mini-bluetooth', 'Amply mini Bluetooth - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Bảo hành 6 tháng, hỗ trợ đổi trả trong 7 ngày nếu lỗi.', 'Aura Audio', 1190000, 'active', 'approved', NOW(), NOW() - INTERVAL 921 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'thiet-bi-am-thanh'), 'Loa thanh để bàn gaming', 'loa-thanh-de-ban-gaming', 'Loa thanh để bàn gaming - Âm thanh rõ ràng, âm bass chắc, kết nối ổn định và dễ sử dụng. Thiết kế nhỏ gọn, pin dùng lâu, phù hợp nghe nhạc, học tập và giải trí.', 'BeatLab', 649000, 'active', 'approved', NOW(), NOW() - INTERVAL 920 SECOND);

-- Thiết bị âm thanh: bien the cua "Tai nghe Bluetooth TWS chống ồn"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tai-nghe-bluetooth-tws-chong-on'), 'AMT-001-TRANG', '{"color": "trắng"}', 599000, 5),
  ((SELECT id FROM products WHERE slug = 'tai-nghe-bluetooth-tws-chong-on'), 'AMT-001-DODO', '{"color": "đỏ đô"}', 599000, 120);

-- Thiết bị âm thanh: bien the cua "Tai nghe Bluetooth TWS cơ bản"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tai-nghe-bluetooth-tws-co-ban'), 'AMT-002-DODO', '{"color": "đỏ đô"}', 349000, 120),
  ((SELECT id FROM products WHERE slug = 'tai-nghe-bluetooth-tws-co-ban'), 'AMT-002-HONGPASTEL', '{"color": "hồng pastel"}', 349000, 12);

-- Thiết bị âm thanh: bien the cua "Tai nghe chụp tai không dây"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tai-nghe-chup-tai-khong-day'), 'AMT-003-TRANG', '{"color": "trắng"}', 799000, 25),
  ((SELECT id FROM products WHERE slug = 'tai-nghe-chup-tai-khong-day'), 'AMT-003-BE', '{"color": "be"}', 799000, 20);

-- Thiết bị âm thanh: bien the cua "Tai nghe có dây in-ear"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tai-nghe-co-day-in-ear'), 'AMT-004-TRANG', '{"color": "trắng"}', 129000, 25),
  ((SELECT id FROM products WHERE slug = 'tai-nghe-co-day-in-ear'), 'AMT-004-XANHNAVY', '{"color": "xanh navy"}', 129000, 12);

-- Thiết bị âm thanh: bien the cua "Tai nghe gaming có mic"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tai-nghe-gaming-co-mic'), 'AMT-005-BE', '{"color": "be"}', 449000, 8),
  ((SELECT id FROM products WHERE slug = 'tai-nghe-gaming-co-mic'), 'AMT-005-XANHNAVY', '{"color": "xanh navy"}', 449000, 5);

-- Thiết bị âm thanh: bien the cua "Tai nghe thể thao quàng cổ"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tai-nghe-the-thao-quang-co'), 'AMT-006-XANHREU', '{"color": "xanh rêu"}', 299000, 120),
  ((SELECT id FROM products WHERE slug = 'tai-nghe-the-thao-quang-co'), 'AMT-006-HONGPASTEL', '{"color": "hồng pastel"}', 299000, 20);

-- Thiết bị âm thanh: bien the cua "Loa Bluetooth mini"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'loa-bluetooth-mini'), 'AMT-007-XANHREU', '{"color": "xanh rêu"}', 299000, 5),
  ((SELECT id FROM products WHERE slug = 'loa-bluetooth-mini'), 'AMT-007-DEN', '{"color": "đen"}', 299000, 8);

-- Thiết bị âm thanh: bien the cua "Loa Bluetooth chống nước"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'loa-bluetooth-chong-nuoc'), 'AMT-008-XAM', '{"color": "xám"}', 549000, 20),
  ((SELECT id FROM products WHERE slug = 'loa-bluetooth-chong-nuoc'), 'AMT-008-DEN', '{"color": "đen"}', 549000, 8);

-- Thiết bị âm thanh: bien the cua "Loa vi tính 2.1"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'loa-vi-tinh-2-1'), 'AMT-009-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 799000, 50);

-- Thiết bị âm thanh: bien the cua "Loa kéo karaoke di động"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'loa-keo-karaoke-di-dong'), 'AMT-010-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 1490000, 120);

-- Thiết bị âm thanh: bien the cua "Micro thu âm USB"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'micro-thu-am-usb'), 'AMT-011-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 699000, 80);

-- Thiết bị âm thanh: bien the cua "Micro không dây cài áo"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'micro-khong-day-cai-ao'), 'AMT-012-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 899000, 25);

-- Thiết bị âm thanh: bien the cua "Soundbar TV 2.0"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'soundbar-tv-2-0'), 'AMT-013-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 1290000, 40);

-- Thiết bị âm thanh: bien the cua "Bộ chia cổng tai nghe"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'bo-chia-cong-tai-nghe'), 'AMT-014-XANHREU', '{"color": "xanh rêu"}', 59000, 8),
  ((SELECT id FROM products WHERE slug = 'bo-chia-cong-tai-nghe'), 'AMT-014-DODO', '{"color": "đỏ đô"}', 59000, 80);

-- Thiết bị âm thanh: bien the cua "Dây cáp Aux 3.5mm"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'day-cap-aux-3-5mm'), 'AMT-015-1M', '{"length": "1m"}', 49000, 50),
  ((SELECT id FROM products WHERE slug = 'day-cap-aux-3-5mm'), 'AMT-015-2M', '{"length": "2m"}', 69000, 80);

-- Thiết bị âm thanh: bien the cua "Đầu thu Bluetooth cho loa"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'dau-thu-bluetooth-cho-loa'), 'AMT-016-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 199000, 20);

-- Thiết bị âm thanh: bien the cua "Giá treo loa treo tường"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'gia-treo-loa-treo-tuong'), 'AMT-017-DODO', '{"color": "đỏ đô"}', 149000, 100),
  ((SELECT id FROM products WHERE slug = 'gia-treo-loa-treo-tuong'), 'AMT-017-DEN', '{"color": "đen"}', 149000, 100);

-- Thiết bị âm thanh: bien the cua "Đệm tai nghe thay thế"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'dem-tai-nghe-thay-the'), 'AMT-018-XANHREU', '{"color": "xanh rêu"}', 79000, 20),
  ((SELECT id FROM products WHERE slug = 'dem-tai-nghe-thay-the'), 'AMT-018-DEN', '{"color": "đen"}', 79000, 100);

-- Thiết bị âm thanh: bien the cua "Amply mini Bluetooth"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'amply-mini-bluetooth'), 'AMT-019-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 1190000, 100);

-- Thiết bị âm thanh: bien the cua "Loa thanh để bàn gaming"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'loa-thanh-de-ban-gaming'), 'AMT-020-TRANG', '{"color": "trắng"}', 649000, 120),
  ((SELECT id FROM products WHERE slug = 'loa-thanh-de-ban-gaming'), 'AMT-020-XANHNAVY', '{"color": "xanh navy"}', 649000, 30);

-- ---------------- Đồ gia dụng (20 san pham) ----------------
INSERT IGNORE INTO products (shop_id, category_id, name, slug, description, brand, base_price, status, approval_status, reviewed_at, created_at) VALUES
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Nồi chiên không dầu điện tử 5L', 'noi-chien-khong-dau-dien-tu-5l', 'Nồi chiên không dầu điện tử 5L - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Bảo hành 12 tháng đối với thiết bị điện, đổi trả trong 7 ngày nếu lỗi.', 'Aura Home', 1490000, 'active', 'approved', NOW(), NOW() - INTERVAL 919 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Nồi cơm điện 1.8L', 'noi-com-dien-1-8l', 'Nồi cơm điện 1.8L - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Tiết kiệm điện, vận hành êm, phù hợp gia đình nhỏ và căn hộ.', 'Gia Đình Việt', 899000, 'active', 'approved', NOW(), NOW() - INTERVAL 918 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Ấm đun siêu tốc 1.8L', 'am-dun-sieu-toc-1-8l', 'Ấm đun siêu tốc 1.8L - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Bảo hành 12 tháng đối với thiết bị điện, đổi trả trong 7 ngày nếu lỗi.', 'Home Plus', 299000, 'active', 'approved', NOW(), NOW() - INTERVAL 917 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Máy xay sinh tố đa năng', 'may-xay-sinh-to-da-nang', 'Máy xay sinh tố đa năng - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Tiết kiệm điện, vận hành êm, phù hợp gia đình nhỏ và căn hộ.', 'Aura Home', 599000, 'active', 'approved', NOW(), NOW() - INTERVAL 916 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Máy ép trái cây chậm', 'may-ep-trai-cay-cham', 'Máy ép trái cây chậm - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Bảo hành 12 tháng đối với thiết bị điện, đổi trả trong 7 ngày nếu lỗi.', 'Gia Đình Việt', 1390000, 'active', 'approved', NOW(), NOW() - INTERVAL 915 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Bếp điện từ đơn', 'bep-dien-tu-don', 'Bếp điện từ đơn - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Tiết kiệm điện, vận hành êm, phù hợp gia đình nhỏ và căn hộ.', 'Home Plus', 799000, 'active', 'approved', NOW(), NOW() - INTERVAL 914 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Lò vi sóng 20L', 'lo-vi-song-20l', 'Lò vi sóng 20L - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Bảo hành 12 tháng đối với thiết bị điện, đổi trả trong 7 ngày nếu lỗi.', 'Aura Home', 1690000, 'active', 'approved', NOW(), NOW() - INTERVAL 913 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Quạt đứng 5 cánh', 'quat-dung-5-canh', 'Quạt đứng 5 cánh - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Tiết kiệm điện, vận hành êm, phù hợp gia đình nhỏ và căn hộ.', 'Gia Đình Việt', 699000, 'active', 'approved', NOW(), NOW() - INTERVAL 912 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Quạt hộp mini để bàn', 'quat-hop-mini-de-ban', 'Quạt hộp mini để bàn - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Bảo hành 12 tháng đối với thiết bị điện, đổi trả trong 7 ngày nếu lỗi.', 'Home Plus', 249000, 'active', 'approved', NOW(), NOW() - INTERVAL 911 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Máy hút bụi cầm tay', 'may-hut-bui-cam-tay', 'Máy hút bụi cầm tay - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Tiết kiệm điện, vận hành êm, phù hợp gia đình nhỏ và căn hộ.', 'Aura Home', 1190000, 'active', 'approved', NOW(), NOW() - INTERVAL 910 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Bàn ủi hơi nước', 'ban-ui-hoi-nuoc', 'Bàn ủi hơi nước - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Bảo hành 12 tháng đối với thiết bị điện, đổi trả trong 7 ngày nếu lỗi.', 'Gia Đình Việt', 399000, 'active', 'approved', NOW(), NOW() - INTERVAL 909 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Bộ nồi inox 3 đáy 5 chiếc', 'bo-noi-inox-3-day-5-chiec', 'Bộ nồi inox 3 đáy 5 chiếc - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Tiết kiệm điện, vận hành êm, phù hợp gia đình nhỏ và căn hộ.', 'Home Plus', 1290000, 'active', 'approved', NOW(), NOW() - INTERVAL 908 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Chảo chống dính 28cm', 'chao-chong-dinh-28cm', 'Chảo chống dính 28cm - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Bảo hành 12 tháng đối với thiết bị điện, đổi trả trong 7 ngày nếu lỗi.', 'Aura Home', 249000, 'active', 'approved', NOW(), NOW() - INTERVAL 907 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Bộ dao nhà bếp 5 món', 'bo-dao-nha-bep-5-mon', 'Bộ dao nhà bếp 5 món - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Tiết kiệm điện, vận hành êm, phù hợp gia đình nhỏ và căn hộ.', 'Gia Đình Việt', 349000, 'active', 'approved', NOW(), NOW() - INTERVAL 906 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Hộp đựng thực phẩm thủy tinh (bộ 3)', 'hop-dung-thuc-pham-thuy-tinh-bo-3', 'Hộp đựng thực phẩm thủy tinh (bộ 3) - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Bảo hành 12 tháng đối với thiết bị điện, đổi trả trong 7 ngày nếu lỗi.', 'Home Plus', 229000, 'active', 'approved', NOW(), NOW() - INTERVAL 905 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Bình giữ nhiệt 500ml', 'binh-giu-nhiet-500ml', 'Bình giữ nhiệt 500ml - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Tiết kiệm điện, vận hành êm, phù hợp gia đình nhỏ và căn hộ.', 'Aura Home', 199000, 'active', 'approved', NOW(), NOW() - INTERVAL 904 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Máy lọc không khí mini', 'may-loc-khong-khi-mini', 'Máy lọc không khí mini - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Bảo hành 12 tháng đối với thiết bị điện, đổi trả trong 7 ngày nếu lỗi.', 'Gia Đình Việt', 1990000, 'active', 'approved', NOW(), NOW() - INTERVAL 903 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Đèn ngủ LED cảm ứng', 'den-ngu-led-cam-ung', 'Đèn ngủ LED cảm ứng - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Tiết kiệm điện, vận hành êm, phù hợp gia đình nhỏ và căn hộ.', 'Home Plus', 149000, 'active', 'approved', NOW(), NOW() - INTERVAL 902 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Thùng rác đạp chân 12L', 'thung-rac-dap-chan-12l', 'Thùng rác đạp chân 12L - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Bảo hành 12 tháng đối với thiết bị điện, đổi trả trong 7 ngày nếu lỗi.', 'Aura Home', 189000, 'active', 'approved', NOW(), NOW() - INTERVAL 901 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'do-gia-dung'), 'Giá phơi đồ gấp gọn', 'gia-phoi-do-gap-gon', 'Giá phơi đồ gấp gọn - Chất liệu an toàn, thiết kế tiện dụng, dễ vệ sinh sau khi sử dụng. Tiết kiệm điện, vận hành êm, phù hợp gia đình nhỏ và căn hộ.', 'Gia Đình Việt', 359000, 'active', 'approved', NOW(), NOW() - INTERVAL 900 SECOND);

-- Đồ gia dụng: bien the cua "Nồi chiên không dầu điện tử 5L"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'noi-chien-khong-dau-dien-tu-5l'), 'GDG-001-5L', '{"capacity": "5L"}', 1490000, 5),
  ((SELECT id FROM products WHERE slug = 'noi-chien-khong-dau-dien-tu-5l'), 'GDG-001-7L', '{"capacity": "7L"}', 1860000, 50);

-- Đồ gia dụng: bien the cua "Nồi cơm điện 1.8L"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'noi-com-dien-1-8l'), 'GDG-002-5L', '{"capacity": "5L"}', 899000, 50),
  ((SELECT id FROM products WHERE slug = 'noi-com-dien-1-8l'), 'GDG-002-7L', '{"capacity": "7L"}', 1120000, 5);

-- Đồ gia dụng: bien the cua "Ấm đun siêu tốc 1.8L"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'am-dun-sieu-toc-1-8l'), 'GDG-003-TRANG', '{"color": "trắng"}', 299000, 60),
  ((SELECT id FROM products WHERE slug = 'am-dun-sieu-toc-1-8l'), 'GDG-003-HONGPASTEL', '{"color": "hồng pastel"}', 299000, 8);

-- Đồ gia dụng: bien the cua "Máy xay sinh tố đa năng"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'may-xay-sinh-to-da-nang'), 'GDG-004-TRANG', '{"color": "trắng"}', 599000, 12),
  ((SELECT id FROM products WHERE slug = 'may-xay-sinh-to-da-nang'), 'GDG-004-DEN', '{"color": "đen"}', 599000, 50);

-- Đồ gia dụng: bien the cua "Máy ép trái cây chậm"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'may-ep-trai-cay-cham'), 'GDG-005-DODO', '{"color": "đỏ đô"}', 1390000, 80),
  ((SELECT id FROM products WHERE slug = 'may-ep-trai-cay-cham'), 'GDG-005-BE', '{"color": "be"}', 1390000, 80);

-- Đồ gia dụng: bien the cua "Bếp điện từ đơn"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'bep-dien-tu-don'), 'GDG-006-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 799000, 30);

-- Đồ gia dụng: bien the cua "Lò vi sóng 20L"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'lo-vi-song-20l'), 'GDG-007-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 1690000, 30);

-- Đồ gia dụng: bien the cua "Quạt đứng 5 cánh"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'quat-dung-5-canh'), 'GDG-008-XANHREU', '{"color": "xanh rêu"}', 699000, 15),
  ((SELECT id FROM products WHERE slug = 'quat-dung-5-canh'), 'GDG-008-XAM', '{"color": "xám"}', 699000, 120);

-- Đồ gia dụng: bien the cua "Quạt hộp mini để bàn"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'quat-hop-mini-de-ban'), 'GDG-009-XANHREU', '{"color": "xanh rêu"}', 249000, 15),
  ((SELECT id FROM products WHERE slug = 'quat-hop-mini-de-ban'), 'GDG-009-DODO', '{"color": "đỏ đô"}', 249000, 120);

-- Đồ gia dụng: bien the cua "Máy hút bụi cầm tay"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'may-hut-bui-cam-tay'), 'GDG-010-XANHNAVY', '{"color": "xanh navy"}', 1190000, 50),
  ((SELECT id FROM products WHERE slug = 'may-hut-bui-cam-tay'), 'GDG-010-TRANG', '{"color": "trắng"}', 1190000, 5);

-- Đồ gia dụng: bien the cua "Bàn ủi hơi nước"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ban-ui-hoi-nuoc'), 'GDG-011-XANHREU', '{"color": "xanh rêu"}', 399000, 120),
  ((SELECT id FROM products WHERE slug = 'ban-ui-hoi-nuoc'), 'GDG-011-XANHNAVY', '{"color": "xanh navy"}', 399000, 12);

-- Đồ gia dụng: bien the cua "Bộ nồi inox 3 đáy 5 chiếc"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'bo-noi-inox-3-day-5-chiec'), 'GDG-012-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 1290000, 5);

-- Đồ gia dụng: bien the cua "Chảo chống dính 28cm"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'chao-chong-dinh-28cm'), 'GDG-013-BE', '{"color": "be"}', 249000, 40),
  ((SELECT id FROM products WHERE slug = 'chao-chong-dinh-28cm'), 'GDG-013-HONGPASTEL', '{"color": "hồng pastel"}', 249000, 30);

-- Đồ gia dụng: bien the cua "Bộ dao nhà bếp 5 món"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'bo-dao-nha-bep-5-mon'), 'GDG-014-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 349000, 12);

-- Đồ gia dụng: bien the cua "Hộp đựng thực phẩm thủy tinh (bộ 3)"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'hop-dung-thuc-pham-thuy-tinh-bo-3'), 'GDG-015-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 229000, 12);

-- Đồ gia dụng: bien the cua "Bình giữ nhiệt 500ml"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'binh-giu-nhiet-500ml'), 'GDG-016-DEN', '{"color": "đen"}', 199000, 50),
  ((SELECT id FROM products WHERE slug = 'binh-giu-nhiet-500ml'), 'GDG-016-DODO', '{"color": "đỏ đô"}', 199000, 20);

-- Đồ gia dụng: bien the cua "Máy lọc không khí mini"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'may-loc-khong-khi-mini'), 'GDG-017-DODO', '{"color": "đỏ đô"}', 1990000, 50),
  ((SELECT id FROM products WHERE slug = 'may-loc-khong-khi-mini'), 'GDG-017-HONGPASTEL', '{"color": "hồng pastel"}', 1990000, 120);

-- Đồ gia dụng: bien the cua "Đèn ngủ LED cảm ứng"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'den-ngu-led-cam-ung'), 'GDG-018-DODO', '{"color": "đỏ đô"}', 149000, 80),
  ((SELECT id FROM products WHERE slug = 'den-ngu-led-cam-ung'), 'GDG-018-DEN', '{"color": "đen"}', 149000, 5);

-- Đồ gia dụng: bien the cua "Thùng rác đạp chân 12L"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'thung-rac-dap-chan-12l'), 'GDG-019-XAM', '{"color": "xám"}', 189000, 5),
  ((SELECT id FROM products WHERE slug = 'thung-rac-dap-chan-12l'), 'GDG-019-HONGPASTEL', '{"color": "hồng pastel"}', 189000, 15);

-- Đồ gia dụng: bien the cua "Giá phơi đồ gấp gọn"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'gia-phoi-do-gap-gon'), 'GDG-020-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 359000, 30);

-- ---------------- Sách và văn phòng phẩm (20 san pham) ----------------
INSERT IGNORE INTO products (shop_id, category_id, name, slug, description, brand, base_price, status, approval_status, reviewed_at, created_at) VALUES
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Sổ tay bìa da khâu chỉ A5', 'so-tay-bia-da-khau-chi-a5', 'Sổ tay bìa da khâu chỉ A5 - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Đóng gói cẩn thận, giao hàng nhanh trong ngày đối với đơn nội thành.', 'Hồng Hà', 95000, 'active', 'approved', NOW(), NOW() - INTERVAL 899 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Sổ lò xo kẻ ngang A4', 'so-lo-xo-ke-ngang-a4', 'Sổ lò xo kẻ ngang A4 - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Thiết kế đơn giản, dễ sử dụng, dùng được lâu dài.', 'Aura Study', 45000, 'active', 'approved', NOW(), NOW() - INTERVAL 898 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Bút bi gel 0.5mm (hộp 12 cây)', 'but-bi-gel-0-5mm-hop-12-cay', 'Bút bi gel 0.5mm (hộp 12 cây) - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Đóng gói cẩn thận, giao hàng nhanh trong ngày đối với đơn nội thành.', 'Thiên Long', 69000, 'active', 'approved', NOW(), NOW() - INTERVAL 897 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Bút chì gỗ 2B (hộp 12 cây)', 'but-chi-go-2b-hop-12-cay', 'Bút chì gỗ 2B (hộp 12 cây) - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Thiết kế đơn giản, dễ sử dụng, dùng được lâu dài.', 'Hồng Hà', 39000, 'active', 'approved', NOW(), NOW() - INTERVAL 896 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Bút highlight 6 màu', 'but-highlight-6-mau', 'Bút highlight 6 màu - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Đóng gói cẩn thận, giao hàng nhanh trong ngày đối với đơn nội thành.', 'Aura Study', 59000, 'active', 'approved', NOW(), NOW() - INTERVAL 895 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Bút máy học sinh', 'but-may-hoc-sinh', 'Bút máy học sinh - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Thiết kế đơn giản, dễ sử dụng, dùng được lâu dài.', 'Thiên Long', 89000, 'active', 'approved', NOW(), NOW() - INTERVAL 894 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Tập vở 96 trang (lốc 10 quyển)', 'tap-vo-96-trang-loc-10-quyen', 'Tập vở 96 trang (lốc 10 quyển) - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Đóng gói cẩn thận, giao hàng nhanh trong ngày đối với đơn nội thành.', 'Hồng Hà', 119000, 'active', 'approved', NOW(), NOW() - INTERVAL 893 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Giấy A4 70gsm (ream 500 tờ)', 'giay-a4-70gsm-ream-500-to', 'Giấy A4 70gsm (ream 500 tờ) - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Thiết kế đơn giản, dễ sử dụng, dùng được lâu dài.', 'Aura Study', 79000, 'active', 'approved', NOW(), NOW() - INTERVAL 892 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Bộ kẹp giấy và ghim bấm', 'bo-kep-giay-va-ghim-bam', 'Bộ kẹp giấy và ghim bấm - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Đóng gói cẩn thận, giao hàng nhanh trong ngày đối với đơn nội thành.', 'Thiên Long', 35000, 'active', 'approved', NOW(), NOW() - INTERVAL 891 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Bấm kim số 10', 'bam-kim-so-10', 'Bấm kim số 10 - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Thiết kế đơn giản, dễ sử dụng, dùng được lâu dài.', 'Hồng Hà', 49000, 'active', 'approved', NOW(), NOW() - INTERVAL 890 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Máy tính cầm tay khoa học', 'may-tinh-cam-tay-khoa-hoc', 'Máy tính cầm tay khoa học - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Đóng gói cẩn thận, giao hàng nhanh trong ngày đối với đơn nội thành.', 'Aura Study', 349000, 'active', 'approved', NOW(), NOW() - INTERVAL 889 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Thước kẻ và bộ compa học sinh', 'thuoc-ke-va-bo-compa-hoc-sinh', 'Thước kẻ và bộ compa học sinh - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Thiết kế đơn giản, dễ sử dụng, dùng được lâu dài.', 'Thiên Long', 55000, 'active', 'approved', NOW(), NOW() - INTERVAL 888 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Hộp bút vải', 'hop-but-vai', 'Hộp bút vải - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Đóng gói cẩn thận, giao hàng nhanh trong ngày đối với đơn nội thành.', 'Hồng Hà', 69000, 'active', 'approved', NOW(), NOW() - INTERVAL 887 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Bảng viết xóa mini', 'bang-viet-xoa-mini', 'Bảng viết xóa mini - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Thiết kế đơn giản, dễ sử dụng, dùng được lâu dài.', 'Aura Study', 99000, 'active', 'approved', NOW(), NOW() - INTERVAL 886 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Giấy note 3x3 (lốc 12 xấp)', 'giay-note-3x3-loc-12-xap', 'Giấy note 3x3 (lốc 12 xấp) - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Đóng gói cẩn thận, giao hàng nhanh trong ngày đối với đơn nội thành.', 'Thiên Long', 49000, 'active', 'approved', NOW(), NOW() - INTERVAL 885 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Bìa còng 7cm', 'bia-cong-7cm', 'Bìa còng 7cm - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Thiết kế đơn giản, dễ sử dụng, dùng được lâu dài.', 'Hồng Hà', 39000, 'active', 'approved', NOW(), NOW() - INTERVAL 884 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Sách luyện chữ đẹp tiểu học', 'sach-luyen-chu-dep-tieu-hoc', 'Sách luyện chữ đẹp tiểu học - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Đóng gói cẩn thận, giao hàng nhanh trong ngày đối với đơn nội thành.', 'Aura Study', 49000, 'active', 'approved', NOW(), NOW() - INTERVAL 883 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Sách tiếng Anh giao tiếp cơ bản', 'sach-tieng-anh-giao-tiep-co-ban', 'Sách tiếng Anh giao tiếp cơ bản - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Thiết kế đơn giản, dễ sử dụng, dùng được lâu dài.', 'Thiên Long', 129000, 'active', 'approved', NOW(), NOW() - INTERVAL 882 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Sách lập trình Python cơ bản', 'sach-lap-trinh-python-co-ban', 'Sách lập trình Python cơ bản - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Đóng gói cẩn thận, giao hàng nhanh trong ngày đối với đơn nội thành.', 'Hồng Hà', 159000, 'active', 'approved', NOW(), NOW() - INTERVAL 881 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'sach-van-phong-pham'), 'Truyện tranh thiếu nhi (bộ 5 cuốn)', 'truyen-tranh-thieu-nhi-bo-5-cuon', 'Truyện tranh thiếu nhi (bộ 5 cuốn) - Chất lượng ổn định, giá hợp lý, phù hợp cho học sinh, sinh viên và nhân viên văn phòng. Thiết kế đơn giản, dễ sử dụng, dùng được lâu dài.', 'Aura Study', 199000, 'active', 'approved', NOW(), NOW() - INTERVAL 880 SECOND);

-- Sách và văn phòng phẩm: bien the cua "Sổ tay bìa da khâu chỉ A5"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'so-tay-bia-da-khau-chi-a5'), 'SVP-001-DODO', '{"color": "đỏ đô"}', 95000, 15),
  ((SELECT id FROM products WHERE slug = 'so-tay-bia-da-khau-chi-a5'), 'SVP-001-XANHREU', '{"color": "xanh rêu"}', 95000, 50);

-- Sách và văn phòng phẩm: bien the cua "Sổ lò xo kẻ ngang A4"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'so-lo-xo-ke-ngang-a4'), 'SVP-002-BE', '{"color": "be"}', 45000, 15),
  ((SELECT id FROM products WHERE slug = 'so-lo-xo-ke-ngang-a4'), 'SVP-002-XANHNAVY', '{"color": "xanh navy"}', 45000, 25);

-- Sách và văn phòng phẩm: bien the cua "Bút bi gel 0.5mm (hộp 12 cây)"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'but-bi-gel-0-5mm-hop-12-cay'), 'SVP-003-DODO', '{"color": "đỏ đô"}', 69000, 80),
  ((SELECT id FROM products WHERE slug = 'but-bi-gel-0-5mm-hop-12-cay'), 'SVP-003-XAM', '{"color": "xám"}', 69000, 40);

-- Sách và văn phòng phẩm: bien the cua "Bút chì gỗ 2B (hộp 12 cây)"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'but-chi-go-2b-hop-12-cay'), 'SVP-004-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 39000, 80);

-- Sách và văn phòng phẩm: bien the cua "Bút highlight 6 màu"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'but-highlight-6-mau'), 'SVP-005-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 59000, 12);

-- Sách và văn phòng phẩm: bien the cua "Bút máy học sinh"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'but-may-hoc-sinh'), 'SVP-006-XANHREU', '{"color": "xanh rêu"}', 89000, 40),
  ((SELECT id FROM products WHERE slug = 'but-may-hoc-sinh'), 'SVP-006-TRANG', '{"color": "trắng"}', 89000, 5);

-- Sách và văn phòng phẩm: bien the cua "Tập vở 96 trang (lốc 10 quyển)"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tap-vo-96-trang-loc-10-quyen'), 'SVP-007-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 119000, 50);

-- Sách và văn phòng phẩm: bien the cua "Giấy A4 70gsm (ream 500 tờ)"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-a4-70gsm-ream-500-to'), 'SVP-008-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 79000, 5);

-- Sách và văn phòng phẩm: bien the cua "Bộ kẹp giấy và ghim bấm"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'bo-kep-giay-va-ghim-bam'), 'SVP-009-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 35000, 20);

-- Sách và văn phòng phẩm: bien the cua "Bấm kim số 10"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'bam-kim-so-10'), 'SVP-010-DODO', '{"color": "đỏ đô"}', 49000, 100),
  ((SELECT id FROM products WHERE slug = 'bam-kim-so-10'), 'SVP-010-BE', '{"color": "be"}', 49000, 20);

-- Sách và văn phòng phẩm: bien the cua "Máy tính cầm tay khoa học"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'may-tinh-cam-tay-khoa-hoc'), 'SVP-011-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 349000, 100);

-- Sách và văn phòng phẩm: bien the cua "Thước kẻ và bộ compa học sinh"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'thuoc-ke-va-bo-compa-hoc-sinh'), 'SVP-012-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 55000, 50);

-- Sách và văn phòng phẩm: bien the cua "Hộp bút vải"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'hop-but-vai'), 'SVP-013-XAM', '{"color": "xám"}', 69000, 100),
  ((SELECT id FROM products WHERE slug = 'hop-but-vai'), 'SVP-013-XANHREU', '{"color": "xanh rêu"}', 69000, 60);

-- Sách và văn phòng phẩm: bien the cua "Bảng viết xóa mini"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'bang-viet-xoa-mini'), 'SVP-014-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 99000, 5);

-- Sách và văn phòng phẩm: bien the cua "Giấy note 3x3 (lốc 12 xấp)"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-note-3x3-loc-12-xap'), 'SVP-015-XANHREU', '{"color": "xanh rêu"}', 49000, 50),
  ((SELECT id FROM products WHERE slug = 'giay-note-3x3-loc-12-xap'), 'SVP-015-XAM', '{"color": "xám"}', 49000, 50);

-- Sách và văn phòng phẩm: bien the cua "Bìa còng 7cm"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'bia-cong-7cm'), 'SVP-016-XANHNAVY', '{"color": "xanh navy"}', 39000, 8),
  ((SELECT id FROM products WHERE slug = 'bia-cong-7cm'), 'SVP-016-BE', '{"color": "be"}', 39000, 8);

-- Sách và văn phòng phẩm: bien the cua "Sách luyện chữ đẹp tiểu học"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'sach-luyen-chu-dep-tieu-hoc'), 'SVP-017-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 49000, 30);

-- Sách và văn phòng phẩm: bien the cua "Sách tiếng Anh giao tiếp cơ bản"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'sach-tieng-anh-giao-tiep-co-ban'), 'SVP-018-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 129000, 20);

-- Sách và văn phòng phẩm: bien the cua "Sách lập trình Python cơ bản"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'sach-lap-trinh-python-co-ban'), 'SVP-019-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 159000, 100);

-- Sách và văn phòng phẩm: bien the cua "Truyện tranh thiếu nhi (bộ 5 cuốn)"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'truyen-tranh-thieu-nhi-bo-5-cuon'), 'SVP-020-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 199000, 20);

-- ---------------- Giày dép (20 san pham) ----------------
INSERT IGNORE INTO products (shop_id, category_id, name, slug, description, brand, base_price, status, approval_status, reviewed_at, created_at) VALUES
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Giày sneaker nam trắng', 'giay-sneaker-nam-trang', 'Giày sneaker nam trắng - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Hỗ trợ đổi size trong 7 ngày nếu không vừa.', 'Urban Shoes', 549000, 'active', 'approved', NOW(), NOW() - INTERVAL 879 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Giày sneaker nữ đế dày', 'giay-sneaker-nu-de-day', 'Giày sneaker nữ đế dày - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Chất liệu bền, dễ vệ sinh, phối được nhiều kiểu trang phục.', 'Aura Footwear', 499000, 'active', 'approved', NOW(), NOW() - INTERVAL 878 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Giày thể thao chạy bộ nam', 'giay-the-thao-chay-bo-nam', 'Giày thể thao chạy bộ nam - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Hỗ trợ đổi size trong 7 ngày nếu không vừa.', 'Step Up', 699000, 'active', 'approved', NOW(), NOW() - INTERVAL 877 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Giày thể thao nữ siêu nhẹ', 'giay-the-thao-nu-sieu-nhe', 'Giày thể thao nữ siêu nhẹ - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Chất liệu bền, dễ vệ sinh, phối được nhiều kiểu trang phục.', 'Urban Shoes', 649000, 'active', 'approved', NOW(), NOW() - INTERVAL 876 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Giày lười nam da', 'giay-luoi-nam-da', 'Giày lười nam da - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Hỗ trợ đổi size trong 7 ngày nếu không vừa.', 'Aura Footwear', 599000, 'active', 'approved', NOW(), NOW() - INTERVAL 875 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Giày tây nam công sở', 'giay-tay-nam-cong-so', 'Giày tây nam công sở - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Chất liệu bền, dễ vệ sinh, phối được nhiều kiểu trang phục.', 'Step Up', 799000, 'active', 'approved', NOW(), NOW() - INTERVAL 874 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Giày cao gót nữ 7cm', 'giay-cao-got-nu-7cm', 'Giày cao gót nữ 7cm - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Hỗ trợ đổi size trong 7 ngày nếu không vừa.', 'Urban Shoes', 399000, 'active', 'approved', NOW(), NOW() - INTERVAL 873 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Giày búp bê nữ', 'giay-bup-be-nu', 'Giày búp bê nữ - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Chất liệu bền, dễ vệ sinh, phối được nhiều kiểu trang phục.', 'Aura Footwear', 289000, 'active', 'approved', NOW(), NOW() - INTERVAL 872 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Giày boot nữ cổ ngắn', 'giay-boot-nu-co-ngan', 'Giày boot nữ cổ ngắn - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Hỗ trợ đổi size trong 7 ngày nếu không vừa.', 'Step Up', 599000, 'active', 'approved', NOW(), NOW() - INTERVAL 871 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Giày boot nam cổ cao', 'giay-boot-nam-co-cao', 'Giày boot nam cổ cao - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Chất liệu bền, dễ vệ sinh, phối được nhiều kiểu trang phục.', 'Urban Shoes', 749000, 'active', 'approved', NOW(), NOW() - INTERVAL 870 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Sandal nam quai ngang', 'sandal-nam-quai-ngang', 'Sandal nam quai ngang - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Hỗ trợ đổi size trong 7 ngày nếu không vừa.', 'Aura Footwear', 249000, 'active', 'approved', NOW(), NOW() - INTERVAL 869 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Sandal nữ đế bằng', 'sandal-nu-de-bang', 'Sandal nữ đế bằng - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Chất liệu bền, dễ vệ sinh, phối được nhiều kiểu trang phục.', 'Step Up', 229000, 'active', 'approved', NOW(), NOW() - INTERVAL 868 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Dép lê đi trong nhà', 'dep-le-di-trong-nha', 'Dép lê đi trong nhà - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Hỗ trợ đổi size trong 7 ngày nếu không vừa.', 'Urban Shoes', 89000, 'active', 'approved', NOW(), NOW() - INTERVAL 867 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Dép quai hậu nữ', 'dep-quai-hau-nu', 'Dép quai hậu nữ - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Chất liệu bền, dễ vệ sinh, phối được nhiều kiểu trang phục.', 'Aura Footwear', 199000, 'active', 'approved', NOW(), NOW() - INTERVAL 866 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Dép tổ ong chống trơn', 'dep-to-ong-chong-tron', 'Dép tổ ong chống trơn - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Hỗ trợ đổi size trong 7 ngày nếu không vừa.', 'Step Up', 99000, 'active', 'approved', NOW(), NOW() - INTERVAL 865 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Giày vải canvas cổ thấp', 'giay-vai-canvas-co-thap', 'Giày vải canvas cổ thấp - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Chất liệu bền, dễ vệ sinh, phối được nhiều kiểu trang phục.', 'Urban Shoes', 299000, 'active', 'approved', NOW(), NOW() - INTERVAL 864 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Giày đá bóng sân cỏ nhân tạo', 'giay-da-bong-san-co-nhan-tao', 'Giày đá bóng sân cỏ nhân tạo - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Hỗ trợ đổi size trong 7 ngày nếu không vừa.', 'Aura Footwear', 549000, 'active', 'approved', NOW(), NOW() - INTERVAL 863 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Giày cầu lông', 'giay-cau-long', 'Giày cầu lông - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Chất liệu bền, dễ vệ sinh, phối được nhiều kiểu trang phục.', 'Step Up', 699000, 'active', 'approved', NOW(), NOW() - INTERVAL 862 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Giày trượt ván (skate)', 'giay-truot-van-skate', 'Giày trượt ván (skate) - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Hỗ trợ đổi size trong 7 ngày nếu không vừa.', 'Urban Shoes', 499000, 'active', 'approved', NOW(), NOW() - INTERVAL 861 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'giay-dep'), 'Giày bảo hộ lao động', 'giay-bao-ho-lao-dong', 'Giày bảo hộ lao động - Đế êm, nhẹ, chống trơn tốt, ôm chân thoải mái khi di chuyển cả ngày. Chất liệu bền, dễ vệ sinh, phối được nhiều kiểu trang phục.', 'Aura Footwear', 449000, 'active', 'approved', NOW(), NOW() - INTERVAL 860 SECOND);

-- Giày dép: bien the cua "Giày sneaker nam trắng"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-sneaker-nam-trang'), 'GDP-001-40-BE', '{"size": "40", "color": "be"}', 549000, 20),
  ((SELECT id FROM products WHERE slug = 'giay-sneaker-nam-trang'), 'GDP-001-41-BE', '{"size": "41", "color": "be"}', 549000, 25),
  ((SELECT id FROM products WHERE slug = 'giay-sneaker-nam-trang'), 'GDP-001-42-HONGPASTEL', '{"size": "42", "color": "hồng pastel"}', 549000, 12),
  ((SELECT id FROM products WHERE slug = 'giay-sneaker-nam-trang'), 'GDP-001-43-HONGPASTEL', '{"size": "43", "color": "hồng pastel"}', 549000, 30);

-- Giày dép: bien the cua "Giày sneaker nữ đế dày"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-sneaker-nu-de-day'), 'GDP-002-40-XAM', '{"size": "40", "color": "xám"}', 499000, 80),
  ((SELECT id FROM products WHERE slug = 'giay-sneaker-nu-de-day'), 'GDP-002-41-XAM', '{"size": "41", "color": "xám"}', 499000, 5),
  ((SELECT id FROM products WHERE slug = 'giay-sneaker-nu-de-day'), 'GDP-002-42-DODO', '{"size": "42", "color": "đỏ đô"}', 499000, 60),
  ((SELECT id FROM products WHERE slug = 'giay-sneaker-nu-de-day'), 'GDP-002-43-DODO', '{"size": "43", "color": "đỏ đô"}', 499000, 80);

-- Giày dép: bien the cua "Giày thể thao chạy bộ nam"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-the-thao-chay-bo-nam'), 'GDP-003-40-HONGPASTEL', '{"size": "40", "color": "hồng pastel"}', 699000, 25),
  ((SELECT id FROM products WHERE slug = 'giay-the-thao-chay-bo-nam'), 'GDP-003-41-HONGPASTEL', '{"size": "41", "color": "hồng pastel"}', 699000, 120),
  ((SELECT id FROM products WHERE slug = 'giay-the-thao-chay-bo-nam'), 'GDP-003-42-XAM', '{"size": "42", "color": "xám"}', 699000, 120),
  ((SELECT id FROM products WHERE slug = 'giay-the-thao-chay-bo-nam'), 'GDP-003-43-XAM', '{"size": "43", "color": "xám"}', 699000, 120);

-- Giày dép: bien the cua "Giày thể thao nữ siêu nhẹ"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-the-thao-nu-sieu-nhe'), 'GDP-004-40-XANHNAVY', '{"size": "40", "color": "xanh navy"}', 649000, 50),
  ((SELECT id FROM products WHERE slug = 'giay-the-thao-nu-sieu-nhe'), 'GDP-004-41-XANHNAVY', '{"size": "41", "color": "xanh navy"}', 649000, 5),
  ((SELECT id FROM products WHERE slug = 'giay-the-thao-nu-sieu-nhe'), 'GDP-004-42-DODO', '{"size": "42", "color": "đỏ đô"}', 649000, 12),
  ((SELECT id FROM products WHERE slug = 'giay-the-thao-nu-sieu-nhe'), 'GDP-004-43-DODO', '{"size": "43", "color": "đỏ đô"}', 649000, 25);

-- Giày dép: bien the cua "Giày lười nam da"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-luoi-nam-da'), 'GDP-005-40-XANHNAVY', '{"size": "40", "color": "xanh navy"}', 599000, 5),
  ((SELECT id FROM products WHERE slug = 'giay-luoi-nam-da'), 'GDP-005-41-XANHNAVY', '{"size": "41", "color": "xanh navy"}', 599000, 8),
  ((SELECT id FROM products WHERE slug = 'giay-luoi-nam-da'), 'GDP-005-42-TRANG', '{"size": "42", "color": "trắng"}', 599000, 50),
  ((SELECT id FROM products WHERE slug = 'giay-luoi-nam-da'), 'GDP-005-43-TRANG', '{"size": "43", "color": "trắng"}', 599000, 80);

-- Giày dép: bien the cua "Giày tây nam công sở"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-tay-nam-cong-so'), 'GDP-006-40-DEN', '{"size": "40", "color": "đen"}', 799000, 25),
  ((SELECT id FROM products WHERE slug = 'giay-tay-nam-cong-so'), 'GDP-006-41-DEN', '{"size": "41", "color": "đen"}', 799000, 8),
  ((SELECT id FROM products WHERE slug = 'giay-tay-nam-cong-so'), 'GDP-006-42-XANHREU', '{"size": "42", "color": "xanh rêu"}', 799000, 25),
  ((SELECT id FROM products WHERE slug = 'giay-tay-nam-cong-so'), 'GDP-006-43-XANHREU', '{"size": "43", "color": "xanh rêu"}', 799000, 20);

-- Giày dép: bien the cua "Giày cao gót nữ 7cm"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-cao-got-nu-7cm'), 'GDP-007-36-XAM', '{"size": "36", "color": "xám"}', 399000, 12),
  ((SELECT id FROM products WHERE slug = 'giay-cao-got-nu-7cm'), 'GDP-007-37-XAM', '{"size": "37", "color": "xám"}', 399000, 60),
  ((SELECT id FROM products WHERE slug = 'giay-cao-got-nu-7cm'), 'GDP-007-38-BE', '{"size": "38", "color": "be"}', 399000, 60),
  ((SELECT id FROM products WHERE slug = 'giay-cao-got-nu-7cm'), 'GDP-007-39-BE', '{"size": "39", "color": "be"}', 399000, 15);

-- Giày dép: bien the cua "Giày búp bê nữ"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-bup-be-nu'), 'GDP-008-36-XANHNAVY', '{"size": "36", "color": "xanh navy"}', 289000, 25),
  ((SELECT id FROM products WHERE slug = 'giay-bup-be-nu'), 'GDP-008-37-XANHNAVY', '{"size": "37", "color": "xanh navy"}', 289000, 40),
  ((SELECT id FROM products WHERE slug = 'giay-bup-be-nu'), 'GDP-008-38-DEN', '{"size": "38", "color": "đen"}', 289000, 8),
  ((SELECT id FROM products WHERE slug = 'giay-bup-be-nu'), 'GDP-008-39-DEN', '{"size": "39", "color": "đen"}', 289000, 100);

-- Giày dép: bien the cua "Giày boot nữ cổ ngắn"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-boot-nu-co-ngan'), 'GDP-009-36-TRANG', '{"size": "36", "color": "trắng"}', 599000, 20),
  ((SELECT id FROM products WHERE slug = 'giay-boot-nu-co-ngan'), 'GDP-009-37-TRANG', '{"size": "37", "color": "trắng"}', 599000, 60),
  ((SELECT id FROM products WHERE slug = 'giay-boot-nu-co-ngan'), 'GDP-009-38-XAM', '{"size": "38", "color": "xám"}', 599000, 20),
  ((SELECT id FROM products WHERE slug = 'giay-boot-nu-co-ngan'), 'GDP-009-39-XAM', '{"size": "39", "color": "xám"}', 599000, 80);

-- Giày dép: bien the cua "Giày boot nam cổ cao"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-boot-nam-co-cao'), 'GDP-010-40-TRANG', '{"size": "40", "color": "trắng"}', 749000, 40),
  ((SELECT id FROM products WHERE slug = 'giay-boot-nam-co-cao'), 'GDP-010-41-TRANG', '{"size": "41", "color": "trắng"}', 749000, 40),
  ((SELECT id FROM products WHERE slug = 'giay-boot-nam-co-cao'), 'GDP-010-42-XANHNAVY', '{"size": "42", "color": "xanh navy"}', 749000, 8),
  ((SELECT id FROM products WHERE slug = 'giay-boot-nam-co-cao'), 'GDP-010-43-XANHNAVY', '{"size": "43", "color": "xanh navy"}', 749000, 50);

-- Giày dép: bien the cua "Sandal nam quai ngang"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'sandal-nam-quai-ngang'), 'GDP-011-40-XAM', '{"size": "40", "color": "xám"}', 249000, 25),
  ((SELECT id FROM products WHERE slug = 'sandal-nam-quai-ngang'), 'GDP-011-41-XAM', '{"size": "41", "color": "xám"}', 249000, 80),
  ((SELECT id FROM products WHERE slug = 'sandal-nam-quai-ngang'), 'GDP-011-42-XANHREU', '{"size": "42", "color": "xanh rêu"}', 249000, 40),
  ((SELECT id FROM products WHERE slug = 'sandal-nam-quai-ngang'), 'GDP-011-43-XANHREU', '{"size": "43", "color": "xanh rêu"}', 249000, 60);

-- Giày dép: bien the cua "Sandal nữ đế bằng"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'sandal-nu-de-bang'), 'GDP-012-36-DODO', '{"size": "36", "color": "đỏ đô"}', 229000, 8),
  ((SELECT id FROM products WHERE slug = 'sandal-nu-de-bang'), 'GDP-012-37-DODO', '{"size": "37", "color": "đỏ đô"}', 229000, 120),
  ((SELECT id FROM products WHERE slug = 'sandal-nu-de-bang'), 'GDP-012-38-DEN', '{"size": "38", "color": "đen"}', 229000, 8),
  ((SELECT id FROM products WHERE slug = 'sandal-nu-de-bang'), 'GDP-012-39-DEN', '{"size": "39", "color": "đen"}', 229000, 120);

-- Giày dép: bien the cua "Dép lê đi trong nhà"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'dep-le-di-trong-nha'), 'GDP-013-40-HONGPASTEL', '{"size": "40", "color": "hồng pastel"}', 89000, 20),
  ((SELECT id FROM products WHERE slug = 'dep-le-di-trong-nha'), 'GDP-013-41-HONGPASTEL', '{"size": "41", "color": "hồng pastel"}', 89000, 20),
  ((SELECT id FROM products WHERE slug = 'dep-le-di-trong-nha'), 'GDP-013-42-XANHREU', '{"size": "42", "color": "xanh rêu"}', 89000, 120),
  ((SELECT id FROM products WHERE slug = 'dep-le-di-trong-nha'), 'GDP-013-43-XANHREU', '{"size": "43", "color": "xanh rêu"}', 89000, 80);

-- Giày dép: bien the cua "Dép quai hậu nữ"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'dep-quai-hau-nu'), 'GDP-014-36-XAM', '{"size": "36", "color": "xám"}', 199000, 25),
  ((SELECT id FROM products WHERE slug = 'dep-quai-hau-nu'), 'GDP-014-37-XAM', '{"size": "37", "color": "xám"}', 199000, 30),
  ((SELECT id FROM products WHERE slug = 'dep-quai-hau-nu'), 'GDP-014-38-TRANG', '{"size": "38", "color": "trắng"}', 199000, 50),
  ((SELECT id FROM products WHERE slug = 'dep-quai-hau-nu'), 'GDP-014-39-TRANG', '{"size": "39", "color": "trắng"}', 199000, 50);

-- Giày dép: bien the cua "Dép tổ ong chống trơn"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'dep-to-ong-chong-tron'), 'GDP-015-40-DODO', '{"size": "40", "color": "đỏ đô"}', 99000, 100),
  ((SELECT id FROM products WHERE slug = 'dep-to-ong-chong-tron'), 'GDP-015-41-DODO', '{"size": "41", "color": "đỏ đô"}', 99000, 80),
  ((SELECT id FROM products WHERE slug = 'dep-to-ong-chong-tron'), 'GDP-015-42-XANHNAVY', '{"size": "42", "color": "xanh navy"}', 99000, 40),
  ((SELECT id FROM products WHERE slug = 'dep-to-ong-chong-tron'), 'GDP-015-43-XANHNAVY', '{"size": "43", "color": "xanh navy"}', 99000, 30);

-- Giày dép: bien the cua "Giày vải canvas cổ thấp"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-vai-canvas-co-thap'), 'GDP-016-40-DODO', '{"size": "40", "color": "đỏ đô"}', 299000, 15),
  ((SELECT id FROM products WHERE slug = 'giay-vai-canvas-co-thap'), 'GDP-016-41-DODO', '{"size": "41", "color": "đỏ đô"}', 299000, 120),
  ((SELECT id FROM products WHERE slug = 'giay-vai-canvas-co-thap'), 'GDP-016-42-TRANG', '{"size": "42", "color": "trắng"}', 299000, 40),
  ((SELECT id FROM products WHERE slug = 'giay-vai-canvas-co-thap'), 'GDP-016-43-TRANG', '{"size": "43", "color": "trắng"}', 299000, 15);

-- Giày dép: bien the cua "Giày đá bóng sân cỏ nhân tạo"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-da-bong-san-co-nhan-tao'), 'GDP-017-40-DODO', '{"size": "40", "color": "đỏ đô"}', 549000, 120),
  ((SELECT id FROM products WHERE slug = 'giay-da-bong-san-co-nhan-tao'), 'GDP-017-41-DODO', '{"size": "41", "color": "đỏ đô"}', 549000, 25),
  ((SELECT id FROM products WHERE slug = 'giay-da-bong-san-co-nhan-tao'), 'GDP-017-42-XANHREU', '{"size": "42", "color": "xanh rêu"}', 549000, 30),
  ((SELECT id FROM products WHERE slug = 'giay-da-bong-san-co-nhan-tao'), 'GDP-017-43-XANHREU', '{"size": "43", "color": "xanh rêu"}', 549000, 120);

-- Giày dép: bien the cua "Giày cầu lông"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-cau-long'), 'GDP-018-40-XANHREU', '{"size": "40", "color": "xanh rêu"}', 699000, 12),
  ((SELECT id FROM products WHERE slug = 'giay-cau-long'), 'GDP-018-41-XANHREU', '{"size": "41", "color": "xanh rêu"}', 699000, 40),
  ((SELECT id FROM products WHERE slug = 'giay-cau-long'), 'GDP-018-42-TRANG', '{"size": "42", "color": "trắng"}', 699000, 100),
  ((SELECT id FROM products WHERE slug = 'giay-cau-long'), 'GDP-018-43-TRANG', '{"size": "43", "color": "trắng"}', 699000, 60);

-- Giày dép: bien the cua "Giày trượt ván (skate)"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-truot-van-skate'), 'GDP-019-40-XANHNAVY', '{"size": "40", "color": "xanh navy"}', 499000, 20),
  ((SELECT id FROM products WHERE slug = 'giay-truot-van-skate'), 'GDP-019-41-XANHNAVY', '{"size": "41", "color": "xanh navy"}', 499000, 25),
  ((SELECT id FROM products WHERE slug = 'giay-truot-van-skate'), 'GDP-019-42-XAM', '{"size": "42", "color": "xám"}', 499000, 8),
  ((SELECT id FROM products WHERE slug = 'giay-truot-van-skate'), 'GDP-019-43-XAM', '{"size": "43", "color": "xám"}', 499000, 25);

-- Giày dép: bien the cua "Giày bảo hộ lao động"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'giay-bao-ho-lao-dong'), 'GDP-020-40-BE', '{"size": "40", "color": "be"}', 449000, 40),
  ((SELECT id FROM products WHERE slug = 'giay-bao-ho-lao-dong'), 'GDP-020-41-BE', '{"size": "41", "color": "be"}', 449000, 20),
  ((SELECT id FROM products WHERE slug = 'giay-bao-ho-lao-dong'), 'GDP-020-42-XANHREU', '{"size": "42", "color": "xanh rêu"}', 449000, 12),
  ((SELECT id FROM products WHERE slug = 'giay-bao-ho-lao-dong'), 'GDP-020-43-XANHREU', '{"size": "43", "color": "xanh rêu"}', 449000, 50);

-- ---------------- Túi xách và balo (20 san pham) ----------------
INSERT IGNORE INTO products (shop_id, category_id, name, slug, description, brand, base_price, status, approval_status, reviewed_at, created_at) VALUES
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Balo laptop 15.6 inch chống nước', 'balo-laptop-15-6-inch-chong-nuoc', 'Balo laptop 15.6 inch chống nước - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Đường may chắc chắn, bảo hành đường chỉ 3 tháng.', 'Urban Bag', 399000, 'active', 'approved', NOW(), NOW() - INTERVAL 859 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Balo học sinh chống gù', 'balo-hoc-sinh-chong-gu', 'Balo học sinh chống gù - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Quai đeo êm, chịu tải tốt, thiết kế gọn gàng dễ phối đồ.', 'Aura Carry', 349000, 'active', 'approved', NOW(), NOW() - INTERVAL 858 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Balo du lịch 40L', 'balo-du-lich-40l', 'Balo du lịch 40L - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Đường may chắc chắn, bảo hành đường chỉ 3 tháng.', 'Bag Studio', 699000, 'active', 'approved', NOW(), NOW() - INTERVAL 857 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Túi đeo chéo nam', 'tui-deo-cheo-nam', 'Túi đeo chéo nam - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Quai đeo êm, chịu tải tốt, thiết kế gọn gàng dễ phối đồ.', 'Urban Bag', 249000, 'active', 'approved', NOW(), NOW() - INTERVAL 856 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Túi đeo chéo nữ mini', 'tui-deo-cheo-nu-mini', 'Túi đeo chéo nữ mini - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Đường may chắc chắn, bảo hành đường chỉ 3 tháng.', 'Aura Carry', 289000, 'active', 'approved', NOW(), NOW() - INTERVAL 855 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Túi tote vải canvas', 'tui-tote-vai-canvas', 'Túi tote vải canvas - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Quai đeo êm, chịu tải tốt, thiết kế gọn gàng dễ phối đồ.', 'Bag Studio', 159000, 'active', 'approved', NOW(), NOW() - INTERVAL 854 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Túi xách nữ công sở', 'tui-xach-nu-cong-so', 'Túi xách nữ công sở - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Đường may chắc chắn, bảo hành đường chỉ 3 tháng.', 'Urban Bag', 599000, 'active', 'approved', NOW(), NOW() - INTERVAL 853 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Túi clutch cầm tay', 'tui-clutch-cam-tay', 'Túi clutch cầm tay - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Quai đeo êm, chịu tải tốt, thiết kế gọn gàng dễ phối đồ.', 'Aura Carry', 249000, 'active', 'approved', NOW(), NOW() - INTERVAL 852 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Ví nam da bò', 'vi-nam-da-bo', 'Ví nam da bò - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Đường may chắc chắn, bảo hành đường chỉ 3 tháng.', 'Bag Studio', 349000, 'active', 'approved', NOW(), NOW() - INTERVAL 851 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Ví nữ dài cầm tay', 'vi-nu-dai-cam-tay', 'Ví nữ dài cầm tay - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Quai đeo êm, chịu tải tốt, thiết kế gọn gàng dễ phối đồ.', 'Urban Bag', 299000, 'active', 'approved', NOW(), NOW() - INTERVAL 850 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Ví card holder mini', 'vi-card-holder-mini', 'Ví card holder mini - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Đường may chắc chắn, bảo hành đường chỉ 3 tháng.', 'Aura Carry', 149000, 'active', 'approved', NOW(), NOW() - INTERVAL 849 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Túi đựng laptop 14 inch', 'tui-dung-laptop-14-inch', 'Túi đựng laptop 14 inch - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Quai đeo êm, chịu tải tốt, thiết kế gọn gàng dễ phối đồ.', 'Bag Studio', 199000, 'active', 'approved', NOW(), NOW() - INTERVAL 848 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Túi trống thể thao', 'tui-trong-the-thao', 'Túi trống thể thao - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Đường may chắc chắn, bảo hành đường chỉ 3 tháng.', 'Urban Bag', 329000, 'active', 'approved', NOW(), NOW() - INTERVAL 847 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Vali kéo 24 inch', 'vali-keo-24-inch', 'Vali kéo 24 inch - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Quai đeo êm, chịu tải tốt, thiết kế gọn gàng dễ phối đồ.', 'Aura Carry', 999000, 'active', 'approved', NOW(), NOW() - INTERVAL 846 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Vali kéo 20 inch (xách tay)', 'vali-keo-20-inch-xach-tay', 'Vali kéo 20 inch (xách tay) - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Đường may chắc chắn, bảo hành đường chỉ 3 tháng.', 'Bag Studio', 799000, 'active', 'approved', NOW(), NOW() - INTERVAL 845 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Túi du lịch gấp gọn', 'tui-du-lich-gap-gon', 'Túi du lịch gấp gọn - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Quai đeo êm, chịu tải tốt, thiết kế gọn gàng dễ phối đồ.', 'Urban Bag', 259000, 'active', 'approved', NOW(), NOW() - INTERVAL 844 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Balo mini nữ', 'balo-mini-nu', 'Balo mini nữ - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Đường may chắc chắn, bảo hành đường chỉ 3 tháng.', 'Aura Carry', 279000, 'active', 'approved', NOW(), NOW() - INTERVAL 843 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Túi đựng mỹ phẩm', 'tui-dung-my-pham', 'Túi đựng mỹ phẩm - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Quai đeo êm, chịu tải tốt, thiết kế gọn gàng dễ phối đồ.', 'Bag Studio', 119000, 'active', 'approved', NOW(), NOW() - INTERVAL 842 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Thắt lưng nam da', 'that-lung-nam-da', 'Thắt lưng nam da - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Đường may chắc chắn, bảo hành đường chỉ 3 tháng.', 'Urban Bag', 249000, 'active', 'approved', NOW(), NOW() - INTERVAL 841 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'tui-xach-va-balo'), 'Túi bao tử nam', 'tui-bao-tu-nam', 'Túi bao tử nam - Vải chống nước nhẹ, khóa kéo trơn tru, nhiều ngăn tiện lợi cho đồ dùng hằng ngày. Quai đeo êm, chịu tải tốt, thiết kế gọn gàng dễ phối đồ.', 'Aura Carry', 179000, 'active', 'approved', NOW(), NOW() - INTERVAL 840 SECOND);

-- Túi xách và balo: bien the cua "Balo laptop 15.6 inch chống nước"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'balo-laptop-15-6-inch-chong-nuoc'), 'TXB-001-BE', '{"color": "be"}', 399000, 25),
  ((SELECT id FROM products WHERE slug = 'balo-laptop-15-6-inch-chong-nuoc'), 'TXB-001-TRANG', '{"color": "trắng"}', 399000, 12);

-- Túi xách và balo: bien the cua "Balo học sinh chống gù"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'balo-hoc-sinh-chong-gu'), 'TXB-002-TRANG', '{"color": "trắng"}', 349000, 20),
  ((SELECT id FROM products WHERE slug = 'balo-hoc-sinh-chong-gu'), 'TXB-002-XANHNAVY', '{"color": "xanh navy"}', 349000, 60);

-- Túi xách và balo: bien the cua "Balo du lịch 40L"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'balo-du-lich-40l'), 'TXB-003-HONGPASTEL', '{"color": "hồng pastel"}', 699000, 30),
  ((SELECT id FROM products WHERE slug = 'balo-du-lich-40l'), 'TXB-003-DODO', '{"color": "đỏ đô"}', 699000, 30);

-- Túi xách và balo: bien the cua "Túi đeo chéo nam"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tui-deo-cheo-nam'), 'TXB-004-DEN', '{"color": "đen"}', 249000, 100),
  ((SELECT id FROM products WHERE slug = 'tui-deo-cheo-nam'), 'TXB-004-BE', '{"color": "be"}', 249000, 25);

-- Túi xách và balo: bien the cua "Túi đeo chéo nữ mini"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tui-deo-cheo-nu-mini'), 'TXB-005-XANHREU', '{"color": "xanh rêu"}', 289000, 8),
  ((SELECT id FROM products WHERE slug = 'tui-deo-cheo-nu-mini'), 'TXB-005-XANHNAVY', '{"color": "xanh navy"}', 289000, 80);

-- Túi xách và balo: bien the cua "Túi tote vải canvas"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tui-tote-vai-canvas'), 'TXB-006-HONGPASTEL', '{"color": "hồng pastel"}', 159000, 80),
  ((SELECT id FROM products WHERE slug = 'tui-tote-vai-canvas'), 'TXB-006-DODO', '{"color": "đỏ đô"}', 159000, 80);

-- Túi xách và balo: bien the cua "Túi xách nữ công sở"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tui-xach-nu-cong-so'), 'TXB-007-XAM', '{"color": "xám"}', 599000, 25),
  ((SELECT id FROM products WHERE slug = 'tui-xach-nu-cong-so'), 'TXB-007-HONGPASTEL', '{"color": "hồng pastel"}', 599000, 80);

-- Túi xách và balo: bien the cua "Túi clutch cầm tay"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tui-clutch-cam-tay'), 'TXB-008-DODO', '{"color": "đỏ đô"}', 249000, 30),
  ((SELECT id FROM products WHERE slug = 'tui-clutch-cam-tay'), 'TXB-008-DEN', '{"color": "đen"}', 249000, 100);

-- Túi xách và balo: bien the cua "Ví nam da bò"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'vi-nam-da-bo'), 'TXB-009-XANHNAVY', '{"color": "xanh navy"}', 349000, 20),
  ((SELECT id FROM products WHERE slug = 'vi-nam-da-bo'), 'TXB-009-DEN', '{"color": "đen"}', 349000, 50);

-- Túi xách và balo: bien the cua "Ví nữ dài cầm tay"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'vi-nu-dai-cam-tay'), 'TXB-010-BE', '{"color": "be"}', 299000, 25),
  ((SELECT id FROM products WHERE slug = 'vi-nu-dai-cam-tay'), 'TXB-010-TRANG', '{"color": "trắng"}', 299000, 60);

-- Túi xách và balo: bien the cua "Ví card holder mini"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'vi-card-holder-mini'), 'TXB-011-XANHREU', '{"color": "xanh rêu"}', 149000, 120),
  ((SELECT id FROM products WHERE slug = 'vi-card-holder-mini'), 'TXB-011-HONGPASTEL', '{"color": "hồng pastel"}', 149000, 120);

-- Túi xách và balo: bien the cua "Túi đựng laptop 14 inch"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tui-dung-laptop-14-inch'), 'TXB-012-HONGPASTEL', '{"color": "hồng pastel"}', 199000, 40),
  ((SELECT id FROM products WHERE slug = 'tui-dung-laptop-14-inch'), 'TXB-012-XANHREU', '{"color": "xanh rêu"}', 199000, 25);

-- Túi xách và balo: bien the cua "Túi trống thể thao"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tui-trong-the-thao'), 'TXB-013-DEN', '{"color": "đen"}', 329000, 120),
  ((SELECT id FROM products WHERE slug = 'tui-trong-the-thao'), 'TXB-013-HONGPASTEL', '{"color": "hồng pastel"}', 329000, 15);

-- Túi xách và balo: bien the cua "Vali kéo 24 inch"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'vali-keo-24-inch'), 'TXB-014-TRANG', '{"color": "trắng"}', 999000, 20),
  ((SELECT id FROM products WHERE slug = 'vali-keo-24-inch'), 'TXB-014-DODO', '{"color": "đỏ đô"}', 999000, 25);

-- Túi xách và balo: bien the cua "Vali kéo 20 inch (xách tay)"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'vali-keo-20-inch-xach-tay'), 'TXB-015-DEN', '{"color": "đen"}', 799000, 15),
  ((SELECT id FROM products WHERE slug = 'vali-keo-20-inch-xach-tay'), 'TXB-015-XANHREU', '{"color": "xanh rêu"}', 799000, 120);

-- Túi xách và balo: bien the cua "Túi du lịch gấp gọn"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tui-du-lich-gap-gon'), 'TXB-016-HONGPASTEL', '{"color": "hồng pastel"}', 259000, 20),
  ((SELECT id FROM products WHERE slug = 'tui-du-lich-gap-gon'), 'TXB-016-BE', '{"color": "be"}', 259000, 60);

-- Túi xách và balo: bien the cua "Balo mini nữ"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'balo-mini-nu'), 'TXB-017-DODO', '{"color": "đỏ đô"}', 279000, 50),
  ((SELECT id FROM products WHERE slug = 'balo-mini-nu'), 'TXB-017-DEN', '{"color": "đen"}', 279000, 100);

-- Túi xách và balo: bien the cua "Túi đựng mỹ phẩm"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tui-dung-my-pham'), 'TXB-018-XAM', '{"color": "xám"}', 119000, 120),
  ((SELECT id FROM products WHERE slug = 'tui-dung-my-pham'), 'TXB-018-BE', '{"color": "be"}', 119000, 5);

-- Túi xách và balo: bien the cua "Thắt lưng nam da"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'that-lung-nam-da'), 'TXB-019-105CM-NAU', '{"size": "105cm", "color": "nâu"}', 249000, 25),
  ((SELECT id FROM products WHERE slug = 'that-lung-nam-da'), 'TXB-019-115CM-NAU', '{"size": "115cm", "color": "nâu"}', 249000, 15);

-- Túi xách và balo: bien the cua "Túi bao tử nam"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tui-bao-tu-nam'), 'TXB-020-HONGPASTEL', '{"color": "hồng pastel"}', 179000, 60),
  ((SELECT id FROM products WHERE slug = 'tui-bao-tu-nam'), 'TXB-020-TRANG', '{"color": "trắng"}', 179000, 80);

-- ---------------- Làm đẹp và chăm sóc cá nhân (20 san pham) ----------------
INSERT IGNORE INTO products (shop_id, category_id, name, slug, description, brand, base_price, status, approval_status, reviewed_at, created_at) VALUES
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Sữa rửa mặt dịu nhẹ', 'sua-rua-mat-diu-nhe', 'Sữa rửa mặt dịu nhẹ - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sản phẩm có hạn sử dụng rõ ràng, bảo quản nơi khô ráo, thoáng mát.', 'Aura Beauty', 149000, 'active', 'approved', NOW(), NOW() - INTERVAL 839 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Kem chống nắng SPF50+', 'kem-chong-nang-spf50', 'Kem chống nắng SPF50+ - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sử dụng đều đặn mỗi ngày để cho hiệu quả tốt nhất.', 'Natural Care', 229000, 'active', 'approved', NOW(), NOW() - INTERVAL 838 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Serum vitamin C', 'serum-vitamin-c', 'Serum vitamin C - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sản phẩm có hạn sử dụng rõ ràng, bảo quản nơi khô ráo, thoáng mát.', 'Pure Skin', 299000, 'active', 'approved', NOW(), NOW() - INTERVAL 837 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Kem dưỡng ẩm ban đêm', 'kem-duong-am-ban-dem', 'Kem dưỡng ẩm ban đêm - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sử dụng đều đặn mỗi ngày để cho hiệu quả tốt nhất.', 'Aura Beauty', 259000, 'active', 'approved', NOW(), NOW() - INTERVAL 836 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Toner cân bằng da', 'toner-can-bang-da', 'Toner cân bằng da - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sản phẩm có hạn sử dụng rõ ràng, bảo quản nơi khô ráo, thoáng mát.', 'Natural Care', 189000, 'active', 'approved', NOW(), NOW() - INTERVAL 835 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Mặt nạ giấy dưỡng da (hộp 10 miếng)', 'mat-na-giay-duong-da-hop-10-mieng', 'Mặt nạ giấy dưỡng da (hộp 10 miếng) - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sử dụng đều đặn mỗi ngày để cho hiệu quả tốt nhất.', 'Pure Skin', 129000, 'active', 'approved', NOW(), NOW() - INTERVAL 834 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Nước tẩy trang dịu nhẹ', 'nuoc-tay-trang-diu-nhe', 'Nước tẩy trang dịu nhẹ - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sản phẩm có hạn sử dụng rõ ràng, bảo quản nơi khô ráo, thoáng mát.', 'Aura Beauty', 169000, 'active', 'approved', NOW(), NOW() - INTERVAL 833 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Son thỏi lì', 'son-thoi-li', 'Son thỏi lì - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sử dụng đều đặn mỗi ngày để cho hiệu quả tốt nhất.', 'Natural Care', 189000, 'active', 'approved', NOW(), NOW() - INTERVAL 832 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Son dưỡng có màu', 'son-duong-co-mau', 'Son dưỡng có màu - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sản phẩm có hạn sử dụng rõ ràng, bảo quản nơi khô ráo, thoáng mát.', 'Pure Skin', 99000, 'active', 'approved', NOW(), NOW() - INTERVAL 831 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Phấn phủ kiềm dầu', 'phan-phu-kiem-dau', 'Phấn phủ kiềm dầu - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sử dụng đều đặn mỗi ngày để cho hiệu quả tốt nhất.', 'Aura Beauty', 199000, 'active', 'approved', NOW(), NOW() - INTERVAL 830 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Cushion nền che khuyết điểm', 'cushion-nen-che-khuyet-diem', 'Cushion nền che khuyết điểm - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sản phẩm có hạn sử dụng rõ ràng, bảo quản nơi khô ráo, thoáng mát.', 'Natural Care', 399000, 'active', 'approved', NOW(), NOW() - INTERVAL 829 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Mascara chống trôi', 'mascara-chong-troi', 'Mascara chống trôi - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sử dụng đều đặn mỗi ngày để cho hiệu quả tốt nhất.', 'Pure Skin', 159000, 'active', 'approved', NOW(), NOW() - INTERVAL 828 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Dầu gội thảo dược', 'dau-goi-thao-duoc', 'Dầu gội thảo dược - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sản phẩm có hạn sử dụng rõ ràng, bảo quản nơi khô ráo, thoáng mát.', 'Aura Beauty', 169000, 'active', 'approved', NOW(), NOW() - INTERVAL 827 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Dầu xả phục hồi tóc', 'dau-xa-phuc-hoi-toc', 'Dầu xả phục hồi tóc - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sử dụng đều đặn mỗi ngày để cho hiệu quả tốt nhất.', 'Natural Care', 159000, 'active', 'approved', NOW(), NOW() - INTERVAL 826 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Sữa tắm hương hoa', 'sua-tam-huong-hoa', 'Sữa tắm hương hoa - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sản phẩm có hạn sử dụng rõ ràng, bảo quản nơi khô ráo, thoáng mát.', 'Pure Skin', 129000, 'active', 'approved', NOW(), NOW() - INTERVAL 825 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Kem đánh răng than hoạt tính', 'kem-danh-rang-than-hoat-tinh', 'Kem đánh răng than hoạt tính - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sử dụng đều đặn mỗi ngày để cho hiệu quả tốt nhất.', 'Aura Beauty', 69000, 'active', 'approved', NOW(), NOW() - INTERVAL 824 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Bàn chải điện đầu mềm', 'ban-chai-dien-dau-mem', 'Bàn chải điện đầu mềm - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sản phẩm có hạn sử dụng rõ ràng, bảo quản nơi khô ráo, thoáng mát.', 'Natural Care', 349000, 'active', 'approved', NOW(), NOW() - INTERVAL 823 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Máy sấy tóc 1800W', 'may-say-toc-1800w', 'Máy sấy tóc 1800W - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sử dụng đều đặn mỗi ngày để cho hiệu quả tốt nhất.', 'Pure Skin', 449000, 'active', 'approved', NOW(), NOW() - INTERVAL 822 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Máy cạo râu mini', 'may-cao-rau-mini', 'Máy cạo râu mini - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sản phẩm có hạn sử dụng rõ ràng, bảo quản nơi khô ráo, thoáng mát.', 'Aura Beauty', 399000, 'active', 'approved', NOW(), NOW() - INTERVAL 821 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'lam-dep-va-cham-soc-ca-nhan'), 'Nước hoa nữ 50ml', 'nuoc-hoa-nu-50ml', 'Nước hoa nữ 50ml - Thành phần dịu nhẹ, phù hợp nhiều loại da, không gây cảm giác bết dính. Sử dụng đều đặn mỗi ngày để cho hiệu quả tốt nhất.', 'Natural Care', 449000, 'active', 'approved', NOW(), NOW() - INTERVAL 820 SECOND);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Sữa rửa mặt dịu nhẹ"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'sua-rua-mat-diu-nhe'), 'LDC-001-100ML', '{"capacity": "100ml"}', 149000, 20),
  ((SELECT id FROM products WHERE slug = 'sua-rua-mat-diu-nhe'), 'LDC-001-200ML', '{"capacity": "200ml"}', 238000, 8);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Kem chống nắng SPF50+"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'kem-chong-nang-spf50'), 'LDC-002-100ML', '{"capacity": "100ml"}', 229000, 50),
  ((SELECT id FROM products WHERE slug = 'kem-chong-nang-spf50'), 'LDC-002-200ML', '{"capacity": "200ml"}', 366000, 80);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Serum vitamin C"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'serum-vitamin-c'), 'LDC-003-100ML', '{"capacity": "100ml"}', 299000, 5),
  ((SELECT id FROM products WHERE slug = 'serum-vitamin-c'), 'LDC-003-200ML', '{"capacity": "200ml"}', 478000, 20);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Kem dưỡng ẩm ban đêm"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'kem-duong-am-ban-dem'), 'LDC-004-100ML', '{"capacity": "100ml"}', 259000, 12),
  ((SELECT id FROM products WHERE slug = 'kem-duong-am-ban-dem'), 'LDC-004-200ML', '{"capacity": "200ml"}', 414000, 50);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Toner cân bằng da"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'toner-can-bang-da'), 'LDC-005-100ML', '{"capacity": "100ml"}', 189000, 80),
  ((SELECT id FROM products WHERE slug = 'toner-can-bang-da'), 'LDC-005-200ML', '{"capacity": "200ml"}', 302000, 80);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Mặt nạ giấy dưỡng da (hộp 10 miếng)"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'mat-na-giay-duong-da-hop-10-mieng'), 'LDC-006-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 129000, 25);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Nước tẩy trang dịu nhẹ"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'nuoc-tay-trang-diu-nhe'), 'LDC-007-100ML', '{"capacity": "100ml"}', 169000, 40),
  ((SELECT id FROM products WHERE slug = 'nuoc-tay-trang-diu-nhe'), 'LDC-007-200ML', '{"capacity": "200ml"}', 270000, 20);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Son thỏi lì"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'son-thoi-li'), 'LDC-008-DOGACH', '{"shade": "đỏ gạch"}', 189000, 40),
  ((SELECT id FROM products WHERE slug = 'son-thoi-li'), 'LDC-008-DOCAM', '{"shade": "đỏ cam"}', 189000, 12),
  ((SELECT id FROM products WHERE slug = 'son-thoi-li'), 'LDC-008-NUDE', '{"shade": "nude"}', 189000, 5);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Son dưỡng có màu"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'son-duong-co-mau'), 'LDC-009-DOGACH', '{"shade": "đỏ gạch"}', 99000, 15),
  ((SELECT id FROM products WHERE slug = 'son-duong-co-mau'), 'LDC-009-NUDE', '{"shade": "nude"}', 99000, 25),
  ((SELECT id FROM products WHERE slug = 'son-duong-co-mau'), 'LDC-009-HONGDAT', '{"shade": "hồng đất"}', 99000, 20);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Phấn phủ kiềm dầu"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'phan-phu-kiem-dau'), 'LDC-010-HONGDAT', '{"shade": "hồng đất"}', 199000, 8),
  ((SELECT id FROM products WHERE slug = 'phan-phu-kiem-dau'), 'LDC-010-DOCAM', '{"shade": "đỏ cam"}', 199000, 100),
  ((SELECT id FROM products WHERE slug = 'phan-phu-kiem-dau'), 'LDC-010-NUDE', '{"shade": "nude"}', 199000, 100);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Cushion nền che khuyết điểm"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'cushion-nen-che-khuyet-diem'), 'LDC-011-NUDE', '{"shade": "nude"}', 399000, 50),
  ((SELECT id FROM products WHERE slug = 'cushion-nen-che-khuyet-diem'), 'LDC-011-DOCAM', '{"shade": "đỏ cam"}', 399000, 60),
  ((SELECT id FROM products WHERE slug = 'cushion-nen-che-khuyet-diem'), 'LDC-011-DOGACH', '{"shade": "đỏ gạch"}', 399000, 25);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Mascara chống trôi"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'mascara-chong-troi'), 'LDC-012-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 159000, 80);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Dầu gội thảo dược"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'dau-goi-thao-duoc'), 'LDC-013-100ML', '{"capacity": "100ml"}', 169000, 12),
  ((SELECT id FROM products WHERE slug = 'dau-goi-thao-duoc'), 'LDC-013-200ML', '{"capacity": "200ml"}', 270000, 8);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Dầu xả phục hồi tóc"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'dau-xa-phuc-hoi-toc'), 'LDC-014-100ML', '{"capacity": "100ml"}', 159000, 20),
  ((SELECT id FROM products WHERE slug = 'dau-xa-phuc-hoi-toc'), 'LDC-014-200ML', '{"capacity": "200ml"}', 254000, 50);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Sữa tắm hương hoa"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'sua-tam-huong-hoa'), 'LDC-015-100ML', '{"capacity": "100ml"}', 129000, 8),
  ((SELECT id FROM products WHERE slug = 'sua-tam-huong-hoa'), 'LDC-015-200ML', '{"capacity": "200ml"}', 206000, 60);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Kem đánh răng than hoạt tính"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'kem-danh-rang-than-hoat-tinh'), 'LDC-016-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 69000, 40);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Bàn chải điện đầu mềm"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ban-chai-dien-dau-mem'), 'LDC-017-XAM', '{"color": "xám"}', 349000, 30),
  ((SELECT id FROM products WHERE slug = 'ban-chai-dien-dau-mem'), 'LDC-017-TRANG', '{"color": "trắng"}', 349000, 50);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Máy sấy tóc 1800W"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'may-say-toc-1800w'), 'LDC-018-XANHNAVY', '{"color": "xanh navy"}', 449000, 15),
  ((SELECT id FROM products WHERE slug = 'may-say-toc-1800w'), 'LDC-018-BE', '{"color": "be"}', 449000, 120);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Máy cạo râu mini"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'may-cao-rau-mini'), 'LDC-019-BE', '{"color": "be"}', 399000, 100),
  ((SELECT id FROM products WHERE slug = 'may-cao-rau-mini'), 'LDC-019-XANHREU', '{"color": "xanh rêu"}', 399000, 40);

-- Làm đẹp và chăm sóc cá nhân: bien the cua "Nước hoa nữ 50ml"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'nuoc-hoa-nu-50ml'), 'LDC-020-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 449000, 80);

-- ---------------- Thể thao và dã ngoại (20 san pham) ----------------
INSERT IGNORE INTO products (shop_id, category_id, name, slug, description, brand, base_price, status, approval_status, reviewed_at, created_at) VALUES
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Thảm tập yoga TPE 6mm', 'tham-tap-yoga-tpe-6mm', 'Thảm tập yoga TPE 6mm - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Đổi trả trong 7 ngày nếu sản phẩm lỗi do nhà sản xuất.', 'Aura Outdoor', 249000, 'active', 'approved', NOW(), NOW() - INTERVAL 819 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Tạ tay cao su 5kg (cặp)', 'ta-tay-cao-su-5kg-cap', 'Tạ tay cao su 5kg (cặp) - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Thiết kế gọn nhẹ, dễ mang theo, sử dụng thoải mái.', 'Active Life', 349000, 'active', 'approved', NOW(), NOW() - INTERVAL 818 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Dây kháng lực tập gym (bộ 5)', 'day-khang-luc-tap-gym-bo-5', 'Dây kháng lực tập gym (bộ 5) - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Đổi trả trong 7 ngày nếu sản phẩm lỗi do nhà sản xuất.', 'Sport Pro', 149000, 'active', 'approved', NOW(), NOW() - INTERVAL 817 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Dây nhảy thể dục', 'day-nhay-the-duc', 'Dây nhảy thể dục - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Thiết kế gọn nhẹ, dễ mang theo, sử dụng thoải mái.', 'Aura Outdoor', 79000, 'active', 'approved', NOW(), NOW() - INTERVAL 816 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Bóng đá số 5', 'bong-da-so-5', 'Bóng đá số 5 - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Đổi trả trong 7 ngày nếu sản phẩm lỗi do nhà sản xuất.', 'Active Life', 289000, 'active', 'approved', NOW(), NOW() - INTERVAL 815 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Bóng rổ size 7', 'bong-ro-size-7', 'Bóng rổ size 7 - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Thiết kế gọn nhẹ, dễ mang theo, sử dụng thoải mái.', 'Sport Pro', 349000, 'active', 'approved', NOW(), NOW() - INTERVAL 814 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Vợt cầu lông (cặp)', 'vot-cau-long-cap', 'Vợt cầu lông (cặp) - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Đổi trả trong 7 ngày nếu sản phẩm lỗi do nhà sản xuất.', 'Aura Outdoor', 399000, 'active', 'approved', NOW(), NOW() - INTERVAL 813 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Quả cầu lông (hộp 12 quả)', 'qua-cau-long-hop-12-qua', 'Quả cầu lông (hộp 12 quả) - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Thiết kế gọn nhẹ, dễ mang theo, sử dụng thoải mái.', 'Active Life', 189000, 'active', 'approved', NOW(), NOW() - INTERVAL 812 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Găng tay tập gym', 'gang-tay-tap-gym', 'Găng tay tập gym - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Đổi trả trong 7 ngày nếu sản phẩm lỗi do nhà sản xuất.', 'Sport Pro', 129000, 'active', 'approved', NOW(), NOW() - INTERVAL 811 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Bình nước thể thao 1L', 'binh-nuoc-the-thao-1l', 'Bình nước thể thao 1L - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Thiết kế gọn nhẹ, dễ mang theo, sử dụng thoải mái.', 'Aura Outdoor', 129000, 'active', 'approved', NOW(), NOW() - INTERVAL 810 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Mũ lưỡi trai thể thao', 'mu-luoi-trai-the-thao', 'Mũ lưỡi trai thể thao - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Đổi trả trong 7 ngày nếu sản phẩm lỗi do nhà sản xuất.', 'Active Life', 119000, 'active', 'approved', NOW(), NOW() - INTERVAL 809 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Áo thun thể thao nam', 'ao-thun-the-thao-nam', 'Áo thun thể thao nam - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Thiết kế gọn nhẹ, dễ mang theo, sử dụng thoải mái.', 'Sport Pro', 179000, 'active', 'approved', NOW(), NOW() - INTERVAL 808 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Quần legging thể thao nữ', 'quan-legging-the-thao-nu', 'Quần legging thể thao nữ - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Đổi trả trong 7 ngày nếu sản phẩm lỗi do nhà sản xuất.', 'Aura Outdoor', 249000, 'active', 'approved', NOW(), NOW() - INTERVAL 807 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Lều cắm trại 2 người', 'leu-cam-trai-2-nguoi', 'Lều cắm trại 2 người - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Thiết kế gọn nhẹ, dễ mang theo, sử dụng thoải mái.', 'Active Life', 799000, 'active', 'approved', NOW(), NOW() - INTERVAL 806 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Túi ngủ văn phòng', 'tui-ngu-van-phong', 'Túi ngủ văn phòng - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Đổi trả trong 7 ngày nếu sản phẩm lỗi do nhà sản xuất.', 'Sport Pro', 349000, 'active', 'approved', NOW(), NOW() - INTERVAL 805 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Đèn pin siêu sáng sạc USB', 'den-pin-sieu-sang-sac-usb', 'Đèn pin siêu sáng sạc USB - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Thiết kế gọn nhẹ, dễ mang theo, sử dụng thoải mái.', 'Aura Outdoor', 199000, 'active', 'approved', NOW(), NOW() - INTERVAL 804 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Ghế xếp dã ngoại', 'ghe-xep-da-ngoai', 'Ghế xếp dã ngoại - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Đổi trả trong 7 ngày nếu sản phẩm lỗi do nhà sản xuất.', 'Active Life', 299000, 'active', 'approved', NOW(), NOW() - INTERVAL 803 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Bộ dụng cụ câu cá', 'bo-dung-cu-cau-ca', 'Bộ dụng cụ câu cá - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Thiết kế gọn nhẹ, dễ mang theo, sử dụng thoải mái.', 'Sport Pro', 449000, 'active', 'approved', NOW(), NOW() - INTERVAL 802 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Ba lô leo núi 30L', 'ba-lo-leo-nui-30l', 'Ba lô leo núi 30L - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Đổi trả trong 7 ngày nếu sản phẩm lỗi do nhà sản xuất.', 'Aura Outdoor', 599000, 'active', 'approved', NOW(), NOW() - INTERVAL 801 SECOND),
  (COALESCE((SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1 OFFSET 1), (SELECT id FROM shops WHERE status = 'approved' ORDER BY id LIMIT 1), (SELECT id FROM shops ORDER BY id LIMIT 1)), (SELECT id FROM categories WHERE slug = 'the-thao-va-da-ngoai'), 'Đồng hồ thể thao thông minh', 'dong-ho-the-thao-thong-minh', 'Đồng hồ thể thao thông minh - Chất liệu bền bỉ, chịu lực tốt, phù hợp luyện tập và hoạt động ngoài trời. Thiết kế gọn nhẹ, dễ mang theo, sử dụng thoải mái.', 'Active Life', 799000, 'active', 'approved', NOW(), NOW() - INTERVAL 800 SECOND);

-- Thể thao và dã ngoại: bien the cua "Thảm tập yoga TPE 6mm"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tham-tap-yoga-tpe-6mm'), 'TTD-001-DODO', '{"color": "đỏ đô"}', 249000, 80),
  ((SELECT id FROM products WHERE slug = 'tham-tap-yoga-tpe-6mm'), 'TTD-001-XANHNAVY', '{"color": "xanh navy"}', 249000, 30);

-- Thể thao và dã ngoại: bien the cua "Tạ tay cao su 5kg (cặp)"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ta-tay-cao-su-5kg-cap'), 'TTD-002-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 349000, 60);

-- Thể thao và dã ngoại: bien the cua "Dây kháng lực tập gym (bộ 5)"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'day-khang-luc-tap-gym-bo-5'), 'TTD-003-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 149000, 12);

-- Thể thao và dã ngoại: bien the cua "Dây nhảy thể dục"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'day-nhay-the-duc'), 'TTD-004-XANHNAVY', '{"color": "xanh navy"}', 79000, 120),
  ((SELECT id FROM products WHERE slug = 'day-nhay-the-duc'), 'TTD-004-XANHREU', '{"color": "xanh rêu"}', 79000, 80);

-- Thể thao và dã ngoại: bien the cua "Bóng đá số 5"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'bong-da-so-5'), 'TTD-005-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 289000, 80);

-- Thể thao và dã ngoại: bien the cua "Bóng rổ size 7"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'bong-ro-size-7'), 'TTD-006-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 349000, 120);

-- Thể thao và dã ngoại: bien the cua "Vợt cầu lông (cặp)"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'vot-cau-long-cap'), 'TTD-007-BE', '{"color": "be"}', 399000, 12),
  ((SELECT id FROM products WHERE slug = 'vot-cau-long-cap'), 'TTD-007-XANHREU', '{"color": "xanh rêu"}', 399000, 12);

-- Thể thao và dã ngoại: bien the cua "Quả cầu lông (hộp 12 quả)"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'qua-cau-long-hop-12-qua'), 'TTD-008-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 189000, 100);

-- Thể thao và dã ngoại: bien the cua "Găng tay tập gym"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'gang-tay-tap-gym'), 'TTD-009-M-DODO', '{"size": "M", "color": "đỏ đô"}', 129000, 40),
  ((SELECT id FROM products WHERE slug = 'gang-tay-tap-gym'), 'TTD-009-L-DODO', '{"size": "L", "color": "đỏ đô"}', 129000, 12),
  ((SELECT id FROM products WHERE slug = 'gang-tay-tap-gym'), 'TTD-009-L-TRANG', '{"size": "L", "color": "trắng"}', 129000, 12),
  ((SELECT id FROM products WHERE slug = 'gang-tay-tap-gym'), 'TTD-009-XL-TRANG', '{"size": "XL", "color": "trắng"}', 129000, 100);

-- Thể thao và dã ngoại: bien the cua "Bình nước thể thao 1L"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'binh-nuoc-the-thao-1l'), 'TTD-010-DEN', '{"color": "đen"}', 129000, 12),
  ((SELECT id FROM products WHERE slug = 'binh-nuoc-the-thao-1l'), 'TTD-010-XANHREU', '{"color": "xanh rêu"}', 129000, 80);

-- Thể thao và dã ngoại: bien the cua "Mũ lưỡi trai thể thao"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'mu-luoi-trai-the-thao'), 'TTD-011-XANHNAVY', '{"color": "xanh navy"}', 119000, 80),
  ((SELECT id FROM products WHERE slug = 'mu-luoi-trai-the-thao'), 'TTD-011-XAM', '{"color": "xám"}', 119000, 60);

-- Thể thao và dã ngoại: bien the cua "Áo thun thể thao nam"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ao-thun-the-thao-nam'), 'TTD-012-M-HONGPASTEL', '{"size": "M", "color": "hồng pastel"}', 179000, 5),
  ((SELECT id FROM products WHERE slug = 'ao-thun-the-thao-nam'), 'TTD-012-L-HONGPASTEL', '{"size": "L", "color": "hồng pastel"}', 179000, 20),
  ((SELECT id FROM products WHERE slug = 'ao-thun-the-thao-nam'), 'TTD-012-L-BE', '{"size": "L", "color": "be"}', 179000, 15),
  ((SELECT id FROM products WHERE slug = 'ao-thun-the-thao-nam'), 'TTD-012-XL-BE', '{"size": "XL", "color": "be"}', 179000, 50);

-- Thể thao và dã ngoại: bien the cua "Quần legging thể thao nữ"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'quan-legging-the-thao-nu'), 'TTD-013-M-DODO', '{"size": "M", "color": "đỏ đô"}', 249000, 8),
  ((SELECT id FROM products WHERE slug = 'quan-legging-the-thao-nu'), 'TTD-013-L-DODO', '{"size": "L", "color": "đỏ đô"}', 249000, 40),
  ((SELECT id FROM products WHERE slug = 'quan-legging-the-thao-nu'), 'TTD-013-L-BE', '{"size": "L", "color": "be"}', 249000, 80),
  ((SELECT id FROM products WHERE slug = 'quan-legging-the-thao-nu'), 'TTD-013-XL-BE', '{"size": "XL", "color": "be"}', 249000, 100);

-- Thể thao và dã ngoại: bien the cua "Lều cắm trại 2 người"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'leu-cam-trai-2-nguoi'), 'TTD-014-XANHREU', '{"color": "xanh rêu"}', 799000, 25),
  ((SELECT id FROM products WHERE slug = 'leu-cam-trai-2-nguoi'), 'TTD-014-TRANG', '{"color": "trắng"}', 799000, 12);

-- Thể thao và dã ngoại: bien the cua "Túi ngủ văn phòng"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'tui-ngu-van-phong'), 'TTD-015-DEN', '{"color": "đen"}', 349000, 5),
  ((SELECT id FROM products WHERE slug = 'tui-ngu-van-phong'), 'TTD-015-XAM', '{"color": "xám"}', 349000, 5);

-- Thể thao và dã ngoại: bien the cua "Đèn pin siêu sáng sạc USB"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'den-pin-sieu-sang-sac-usb'), 'TTD-016-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 199000, 60);

-- Thể thao và dã ngoại: bien the cua "Ghế xếp dã ngoại"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ghe-xep-da-ngoai'), 'TTD-017-BE', '{"color": "be"}', 299000, 120),
  ((SELECT id FROM products WHERE slug = 'ghe-xep-da-ngoai'), 'TTD-017-XANHNAVY', '{"color": "xanh navy"}', 299000, 5);

-- Thể thao và dã ngoại: bien the cua "Bộ dụng cụ câu cá"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'bo-dung-cu-cau-ca'), 'TTD-018-TIEUCHUAN', '{"option": "Tiêu chuẩn"}', 449000, 15);

-- Thể thao và dã ngoại: bien the cua "Ba lô leo núi 30L"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'ba-lo-leo-nui-30l'), 'TTD-019-TRANG', '{"color": "trắng"}', 599000, 80),
  ((SELECT id FROM products WHERE slug = 'ba-lo-leo-nui-30l'), 'TTD-019-XAM', '{"color": "xám"}', 599000, 30);

-- Thể thao và dã ngoại: bien the cua "Đồng hồ thể thao thông minh"
INSERT IGNORE INTO product_variants (product_id, sku, attributes, price, stock_quantity) VALUES
  ((SELECT id FROM products WHERE slug = 'dong-ho-the-thao-thong-minh'), 'TTD-020-XAM', '{"color": "xám"}', 799000, 12),
  ((SELECT id FROM products WHERE slug = 'dong-ho-the-thao-thong-minh'), 'TTD-020-XANHREU', '{"color": "xanh rêu"}', 799000, 15);

-- Kiem tra nhanh: so san pham da duyet
SELECT COUNT(*) AS so_san_pham FROM products WHERE approval_status = 'approved';

-- Kiem tra nhanh: so bien the
SELECT COUNT(*) AS so_bien_the FROM product_variants;
