**Normalisasi Kopma - Pertemuan 4**



**Nama	: Restu Kurniawan**

**NPM	: 25430040**

**Kelas	: B**



Sumber: spreadsheet lama Kopma (nota penjualan), p02\_kebutuhan\_data\_Kopma\_25430040.md, dan ERD p03\_erd\_kopma\_25430040.



**D.1 Dari UNF ke 1NF**

UNF. Satu nota memuat daftar barang yang berulang (ditulis dalam { }).

|NOTA\_UNF (no\_nota\_penjualan, tgl\_penjualan, kode\_petugas, nama\_petugas,<br />          no\_anggota, nama\_anggota,<br />          { kode\_barang, nama\_barang, qty\_detail\_penjualan,<br />            harga\_satuan\_detail\_penjualan, subtotal\_detail\_penjualan },<br />          jumlah\_penjualan, diskon\_penjualan, total\_penjualan)|
|-|

1NF. Daftar berulang dipecah: satu baris untuk setiap barang di setiap nota. Kunci primernya jadi gabungan (no\_nota\_penjualan, kode\_barang).

|1NF. Daftar berulang dipecah: satu baris untuk setiap barang di setiap nota. Kunci primernya jadi gabungan (no\_nota\_penjualan, kode\_barang).|
|-|



**D.2 Dependensi fungsional**

Diambil dari aturan bisnis (AB) di Pertemuan 2, bukan dari isi spreadsheet.

|***FD***|***Depndasi***|***Dasar***|
|-|-|-|
|FD1|no\_nota\_penjualan→tgl\_penjualan, kode\_penjualan, no anggota|AB-01 (nomor nota unik, satu nota satu tanggal dan satu anggota|
|FD2|kode\_petugas→nama\_petugas, peran\_petugas|kode petugas unik|
|FD3|no\_anggota→nama\_anggota, npm\_anggota, prodi\_anggota, status\_anggota|kamus data (no anggota unik), AB-05|
|FD4|kode\_barang→nama\_barang, kategori\_barang, harga\_jual\_barang, stok\_barang, stok\_min\_barang|kode barang unik;master barang|
|FD5|(no\_nota\_penjualan, kode\_barang)→qty\_detail\_penjualan, harga\_satuan\_detail\_penjualan|AB-04 (harga disimpan per baris nota)|
|FD6|qty\_detail\_penjualan, harga\_satuan,detail\_penjualan → subtotal\_detail\_penjualan|nilai turunan|

yang bukan dependensi fungsional : kode\_barang → harga\_satuan\_detail\_penjualan tidak benar, karena menurut AB-04 harga di nota bisa berbeda dari harga barang sekarang. Data contoh yang kebetulan sama tidak boleh dijadikan dasar FD.



**D.3 Menuju 2NF dan 3NF**

2NF. FD1 dan FD4 hanya bergantung pada sebagian kunci komposit (no\_nota\_penjualan, kode\_barang), jadi dipisah:

|PENJUALAN\_2NF (no\_nota\_penjualan, tgl\_penjualan, kode\_petugas, nama\_petugas,<br />               no\_anggota, nama\_anggota, jumlah\_penjualan, diskon\_penjualan,<br />               total\_penjualan)<br />DETAIL\_2NF    (no\_nota\_penjualan, kode\_barang, qty\_detail\_penjualan,<br />               harga\_satuan\_detail\_penjualan, subtotal\_detail\_penjualan)<br />BARANG        (kode\_barang, nama\_barang, kategori\_barang, harga\_jual\_barang,<br />               stok\_barang, stok\_min\_barang)|
|-|



**3NF.** Pada PENJUALAN\_2NF ada rantai no\_nota\_penjualan → kode\_petugas → nama\_petugas dan no\_nota\_penjualan → no\_anggota → nama\_anggota. Petugas dan anggota dipisah jadi tabel sendiri.



**Nilai turunan.** subtotal\_detail\_penjualan, jumlah\_penjualan, diskon\_penjualan, dan total\_penjualan bisa dihitung dari detail dan status anggota (AB-02), jadi tidak disimpan di tabel operasional. bayar\_penjualan tetap disimpan karena merupakan uang yang diterima (data masukan), bukan hasil hitung.



**Hasil 3NF** (kunci primer = atribut paling awal, pada tabel detail dua atribut pertama; \* = kunci tamu):

|PENJUALAN        (no\_nota\_penjualan, tgl\_penjualan, kode\_petugas\*, no\_anggota\*, bayar\_penjualan)<br />DETAIL\_PENJUALAN (no\_nota\_penjualan\*, kode\_barang\*, qty\_detail\_penjualan, harga\_satuan\_detail\_penjualan)<br />BARANG           (kode\_barang, nama\_barang, kategori\_barang, harga\_jual\_barang, stok\_barang, stok\_min\_barang)<br />PETUGAS          (kode\_petugas, nama\_petugas, peran\_petugas)<br />ANGGOTA          (no\_anggota, npm\_anggota, nama\_anggota, prodi\_anggota, no\_hp\_anggota, status\_anggota, tgl\_daftar\_anggota)|
|-|



**Tahapan UNF → 1NF → 2NF → 3NF**

|***Tahap***|***Masalah yang dihilangkan***|***Hasil***|
|-|-|-|
|UNF|-|1 relasi dengan grup barnag berulang.|
|1NF|Grup berulang|NOTA\_1F, KUNCI (no\_nota\_penjualan, kode\_barang)|
|2NF|Ketergantungan pada sebagian kunci (FD1, FD4)|PENJUALAN\_2NF, DETAIL\_2NF, BARANG|
|3NF|Rantai A→B→C (petugas, anggota)|PENJUALAN, DETAIL\_PENJUALAN, BARANG, PETUGAS, ANGGOTA|



**Pembelian dan pemasok**

Spreadsheet nota belum memuat pembelian. Faktur pemasok dinormalisasi dengan cara yang sama:

|***FD***|***Dependasi***|***Dasar***|
|-|-|-|
|FD7|no\_faktur\_pembelian→tgl\_pembelian, kode\_pemasok, status\_pembelian|faktur unik;PB-03 dan PB-04|
|FD8|kode\_pemasok→nama\_pemasok\_telepon\_pemask, alamat\_pemasok|kode pemasok unik|
|FD9|(no\_faktur\_pembelia, kode\_barang)→qty\_detail\_pembelian, harga\_beli\_detail\_pembelian|faktur pemasok mencatat harga beli per baris|

Hasilnya PEMASOK, PEMBELIAN, dan DETAIL\_PEMBELIAN. Nama pemasok ditulis sekali di PEMASOK, jadi ejaannya tidak berubah-ubah lagi.



**D.4 Skema kanonik dan pemeriksaan BCNF**

Hasil normalisasi dicocokkan dengan skema kanonik (Tabel 4.2). Bedanya hanya pada kunci pengganti id\_\* sebagai kunci primer, sedangkan kode alami (misalnya no\_nota\_penjualan) menjadi kunci unik.

|***Tabel***|***Kunci primer***|***Kunci unik***|***Kunci tamu***|
|-|-|-|-|
|petugas|id\_petugas|kode\_petugas|-|
|anggota|id\_anggota|no\_anggota|-|
|barang|iid\_barang|kode\_barang|-|
|pemasok|id\_pemasok|kode\_pemasok|-|
|penjualan|id\_penjualan|no\_nota\_penjualan|id\_petugas, id\_anggota (boleh NULL)|
|penjualan|id\_penjualan, id\_barang)|-|id\_penjualan, id\_barang|
|pembelian|id\_pembelian|no\_faktur\_pembelian|id\_pemasok|
|detail\_pembelian|(id\_pembelian, id\_barang)|-|id\_pemebelian, id\_barang|

Skema ini sama dengan ERD Kopma di Pertemuan 3, jadi tidak ada perubahan ERD.



**Pemeriksaan BCNF** (setiap penentu harus kunci kandidat):

|***Tabel***|***Penentu***|***Kunci kandidat?***|***BCNF***|
|-|-|-|-|
|petugas|id\_petugas, kode\_petugas|ya, keduanya|ya|
|anggota|id\_anggota, no\_anggota, npm\_anggota|ya, ketiganya|ya|
|barang|id\_barang, kode\_barang|ya, keduanya|ya|
|pemasok|id\_pemasok, kode\_pemasok|ya, keduanya|ya|
|penjualan|id\_penjualan, no\_nota\_penjualan|ya, keduanya|ya|
|detail\_penjualan|(id\_penjualan, id\_barang)|ya|ya|
|pembelian|id\_pembelian, no\_faktur\_pembelian|ya, keduanya|ya|
|detail\_pembelian|(id\_pembellian, id\_barang)|ya|ya|

Kunci pengganti tidak menghilangkan dependensi fungsional, jadi pemeriksaan tetap dilakukan terhadap kunci alami (misalnya npm\_anggota di anggota).

