**Dokumen Kebutuhan Data - Koperasi Mahasiswa Sejahtera (Kopma)**



**Nama	: Restu Kurniawan**

**NPM	: 25430040**

**Kelas	: B**



**1. Latar belakang dan aktivitas organisasi**



Kopma menjual alat tulis, makanan ringan, dan minuman kepada anggota dan umum. Anggota aktif mendapat diskon 5% per nota. Tiga kasir bekerja per sif, petugas gudang memeriksa stok dan memesan barang, ketua menerima laporan bulanan. Masalah: harga lama tidak dapat dicek, stok catatan kadang minus, anggota sering lupa kartu.



**2. Aktor dan proses bisnis**



|***Kode***|***Proses***|***Aktor***|***Pemicu***|
|-|-|-|-|
|PB-01|Mendaftarkan anggota|Kasir|Mahasiswa ingin jadi anggota|
|PB-02|Mencatat penjualan|Kasir|Pembeli membayar|
|PB-03|Memesan barang|Petugas gudang|Stok di bawah minimum|
|PB-04|Menerima barang|Petugas gudang|Barang datang dengan faktur|
|PB-05|Menyusun laporan bulanan|Ketua|Awal bulan|
|PB-06|Mengelola data barang dan pemasok|Petugas gudang|Ada barang/pemasok baru atau berubah|
|PB-07|Mengelola status anggota dan petugas|Ketua|Perubahan keanggotaan/petugas|

PB-06 dan PB-07 ditambahkan dari hasil pemeriksaan CRUD.



**3. Dokumen sumber yang dianalisis**



Nota penjualan PJ-2609-0142 (24-09-2026 10:15, kasir Rina/K03, anggota A-0457).

|***Isian***|***Contoh***|***Status***|
|-|-|-|
|No. nota, tanggal-jam|PJ-2609-0142|Disimpan|
|Kasir, anggota|K03, A-0457|Disimpan (relasi)|
|Barang, qty, harga|Pulpen Gel 0.5, 3, 4.000|Disimpan|
|Subtotal, jumlah|12.000 ; 29.000|Turunan|
|Diskon 5% total|1.450 ; 27550|Turunan|
|Bayar|30.000|Disimpan|
|Kembali|2.450|Turunan|



**4. Entitas kandidat dan elemen data**



|***Entitas***|***Elemen data utama***|***Sumber***|
|-|-|-|
|Anggota|no anggota, NPM, nama, prodi, no HP, status aktif, tanggal daftar|Formulir pendaftaran|
|Barang|kode, nama, kategori, harga jual, stok, batas minimum|Daftar barang, faktur|
|Penjualan|no nota, tanggal-jam, kasir, anggota (opsional), bayar|Nota|
|Detail penjualan|no nota, barang, qty, harga saat transaksi|Nota|
|Petugas|kode, nama, peran|Wawancara|
|Pemasok|kode, nama, telepon, alamat|Faktur|
|Pembelian dan detail|no faktur, tanggal, pemasok, petugas penerima, status, barang, qty, harga beli|Faktur|



**5. Aturan bisnis**



|***Kode***|***Aturan***|
|-|-|
|AB-01|Nota bernomor unik dan minimal satu baris barang.|
|AB-02|Penjualan boleh tanpa anggota; diskon 5% hanya untuk anggota aktif.|
|AB-03|Stok tidak boleh negatif; penjualan ditolak bila qty melebihi stok.|
|AB-04|Harga jual disimpan per baris nota dan tidak ikut berubah.|
|AB-05|NPM anggota unik; pencarian lewat nomor anggota atau NPM.|
|AB-06|Pesanan pembelian dibuat bila stok kurang dari batas minimum.|
|AB-11|Setiap pembelian yang diterima mencatat petugas gudang yang menerima barang.|



**6. Kebutuhan informasi**



|***Kode***|***Informasi***|***Data***|
|-|-|-|
|KI-01|Omset dan jumlah nota per hari dan bulan|Penjualan, detail|
|KI-02|Lima barang terlaris per bulan (qty)|Detail, barang|
|KI-03|Barang di bawah batas minimum|Barang|
|KI-04|Sepuluh anggota belanja terbesar per bulan|Penjualan, detail anggota|



**7. Matriks CRUD**



|***Kode***|***Anggota***|***Barang***|***Penjualan***|***Detail***|***Petugas***|***Pemasok***|***Pembelian***|
|-|-|-|-|-|-|-|-|
|PB-01|C|-|-|-|R|-|-|
|PB-02|R|R,U|C|C|R|-|-|
|PB-03|-|R|-|-|R|R|C|
|PB-04|-|U|-|-|R|R|U|
|PB-05|R|R|R|R|R|R|R|
|PB-06|-|C, R, U|-|-|R|C, R, U|-|
|PB-07|R, U|-|-|-|C, R, U|-|-|



**8. Kamus data awal**



|***Elemen***|***Arti***|***Contoh***|***Aturan***|***Penanggung jawab***|
|-|-|-|-|-|
|no\_anggota|Nomer anggota|A-0457|Unik, A-4 digit|Ketua|
|npm\_anggota|NPM|25430040|Unik, 8-10 digit|Ketua|
|no\_hp\_anggota|Nomor HP|08123456789|Pribadi, akses terbatas|Ketua|
|status\_anggota|Status|aktif|aktif/nonaktif|Ketua|
|no\_nota\_penjualan|Nomor nota|PJ-2609-0142|Unik|Kasir|
|harga\_satuan\_detail\_penjualan|Harga saat transaksi|4000|Bulat ≥ 0|Kasir|
|qty\_detail\_penjualan|Jumlah dibeli|3|Bulat > 0, ≤ stok|Kasir|
|stok\_barang|Stok tersedia|35|Bulat ≥ 0|Petugas gudang|
|stok\_min\_barang|Batas pesan ulang|10|Bulat ≥ 0|Petugas gudang|
|no\_faktur\_pembelian|No faktur|F-001|Unik per pemasok|Petugas gudang|



**9. Kebutuhan non-fungsional data**



* Volume: ±150 nota per hari.
* Retensi: data transaksi minimal 5 tahun.
* Privasi: nomor HP anggota hanya boleh dilihat ketua.



**10. Isu kualitas data yang diantisipasi**



* Stok catatan berbeda dengan fisik: validasi AB-03 dan stok opname.
* Anggota ganda: NPM unik.
* Harga lama tertimpa: harga disimpan per baris nota.

