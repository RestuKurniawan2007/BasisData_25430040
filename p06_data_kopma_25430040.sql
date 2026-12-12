-- p06_data_kopma_25430040.sql
-- Pertemuan 6 - Data studi kasus Kopma (database kopma_040), dijalankan setelah p05_ddl_kopma_25430040.sql
-- Nama: Restu Kurniawan | NPM: 25430040 | Kelas: B

USE kopma_040;

-- 1. Data induk
INSERT INTO petugas (kode_petugas, nama_petugas, peran_petugas) VALUES
('PTG-51', 'Larasati Dewi',  'Kasir'),
('PTG-52', 'Tia Agustina',   'Kasir'),
('PTG-64', 'Galih Pratama',  'Petugas Gudang'),
('PTG-70', 'Ketua Kopma',    'Ketua Koperasi');

INSERT INTO anggota (no_anggota, npm_anggota, nama_anggota, prodi_anggota, no_hp_anggota, status_aktif_anggota) VALUES
('A-0519', '25430067', 'Farhan Maulana', 'Ilmu Komputer',    '081377219044', 'Aktif'),
('A-0632', '25430091', 'Nabila Putri',   'Sistem Informasi', '085266104829', 'Aktif'),
('A-0293', '25430105', 'Rafi Hidayat',   'Ilmu Komputer',    '082144890317', 'Nonaktif');

INSERT INTO barang (kode_barang, nama_barang, kategori_barang, harga_jual_barang, stok_barang, stok_min_barang) VALUES
('BRG-604', 'Spidol Whiteboard Hitam', 'Alat Tulis',     8500, 36, 10),
('BRG-719', 'Teh Botol Kemasan 350ml', 'Minuman',        4500, 58, 15),
('BRG-517', 'Roti Cokelat Kemasan',    'Makanan Ringan', 5000,  6, 10),
('BRG-310', 'Pulpen Gel 0.5',          'Alat Tulis',     4000, 120, 20);

INSERT INTO pemasok (kode_pemasok, nama_pemasok, telepon_pemasok, alamat_pemasok) VALUES
('SUP-18', 'CV Maju Jaya',      '0725412345', 'Jl. Jenderal Sudirman No. 12, Metro'),
('SUP-21', 'UD Sumber Makmur',  '0725498760', 'Jl. Ki Hajar Dewantara No. 5, Metro');

-- 2. Nota penjualan; harga satuan disalin dari harga master saat transaksi (AB-04)
INSERT INTO penjualan (no_nota_penjualan, tgl_penjualan, id_petugas, id_anggota, bayar_penjualan)
SELECT 'PJ-2611-0412', '2026-11-28 10:15:30', p.id_petugas, a.id_anggota, 30000
FROM petugas p, anggota a
WHERE p.kode_petugas = 'PTG-51' AND a.no_anggota = 'A-0519';

INSERT INTO detail_penjualan (id_penjualan, id_barang, qty_detail_penjualan, harga_satuan_detail_penjualan)
SELECT pj.id_penjualan, b.id_barang, 2, b.harga_jual_barang
FROM penjualan pj, barang b
WHERE pj.no_nota_penjualan = 'PJ-2611-0412' AND b.kode_barang IN ('BRG-604', 'BRG-719');

UPDATE barang SET stok_barang = stok_barang - 2 WHERE kode_barang IN ('BRG-604', 'BRG-719');

-- Nota pembeli umum tanpa anggota (AB-02)
INSERT INTO penjualan (no_nota_penjualan, tgl_penjualan, id_petugas, id_anggota, bayar_penjualan)
SELECT 'PJ-2611-0413', '2026-11-28 13:02:10', p.id_petugas, NULL, 10000
FROM petugas p WHERE p.kode_petugas = 'PTG-52';

INSERT INTO detail_penjualan (id_penjualan, id_barang, qty_detail_penjualan, harga_satuan_detail_penjualan)
SELECT pj.id_penjualan, b.id_barang, 2, b.harga_jual_barang
FROM penjualan pj, barang b
WHERE pj.no_nota_penjualan = 'PJ-2611-0413' AND b.kode_barang = 'BRG-517';

UPDATE barang SET stok_barang = stok_barang - 2 WHERE kode_barang = 'BRG-517';

-- 3. Pembelian dari pemasok
INSERT INTO pembelian (no_faktur_pembelian, tgl_pembelian, id_pemasok, status_pembelian)
SELECT 'FK-2026-8841', '2026-11-27', s.id_pemasok, 'Diterima' FROM pemasok s WHERE s.kode_pemasok = 'SUP-18';

INSERT INTO detail_pembelian (id_pembelian, id_barang, qty_detail_pembelian, harga_beli_detail_pembelian)
SELECT pb.id_pembelian, b.id_barang, 24, 3500
FROM pembelian pb, barang b
WHERE pb.no_faktur_pembelian = 'FK-2026-8841' AND b.kode_barang = 'BRG-719';

-- 4. Kenaikan harga master tidak mengubah harga di nota lama (AB-04)
UPDATE barang SET harga_jual_barang = 9500 WHERE kode_barang = 'BRG-604';

SELECT dp.id_detail_penjualan, p.no_nota_penjualan, b.kode_barang,
       dp.harga_satuan_detail_penjualan AS harga_saat_transaksi,
       b.harga_jual_barang AS harga_master_sekarang
FROM detail_penjualan dp
JOIN penjualan p ON dp.id_penjualan = p.id_penjualan
JOIN barang b ON dp.id_barang = b.id_barang
WHERE b.kode_barang = 'BRG-604';
