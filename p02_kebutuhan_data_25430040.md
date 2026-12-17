# Dokumen Kebutuhan Data — Klinik Restu Farma (`klinik_040`)

**Nama** : Restu Kurniawan  
**NPM** : 25430040  
**Kelas** : B  
**Program Studi** : S1 Ilmu Komputer, FIKOM — Universitas Muhammadiyah Metro  
**Parameter Praktikum** : $P = (40 \bmod 9) + 1 = 5$ (estimasi $\pm 65$ kunjungan/hari; batas resep $P + 2 = 7$ jenis obat/kunjungan; diskon pasien khusus $P\% = 5\%$; minimal $10 \times P = 50$ baris `kunjungan` sebelum UTS)

---

## 1. Latar Belakang dan Aktivitas Organisasi
**Klinik Restu Farma (RF)** adalah klinik pelayanan kesehatan umum fiktif yang melayani pemeriksaan kesehatan dan konsultasi dokter, tindakan medis dasar, penanganan luka dan nebulisasi, layanan farmasi/apotek, pemeriksaan laboratorium sederhana (gula darah, asam urat, kolesterol), serta layanan ibu, anak, dan vaksinasi. Basis data `klinik_040` dibangun untuk menggantikan pencatatan manual sehingga riwayat pasien, transaksi tindakan, peresepan obat, stok apotek, dan pembayaran kasir dapat dikelola secara akurat, konsisten, dan aman.

## 2. Aktor dan Proses Bisnis (Tabel PB-xx)

| Kode | Proses Bisnis | Aktor Utama | Deskripsi Singkat |
| :--- | :--- | :--- | :--- |
| PB-01 | Registrasi Pasien | Admin / Kasir | Mencatat identitas pasien baru lengkap dengan `no_rm_pasien` dan `nik_pasien` unik serta status diskon. |
| PB-02 | Pendaftaran & Pemeriksaan Kunjungan | Admin / Dokter | Mendaftarkan kunjungan, mencatat keluhan dan diagnosis, serta menambahkan tindakan medis (`detail_tindakan`). |
| PB-03 | Peresepan, Penyerahan Obat & Kelola Obat | Dokter / Apoteker | Mengelola master data obat, menulis rincian resep (`detail_resep`), menyerahkan obat, dan memperbarui stok. |
| PB-04 | Pembayaran & Kasir | Kasir | Menghitung total tagihan (dikurangi diskon 5% bila berhak), menerima pembayaran, dan mengisi `id_kasir` serta `bayar_kunjungan`. |
| PB-05 | Pelaporan Operasional & Rekam Medis | Kepala Klinik | Menarik rekap kunjungan, pendapatan, obat terlaris, stok minimum, dan riwayat kunjungan per pasien. |
| PB-06 | Pengelolaan Data Petugas | Kepala Klinik | Menambah, memperbarui, dan menata data petugas klinik (Dokter, Kasir, Apoteker). |

## 3. Dokumen Sumber yang Dianalisis
Dokumen sumber fiktif utama adalah **Lembar Rekam Medis & Struk Pembayaran Klinik Restu Farma**:

```text
================================================================
KLINIK RESTU FARMA (RF) - LEMBAR REKAM MEDIS & STRUK PEMBAYARAN
No. Kunjungan : KJ-2611-0642        Tanggal : 25/11/2026 14:20
No. RM        : RM-0412             NIK     : 1802011205950004
Nama Pasien   : Fitri Handayani     No. HP  : 081271000004
Status Diskon : Tidak (0%)
Dokter        : dr. Siti Aminah     Kasir   : Sari Puspita
Keluhan       : Gatal-gatal alergi ringan
Diagnosis     : Dermatitis alergi
----------------------------------------------------------------
RINCIAN TINDAKAN:
  1. Pemeriksaan Kulit                        Rp45.000
RINCIAN RESEP OBAT:
  1. OB-639 Cetirizine 10mg  (1 x Rp8.900)    Rp 8.900
----------------------------------------------------------------
Subtotal Tindakan : Rp45.000    Subtotal Obat : Rp8.900
Diskon (0%)       : Rp0         Total Tagihan : Rp53.900
Bayar             : Rp72.000    Kembalian     : Rp18.100
================================================================
```

**Pembedahan elemen data:**
* **Data tetap kunjungan/master:** `no_kunjungan`, `tgl_kunjungan`, `no_rm_pasien`, `nik_pasien`, `nama_pasien`, `no_hp_pasien`, `status_diskon_pasien`, `nama_petugas` (dokter/kasir), `keluhan_kunjungan`, `diagnosis_kunjungan`, `bayar_kunjungan`.
* **Grup berulang tindakan:** `nama_detail_tindakan`, `biaya_detail_tindakan`.
* **Grup berulang obat:** `kode_obat`, `nama_obat`, `qty_detail_resep`, `harga_satuan_detail_resep` (disalin saat transaksi).
* **Nilai turunan (tidak disimpan):** subtotal per obat, subtotal tindakan, diskon, total tagihan, kembalian.

## 4. Entitas Kandidat dan Elemen Data

| Entitas Kandidat | Elemen Data Utama | Sumber |
| :--- | :--- | :--- |
| `pasien` | `id_pasien`, `no_rm_pasien`, `nik_pasien`, `nama_pasien`, `no_hp_pasien`, `status_diskon_pasien` | Lembar registrasi / rekam medis |
| `petugas` | `id_petugas`, `nama_petugas`, `peran_petugas` (`Dokter`, `Kasir`, `Apoteker`) | Daftar SDM klinik |
| `obat` | `id_obat`, `kode_obat`, `nama_obat`, `kategori_obat`, `harga_jual_obat`, `stok_obat`, `stok_min_obat` | Kartu stok apotek |
| `kunjungan` | `id_kunjungan`, `no_kunjungan`, `tgl_kunjungan`, `id_pasien`, `id_dokter`, `id_kasir`, `keluhan_kunjungan`, `diagnosis_kunjungan`, `bayar_kunjungan` | Lembar rekam medis & struk |
| `detail_tindakan` | `id_detail_tindakan`, `id_kunjungan`, `nama_detail_tindakan`, `biaya_detail_tindakan` | Rincian tindakan pada struk |
| `detail_resep` | `id_detail_resep`, `id_kunjungan`, `id_obat`, `qty_detail_resep`, `harga_satuan_detail_resep` | Rincian resep pada struk |

## 5. Aturan Bisnis (Tabel AB-xx)

| Kode | Aturan Bisnis | Penegakan Fisik / Catatan |
| :--- | :--- | :--- |
| AB-01 | Setiap kunjungan memiliki `no_kunjungan` unik, wajib merujuk satu `pasien`, dan tepat satu `dokter` penanggung jawab (`id_dokter NOT NULL`). | `uq_kunjungan_no`, `fk_kunjungan_pasien`, `fk_kunjungan_dokter` (`ON DELETE RESTRICT`) |
| AB-02 | Harga jual obat, stok obat, dan batas stok minimum tidak boleh bernilai negatif (`>= 0`); resep ditolak bila qty melebihi stok tersedia. | `ck_obat_harga`, `ck_obat_stok`, `ck_obat_stok_min`; validasi potong stok di transaksi (Modul 14) |
| AB-03 | Maksimal $P + 2 = 7$ jenis obat (baris `detail_resep`) per kunjungan. | `ck_resep_qty` membatasi unit 1–7 per baris; batas jumlah *jenis* baris per kunjungan dijaga di transaksi (utang desain Modul 14) |
| AB-04 | Pasien dengan `status_diskon_pasien = 'Ya'` berhak atas diskon layanan $P\% = 5\%$ (dihitung dinamis saat kueri/pembayaran). | `ENUM('Ya','Tidak')`, perhitungan di kueri/aplikasi |
| AB-05 | Harga satuan obat yang diresepkan disalin ke `detail_resep.harga_satuan_detail_resep` saat transaksi dan tidak berubah meski harga master naik. | Kolom `harga_satuan_detail_resep` terpisah dari `obat.harga_jual_obat` |
| AB-06 | `no_rm_pasien` dan `nik_pasien` bersifat unik; `nik_pasien` harus berpanjang tepat 16 digit. | `uq_pasien_rm`, `uq_pasien_nik`, `CHECK (CHAR_LENGTH(nik_pasien) = 16)` |
| AB-07 | Obat ditandai perlu pengadaan ulang apabila `stok_obat < stok_min_obat`. | Kueri pemantauan KI-03 |
| AB-08 | Kunjungan diperbolehkan tanpa resep obat (hanya pemeriksaan/tindakan tanpa baris `detail_resep`). | Kardinalitas `kunjungan` 1 ke 0..N `detail_resep` |

## 6. Kebutuhan Informasi (Tabel KI-xx)

| Kode | Kebutuhan Informasi | Data yang Diperlukan |
| :--- | :--- | :--- |
| KI-01 | Pendapatan dan jumlah kunjungan per hari serta per bulan | `kunjungan`, `detail_tindakan`, `detail_resep` |
| KI-02 | Obat yang paling sering diresepkan berdasarkan total kuantitas | `detail_resep`, `obat` |
| KI-03 | Daftar obat dengan stok di bawah batas minimum | `obat` |
| KI-04 | Riwayat kunjungan, tindakan, dan resep lengkap per pasien | `pasien`, `kunjungan`, `detail_tindakan`, `detail_resep` |
| KI-05 | Jenis tindakan medis yang paling sering dilakukan | `detail_tindakan` |

## 7. Matriks CRUD Proses terhadap Entitas

| Proses Bisnis | `pasien` | `petugas` | `obat` | `kunjungan` | `detail_tindakan` | `detail_resep` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| PB-01 Registrasi Pasien | C, R, U | — | — | — | — | — |
| PB-02 Pendaftaran & Pemeriksaan Kunjungan | R | R | — | C, R, U | C, R, U | — |
| PB-03 Peresepan, Penyerahan & Kelola Obat | — | R | C, R, U | R | — | C, R, U |
| PB-04 Pembayaran & Kasir | R | R | R | R, U | R | R |
| PB-05 Pelaporan Operasional & Rekam Medis | R | R | R | R | R | R |
| PB-06 Pengelolaan Data Petugas | — | C, R, U | — | — | — | — |

*Validasi CRUD: seluruh 6 entitas memiliki minimal satu proses **C (Create)**.*

## 8. Kamus Data Awal Lengkap (30 Elemen — Sinkron `p05_ddl_25430040.sql`)
*Catatan: Tanda `*` menandakan data pribadi spesifik yang aksesnya harus dibatasi.*

| No | Elemen Data | Entitas | Tipe / Format | Contoh | Aturan / Batasan | Penanggung Jawab |
| :---: | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `id_pasien` | `pasien` | `INT(6)` (PK) | `1` | `AUTO_INCREMENT`, `NOT NULL` | Admin |
| 2 | `no_rm_pasien` | `pasien` | `VARCHAR(12)` | `RM-0147` | Unik (`uq_pasien_rm`), `NOT NULL` | Admin |
| 3 | `nik_pasien *` | `pasien` | `CHAR(16)` | `1802011205950001` | Unik, tepat 16 karakter (AB-06), data pribadi | Admin / Kepala Klinik |
| 4 | `nama_pasien` | `pasien` | `VARCHAR(100)` | `Ahmad Fauzi` | Wajib diisi | Admin |
| 5 | `no_hp_pasien *` | `pasien` | `VARCHAR(15)` | `081271000001` | Wajib diisi, data pribadi terbatas | Admin / Kepala Klinik |
| 6 | `status_diskon_pasien` | `pasien` | `ENUM('Ya','Tidak')` | `Ya` | Default `'Tidak'`, dasar diskon 5% (AB-04) | Admin / Kepala Klinik |
| 7 | `id_petugas` | `petugas` | `INT(4)` (PK) | `1` | `AUTO_INCREMENT`, `NOT NULL` | Kepala Klinik |
| 8 | `nama_petugas` | `petugas` | `VARCHAR(100)` | `dr. Budi Santoso` | Wajib diisi | Kepala Klinik |
| 9 | `peran_petugas` | `petugas` | `ENUM` | `Dokter` | `'Dokter'`, `'Kasir'`, `'Apoteker'` | Kepala Klinik |
| 10 | `id_obat` | `obat` | `INT(5)` (PK) | `4` | `AUTO_INCREMENT`, `NOT NULL` | Apoteker |
| 11 | `kode_obat` | `obat` | `VARCHAR(10)` | `OB-465` | Unik (`uq_obat_kode`), `NOT NULL` | Apoteker |
| 12 | `nama_obat` | `obat` | `VARCHAR(100)` | `Antasida Doen` | Wajib diisi | Apoteker |
| 13 | `kategori_obat` | `obat` | `VARCHAR(50)` | `Antasida` | Wajib diisi | Apoteker |
| 14 | `harga_jual_obat` | `obat` | `INT(8)` | `6000` | Bilangan bulat $\ge 0$ (AB-02) | Apoteker / Kepala Klinik |
| 15 | `stok_obat` | `obat` | `SMALLINT(4)` | `4` | Bilangan bulat $\ge 0$ (AB-02) | Apoteker |
| 16 | `stok_min_obat` | `obat` | `TINYINT(3)` | `15` | Bilangan bulat $\ge 0$ (AB-07) | Apoteker |
| 17 | `id_kunjungan` | `kunjungan` | `INT(7)` (PK) | `4` | `AUTO_INCREMENT`, `NOT NULL` | Admin |
| 18 | `no_kunjungan` | `kunjungan` | `VARCHAR(18)` | `KJ-2611-0642` | Unik (`uq_kunjungan_no`), `NOT NULL` (AB-01) | Admin |
| 19 | `tgl_kunjungan` | `kunjungan` | `DATETIME` | `2026-11-25 14:20:00` | Wajib diisi | Admin |
| 20 | `id_dokter` | `kunjungan` | `INT(4)` (FK) | `2` | Wajib (`NOT NULL`), merujuk `petugas` (AB-01) | Dokter |
| 21 | `id_kasir` | `kunjungan` | `INT(4)` (FK) | `5` / `NULL` | Boleh `NULL` sebelum dibayar (PB-04) | Kasir |
| 22 | `keluhan_kunjungan *` | `kunjungan` | `TEXT` | `Gatal alergi ringan` | Data kesehatan pribadi spesifik | Dokter |
| 23 | `diagnosis_kunjungan *` | `kunjungan` | `TEXT` | `Dermatitis alergi` | Data kesehatan pribadi spesifik | Dokter |
| 24 | `bayar_kunjungan` | `kunjungan` | `INT(9)` | `72000` | Nominal $\ge 0$, uang diterima kasir | Kasir |
| 25 | `id_detail_tindakan` | `detail_tindakan` | `INT(8)` (PK) | `4` | `AUTO_INCREMENT`, `NOT NULL` | Dokter |
| 26 | `nama_detail_tindakan` | `detail_tindakan` | `VARCHAR(100)` | `Pemeriksaan Kulit` | Unik bersama `id_kunjungan` | Dokter |
| 27 | `biaya_detail_tindakan` | `detail_tindakan` | `INT(8)` | `45000` | Nominal $\ge 0$ (rupiah) | Dokter / Kasir |
| 28 | `id_detail_resep` | `detail_resep` | `INT(8)` (PK) | `4` | `AUTO_INCREMENT`, `NOT NULL` | Dokter / Apoteker |
| 29 | `qty_detail_resep` | `detail_resep` | `TINYINT(2)` | `1` | 1 s.d. 7 per baris (`ck_resep_qty`) | Dokter / Apoteker |
| 30 | `harga_satuan_detail_resep` | `detail_resep` | `INT(8)` | `8900` | Salinan harga saat transaksi $\ge 0$ (AB-05) | Apoteker / Kasir |

## 9. Kebutuhan Non-Fungsional Data
* **Volume Data:** Dengan parameter $P = 5$, estimasi $\pm 65$ kunjungan/hari (~1.950 kunjungan/bulan). Data uji minimum sebelum UTS: $10 \times P = 50$ baris `kunjungan` tersebar pada minimal 3 tanggal berbeda (terpenuhi: 50 baris pada 10 tanggal `2026-11-18` s.d. `2026-11-27`).
* **Retensi Data:** Rekam medis dan riwayat transaksi disimpan minimal 5–10 tahun sesuai kebutuhan audit dan regulasi kesehatan.
* **Privasi & Keamanan (sejalan dengan UU PDP):**
  * `nik_pasien` dan `no_hp_pasien` hanya boleh diakses oleh Admin dan Kepala Klinik; tidak ditampilkan pada laporan umum/kasir.
  * `keluhan_kunjungan` dan `diagnosis_kunjungan` merupakan data kesehatan spesifik yang hanya boleh diakses oleh Dokter dan pihak berwenang.

## 10. Isu Kualitas Data yang Diantisipasi
* Salah ketik atau duplikasi `nik_pasien` / `no_rm_pasien` (ditangkal `UNIQUE` + `CHAR_LENGTH = 16`).
* Nilai stok obat negatif akibat salah pengurangan saat penyerahan resep (ditangkal `ck_obat_stok`, serta validasi stok di transaksi Modul 14).
* Kunjungan selesai pemeriksaan namun belum dibayar (`id_kasir IS NULL`) yang harus diaudit secara rutin oleh kasir.
* Perbedaan harga obat di struk lama akibat perubahan harga master (ditangkal pemisahan `harga_satuan_detail_resep`, AB-05).
* Lebih dari 7 jenis obat dalam satu resep kunjungan (ditangkal lewat transaksi di Modul 14).
