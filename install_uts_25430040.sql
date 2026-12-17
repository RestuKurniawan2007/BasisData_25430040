-- =====================================================================
-- Praktikum Basis Data - Evaluasi Tengah Semester (Modul 8)
-- Nama          : Restu Kurniawan
-- NPM           : 25430040
-- Kelas	 : B
-- Program Studi : S1 Ilmu Komputer, FIKOM - Universitas Muhammadiyah Metro
-- Fungsi        : Instalasi ulang bersih DDL + Data (50 kunjungan) + DML
--                 untuk basis data proyek klinik_040
-- Prasyarat     : Jalankan sebagai akun dev_040 dari folder root repositori:
--                 mysql -u dev_040 -p < install_uts_25430040.sql
-- =====================================================================

SOURCE p05_ddl_25430040.sql;
SOURCE p06_data_25430040.sql;
SOURCE p06_dml_25430040.sql;

-- Verifikasi jumlah baris setelah instalasi ulang
-- Harapan: petugas=7, pasien=15, obat=10, kunjungan=50, detail_tindakan=69, detail_resep=66
USE klinik_040;
SELECT 'petugas' AS tabel, COUNT(*) AS jumlah_baris FROM petugas
UNION ALL SELECT 'pasien', COUNT(*) FROM pasien
UNION ALL SELECT 'obat', COUNT(*) FROM obat
UNION ALL SELECT 'kunjungan', COUNT(*) FROM kunjungan
UNION ALL SELECT 'detail_tindakan', COUNT(*) FROM detail_tindakan
UNION ALL SELECT 'detail_resep', COUNT(*) FROM detail_resep;
