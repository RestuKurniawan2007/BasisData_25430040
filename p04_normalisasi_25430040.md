**Normalisasi Proyek Klinik Restu Farma (RF) - Pertemuan 4**



**Nama	: Restu Kurniawan**

**NPM	: 25430040**

**Kelas	: B**



**1. Titik awal: UNF**

Satu lembar kunjungan memuat dua daftar berulang yang tidak saling terkait: daftar tindakan dan daftar obat (dalam { }).

|KUNJUNGAN\_UNF (no\_kunjungan, tgl\_kunjungan,<br />               no\_rm\_pasien, nik\_pasien, nama\_pasien, no\_hp\_pasien, status\_diskon\_pasien,<br />               id\_dokter, nama\_dokter, id\_kasir, nama\_kasir,<br />               keluhan\_kunjungan, diagnosis\_kunjungan,<br />               { nama\_detail\_tindakan, biaya\_detail\_tindakan },<br />               { kode\_obat, nama\_obat, kategori\_obat, harga\_jual\_obat, stok\_obat, stok\_min\_obat,<br />                 qty\_detail\_resep, harga\_satuan\_detail\_resep, subtotal\_resep },<br />               subtotal\_obat, subtotal\_tindakan, diskon\_kunjungan, total\_tagihan, bayar\_kunjungan)|
|-|



**2. Dependensi fungsional**

|***FD***|***Dependasi***|***Dasar***|
|-|-|-|
|FD1|no\_kunjungan→tgl\_kunjungan, no\_rm\_pasien, id\_dokter, id\_kasir, keluhan\_kunjungan, diagnosis\_kunjungan, bayar\_kunjungan|AB-01 (nomor kunjungan unik, satu dokter penanggung jawab)|
|FD2|no\_rm\_pasien→unik-pasien, nama\_pasien, no\_hp\_pasien, status\_diskon\_pasien|AB-06, AB-04 (kamus data;No RM unik)|
|FD3|nik\_pasien→no\_rm\_pasien|AB-06 (NIK unik, sehingga keduanya kunci kandidat)|
|FD4|id\_dokter→nama\_dokter;id\_kasir→nama\_kasir (dokter dan kasir adalah petugas:id\_petugas→nama\_petugas, peran\_petugas)|PB-02, PB-04, PB-06|
|FD5|kode\_obat→nama\_obat, kategori\_obat, harga\_jual\_obat, stok\_obat, stok\_min\_obat|kamus\_data (kode obat unik), AB-02, AB-05 (master obat)|
|FD6|(no\_kunjungan, kode\_obat)→qty\_detail\_resep, harga\_satuan\_detail\_resep|AB-05, AB-03 (maks. 7 jenis obat)|
|FD7|(no\_kunjungan,nama\_detail\_tindakan)→biaya\_detail\_tindakan|PB-02;biaya dicatat per kunjungan (asumsi: satu jenis tindakan dicatat sekali perkunjungan)|



Yang bukan dependensi fungsional:



* kode\_obat → harga\_satuan\_detail\_resep tidak benar, karena menurut AB-05 harga resep tidak berubah walaupun harga master naik.
* nama\_detail\_tindakan → biaya\_detail\_tindakan tidak ditulis karena tidak ada aturan bisnis yang menetapkan tarif tetap untuk setiap nama tindakan.



**3. Tahapan normalisasi**

**1NF**

Dua daftar berulang tidak digabung dalam satu tabel karena hasilnya baris silang (setiap tindakan dipasangkan dengan setiap obat). Tiap daftar dibuat tabel sendiri, dengan no\_kunjungan sebagai bagian kunci:

|KUNJUNGAN\_1NF (no\_kunjungan, tgl\_kunjungan, no\_rm\_pasien, nik\_pasien, nama\_pasien, no\_hp\_pasien,<br />               status\_diskon\_pasien, id\_dokter, nama\_dokter, id\_kasir, nama\_kasir,<br />               keluhan\_kunjungan, diagnosis\_kunjungan, subtotal\_obat, subtotal\_tindakan,<br />               diskon\_kunjungan, total\_tagihan, bayar\_kunjungan)<br />TINDAKAN\_1NF  (no\_kunjungan, nama\_detail\_tindakan, biaya\_detail\_tindakan)<br />RESEP\_1NF     (no\_kunjungan, kode\_obat, nama\_obat, kategori\_obat, harga\_jual\_obat, stok\_obat,<br />               stok\_min\_obat, qty\_detail\_resep, harga\_satuan\_detail\_resep, subtotal\_resep)|
|-|



**2NF**

* KUNJUNGAN\_1NF: kunci tunggal no\_kunjungan, jadi otomatis 2NF.
* TINDAKAN\_1NF: biaya\_detail\_tindakan bergantung pada seluruh kunci (no\_kunjungan, nama\_detail\_tindakan) (FD7), jadi sudah 2NF.
* RESEP\_1NF: FD5 hanya bergantung pada sebagian kunci (no\_kunjungan, kode\_obat). Atribut master obat dipisah jadi tabel OBAT.

|RESEP\_2NF (no\_kunjungan, kode\_obat, qty\_detail\_resep, harga\_satuan\_detail\_resep, subtotal\_resep)<br />OBAT      (kode\_obat, nama\_obat, kategori\_obat, harga\_jual\_obat, stok\_obat, stok\_min\_obat)|
|-|



**3NF**

Pada KUNJUNGAN\_1NF ada rantai no\_kunjungan → no\_rm\_pasien → nik\_pasien, nama\_pasien, no\_hp\_pasien, status\_diskon\_pasien (FD1 dan FD2) serta no\_kunjungan → id\_dokter → nama\_dokter dan no\_kunjungan → id\_kasir → nama\_kasir (FD1 dan FD4). Pasien dan petugas dipisah jadi tabel sendiri.

|***NIlai***|***Keputusan***|***Alasan***|
|-|-|-|
|subtotal\_resep|dihitung|qty x harga satuan;penyimpanannya beresiko tidak konsisten bila qty atau Harga diubah|
|subtotal\_obat, subtotal\_tindakan|dihitung|jumlah baris detail|
|diskon\_kunjungan|dihitung|5% bila status\_diskon\_pasien berhak (AB-04); presentasi bisa berubah|
|total\_tagihan|dihitung|gabungan nilai di atas|
|bayar\_kunjungan|disimpan|uang yan benar-benar diterima kasir (data masukan, bukan hasil, hitung)|



**HASIL 3NF**

Kunci primer = atribut paling awal, pada tabel detail dua atribut pertama; \* = kunci tamu.

|KUNJUNGAN       (no\_kunjungan, tgl\_kunjungan, no\_rm\_pasien\*, id\_dokter\*, id\_kasir\*, keluhan\_kunjungan, diagnosis\_kunjungan, bayar\_kunjungan)<br />DETAIL\_TINDAKAN (no\_kunjungan\*, nama\_detail\_tindakan, biaya\_detail\_tindakan)<br />DETAIL\_RESEP    (no\_kunjungan\*, kode\_obat\*, qty\_detail\_resep, harga\_satuan\_detail\_resep)<br />OBAT            (kode\_obat, nama\_obat, kategori\_obat, harga\_jual\_obat, stok\_obat, stok\_min\_obat)<br />PASIEN          (no\_rm\_pasien, nik\_pasien, nama\_pasien, no\_hp\_pasien, status\_diskon\_pasien)<br />PETUGAS         (id\_petugas, nama\_petugas, peran\_petugas)|
|-|



**4. Tabel tahapan**

|***Tahap***|***Masalah yang dihasilkan***|***Hasil***|
|-|-|-|
|UNF|-|1 relasi dengan dua grup berulang (Tindakan, obat)|
|1NF|Grub berulang, baris silang|KUNJUNGAN\_1NF, TINDAKAN\_1NF, RESEP\_1NF|
|2NF|Ketergantungan pada Sebagian kunci|RESEP\_2NF, OBAT|
|3NF|Rantai kunjungan→pasien dan kunjungan→petugas|KUNJUNGAN ,DETAIL\_TINDAKAN, DETAIL\_RESEP, OBAT, PASIEN, PETUGAS|



**5. Pemeriksaan BCNF dan kecocokan dengan ERD**

Pada skema akhir, kunci alami no\_kunjungan, no\_rm\_pasien, kode\_obat, dan (id\_kunjungan, nama\_detail\_tindakan) menjadi kunci unik, sedangkan kunci primer memakai kunci pengganti id\_\*, sesuai ERD Pertemuan 3.

|***Tabel (ERD)***|***Kunci Primer***|***Kunci Unik***|***Kunci Tamu***|***Penentu***|***BNCF***|
|-|-|-|-|-|-|
|pasien|id\_pasien|no\_rm\_pasien, nik\_pasien|-|id\_pasien, no\_rm\_pasien, nik\_pasien (semua kunci kandidat)|ya|
|petugas|id\_petugas|-|-|id\_petugas|ya|
|obat|id\_obat|kode\_obat|-|id\_obat, kode\_obat|ya|
|kunjungan|id\_kunjungan|no\_kunjungan|id\_pasien, id\_dokter, id\_kasir (boleh NULL)|id\_kunjungan, no\_kunjungan|ya|
|detail\_tindakan|id\_detail\_tindakan|(id\_kunjungan, nama\_detail\_tindakan)|id\_kunjungan|id\_detail\_tindakan, (id\_kunjungan, nama\_detail\_tindakan) (keduanya kunci kandidat)|ya|
|detail\_resep|(id\_kunjungan, id\_obat)|-|id\_kunjungan, id\_obat|(id\_kunjungan, id\_obat)|ya|

Semua penentu di tiap tabel adalah kunci kandidat, jadi skema memenuhi BCNF.



**Perubahan ERD:** tidak ada. Skema 3NF di atas sama dengan ERD Klinik yang ada di Pertemuan 3. Kalau di Pertemuan 5 ada masalah, perbaikannya dicatat di commit dan tidak dihapus diam-diam.

