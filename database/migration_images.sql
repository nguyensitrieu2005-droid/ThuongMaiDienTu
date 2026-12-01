-- ============================================================
-- NANG CAP: NGUOI BAN TAI ANH LEN (luu anh trong database)
-- Chay DUNG 1 LAN. Neu database khong ten marketplace_db, doi dong USE.
-- Anh duoc luu vao bang nay, cot image_url cua product_variants
-- se tro toi /img/<id> (khong can doi cot cu).
-- ============================================================
USE marketplace_db;

CREATE TABLE IF NOT EXISTS product_images (
    id          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    mime        VARCHAR(30) NOT NULL,
    data        MEDIUMBLOB NOT NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
