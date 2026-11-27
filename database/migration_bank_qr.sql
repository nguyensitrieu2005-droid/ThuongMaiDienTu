-- ============================================================
-- NANG CAP: THANH TOAN CHUYEN KHOAN QR TRUC TIEP CHO TUNG CUA HANG
-- Chay DUNG 1 LAN. Neu database khong ten marketplace_db, doi dong USE.
-- ============================================================
USE marketplace_db;

-- 1. Tai khoan ngan hang nhan tien cua tung cua hang
ALTER TABLE shops
  ADD COLUMN bank_bin VARCHAR(10) NULL,
  ADD COLUMN bank_name VARCHAR(80) NULL,
  ADD COLUMN bank_account_no VARCHAR(30) NULL,
  ADD COLUMN bank_account_name VARCHAR(100) NULL;

-- 2. Thanh toan chuyen khoan theo tung don con (moi shop 1 ma QR rieng)
ALTER TABLE suborders
  ADD COLUMN pay_code VARCHAR(24) NULL,
  ADD COLUMN pay_amount DECIMAL(14,2) NULL,
  ADD COLUMN pay_status ENUM('unpaid','paid') NOT NULL DEFAULT 'unpaid',
  ADD COLUMN paid_at TIMESTAMP NULL,
  ADD COLUMN pay_ref VARCHAR(100) NULL,
  ADD COLUMN pay_channel VARCHAR(20) NULL,
  ADD UNIQUE KEY uq_suborders_pay_code (pay_code);

-- 3. Khoan "shop nop hoa hong cho san" (khi khach tra tien thang cho shop)
ALTER TABLE payouts
  ADD COLUMN direction ENUM('pay','collect') NOT NULL DEFAULT 'pay';

-- Kiem tra
SELECT COLUMN_NAME FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'suborders' AND COLUMN_NAME LIKE 'pay%';
