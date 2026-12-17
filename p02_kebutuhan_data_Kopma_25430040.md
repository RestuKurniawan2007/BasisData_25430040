# Dokumen Kebutuhan Data — Koperasi Mahasiswa Sejahtera (`kopma_040`)

**Nama** : Restu Kurniawan  
**NPM** : 25430040  
**Kelas** : B  
**Program Studi** : S1 Ilmu Komputer, FIKOM — Universitas Muhammadiyah Metro

---

## 1. Latar Belakang dan Aktivitas Organisasi
**Koperasi Mahasiswa Sejahtera (Kopma)** mengelola penjualan kebutuhan alat tulis, minuman, dan makanan ringan bagi mahasiswa maupun pembeli umum, serta melakukan pengadaan barang dari pemasok. Pencatatan sebelumnya menggunakan spreadsheet terpisah sehingga rawan duplikasi data, salah hitung stok, dan perubahan nilai omzet lama ketika harga barang diperbarui.

## 2. Aktor dan Proses Bisnis (Tabel PB-xx)

| Kode | Proses Bisnis | Aktor Utama | Deskripsi Singkat |
| :--- | :--- | :--- | :--- |
| PB-01 | Daftar Anggota | Ketua / Admin | Mendaftarkan mahasiswa menjadi anggota koperasi lengkap dengan `no_anggota` dan `npm_anggota`. |
| PB-02 | Catat Penjualan | Kasir | Mencatat nota penjualan (anggota aktif atau pembeli umum), rincian barang, dan mengurangi stok. |
| PB-03 | Pesan ke Pemasok | Petugas Gudang | Membuat faktur pesanan pembelian (`pembelian` berstatus `'Dipesan'`) saat stok di bawah minimum. |
| PB-04 | Terima Barang | Petugas Gudang | Mengubah status pembelian menjadi `'Diterima'` dan menambah stok `barang`. |
| PB-05 | Laporan Bulanan | Ketua Koperasi | Menyusun laporan omzet, barang terlaris, stok menipis, dan belanja anggota terbesar. |
| PB-06 | Kelola Barang & Pemasok | Petugas Gudang / Ketua | Menambah dan memperbarui master data `barang` dan `pemasok` (menutup temuan Titik Analisis 3). |
| PB-07 | Kelola Petugas & Status Anggota | Ketua Koperasi | Menambah petugas baru serta mengubah `status_aktif_anggota` menjadi `'Aktif'` atau `'Nonaktif'`. |

## 3. Dokumen Sumber yang Dianalisis
* **Formulir Pendaftaran Anggota:** `no_anggota`, `npm_anggota`, `nama_anggota`, `prodi_anggota`, `no_hp_anggota`, `status_aktif_anggota`.
* **Daftar Barang & Faktur Pemasok:** `kode_pemasok`, `nama_pemasok`, `telepon_pemasok`, `alamat_pemasok`, `no_faktur_pembelian`, `tgl_pembelian`, `kode_barang`, `qty_detail_pembelian`, `harga_beli_detail_pembelian`.
* **Nota Penjualan Kopma:** `no_nota_penjualan`, `tgl_penjualan`, kasir (`kode_petugas`), pembeli (`no_anggota`, opsional), baris barang (`kode_barang`, `qty_detail_penjualan`, `harga_satuan_detail_penjualan`), dan uang `bayar_penjualan`. (Subtotal, diskon 5%, dan total dihitung dinamis.)

## 4. Entitas Kandidat dan Elemen Data

| Entitas Kandidat | Elemen Data Utama | Sumber |
| :--- | :--- | :--- |
| `anggota` | `id_anggota`, `no_anggota`, `npm_anggota`, `nama_anggota`, `prodi_anggota`, `no_hp_anggota`, `status_aktif_anggota`, `tgl_daftar_anggota` | Formulir pendaftaran |
| `barang` | `id_barang`, `kode_barang`, `nama_barang`, `kategori_barang`, `harga_jual_barang`, `stok_barang`, `stok_min_barang` | Daftar barang / faktur |
| `petugas` | `id_petugas`, `kode_petugas`, `nama_petugas`, `peran_petugas` (`Kasir`, `Petugas Gudang`, `Ketua Koperasi`) | Wawancara / SK pengurus |
| `pemasok` | `id_pemasok`, `kode_pemasok`, `nama_pemasok`, `telepon_pemasok`, `alamat_pemasok` | Faktur pemasok |
| `penjualan` | `id_penjualan`, `no_nota_penjualan`, `tgl_penjualan`, `id_petugas`, `id_anggota`, `bayar_penjualan` | Nota penjualan |
| `detail_penjualan` | `id_detail_penjualan`, `id_penjualan`, `id_barang`, `qty_detail_penjualan`, `harga_satuan_detail_penjualan` | Nota penjualan |
| `pembelian` | `id_pembelian`, `no_faktur_pembelian`, `tgl_pembelian`, `id_pemasok`, `status_pembelian` | Faktur pemasok |
| `detail_pembelian` | `id_detail_pembelian`, `id_pembelian`, `id_barang`, `qty_detail_pembelian`, `harga_beli_detail_pembelian` | Faktur pemasok |

## 5. Aturan Bisnis (Tabel AB-xx)

| Kode | Aturan Bisnis |
| :--- | :--- |
| AB-01 | Setiap nota penjualan memiliki nomor unik (`no_nota_penjualan`) dan minimal satu baris barang. |
| AB-02 | Penjualan boleh tanpa anggota (pembeli umum, `id_anggota` bernilai `NULL`); jika ada, anggota harus berstatus `'Aktif'` untuk memperoleh diskon 5%. |
| AB-03 | Stok barang tidak boleh negatif (`stok_barang >= 0`); penjualan ditolak bila `qty_detail_penjualan` melebihi stok tersedia. |
| AB-04 | Harga jual yang dipakai pada nota disimpan per baris (`harga_satuan_detail_penjualan`) dan tidak berubah meski harga master barang kemudian naik. |
| AB-05 | `npm_anggota` bersifat unik; pencarian anggota dapat dilakukan lewat `no_anggota` atau `npm_anggota`. |
| AB-06 | Pesanan pembelian dibuat bila `stok_barang < stok_min_barang`. |
| **AB-07** *(Latihan E.1)* | **Program Poin Loyalitas:** Setiap kelipatan Rp10.000 belanja anggota aktif bernilai 1 poin; 50 poin dapat ditukar dengan potongan Rp5.000 (dicatat sebagai entitas `riwayat_poin` untuk audit). |

## 6. Kebutuhan Informasi (Tabel KI-xx)

| Kode | Kebutuhan Informasi | Data yang Diperlukan |
| :--- | :--- | :--- |
| KI-01 | Omzet dan jumlah nota per hari dan per bulan | `penjualan`, `detail_penjualan` |
| KI-02 | Lima barang terlaris per bulan berdasarkan qty | `detail_penjualan`, `barang`, `penjualan` |
| KI-03 | Barang dengan stok di bawah batas minimum | `barang` |
| KI-04 | Sepuluh anggota dengan belanja terbesar per bulan | `penjualan`, `detail_penjualan`, `anggota` |
| **KI-05** *(Latihan E.1)* | Saldo dan riwayat perolehan/penukaran poin per anggota aktif | `anggota`, `riwayat_poin`, `penjualan` |

## 7. Matriks CRUD Proses terhadap Entitas

| Proses Bisnis | `anggota` | `barang` | `penjualan` | `detail_penjualan` | `pemasok` | `pembelian` | `detail_pembelian` | `petugas` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| PB-01 Daftar Anggota | C | — | — | — | — | — | — | — |
| PB-02 Catat Penjualan | R | R, U | C | C | — | — | — | R |
| PB-03 Pesan ke Pemasok | — | R | — | — | R | C | C | R |
| PB-04 Terima Barang | — | U | — | — | — | U | R | R |
| PB-05 Laporan Bulanan | R | R | R | R | R | R | R | R |
| PB-06 Kelola Barang & Pemasok | — | C, R, U | — | — | C, R, U | — | — | — |
| PB-07 Kelola Petugas & Status Anggota | U | — | — | — | — | — | — | C, R, U |

*Catatan: untuk perluasan Latihan E.1 (`riwayat_poin`), PB-02 melakukan **C** (tambah poin) / **U** (penukaran saat transaksi), dan PB-05 melakukan **R** (laporan poin).*

## 8. Kamus Data Awal (dengan Penanggung Jawab)
*Catatan: Kolom bertanda `*` adalah data pribadi yang aksesnya terbatas.*

| Elemen | Arti | Contoh | Aturan | Penanggung Jawab |
| :--- | :--- | :--- | :--- | :--- |
| `no_anggota` | Nomor anggota koperasi | `A-0519` | Unik (`uq_anggota_no`) | Ketua Koperasi |
| `npm_anggota` | NPM anggota (8 karakter) | `25430067` | Unik (`uq_anggota_npm`), `CHAR(8)` (AB-05) | Ketua Koperasi |
| `no_hp_anggota *` | Nomor HP anggota | `081377219044` | Data pribadi, akses terbatas hanya Ketua | Ketua Koperasi |
| `status_aktif_anggota` | Status keaktifan anggota | `Aktif` | `ENUM('Aktif','Nonaktif')` (AB-02) | Ketua Koperasi |
| `kode_barang` | Kode unik barang | `BRG-604` | Unik (`uq_barang_kode`) | Petugas Gudang |
| `stok_barang` | Jumlah stok tersedia | `36` | Bilangan bulat $\ge 0$ (AB-03) | Petugas Gudang |
| `stok_min_barang` | Batas stok minimum | `10` | Bilangan bulat $\ge 0$ (AB-06) | Petugas Gudang |
| `no_nota_penjualan` | Nomor nota penjualan | `PJ-2611-0412` | Unik per nota (AB-01) | Kasir |
| `harga_satuan_detail_penjualan` | Harga jual saat transaksi | `8500` | Bilangan bulat $\ge 0$ (rupiah, AB-04) | Kasir |
| `qty_detail_penjualan` | Jumlah unit barang terjual | `2` | Bilangan bulat $\ge 1$ | Kasir |
| `no_faktur_pembelian` | Nomor faktur pemasok | `FK-2026-8841` | Unik (`uq_pembelian_faktur`) | Petugas Gudang |
| `harga_beli_detail_pembelian` | Harga beli per unit faktur | `3500` | Bilangan bulat $\ge 0$ | Petugas Gudang |

## 9. Kebutuhan Non-Fungsional Data
* **Volume & Retensi:** Perkiraan $\pm 150$ nota penjualan/hari; data transaksi disimpan minimal 5 tahun untuk keperluan audit koperasi.
* **Privasi & Keamanan (UU PDP):** `no_hp_anggota` merupakan data pribadi yang hanya boleh dilihat oleh peran `Ketua Koperasi`, bukan `Kasir` atau publik.
* **Latihan E.2 (Perbaikan Pernyataan Kabur):**
  * "Data anggota harus aman" -> "`no_hp_anggota` hanya dapat diakses melalui tampilan khusus peran `Ketua Koperasi`."
  * "Sistem harus cepat mencari barang" -> "Pencarian barang wajib memanfaatkan indeks unik `kode_barang` atau `no_anggota`/`npm_anggota`."
  * "Laporan stok harus akurat" -> "Stok barang tidak pernah negatif (`CHECK stok_barang >= 0`) dan selalu disesuaikan dari transaksi riil."

## 10. Isu Kualitas Data yang Diantisipasi
* Anggota mendaftar ganda dengan NPM sama atau format spasi berbeda (ditangkal `uq_anggota_npm`).
* Penjualan melebihi stok barang yang masih tersisa (AB-03; perlu transaksi Modul 14).
* Nota penjualan dibuat tanpa baris `detail_penjualan` (AB-01; perlu transaksi Modul 14).
* Harga di nota lama berubah jika hanya mengacu ke tabel master `barang` (ditangkal `harga_satuan_detail_penjualan`, AB-04).
