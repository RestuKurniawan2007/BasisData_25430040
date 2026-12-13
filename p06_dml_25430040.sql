-- p06_dml_25430040.sql
-- Pertemuan 6 - DML proyek Klinik Restu Farma (database klinik_040)
-- Dijalankan setelah p05_ddl_25430040.sql dan p06_data_25430040.sql
-- Nama: Restu Kurniawan | NPM: 25430040 | Kelas: B

USE klinik_040;

-- 1. Menambah data master pasien, petugas, dan obat baru (menjadi ID 6, 7, 8)
INSERT INTO pasien (no_rm_pasien, nik_pasien, nama_pasien, no_hp_pasien, status_diskon_pasien) VALUES
('RM-0745', '1802091104970042', 'Gilang Ramadhan', '081284920173', 'Ya'),
('RM-0861', '1871082506020085', 'Putri Maharani',  '085371904628', 'Tidak');

INSERT INTO petugas (nama_petugas, peran_petugas) VALUES
('dr. Kartika Sari', 'Dokter'),
('Budi Santoso',     'Apoteker');

INSERT INTO obat (kode_obat, nama_obat, kategori_obat, harga_jual_obat, stok_obat, stok_min_obat) VALUES
('OB-639', 'Ibuprofen 400mg', 'Analgesik',     8900, 52, 12),
('OB-754', 'Omeprazole 20mg', 'Antasida',     16400, 34, 10),
('OB-891', 'Salbutamol 2mg',  'Bronkodilator', 12750,  9, 15);

-- 2. Menambah kunjungan baru (tindakan + resep obat; AB-01, AB-03, AB-05)
INSERT INTO kunjungan (no_kunjungan, tgl_kunjungan, id_pasien, id_dokter, id_kasir, keluhan_kunjungan, diagnosis_kunjungan, bayar_kunjungan) VALUES
('KJ-2611-0642', '2026-11-28 09:15:00', 6, 6, 3, 'Nyeri gigi geraham kanan dan bengkak ringan', 'Pulpitis Akut', 85000),
('KJ-2611-0719', '2026-11-28 11:40:25', 7, 1, 5, 'Pemeriksaan tekanan darah rutin dan surat keterangan sehat', 'Sehat / Kontrol Rutin', 50000);

-- Kunjungan 6 memiliki tindakan dan resep; kunjungan 7 tindakan murni tanpa resep (AB-08)
INSERT INTO detail_tindakan (id_kunjungan, nama_detail_tindakan, biaya_detail_tindakan) VALUES
(6, 'Pemeriksaan Gigi & Pemberian Antiseptik', 55000),
(7, 'Pemeriksaan Fisik & Penerbitan Surat Sehat', 45000);

INSERT INTO detail_resep (id_kunjungan, id_obat, qty_detail_resep, harga_satuan_detail_resep) VALUES
(6, 6, 3, 8900);

-- 3. Update harga master obat dan pengurangan stok (AB-02 dan AB-05)
UPDATE obat SET stok_obat = stok_obat - 3 WHERE kode_obat = 'OB-639';
UPDATE obat SET harga_jual_obat = 10200 WHERE kode_obat = 'OB-639';

-- Daftar obat yang stoknya di bawah batas minimum (AB-07)
SELECT kode_obat, nama_obat, stok_obat, stok_min_obat
FROM obat
WHERE stok_obat < stok_min_obat;

-- 4. Koreksi data salah input pada detail_tindakan
DELETE FROM detail_tindakan
WHERE id_kunjungan = 7 AND nama_detail_tindakan = 'Pemeriksaan Fisik & Penerbitan Surat Sehat';
INSERT INTO detail_tindakan (id_kunjungan, nama_detail_tindakan, biaya_detail_tindakan) VALUES
(7, 'Pemeriksaan Kesehatan Umum & Tensi', 45000);

-- ============================================================================
-- 5. SKENARIO UJI NEGATIF (jalankan satu per satu secara manual, dikomentari
--    agar eksekusi skrip batch tidak berhenti di tengah jalan)
-- ============================================================================
-- UJ-K01: Duplikasi NIK pasien (sama dengan RM-0147) -> memicu ERROR 1062
-- INSERT INTO pasien (no_rm_pasien, nik_pasien, nama_pasien, no_hp_pasien, status_diskon_pasien)
-- VALUES ('RM-9999', '1802011205950001', 'Duplikat NIK', '081200000000', 'Tidak');

-- UJ-K02: Kunjungan dengan id_pasien tidak terdaftar -> memicu ERROR 1452
-- INSERT INTO kunjungan (no_kunjungan, tgl_kunjungan, id_pasien, id_dokter, id_kasir, keluhan_kunjungan, diagnosis_kunjungan, bayar_kunjungan)
-- VALUES ('KJ-2611-9999', '2026-11-28 12:00:00', 999, 1, 3, 'Uji FK', 'Uji FK', 10000);

-- UJ-K03: Stok obat negatif -> memicu ERROR 4025
-- UPDATE obat SET stok_obat = -5 WHERE kode_obat = 'OB-148';

-- UJ-K04: Kuantitas resep melebihi batas P + 2 = 7 -> memicu ERROR 4025
-- INSERT INTO detail_resep (id_kunjungan, id_obat, qty_detail_resep, harga_satuan_detail_resep)
-- VALUES (7, 1, 9, 5000);

-- UJ-K06: Uji penolakan hapus pasien yang memiliki riwayat kunjungan -> memicu ERROR 1451
-- DELETE FROM pasien WHERE no_rm_pasien = 'RM-0147';