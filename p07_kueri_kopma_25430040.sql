-- p07_kueri_kopma_25430040.sql
-- Pertemuan 7 - Kueri Dasar studi kasus Kopma (database kopma_040)
-- Nama: Restu Kurniawan | NPM: 25430040 | Kelas: B
USE kopma_040;

-- Proyeksi kolom dan subtotal turunan dihitung saat kueri dijalankan
SELECT id_detail_penjualan,
       id_penjualan,
       id_barang,
       qty_detail_penjualan AS qty,
       harga_satuan_detail_penjualan AS harga_satuan,
       (qty_detail_penjualan * harga_satuan_detail_penjualan) AS subtotal_item
FROM detail_penjualan
ORDER BY subtotal_item DESC;

-- Penyaringan dengan IN dan BETWEEN
SELECT kode_barang,
       nama_barang,
       kategori_barang,
       harga_jual_barang,
       stok_barang
FROM barang
WHERE kategori_barang IN ('Alat Tulis', 'Minuman')
  AND harga_jual_barang BETWEEN 3000 AND 10000
ORDER BY harga_jual_barang ASC;

-- Pencarian pola teks dengan LIKE dan pembatasan baris dengan LIMIT
SELECT no_anggota,
       npm_anggota,
       UPPER(nama_anggota) AS nama_kapital,
       prodi_anggota,
       status_aktif_anggota
FROM anggota
WHERE nama_anggota LIKE '%Putri%'
  AND status_aktif_anggota = 'Aktif'
LIMIT 5;

-- Fungsi tanggal dan pemformatan nota penjualan
SELECT no_nota_penjualan,
       DATE_FORMAT(tgl_penjualan, '%d-%m-%Y %H:%i') AS waktu_transaksi,
       bayar_penjualan
FROM penjualan
WHERE DATE(tgl_penjualan) BETWEEN '2026-11-26' AND '2026-11-28'
ORDER BY tgl_penjualan DESC;
