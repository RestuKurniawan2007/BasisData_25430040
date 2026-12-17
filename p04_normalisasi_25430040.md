# Normalisasi Proyek Klinik Restu Farma (RF) - Pertemuan 4

**Nama** : Restu Kurniawan  
**NPM**  : 25430040  
**Kelas** : B  
**Program Studi** : S1 Ilmu Komputer, FIKOM — Universitas Muhammadiyah Metro  

---

## 1. Titik Awal: UNF
Satu lembar kunjungan memuat dua daftar berulang yang tidak saling terkait: daftar tindakan dan daftar obat (dalam `{ }`).

```text
KUNJUNGAN_UNF (no_kunjungan, tgl_kunjungan,
               no_rm_pasien, nik_pasien, nama_pasien, no_hp_pasien, status_diskon_pasien,
               id_dokter, nama_dokter, id_kasir, nama_kasir,
               keluhan_kunjungan, diagnosis_kunjungan,
               { nama_detail_tindakan, biaya_detail_tindakan },
               { kode_obat, nama_obat, kategori_obat, harga_jual_obat, stok_obat, stok_min_obat,
                 qty_detail_resep, harga_satuan_detail_resep, subtotal_resep },
               subtotal_obat, subtotal_tindakan, diskon_kunjungan, total_tagihan, bayar_kunjungan)
```

---

## 2. Dependensi Fungsional

| FD | Dependensi | Dasar |
| :--- | :--- | :--- |
| FD1 | `no_kunjungan` -> `tgl_kunjungan, no_rm_pasien, id_dokter, id_kasir, keluhan_kunjungan, diagnosis_kunjungan, bayar_kunjungan` | AB-01 (nomor kunjungan unik, satu dokter penanggung jawab) |
| FD2 | `no_rm_pasien` -> `nik_pasien, nama_pasien, no_hp_pasien, status_diskon_pasien` | AB-06, AB-04 (kamus data; No. RM unik) |
| FD3 | `nik_pasien` -> `no_rm_pasien` | AB-06 (NIK unik, sehingga keduanya kunci kandidat) |
| FD4 | `id_dokter` -> `nama_dokter`; `id_kasir` -> `nama_kasir` (dokter dan kasir adalah petugas: `id_petugas` -> `nama_petugas, peran_petugas`) | PB-02, PB-04, PB-06 |
| FD5 | `kode_obat` -> `nama_obat, kategori_obat, harga_jual_obat, stok_obat, stok_min_obat` | Kamus data (kode obat unik), AB-02, AB-05 (master obat) |
| FD6 | `(no_kunjungan, kode_obat)` -> `qty_detail_resep, harga_satuan_detail_resep` | AB-05, AB-03 (maks. 7 jenis obat) |
| FD7 | `(no_kunjungan, nama_detail_tindakan)` -> `biaya_detail_tindakan` | PB-02; biaya dicatat per kunjungan (asumsi: satu jenis tindakan dicatat sekali per kunjungan) |

Yang bukan dependensi fungsional:
* `kode_obat` -> `harga_satuan_detail_resep` tidak benar, karena menurut AB-05 harga resep tidak berubah walaupun harga master naik.
* `nama_detail_tindakan` -> `biaya_detail_tindakan` tidak ditulis karena tidak ada aturan bisnis yang menetapkan tarif tetap untuk setiap nama tindakan.

---

## 3. Tahapan Normalisasi

### 1NF
Dua daftar berulang tidak digabung dalam satu tabel karena hasilnya baris silang (setiap tindakan dipasangkan dengan setiap obat). Tiap daftar dibuat tabel sendiri, dengan `no_kunjungan` sebagai bagian kunci:

```text
KUNJUNGAN_1NF (no_kunjungan, tgl_kunjungan, no_rm_pasien, nik_pasien, nama_pasien, no_hp_pasien,
               status_diskon_pasien, id_dokter, nama_dokter, id_kasir, nama_kasir,
               keluhan_kunjungan, diagnosis_kunjungan, subtotal_obat, subtotal_tindakan,
               diskon_kunjungan, total_tagihan, bayar_kunjungan)
TINDAKAN_1NF  (no_kunjungan, nama_detail_tindakan, biaya_detail_tindakan)
RESEP_1NF     (no_kunjungan, kode_obat, nama_obat, kategori_obat, harga_jual_obat, stok_obat,
               stok_min_obat, qty_detail_resep, harga_satuan_detail_resep, subtotal_resep)
```

### 2NF
* `KUNJUNGAN_1NF`: kunci tunggal `no_kunjungan`, jadi otomatis 2NF.
* `TINDAKAN_1NF`: `biaya_detail_tindakan` bergantung pada seluruh kunci `(no_kunjungan, nama_detail_tindakan)` (FD7), jadi sudah 2NF.
* `RESEP_1NF`: FD5 hanya bergantung pada sebagian kunci `(no_kunjungan, kode_obat)`. Atribut master obat dipisah menjadi tabel `OBAT`.

```text
RESEP_2NF (no_kunjungan, kode_obat, qty_detail_resep, harga_satuan_detail_resep, subtotal_resep)
OBAT      (kode_obat, nama_obat, kategori_obat, harga_jual_obat, stok_obat, stok_min_obat)
```

### 3NF
Pada `KUNJUNGAN_1NF` ada rantai `no_kunjungan -> no_rm_pasien -> nik_pasien, nama_pasien, no_hp_pasien, status_diskon_pasien` (FD1 dan FD2) serta `no_kunjungan -> id_dokter -> nama_dokter` dan `no_kunjungan -> id_kasir -> nama_kasir` (FD1 dan FD4). Pasien dan petugas dipisah menjadi tabel sendiri.

| Nilai | Keputusan | Alasan |
| :--- | :--- | :--- |
| `subtotal_resep` | Dihitung | `qty x harga_satuan`; penyimpanannya berisiko tidak konsisten bila qty atau harga diubah |
| `subtotal_obat`, `subtotal_tindakan` | Dihitung | Jumlah baris detail |
| `diskon_kunjungan` | Dihitung | 5% bila `status_diskon_pasien` berhak (AB-04); persentase bisa berubah |
| `total_tagihan` | Dihitung | Gabungan nilai di atas |
| `bayar_kunjungan` | Disimpan | Uang yang benar-benar diterima kasir (data masukan, bukan hasil hitung) |

### Hasil 3NF
Kunci primer = atribut paling awal, pada tabel detail dua atribut pertama; `*` = kunci tamu.

```text
KUNJUNGAN       (no_kunjungan, tgl_kunjungan, no_rm_pasien*, id_dokter*, id_kasir*, keluhan_kunjungan, diagnosis_kunjungan, bayar_kunjungan)
DETAIL_TINDAKAN (no_kunjungan*, nama_detail_tindakan, biaya_detail_tindakan)
DETAIL_RESEP    (no_kunjungan*, kode_obat*, qty_detail_resep, harga_satuan_detail_resep)
OBAT            (kode_obat, nama_obat, kategori_obat, harga_jual_obat, stok_obat, stok_min_obat)
PASIEN          (no_rm_pasien, nik_pasien, nama_pasien, no_hp_pasien, status_diskon_pasien)
PETUGAS         (id_petugas, nama_petugas, peran_petugas)
```

---

## 4. Tabel Tahapan

| Tahap | Masalah yang Dihasilkan | Hasil |
| :--- | :--- | :--- |
| UNF | — | 1 relasi dengan dua grup berulang (tindakan, obat) |
| 1NF | Grup berulang, baris silang | `KUNJUNGAN_1NF`, `TINDAKAN_1NF`, `RESEP_1NF` |
| 2NF | Ketergantungan pada sebagian kunci | `RESEP_2NF`, `OBAT` |
| 3NF | Rantai kunjungan -> pasien dan kunjungan -> petugas | `KUNJUNGAN`, `DETAIL_TINDAKAN`, `DETAIL_RESEP`, `OBAT`, `PASIEN`, `PETUGAS` |

---

## 5. Pemeriksaan BCNF dan Kecocokan dengan ERD
Pada skema akhir, kunci alami `no_kunjungan`, `no_rm_pasien`, `kode_obat`, dan `(id_kunjungan, nama_detail_tindakan)` menjadi kunci unik, sedangkan kunci primer memakai kunci pengganti `id_*`, sesuai ERD Pertemuan 3 dan Pertemuan 5.

| Tabel (ERD) | Kunci Primer | Kunci Unik | Kunci Tamu | Penentu | BCNF |
| :--- | :--- | :--- | :--- | :--- | :---: |
| `pasien` | `id_pasien` | `no_rm_pasien, nik_pasien` | — | `id_pasien, no_rm_pasien, nik_pasien` (semua kunci kandidat) | Ya |
| `petugas` | `id_petugas` | — | — | `id_petugas` | Ya |
| `obat` | `id_obat` | `kode_obat` | — | `id_obat, kode_obat` | Ya |
| `kunjungan` | `id_kunjungan` | `no_kunjungan` | `id_pasien, id_dokter, id_kasir` (boleh NULL) | `id_kunjungan, no_kunjungan` | Ya |
| `detail_tindakan` | `id_detail_tindakan` | `(id_kunjungan, nama_detail_tindakan)` | `id_kunjungan` | `id_detail_tindakan, (id_kunjungan, nama_detail_tindakan)` (keduanya kunci kandidat) | Ya |
| `detail_resep` | `id_detail_resep` | `(id_kunjungan, id_obat)` | `id_kunjungan, id_obat` | `id_detail_resep, (id_kunjungan, id_obat)` (keduanya kunci kandidat) | Ya |

Semua penentu di tiap tabel adalah kunci kandidat, jadi skema memenuhi BCNF.

**Perubahan ERD:** Tidak ada pada tahap normalisasi. Pada ERD Fisik Pertemuan 5, `detail_resep` memakai PK pengganti `id_detail_resep` dengan `UNIQUE (id_kunjungan, id_obat)`.
