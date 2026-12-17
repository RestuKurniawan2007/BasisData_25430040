-- =====================================================================
-- Praktikum Basis Data - Modul 7: 10 Kueri Satu Tabel (klinik_040)
-- Nama          : Restu Kurniawan
-- NPM           : 25430040
-- Kelas	 : B
-- Program Studi : S1 Ilmu Komputer, FIKOM - Universitas Muhammadiyah Metro
-- Cakupan Fitur : LIKE, BETWEEN, IN, IS NULL, CASE, fungsi tanggal, fungsi string
-- Catatan Modul 9-12: KI-01 (omzet total harian/bulanan), KI-02 (obat terlaris),
--                     KI-04 (riwayat gabungan 4 tabel), dan KI-05 (rekap tindakan)
--                     belum dapat dijawab penuh dengan 1 tabel -> dibahas di Modul 9-12.
-- =====================================================================

USE klinik_040;

-- 1. KI-03, AB-07 (Terjawab penuh dengan 1 tabel)
-- Pertanyaan : Obat mana saja yang stoknya berada di bawah batas minimum dan berapa kekurangannya?
-- Harapan    : 10 baris obat terurut stok terkecil; tepat 2 obat berstatus 'PERLU PENGADAAN ULANG':
--              OB-891 Salbutamol 2mg (stok 3, min 10, kurang 7) dan OB-465 Antasida Doen (stok 4, min 15, kurang 11).
SELECT kode_obat, nama_obat, kategori_obat, stok_obat, stok_min_obat,
       (stok_min_obat - stok_obat) AS selisih_minimum,
       CASE WHEN stok_obat < stok_min_obat THEN 'PERLU PENGADAAN ULANG'
            ELSE 'STOK AMAN' END AS status_stok
FROM obat
ORDER BY stok_obat ASC;

-- 2. AB-04 (Pendukung administrasi diskon 5%; tanpa kolom sensitif NIK/No HP)
-- Pertanyaan : Pasien mana saja yang berhak memperoleh diskon layanan 5%?
-- Harapan    : 6 baris terurut abjad: Agus Setiawan (RM-1108), Ahmad Fauzi (RM-0147),
--              Bima Saputra (RM-0328), Laila Rahmawati (RM-0812), Rizky Pratama (RM-0530), Yoga Saputro (RM-1504).
SELECT no_rm_pasien,
       CONCAT(no_rm_pasien, ' - ', UPPER(nama_pasien)) AS identitas_pasien,
       status_diskon_pasien
FROM pasien
WHERE status_diskon_pasien = 'Ya'
ORDER BY nama_pasien ASC;

-- 3. KI-01 (Pendukung - agregasi omzet total dijawab di Modul 9-10)
-- Pertanyaan : Apa 5 kunjungan terbaru dengan nilai pembayaran minimal Rp70.000?
-- Harapan    : 5 baris terurut terbaru: KJ-2611-0538 (75000), KJ-2611-0705 (90000),
--              KJ-2611-0642 (72000), KJ-2611-0628 (80000), KJ-2611-0601 (75000).
SELECT no_kunjungan,
       DATE_FORMAT(tgl_kunjungan, '%d/%m/%Y %H:%i') AS waktu_kunjungan,
       keluhan_kunjungan, diagnosis_kunjungan, bayar_kunjungan
FROM kunjungan
WHERE bayar_kunjungan >= 70000
ORDER BY tgl_kunjungan DESC
LIMIT 5;

-- 4. KI-05 (Pendukung - frekuensi jenis tindakan terbanyak dijawab di Modul 9)
-- Pertanyaan : Tindakan pemeriksaan apa saja yang memiliki biaya tertinggi?
-- Harapan    : 5 baris teratas memuat kata 'Pemeriksaan' dengan biaya tertinggi Rp45.000
--              (antara lain Pemeriksaan Kulit pada id_kunjungan 4 dan Pemeriksaan Rutin pada id_kunjungan 7).
SELECT id_detail_tindakan, id_kunjungan, nama_detail_tindakan, biaya_detail_tindakan
FROM detail_tindakan
WHERE nama_detail_tindakan LIKE '%Pemeriksaan%'
ORDER BY biaya_detail_tindakan DESC
LIMIT 5;

-- 5. KI-01, KI-04 (Pendukung - total per kunjungan dijawab di Modul 9-10), AB-05
-- Pertanyaan : Berapa subtotal tiap baris resep berdasarkan harga historis saat transaksi?
-- Harapan    : 66 baris terurut subtotal terbesar; nilai tertinggi Rp16.000 (2 x Rp8.000, OB-312 Ibuprofen 400mg)
--              dan baris OB-639 pada id_kunjungan 4 tetap memakai harga historis Rp8.900.
SELECT id_detail_resep, id_kunjungan, id_obat, qty_detail_resep,
       harga_satuan_detail_resep,
       (qty_detail_resep * harga_satuan_detail_resep) AS subtotal_obat
FROM detail_resep
ORDER BY subtotal_obat DESC;

-- 6. KI-03 / Pengadaan (Latihan IN & BETWEEN setelah UPDATE OB-639 = 10200 di p06_dml)
-- Pertanyaan : Obat kategori Analgesik, Antibiotik, atau Antihistamin mana yang berharga Rp5.000 - Rp15.000?
-- Harapan    : 5 baris terurut harga termurah: OB-101 (5000), OB-312 (8000),
--              OB-905 (9500), OB-639 (10200 setelah p06_dml), OB-204 (12000).
SELECT kode_obat, nama_obat, kategori_obat, harga_jual_obat, stok_obat
FROM obat
WHERE kategori_obat IN ('Analgesik', 'Antibiotik', 'Antihistamin')
  AND harga_jual_obat BETWEEN 5000 AND 15000
ORDER BY harga_jual_obat ASC;

-- 7. KI-04 (Pendukung - penggabungan nama pasien, tindakan, & resep dijawab di Modul 10)
-- Pertanyaan : Apa riwayat kunjungan pasien id_pasien = 1 selama 24-26 November 2026?
-- Harapan    : 2 baris: KJ-2611-0601 (2026-11-24, Febris ringan, 75000) dan
--              KJ-2611-0680 (2026-11-26, Pemulihan membaik, 55000).
SELECT no_kunjungan, id_pasien, id_dokter,
       DATE(tgl_kunjungan) AS tanggal_periksa,
       diagnosis_kunjungan, bayar_kunjungan
FROM kunjungan
WHERE id_pasien = 1
  AND DATE(tgl_kunjungan) BETWEEN '2026-11-24' AND '2026-11-26'
ORDER BY tgl_kunjungan ASC;

-- 8. Audit Operasional (IS NULL)
-- Pertanyaan : Kunjungan mana saja yang belum diproses pembayarannya oleh kasir?
-- Harapan    : 2 baris belum dibayar: KJ-2611-0542 (id_pasien 10, id_dokter 1) dan
--              KJ-2611-0543 (id_pasien 14, id_dokter 3) dengan label 'BELUM DIBAYAR'.
SELECT no_kunjungan, tgl_kunjungan, id_pasien, id_dokter,
       COALESCE(CAST(id_kasir AS CHAR), 'BELUM DIBAYAR') AS status_kasir
FROM kunjungan
WHERE id_kasir IS NULL;

-- 9. Operasional SDM Klinik (IN & CONCAT)
-- Pertanyaan : Siapa saja petugas klinik berperan medis (Dokter) dan farmasi (Apoteker)?
-- Harapan    : 5 baris terurut peran lalu nama: Ayu Lestari (Apoteker), Dedi Pratama (Apoteker),
--              dr. Budi Santoso (Dokter), dr. Hendra Wijaya (Dokter), dr. Siti Aminah (Dokter).
SELECT id_petugas,
       CONCAT(nama_petugas, ' (', peran_petugas, ')') AS profil_petugas
FROM petugas
WHERE peran_petugas IN ('Dokter', 'Apoteker')
ORDER BY peran_petugas ASC, nama_petugas ASC;

-- 10. Nilai Aset Persediaan (Numerik, setelah UPDATE OB-639 = 10200 di p06_dml)
-- Pertanyaan : Berapa estimasi nilai aset stok setiap obat saat ini di apotek?
-- Harapan    : 10 baris terurut nilai terbesar; teratas OB-204 Amoxicillin 500mg (80 x 12000 = Rp960.000),
--              diikuti OB-101 (Rp600.000) dan OB-518 (Rp600.000); total seluruh stok Rp4.428.000.
SELECT kode_obat, nama_obat, stok_obat, harga_jual_obat,
       (stok_obat * harga_jual_obat) AS nilai_aset_stok
FROM obat
ORDER BY nilai_aset_stok DESC;
