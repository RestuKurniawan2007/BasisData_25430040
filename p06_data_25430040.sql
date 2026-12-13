-- p06_data_25430040.sql
-- Pertemuan 6 - Data awal proyek Klinik Restu Farma (database klinik_040)
-- Nama: Restu Kurniawan | NPM: 25430040 | Kelas: B

USE klinik_040;

-- 1. Data awal pasien (ID 1 - 5)
INSERT INTO pasien (no_rm_pasien, nik_pasien, nama_pasien, no_hp_pasien, status_diskon_pasien) VALUES
('RM-0147', '1802011205950001', 'Ahmad Fauzi',      '081234567801', 'Ya'),
('RM-0258', '1802022306980002', 'Siti Aminah',      '081234567802', 'Tidak'),
('RM-0396', '1802031508920003', 'Bambang Pamungkas','081234567803', 'Ya'),
('RM-0412', '1802042011000004', 'Dewi Sartika',     '081234567804', 'Tidak'),
('RM-0678', '1802050503970005', 'Eko Prasetyo',     '081234567805', 'Tidak');

-- 2. Data awal petugas (ID 1 - 5: 2 Dokter, 2 Kasir, 1 Apoteker)
INSERT INTO petugas (nama_petugas, peran_petugas) VALUES
('dr. Ayu Lestari',   'Dokter'),
('dr. Hendra Wijaya', 'Dokter'),
('Rina Marlina',      'Kasir'),
('Fajar Nugroho',     'Apoteker'),
('Tia Agustina',      'Kasir');

-- 3. Data awal obat (ID 1 - 5; OB-465 stok 6 < stok_min 15 untuk AB-07)
INSERT INTO obat (kode_obat, nama_obat, kategori_obat, harga_jual_obat, stok_obat, stok_min_obat) VALUES
('OB-148', 'Paracetamol 500mg',    'Analgesik',   5000,  80, 20),
('OB-215', 'Amoxicillin 500mg',    'Antibiotik',  12000, 45, 15),
('OB-330', 'Cetirizine 10mg',      'Antihistamin',7500,  60, 15),
('OB-465', 'Antasida Doen Tablet', 'Antasida',    4000,  6,  15),
('OB-582', 'Vitamin C 500mg',      'Suplemen',    6500,  90, 20);

-- 4. Data awal kunjungan (ID 1 - 5)
INSERT INTO kunjungan (no_kunjungan, tgl_kunjungan, id_pasien, id_dokter, id_kasir, keluhan_kunjungan, diagnosis_kunjungan, bayar_kunjungan) VALUES
('KJ-2611-0148', '2026-11-24 08:42:15', 1, 1, 3, 'Demam tinggi sejak 2 hari lalu disertai nyeri tenggorokan', 'Faringitis Akut', 75000),
('KJ-2611-0273', '2026-11-24 10:17:40', 2, 2, 5, 'Gatal-gatal dan ruam merah setelah makan makanan laut',     'Urtikaria Alergi', 90000),
('KJ-2611-0394', '2026-11-25 13:05:11', 3, 1, 3, 'Luka robek ringan di telapak tangan dan cek gula darah',    'Vulnus Laceratum & Kontrol Gula', 72000),
('KJ-2611-0481', '2026-11-26 09:23:50', 4, 2, 5, 'Nyeri ulu hati, perut kembung, dan mual sejak pagi hari',    'Dispepsia Akut', 100000),
('KJ-2611-0569', '2026-11-27 14:51:08', 5, 1, 3, 'Pusing berputar ringan dan kelelahan pasca kerja lembur',   'Vertigo Ringan', 80000);

-- 5. Data awal detail_tindakan (ID 1 - 5)
INSERT INTO detail_tindakan (id_kunjungan, nama_detail_tindakan, biaya_detail_tindakan) VALUES
(1, 'Pemeriksaan Umum & Konsultasi Dokter', 50000),
(2, 'Pemeriksaan Kulit & Konsultasi Alergi', 55000),
(3, 'Perawatan Luka Ringan & Cek Gula Darah', 60000),
(4, 'Pemeriksaan Saluran Cerna & Konsultasi', 50000),
(5, 'Pemeriksaan Saraf Dasar & Tekanan Darah', 50000);

-- 6. Data awal detail_resep (ID 1 - 5)
INSERT INTO detail_resep (id_kunjungan, id_obat, qty_detail_resep, harga_satuan_detail_resep) VALUES
(1, 1, 2, 5000),
(1, 2, 1, 12000),
(2, 3, 4, 7500),
(4, 4, 5, 4000),
(5, 5, 4, 6500);
