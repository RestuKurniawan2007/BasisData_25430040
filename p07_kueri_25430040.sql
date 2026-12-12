-- p07_kueri_25430040.sql
-- Pertemuan 7 - Kueri Dasar (proyek Klinik Restu Farma, database klinik_040)
-- Nama: Restu Kurniawan | NPM: 25430040 | Kelas: B
USE klinik_040;

-- KI-03, AB-07
-- Pertanyaan: obat mana yang perlu pengadaan ulang?
-- Harapan   : OB-465 (stok 6, minimum 15) dan OB-891 (stok 9, minimum 15) berstatus PERLU PENGADAAN ULANG
SELECT kode_obat, nama_obat, kategori_obat, stok_obat, stok_min_obat,
       CASE WHEN stok_obat <= stok_min_obat THEN 'PERLU PENGADAAN ULANG'
            ELSE 'STOK AMAN' END AS status_stok
FROM obat
ORDER BY stok_obat ASC;

-- AB-04
-- Pertanyaan: pasien mana yang berhak mendapat diskon 5 persen?
-- Harapan   : tiga pasien (RM-0147, RM-0396, RM-0745)
SELECT no_rm_pasien,
       CONCAT(no_rm_pasien, ' - ', nama_pasien) AS identitas_pasien,
       status_diskon_pasien
FROM pasien
WHERE status_diskon_pasien = 'Ya'
ORDER BY nama_pasien ASC;

-- KI-01 (pendukung)
-- Pertanyaan: lima kunjungan terbaru dengan pembayaran minimal Rp70.000
SELECT no_kunjungan,
       DATE_FORMAT(tgl_kunjungan, '%d/%m/%Y %H:%i') AS waktu_kunjungan,
       keluhan_kunjungan, diagnosis_kunjungan, bayar_kunjungan
FROM kunjungan
WHERE bayar_kunjungan >= 70000
ORDER BY tgl_kunjungan DESC
LIMIT 5;

-- KI-05 (pendukung)
-- Pertanyaan: tindakan pemeriksaan mana yang biayanya paling tinggi?
SELECT id_detail_tindakan, id_kunjungan, nama_detail_tindakan, biaya_detail_tindakan
FROM detail_tindakan
WHERE nama_detail_tindakan LIKE '%Pemeriksaan%'
ORDER BY biaya_detail_tindakan DESC
LIMIT 5;

-- KI-01, KI-04 (pendukung), AB-05
-- Pertanyaan: berapa subtotal tiap baris resep berdasarkan harga saat transaksi?
SELECT id_detail_resep, id_kunjungan, id_obat, qty_detail_resep,
       harga_satuan_detail_resep,
       (qty_detail_resep * harga_satuan_detail_resep) AS subtotal_obat
FROM detail_resep
ORDER BY subtotal_obat DESC;
