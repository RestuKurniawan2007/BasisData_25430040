-- p07_kueri_25430040.sql
-- Pertemuan 7 - Kueri Dasar (proyek Klinik Restu Farma, database klinik_040)
-- Nama: Restu Kurniawan | NPM: 25430040 | Kelas: B

USE klinik_040;

-- 1. KI-03, AB-07: Daftar obat dengan status ketersediaan stok (CASE WHEN & ORDER BY)
SELECT kode_obat, nama_obat, kategori_obat, stok_obat, stok_min_obat,
       (stok_min_obat - stok_obat) AS selisih_minimum,
       CASE WHEN stok_obat <= stok_min_obat THEN 'PERLU PENGADAAN ULANG'
            ELSE 'STOK AMAN' END AS status_stok
FROM obat
ORDER BY stok_obat ASC;

-- 2. AB-04: Daftar pasien yang berhak memperoleh diskon layanan 5 persen (CONCAT & WHERE)
SELECT no_rm_pasien,
       CONCAT(no_rm_pasien, ' - ', UPPER(nama_pasien)) AS identitas_pasien,
       status_diskon_pasien
FROM pasien
WHERE status_diskon_pasien = 'Ya'
ORDER BY nama_pasien ASC;

-- 3. KI-01 (pendukung): Lima kunjungan terbaru dengan pembayaran minimal Rp70.000 (DATE_FORMAT & LIMIT)
SELECT no_kunjungan,
       DATE_FORMAT(tgl_kunjungan, '%d/%m/%Y %H:%i') AS waktu_kunjungan,
       keluhan_kunjungan, diagnosis_kunjungan, bayar_kunjungan
FROM kunjungan
WHERE bayar_kunjungan >= 70000
ORDER BY tgl_kunjungan DESC
LIMIT 5;

-- 4. KI-05 (pendukung): Tindakan pemeriksaan dengan biaya tertinggi (LIKE & ORDER BY)
SELECT id_detail_tindakan, id_kunjungan, nama_detail_tindakan, biaya_detail_tindakan
FROM detail_tindakan
WHERE nama_detail_tindakan LIKE '%Pemeriksaan%'
ORDER BY biaya_detail_tindakan DESC
LIMIT 5;

-- 5. KI-01, KI-04 (pendukung), AB-05: Perhitungan subtotal tiap baris resep berdasarkan harga saat transaksi
SELECT id_detail_resep, id_kunjungan, id_obat, qty_detail_resep,
       harga_satuan_detail_resep,
       (qty_detail_resep * harga_satuan_detail_resep) AS subtotal_obat
FROM detail_resep
ORDER BY subtotal_obat DESC;

-- 6. KI-02 (pendukung): Penyaringan obat kategori tertentu dalam rentang harga Rp5.000 - Rp15.000 (IN & BETWEEN)
SELECT kode_obat, nama_obat, kategori_obat, harga_jual_obat, stok_obat
FROM obat
WHERE kategori_obat IN ('Analgesik', 'Antibiotik', 'Antihistamin')
  AND harga_jual_obat BETWEEN 5000 AND 15000
ORDER BY harga_jual_obat ASC;

-- 7. KI-04 (pendukung): Riwayat kunjungan pasien tertentu pada rentang tanggal 24-26 November 2026 (DATE & BETWEEN)
SELECT no_kunjungan, id_pasien, id_dokter,
       DATE(tgl_kunjungan) AS tanggal_periksa,
       diagnosis_kunjungan, bayar_kunjungan
FROM kunjungan
WHERE DATE(tgl_kunjungan) BETWEEN '2026-11-24' AND '2026-11-26'
ORDER BY tgl_kunjungan ASC;

-- 8. Audit Operasional: Pengecekan kunjungan yang belum diproses kasir (IS NULL)
SELECT no_kunjungan, tgl_kunjungan, id_pasien, id_dokter,
       COALESCE(CAST(id_kasir AS CHAR), 'BELUM DIBAYAR') AS status_kasir
FROM kunjungan
WHERE id_kasir IS NULL;

-- 9. Daftar Petugas Aktif Berdasarkan Peran Medis dan Farmasi (IN & CONCAT)
SELECT id_petugas,
       CONCAT(nama_petugas, ' (', peran_petugas, ')') AS profil_petugas
FROM petugas
WHERE peran_petugas IN ('Dokter', 'Apoteker')
ORDER BY peran_petugas ASC, nama_petugas ASC;

-- 10. Simulasi Nilai Aset Stok Obat Saat Ini (Perhitungan Numerik & Pembulatan)
SELECT kode_obat, nama_obat, stok_obat, harga_jual_obat,
       (stok_obat * harga_jual_obat) AS nilai_aset_stok,
       ROUND(harga_jual_obat * 0.95, 0) AS harga_setelah_diskon_5_persen
FROM obat
ORDER BY nilai_aset_stok DESC;