-- p01_lingkungan_25430040.sql
-- Password sengaja diganti penanda. JANGAN commit password asli.

CREATE DATABASE IF NOT EXISTS kopma_040
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS klinik_040
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'mhs_040'@'localhost'  IDENTIFIED BY '<password_kerja>';
CREATE USER IF NOT EXISTS 'dev_040'@'localhost'  IDENTIFIED BY '<password_proyek>';
CREATE USER IF NOT EXISTS 'tamu_040'@'localhost' IDENTIFIED BY '<password_tamu>';

GRANT ALL PRIVILEGES ON kopma_040.*  TO 'mhs_040'@'localhost';
GRANT ALL PRIVILEGES ON klinik_040.* TO 'dev_040'@'localhost';
GRANT SELECT ON kopma_040.* TO 'tamu_040'@'localhost';