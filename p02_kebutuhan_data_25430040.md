**Dokumen Kebutuhan Data - Klinik Restu Farma (RF)**



**Nama	: Restu Kurniawan**

**NPM	: 25430040**

**Kelas	: B**



**1. Latar belakang dan aktivitas organisasi**



Klinik Restu Farma (fiktif) adalah klinik umum: pemeriksaan dan konsultasi dokter, tindakan medis dasar, perawatan luka, nebulisasi, apotek, laboratorium sederhana (gula darah, asam urat, kolesterol), kesehatan ibu dan anak, serta vaksinasi. Pasien mendaftar, diperiksa, bila perlu dites atau ditindak, menerima obat, lalu membayar. Masalah yang diasumsikan: rekam kunjungan tercecer, stok obat tidak cocok, dan tarif lama tidak bisa dicek.



**2. Aktor dan proses bisnis**



|**Kode**|**Proses**|**Aktor**|**Pemicu**|
|-|-|-|-|
|PB-01|Mendaftarkan pasien|Pendaftaran|Pasien baru datang|
|PB-02|Mencatat kunjungan dan antrean|Pendaftaran|Pasien berobat|
|PB-03|Memeriksa, mendiagnosis, menindak, meresepkan|Dokter/ bidan|Pasien dipanggil|
|PB-04|Memeriksa laboratorium|Petugas lab|Permintaan dokter|
|PB-05|Menyerahkan Obat|Apoteker|Resep diterima|
|PB-06|Mencatat pembayaran|Kasir|Layanan selesai|
|PB-07|Menerima obat dari pemasok|Apoteker|Obat datang dengan faktur|
|PB-08|Mengelola data pegawai, layanan, obat, pemasok|Admin|Data baru/ berubah|
|PB-09|Menyusun laporan bulanan|Pimpinan|Awal bulan|



**3. Dokumen sumber yang dianalisis**



Kuitansi dan lembar kunjungan fiktif:

|KLINIK RESTU FARMA - KUITANSI KUNJUNGAN<br />No. Kuitansi : KW-2612-040-0017      No. Kunjungan: KJ-2612-0093<br />Tanggal      : 21-12-2026 09:20<br />Pasien       : RM-000123 / Siti A. (62 th)<br />Dokter       : D02 / dr. Andi        Kasir: K01<br />Keluhan      : batuk, sesak         Diagnosis: J20.9<br />------------------------------------------------------<br />Konsultasi dokter umum         1 x 50.000      50.000<br />Nebulisasi                     1 x 40.000      40.000<br />Cek gula darah (hasil 110 mg/dL) 1 x 20.000    20.000<br />Salbutamol 2 mg               10 x    500       5.000<br />Ambroxol 30 mg                10 x    700       7.000<br />------------------------------------------------------<br />Jumlah                                        122.000<br />Diskon lansia 5% dari layanan                   5.500<br />TOTAL                                         116.500<br />Bayar tunai                                   120.000<br />Kembali                                         3.500|
|-|

|***Isian***|***Entitas***|***Status***|
|-|-|-|
|No. RM, nama, umur|Pasiaen|RM dan nama disimpan; umur dihitung dari tanggal lahir<br />|
|No. kunjungan, tanggal, keluhan, diagnosis, dokter|Kunjungan|Disimpan|
|Layanan, jumlah, tarif saat itu|Tindakan|Disimpan|
|Hasil gula darah|Hasil Lab|Disimpan|
|Obat, qty, harga saat itu|Detail resep|Disimpan|
|No. kuitansi, kasir, diskon, bayar|Pembayaran|Disimpan (diskon dibekukan saat transaksi )|
|Jumlah, total, kembali|-|Turunan|



**4. Entitas kandidat dan elemen data**



|***Entitas***|***Elemen data utama***|
|-|-|
|Pasien|no RM, NIK, nama, tanggal lahir, jenis kelamin, alamat, no HP, alergi|
|Pegawai|kode, nama, peran, no izin praktik|
|layanan|kode, nama, jenis, tarif|
|Kunjungan|no kunjungan, pasien, dokter, tanggal-jam, keluhan, diagnosis|
|Tindakan|kunjungan, layanan, jumlah, tarif saat transaksi|
|Hasil lab|tindakan, parameter, nilai, satuan, petugas lab|
|Resep|no resep, kunjungan, apoteker, waktu serah|
|Detail resep|resep, obat, qty, aturan pakai, harga saat transaksi|
|Obat|kode, nama, satuan, harga jual, stok, batas minimum|
|Pemasok|kode, nama, telepon, alamat|
|Penerimaan obat|no faktur, tanggal, pemasok, apoteker|
|Detail penerimaan|faktur, obat, qty, harga beli, tanggal kedaluwarsa|
|Pembayaran|no kuitansi, kunjungan, kasir, diskon, jumlah bayar|



**5. Aturan bisnis**



|***Kode***|***Aturan***|
|-|-|
|AB-01|Satu pasien memiliki tepat satu nomor rekam medis yang unik.|
|AB-02|Setiap kunjungan milik satu pasien dan ditangani satu dokter/bidan.|
|AB-03|Satu resep memuat 1 sampai 7 jenis obat (P + 2).|
|AB-04|Pasien berusia ≥ 60 tahun mendapat diskon 5% (P) dari biaya layanan, bukan obat.|
|AB-05|Stok obat tidak boleh negatif; penyerahan ditolak bila qty melebihi stok|
|AB-06|Obat yang sudah kedaluwarsa tidak boleh diserahkan.|
|AB-07|Tarif layanan dan harga obat disimpan per transaksi.|
|AB-08|Diagnosis hanya boleh diisi atau diubah oleh dokter/bidan yang menangani.|
|AB-09|Hasil lab hanya ada untuk tindakan berjenis laboratorium.|
|AB-10|Satu kunjungan memiliki paling banyak satu pembayaran lunas.|
|AB-11|Obat dengan stok di bawah batas minimum masuk daftar pesan ulang.|
|AB-12|Satu kunjungan memiliki paling banyak satu resep.|



**6. Kebutuhan informasi**



|***Kode***|***Informasi***|
|-|-|
|KI-01|Jumlah kunjungan per hari dan bulan, per dokter|
|KI-02|Pendapatan per bulan, dipisah layanan dan obat|
|KI-03|Sepuluh diagnosis terbanyak per bulan|
|KI-04|Obat di bawah batas minimum atau kedaluwarsa dalam 90 hari|
|KI-05|Riwayat kunjungan, tindakan, lab, dan obat seorang pasien|
|KI-06|Lima layanan paling sering dipakai per bulan|



**7. Matriks CRUD**



Kolom: Ps=Pasien, Pg=Pegawai, Ly=Layanan, Kj=Kunjungan, Td=Tindakan, HL=Hasil lab, Rs=Resep, DR=Detail resep, Ob=Obat, Pm=Pemasok, Pn=Penerimaan, DP=Detail penerimaan, By=Pembayaran.

|***PB***|***Ps***|***Pg***|***Ly***|***Kj***|***Td***|***HL***|***Rs***|***DR***|***Ob***|***Pm***|***Pn***|***DP***|***By***|
|-|-|-|-|-|-|-|-|-|-|-|-|-|-|
|01|C, U|R|-|-|-|-|-|-|-|-|-|-|-|
|02|R|R|-|C|-|-|-|-|-|-|-|-|-|
|03|R, U|R|R|R, U|C|R|C|C|R|-|-|-|-|
|04|R|R|R|R|R|C, U|-|-|-|-|-|-|-|
|05|R|R|-|R|-|-|R, U|R|R, U|-|-|-|-|
|06|R|R|R|R|R|-|R|R|R|-|-|-|C|
|07|R|R|-|-|-|-|-|-|R, U|C|C|C||
|08|-|C, U|C,U|-|-|-|-|-|C, U|C, U|-|-|-|
|09|R|R|R|R|R|R|R|R|R|R|R|R|R|



Semua entitas memiliki C. Data medis dan transaksi tidak dihapus (tanpa D) demi jejak riwayat.



**8. Kamus data awal**



|***Elemen***|***Arti***|***Contoh***|***Aturan***|***Penanggung jawab***|
|-|-|-|-|-|
|no\_rm\_pasien|Nomor rekam medis|RM-000123|Unik, RM-6 digit|Pendaftaran|
|nik\_pasien|NIK|(16 digit)|Pribadi, unik bila ada|Pendaftaran|
|nama\_pasien|Nama|Siti A.|Wajib|Pendaftaran|
|tgl\_lahir\_pasien|Tanggal lahir|1964-03-10|Tidak di masa depan|Pendaftaran|
|jk\_pasien|Jenis kelamin|P|L/P|Pendaftaran|
|no\_hp\_pasien|Nomer HP|0812xxxxxxx|Pribadi|Pendaftaran|
|alergi\_pasien|Riwayat alergi|Amoksilin|Sensitif|Dokter|
|kode\_layanan|Kode layanan|L01|Unik|Admin|
|tarif\_layanan|Tarif berlaku|40000|Bulat ≥ 0|Pimpinan|
|no\_kunjungan|Nomer kunjungan|Kj-2612-0093|Unik|Pendaftaran|
|waktu\_kunjungan|Tanggal-jam|2026-12-21, 09:20|Wajib|Pendaftaran|
|keluhan\_kunjungan|Keluhan|batuk, sesak|Sensitif|Dokter|
|kode\_diagnosis|kode ICD-10|J20.9|Sensitif (AB-08)|Dokter|
|tarif\_saat\_tindakan|Tarif dibekukan|40000|Bulat ≥ 0|Admin/kasir|
|nilai\_hasil\_lab|Hasil tes|110|Disertai satuan|Petugas lab|
|no\_resep|Nomer resep|R-2612-0051|Unik|Apoteker|
|qty\_detail\_resep|Jumlah obat|10|Bulat > 0, ≤ stok|Apoteker|
|harga\_saat\_detail\_resep|Harga dibekukan|500|Bulat ≥ 0|Apoteker|
|stok\_obat|Stok|200|Bulat ≥ 0|Apoteker|
|tgl\_kedaluwarsa\_detail\_penerimaan|Kadaluwarsa|2028-05-31|Wajib per penerimaan|Apoteker|
|no\_kuitansi|Nomer kuitansi|KW-2612-040-0017|Unik|Kasir|
|diskon\_pembayaran|Nilai diskon|5500|AB-04|Kasir|



**9. Kebutuhan non-fungsional data**



Parameter P = (40 mod 9) + 1 = 4 + 1 = 5



* Maksimal item per transaksi (jenis obat per resep) = P + 2 = 7
* Diskon = P = 5%
* Perkiraan volume = 40 + 5 × 5 = 65 kunjungan per hari



Retensi: rekam medis elektronik minimal 25 tahun sejak kunjungan terakhir (Permenkes No. 24 Tahun 2022).



Privasi: data kesehatan adalah data pribadi spesifik (UU No. 27 Tahun 2022).

Pengembang (dev\_040) hanya memakai data fiktif selama praktikum.

|***Data***|***Boleh diakses***|
|-|-|
|identitas dan kontak|Pendaftaran, dokter/bidan|
|Keluhan, diagnosis, alergi|Dokter/bidan yang menangani (apoteker: alergi saja)|
|Hasil lab|Dokter, petugas lab|
|Resep|Dokter, apoteker|
|Pembayaran|Kasir, pimpinan (tanpa diagnosis)|
|Laporan|Pimpinan, dalam bentuk ringkasan|





**10. Isu kualitas data yang diantisipasi**



* Pasien terdaftar ganda: cek NIK, nama, dan tanggal lahir.
* Diagnosis ditulis bebas: pakai kode ICD-10.
* Stok tidak cocok: perbarui hanya lewat penerimaan dan penyerahan, lakukan stok opname.
* Satuan hasil lab tidak seragam: satuan ditetapkan per parameter.

