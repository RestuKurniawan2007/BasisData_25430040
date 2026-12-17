-- =====================================================================
-- Praktikum Basis Data - Modul 1: Lingkungan & Konfigurasi Awal
-- Nama          : Restu Kurniawan
-- NPM           : 25430040
-- Kelas	 : B
-- Program Studi : S1 Ilmu Komputer, FIKOM - Universitas Muhammadiyah Metro
-- Skema         : kopma_040 (praktik) & klinik_040 (proyek)
-- Catatan       : Ganti placeholder <PASSWORD_...> sebelum eksekusi lokal.
--                 JANGAN commit password asli ke GitHub!
-- =====================================================================

-- 1. Pembuatan database idempoten dengan charset utf8mb4_unicode_ci
CREATE DATABASE IF NOT EXISTS kopma_040
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS klinik_040
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- 2. Pembuatan akun kerja idempoten (menggunakan penanda password)
CREATE USER IF NOT EXISTS 'mhs_040'@'localhost'  IDENTIFIED BY '<PASSWORD_MHS_040>';
CREATE USER IF NOT EXISTS 'dev_040'@'localhost'  IDENTIFIED BY '<PASSWORD_DEV_040>';
CREATE USER IF NOT EXISTS 'tamu_040'@'localhost' IDENTIFIED BY '<PASSWORD_TAMU_040>';

-- 3. Pemberian hak akses sesuai prinsip least privilege (isolasi antar-database)
--    mhs_040 hanya berhak penuh atas database praktik kopma_040
GRANT ALL PRIVILEGES ON kopma_040.* TO 'mhs_040'@'localhost';

--    dev_040 hanya berhak penuh atas database proyek klinik_040
--    (jika mencoba USE kopma_040 -> ERROR 1044 Access denied)
GRANT ALL PRIVILEGES ON klinik_040.* TO 'dev_040'@'localhost';

--    tamu_040 hanya memiliki hak baca (SELECT) pada kopma_040
--    (jika mencoba CREATE TABLE / INSERT / DELETE -> ERROR 1142)
GRANT SELECT ON kopma_040.* TO 'tamu_040'@'localhost';

FLUSH PRIVILEGES;

-- 4. Verifikasi hak akses masing-masing akun
SHOW GRANTS FOR 'mhs_040'@'localhost';
SHOW GRANTS FOR 'dev_040'@'localhost';
SHOW GRANTS FOR 'tamu_040'@'localhost';
