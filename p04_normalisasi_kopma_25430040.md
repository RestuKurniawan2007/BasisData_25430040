# Normalisasi Kopma - Pertemuan 4

**Nama** : Restu Kurniawan  
**NPM**  : 25430040  
**Kelas** : B  
**Program Studi** : S1 Ilmu Komputer, FIKOM — Universitas Muhammadiyah Metro  

Sumber: spreadsheet lama Kopma (nota penjualan), `p02_kebutuhan_data_kopma_25430040.md`, dan ERD `p03_erd_kopma_25430040`.

---

## D.1 Dari UNF ke 1NF
**UNF.** Satu nota memuat daftar barang yang berulang (ditulis dalam `{ }`).

```text
NOTA_UNF (no_nota_penjualan, tgl_penjualan, kode_petugas, nama_petugas,
          no_anggota, nama_anggota,
          { kode_barang, nama_barang, qty_detail_penjualan,
            harga_satuan_detail_penjualan, subtotal_detail_penjualan },
          jumlah_penjualan, diskon_penjualan, total_penjualan)
```

**1NF.** Daftar berulang dipecah: satu baris untuk setiap barang di setiap nota. Kunci primernya menjadi gabungan `(no_nota_penjualan, kode_barang)`.

```text
NOTA_1NF (no_nota_penjualan, kode_barang, tgl_penjualan, kode_petugas, nama_petugas,
          no_anggota, nama_anggota, nama_barang, qty_detail_penjualan,
          harga_satuan_detail_penjualan, subtotal_detail_penjualan,
          jumlah_penjualan, diskon_penjualan, total_penjualan)
```

---

## D.2 Dependensi Fungsional
Diambil dari aturan bisnis (AB) di Pertemuan 2, bukan dari isi spreadsheet.

| FD | Dependensi | Dasar |
| :--- | :--- | :--- |
| FD1 | `no_nota_penjualan` -> `tgl_penjualan, kode_petugas, no_anggota` | AB-01 (nomor nota unik, satu nota satu tanggal dan satu anggota) |
| FD2 | `kode_petugas` -> `nama_petugas, peran_petugas` | Kode petugas unik |
| FD3 | `no_anggota` -> `nama_anggota, npm_anggota, prodi_anggota, status_aktif_anggota` | Kamus data (no anggota unik), AB-05 |
| FD4 | `kode_barang` -> `nama_barang, kategori_barang, harga_jual_barang, stok_barang, stok_min_barang` | Kode barang unik; master barang |
| FD5 | `(no_nota_penjualan, kode_barang)` -> `qty_detail_penjualan, harga_satuan_detail_penjualan` | AB-04 (harga disimpan per baris nota) |
| FD6 | `qty_detail_penjualan, harga_satuan_detail_penjualan` -> `subtotal_detail_penjualan` | Nilai turunan |

Yang bukan dependensi fungsional: `kode_barang` -> `harga_satuan_detail_penjualan` tidak benar, karena menurut AB-04 harga di nota bisa berbeda dari harga barang sekarang. Data contoh yang kebetulan sama tidak boleh dijadikan dasar FD.

---

## D.3 Menuju 2NF dan 3NF
**2NF.** FD1 dan FD4 hanya bergantung pada sebagian kunci komposit `(no_nota_penjualan, kode_barang)`, jadi dipisah:

```text
PENJUALAN_2NF (no_nota_penjualan, tgl_penjualan, kode_petugas, nama_petugas,
               no_anggota, nama_anggota, jumlah_penjualan, diskon_penjualan,
               total_penjualan)
DETAIL_2NF    (no_nota_penjualan, kode_barang, qty_detail_penjualan,
               harga_satuan_detail_penjualan, subtotal_detail_penjualan)
BARANG        (kode_barang, nama_barang, kategori_barang, harga_jual_barang,
               stok_barang, stok_min_barang)
```

**3NF.** Pada `PENJUALAN_2NF` ada rantai `no_nota_penjualan -> kode_petugas -> nama_petugas` dan `no_nota_penjualan -> no_anggota -> nama_anggota`. Petugas dan anggota dipisah menjadi tabel sendiri.

**Nilai turunan.** `subtotal_detail_penjualan`, `jumlah_penjualan`, `diskon_penjualan`, dan `total_penjualan` bisa dihitung dari detail dan status anggota (AB-02), jadi tidak disimpan di tabel operasional. `bayar_penjualan` tetap disimpan karena merupakan uang yang diterima (data masukan), bukan hasil hitung.

**Hasil 3NF** (kunci primer = atribut paling awal, pada tabel detail dua atribut pertama; `*` = kunci tamu):

```text
PENJUALAN        (no_nota_penjualan, tgl_penjualan, kode_petugas*, no_anggota*, bayar_penjualan)
DETAIL_PENJUALAN (no_nota_penjualan*, kode_barang*, qty_detail_penjualan, harga_satuan_detail_penjualan)
BARANG           (kode_barang, nama_barang, kategori_barang, harga_jual_barang, stok_barang, stok_min_barang)
PETUGAS          (kode_petugas, nama_petugas, peran_petugas)
ANGGOTA          (no_anggota, npm_anggota, nama_anggota, prodi_anggota, no_hp_anggota, status_aktif_anggota, tgl_daftar_anggota)
```

### Tahapan UNF -> 1NF -> 2NF -> 3NF

| Tahap | Masalah yang Dihilangkan | Hasil |
| :--- | :--- | :--- |
| UNF | — | 1 relasi dengan grup barang berulang |
| 1NF | Grup berulang | `NOTA_1NF`, kunci `(no_nota_penjualan, kode_barang)` |
| 2NF | Ketergantungan pada sebagian kunci (FD1, FD4) | `PENJUALAN_2NF`, `DETAIL_2NF`, `BARANG` |
| 3NF | Rantai A -> B -> C (petugas, anggota) | `PENJUALAN`, `DETAIL_PENJUALAN`, `BARANG`, `PETUGAS`, `ANGGOTA` |

### Pembelian dan Pemasok
Spreadsheet nota belum memuat pembelian. Faktur pemasok dinormalisasi dengan cara yang sama:

| FD | Dependensi | Dasar |
| :--- | :--- | :--- |
| FD7 | `no_faktur_pembelian` -> `tgl_pembelian, kode_pemasok, status_pembelian` | Faktur unik; PB-03 dan PB-04 |
| FD8 | `kode_pemasok` -> `nama_pemasok, telepon_pemasok, alamat_pemasok` | Kode pemasok unik |
| FD9 | `(no_faktur_pembelian, kode_barang)` -> `qty_detail_pembelian, harga_beli_detail_pembelian` | Faktur pemasok mencatat harga beli per baris |

Hasilnya `PEMASOK`, `PEMBELIAN`, dan `DETAIL_PEMBELIAN`. Nama pemasok ditulis sekali di `PEMASOK`, jadi ejaannya tidak berubah-ubah lagi.

---

## D.4 Skema Kanonik dan Pemeriksaan BCNF
Hasil normalisasi dicocokkan dengan skema kanonik (Tabel 4.2). Bedanya hanya pada kunci pengganti `id_*` sebagai kunci primer, sedangkan kode alami (misalnya `no_nota_penjualan`) menjadi kunci unik.

| Tabel | Kunci Primer | Kunci Unik | Kunci Tamu |
| :--- | :--- | :--- | :--- |
| `petugas` | `id_petugas` | `kode_petugas` | — |
| `anggota` | `id_anggota` | `no_anggota, npm_anggota` | — |
| `barang` | `id_barang` | `kode_barang` | — |
| `pemasok` | `id_pemasok` | `kode_pemasok` | — |
| `penjualan` | `id_penjualan` | `no_nota_penjualan` | `id_petugas, id_anggota` (boleh NULL) |
| `detail_penjualan` | `id_detail_penjualan` | `(id_penjualan, id_barang)` | `id_penjualan, id_barang` |
| `pembelian` | `id_pembelian` | `no_faktur_pembelian` | `id_pemasok` |
| `detail_pembelian` | `id_detail_pembelian` | `(id_pembelian, id_barang)` | `id_pembelian, id_barang` |

**Pemeriksaan BCNF** (setiap penentu harus kunci kandidat):

| Tabel | Penentu | Kunci Kandidat? | BCNF |
| :--- | :--- | :--- | :---: |
| `petugas` | `id_petugas, kode_petugas` | Ya, keduanya | Ya |
| `anggota` | `id_anggota, no_anggota, npm_anggota` | Ya, ketiganya | Ya |
| `barang` | `id_barang, kode_barang` | Ya, keduanya | Ya |
| `pemasok` | `id_pemasok, kode_pemasok` | Ya, keduanya | Ya |
| `penjualan` | `id_penjualan, no_nota_penjualan` | Ya, keduanya | Ya |
| `detail_penjualan` | `id_detail_penjualan, (id_penjualan, id_barang)` | Ya, keduanya | Ya |
| `pembelian` | `id_pembelian, no_faktur_pembelian` | Ya, keduanya | Ya |
| `detail_pembelian` | `id_detail_pembelian, (id_pembelian, id_barang)` | Ya, keduanya | Ya |

Kunci pengganti tidak menghilangkan dependensi fungsional, jadi pemeriksaan tetap dilakukan terhadap kunci alami (misalnya `npm_anggota` di `anggota`).
