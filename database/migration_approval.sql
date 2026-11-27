-- ============================================================
-- NANG CAP: QUY TRINH ADMIN DUYET SAN PHAM VA DANH MUC
-- Chay DUNG 1 LAN. Neu database cua ban khong ten marketplace_db,
-- hay doi dong USE ben duoi (hoac xoa dong do neu da chon san database).
-- ============================================================
USE marketplace_db;

-- 1. San pham: them trang thai duyet
ALTER TABLE products
  ADD COLUMN approval_status ENUM('pending','approved','rejected') NOT NULL DEFAULT 'pending' AFTER status,
  ADD COLUMN reject_reason VARCHAR(255) NULL AFTER approval_status,
  ADD COLUMN reviewed_at TIMESTAMP NULL AFTER reject_reason;

-- San pham da co truoc day coi nhu da duoc duyet
UPDATE products SET approval_status = 'approved', reviewed_at = NOW();

-- 2. Danh muc: them trang thai duyet va shop de xuat
ALTER TABLE categories
  ADD COLUMN approval_status ENUM('pending','approved','rejected') NOT NULL DEFAULT 'approved' AFTER slug,
  ADD COLUMN proposed_by_shop_id BIGINT UNSIGNED NULL AFTER approval_status,
  ADD COLUMN reject_reason VARCHAR(255) NULL AFTER proposed_by_shop_id,
  ADD CONSTRAINT fk_categories_shop FOREIGN KEY (proposed_by_shop_id) REFERENCES shops(id) ON DELETE SET NULL;

-- Kiem tra
SELECT approval_status, COUNT(*) AS so_san_pham FROM products GROUP BY approval_status;
SELECT approval_status, COUNT(*) AS so_danh_muc FROM categories GROUP BY approval_status;
