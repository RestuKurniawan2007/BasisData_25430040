-- =====================================================================
-- Praktikum Basis Data - Modul 6: DML, Skenario Uji & Latihan E.1/E.2
-- Nama          : Restu Kurniawan
-- NPM           : 25430040
-- Kelas	 : B
-- Program Studi : S1 Ilmu Komputer, FIKOM - Universitas Muhammadiyah Metro
-- Sinkron 100% dengan p05_ddl_25430040.sql, p05_ddl_kopma_25430040.sql,
-- p06_data_25430040.sql, p06_uji_25430040.md & p06_uji_kopma_25430040.md
-- =====================================================================

USE klinik_040;

-- UJ-K08 (Positif): Kenaikan harga master OB-639 (Cetirizine 10mg)
-- tidak mengubah harga historis di detail_resep KJ-2611-0642 (AB-05)
UPDATE obat
SET harga_jual_obat = 10200
WHERE kode_obat = 'OB-639';

-- Verifikasi UJ-K08 (harapan: harga_saat_transaksi = 8900, harga_master_sekarang = 10200)
SELECT k.no_kunjungan, o.kode_obat, o.nama_obat,
       dr.harga_satuan_detail_resep AS harga_saat_transaksi,
       o.harga_jual_obat AS harga_master_sekarang
FROM detail_resep dr
JOIN kunjungan k ON dr.id_kunjungan = k.id_kunjungan
JOIN obat o ON dr.id_obat = o.id_obat
WHERE k.no_kunjungan = 'KJ-2611-0642' AND o.kode_obat = 'OB-639';

-- UJ-K09 (Positif): Kueri obat stok kritis (AB-07)
-- Harapan: OB-891 (Salbutamol 2mg, 3 < 10) dan OB-465 (Antasida Doen, 4 < 15)
SELECT kode_obat, nama_obat, stok_obat, stok_min_obat
FROM obat
WHERE stok_obat < stok_min_obat
ORDER BY stok_obat ASC;

-- =====================================================================
-- Uji NEGATIF & Uji GAGAL (sengaja diberi komentar agar install_uts_25430040.sql
-- berjalan mulus; hapus tanda komentar satu per satu saat demo pengujian)
-- =====================================================================

-- UJ-K01 (Negatif): Duplikasi NIK -> ERROR 1062 (AB-06, uq_pasien_nik)
-- INSERT INTO pasien (no_rm_pasien, nik_pasien, nama_pasien, no_hp_pasien, status_diskon_pasien)
-- VALUES ('RM-9999', '1802011205950001', 'Uji Duplikat', '081200000000', 'Tidak');

-- UJ-K02 (Negatif): FK id_pasien tidak ada -> ERROR 1452 (fk_kunjungan_pasien)
-- INSERT INTO kunjungan (no_kunjungan, tgl_kunjungan, id_pasien, id_dokter, id_kasir, keluhan_kunjungan, diagnosis_kunjungan, bayar_kunjungan)
-- VALUES ('KJ-2611-9999', '2026-11-28 09:00:00', 999, 1, 4, 'Uji FK', 'Uji FK', 0);

-- UJ-K03 (Negatif): Stok obat negatif -> ERROR 4025 (AB-02, ck_obat_stok)
-- UPDATE obat SET stok_obat = -5 WHERE kode_obat = 'OB-101';

-- UJ-K04 (Negatif): qty_detail_resep > 7 -> ERROR 4025 (ck_resep_qty)
-- INSERT INTO detail_resep (id_kunjungan, id_obat, qty_detail_resep, harga_satuan_detail_resep)
-- VALUES (7, 1, 9, 5000);

-- UJ-K05 (Negatif): Hapus dokter yang punya kunjungan -> ERROR 1451 (fk_kunjungan_dokter)
-- DELETE FROM petugas WHERE id_petugas = 1;

-- UJ-K06 (Negatif): Hapus pasien RM-0147 yang punya kunjungan -> ERROR 1451 (fk_kunjungan_pasien)
-- DELETE FROM pasien WHERE no_rm_pasien = 'RM-0147';

-- UJ-K10 (Negatif): Duplikasi no_kunjungan -> ERROR 1062 (AB-01, uq_kunjungan_no)
-- INSERT INTO kunjungan (no_kunjungan, tgl_kunjungan, id_pasien, id_dokter, id_kasir, keluhan_kunjungan, diagnosis_kunjungan, bayar_kunjungan)
-- VALUES ('KJ-2611-0642', '2026-11-28 10:00:00', 1, 1, 4, 'Uji No Duplikat', 'Uji', 0);

-- UJ-K11 (UJI GAGAL - Utang Desain Modul 14):
-- Menyisipkan 8 jenis obat berbeda pada satu kunjungan (id_kunjungan = 1 sudah punya OB-101).
-- AB-03 membatasi maksimal P + 2 = 7 jenis obat per kunjungan, tetapi CHECK hanya
-- mengecek satu baris (qty 1..7), sehingga baris ke-8 tetap LOLOS tersimpan!
-- INSERT INTO detail_resep (id_kunjungan, id_obat, qty_detail_resep, harga_satuan_detail_resep) VALUES
--   (1, 2, 1, 12000), (1, 3, 1, 8000), (1, 4, 1, 6000), (1, 5, 1, 4000),
--   (1, 6, 1, 10200), (1, 7, 1, 14000), (1, 8, 1, 7500); -- baris ke-8 untuk kunjungan 1!
-- (Setelah uji, bersihkan baris uji: DELETE FROM detail_resep WHERE id_kunjungan = 1 AND id_obat <> 1;)

-- =====================================================================
-- Latihan E.1 & E.2 (Kopma - kopma_040)
-- =====================================================================
-- Catatan: blok Kopma di bawah sengaja dikomentari agar install_uts_25430040.sql
-- dapat dijalankan dengan akun dev_040 (hanya berhak atas klinik_040).
-- Jalankan blok ini secara terpisah menggunakan akun mhs_040!
--
-- USE kopma_040;
-- -- E.1: Arsip anggota nonaktif (kolom: status_aktif_anggota)
-- CREATE TABLE IF NOT EXISTS anggota_arsip LIKE anggota;
-- INSERT IGNORE INTO anggota_arsip
-- SELECT * FROM anggota
-- WHERE status_aktif_anggota = 'Nonaktif'
--   AND id_anggota NOT IN (SELECT id_anggota FROM penjualan WHERE id_anggota IS NOT NULL);
--
-- -- E.2: Kenaikan harga 5% barang kategori Makanan Ringan, dibulatkan ke ratusan terdekat
-- UPDATE barang
-- SET harga_jual_barang = ROUND((harga_jual_barang * 1.05) / 100) * 100
-- WHERE kategori_barang = 'Makanan Ringan';
