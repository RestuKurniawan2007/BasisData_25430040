# Panduan Demo & Tanya-Jawab Evaluasi UTS (Pertemuan 8)

**Nama**         : Restu Kurniawan  
**NPM**          : 25430040  
**Kelas**        : B  
**Program Studi** : S1 Ilmu Komputer, FIKOM — Universitas Muhammadiyah Metro  
**Proyek**       : Klinik Restu Farma (`klinik_040`)  
**Parameter** $P$: $P = (40 \bmod 9) + 1 = 5$

---

## 1. Alur Demo Praktik Langsung (Urutan Eksekusi)

Jalankan langkah-langkah berikut secara berurutan di hadapan penguji untuk membuktikan sistem berjalan bersih dari awal:

1. **Verifikasi Akun & Isolasi Hak Akses (Modul 1):**
   * Masuk sebagai `dev_040` melalui CLI (`mysql -u dev_040 -p`) atau phpMyAdmin.
   * Jalankan `SHOW DATABASES;` untuk menunjukkan bahwa `dev_040` hanya memiliki akses ke `klinik_040` dan tidak bisa membuka `kopma_040` (jika dicoba `USE kopma_040;` akan muncul `ERROR 1044`).

2. **Rekonstruksi Database Otomatis (Modul 5, 6, & 8):**
   * Di CLI MariaDB (dari folder repositori), jalankan:
     ```sql
     SOURCE install_uts_25430040.sql;
     ```
   * Perlihatkan bahwa seluruh 6 tabel (`pasien`, `petugas`, `obat`, `kunjungan`, `detail_tindakan`, `detail_resep`) terbangun ulang tanpa error dan terisi penuh (7 petugas, 15 pasien, 10 obat, 50 kunjungan pada 10 tanggal, 69 detail tindakan, 66 detail resep — memenuhi target $10 \times P = 50$).

3. **Tampilkan Diagram Relasi Fisik (Modul 3 & 5):**
   * Buka tab **Designer** di phpMyAdmin pada database `klinik_040` (atau buka `p05_erd_fisik_25430040.png`) untuk memperlihatkan 6 relasi *Foreign Key* beserta perbedaan aturan `ON DELETE RESTRICT` dan `ON DELETE CASCADE`.

4. **Demonstrasi Penolakan Data Tidak Valid / Uji Negatif (Modul 5 & 6):**
   * Jalankan 1–2 kueri uji negatif secara langsung untuk membuktikan *constraint* aktif (serta 1 uji gagal `UJ-K11` untuk utang desain AB-03):
     * **Duplikasi NIK (`ERROR 1062`):**
       ```sql
       INSERT INTO pasien (no_rm_pasien, nik_pasien, nama_pasien, no_hp_pasien, status_diskon_pasien)
       VALUES ('RM-9999', '1802011205950001', 'Uji Duplikat', '081200000000', 'Tidak');
       ```
     * **Kuantitas Obat Melebihi Batas $P + 2 = 7$ (`ERROR 4025`):**
       ```sql
       INSERT INTO detail_resep (id_kunjungan, id_obat, qty_detail_resep, harga_satuan_detail_resep)
       VALUES (7, 1, 9, 5000);
       ```

5. **Demonstrasi Kueri Pelaporan Dasar (Modul 7):**
   * Jalankan `SOURCE p07_kueri_25430040.sql;` untuk menampilkan obat stok kritis (`OB-465` dan `OB-891`), daftar pasien diskon 5%, dan perhitungan subtotal resep dinamis.

---

## 2. Antisipasi Pertanyaan Wawancara Dosen Penguji

### A. Seputar Parameter Individual ($P = 5$) & Aturan Bisnis
* **Tanya:** *Bagaimana cara Anda menghitung nilai $P$ dan di mana saja parameter tersebut diterapkan di proyek Anda?*  
  **Jawab:** Nilai $P$ dihitung dari dua digit terakhir NPM saya (`40`), yaitu $P = (40 \bmod 9) + 1 = 4 + 1 = 5$. Parameter ini diterapkan pada dua aturan bisnis:
  1. **AB-03:** Batas maksimal jenis obat dalam satu kunjungan adalah $P + 2 = 7$ jenis obat.
  2. **AB-04:** Pasien dengan `status_diskon_pasien = 'Ya'` berhak mendapatkan potongan biaya layanan sebesar $P\% = 5\%$.

* **Tanya:** *Apakah batas maksimal 7 jenis obat per kunjungan (AB-03) sudah sepenuhnya dijaga oleh constraint `CHECK` di tabel `detail_resep`?*  
  **Jawab:** Belum sepenuhnya. `CHECK (qty_detail_resep BETWEEN 1 AND 7)` hanya membatasi jumlah unit/tablet per satu baris obat. Untuk membatasi jumlah baris (jenis obat yang berbeda) dalam satu `id_kunjungan` maksimal 7 baris, tidak bisa dilakukan oleh `CHECK` tingkat baris dan sudah saya catat sebagai **utang desain** untuk dijaga menggunakan transaksi (`START TRANSACTION`) pada Modul 14.

### B. Seputar ERD & Normalisasi (Modul 3 & 4)
* **Tanya:** *Mengapa di tabel `kunjungan` ada dua kunci tamu (`id_dokter` dan `id_kasir`) yang keduanya merujuk ke tabel `petugas` yang sama?*  
  **Jawab:** Karena satu petugas memiliki peran berbeda dalam satu kunjungan (relasi peran ganda). `id_dokter` bersifat `NOT NULL` (kardinalitas wajib `1`) karena setiap kunjungan harus diperiksa oleh satu dokter, sedangkan `id_kasir` boleh `NULL` (kardinalitas opsional `0..1`) karena pasien baru membayar di kasir setelah pemeriksaan dokter selesai.

* **Tanya:** *Mengapa kolom `total_tagihan`, `diskon`, dan `subtotal_obat` tidak Anda buat di tabel `kunjungan` atau `detail_resep`?*  
  **Jawab:** Karena ketiganya merupakan **nilai turunan** yang bisa dihitung langsung dari data dasar (`qty * harga_satuan` dan `status_diskon_pasien`). Menyimpannya di tabel operasional berisiko menimbulkan anomali/inkonsistensi jika baris detail obat diubah tetapi totalnya lupa diperbarui. Yang disimpan hanya `bayar_kunjungan` karena itu adalah nominal uang tunai masukan dari pasien.

* **Tanya:** *Mengapa `harga_satuan_detail_resep` disimpan lagi di `detail_resep` padahal di tabel `obat` sudah ada `harga_jual_obat`?*  
  **Jawab:** Sesuai **AB-05**, harga obat di tabel master bisa naik sewaktu-waktu. Dengan menyalin harga saat transaksi ke `detail_resep`, riwayat tagihan dan laporan pendapatan masa lalu tetap valid dan tidak ikut berubah ketika harga master diperbarui.

### C. Seputar Desain Fisik & DML (Modul 5 & 6)
* **Tanya:** *Apa alasan penggunaan tipe data `CHAR(16)` untuk `nik_pasien` dibandingkan `BIGINT`?*  
  **Jawab:** NIK tidak pernah dikenakan operasi aritmatika dan panjangnya selalu tetap 16 digit. Jika disimpan sebagai angka (`BIGINT`), angka `0` di digit paling depan akan terpotong otomatis. Selain itu, `CHAR(16)` dikombinasikan dengan `CHECK (CHAR_LENGTH(nik_pasien) = 16)` menjamin presisi digit identitas.

* **Tanya:** *Mengapa relasi `kunjungan` ke `detail_resep` memakai `ON DELETE CASCADE`, sedangkan `obat` ke `detail_resep` memakai `ON DELETE RESTRICT`?*  
  **Jawab:** Jika satu transaksi `kunjungan` dibatalkan/dihapus, rincian resepnya tidak bermakna lagi sehingga ikut terhapus otomatis (`CASCADE`). Sebaliknya, data master `obat` yang sudah pernah diresepkan tidak boleh dihapus sembarangan (`RESTRICT`) agar riwayat medis dan audit stok tidak rusak.

---

## Pembaruan Pra-UTS (Sinkronisasi Paket v2)
* `p01_lingkungan_25430040.sql`: hak akses `mhs_040` (`kopma_040`) dan `dev_040` (`klinik_040`) sudah dipisahkan ketat sesuai prinsip *least privilege*.
* `p06_data_25430040.sql`: diperluas menjadi **50 baris `kunjungan`** (`10 × P`, 10 tanggal `2026-11-18` s.d. `2026-11-27`), termasuk **2 kunjungan belum dibayar** (`KJ-2611-0542`, `KJ-2611-0543`, `id_kasir IS NULL`) untuk membuktikan Query #8 `IS NULL`.
* `p06_uji_25430040.md`: diperluas menjadi **11 skenario uji** (`UJ-K01` s.d. `UJ-K11`), memuat uji negatif `UJ-K10` (duplikat `no_kunjungan`) dan 1 uji **GAGAL** `UJ-K11` (baris jenis obat ke-8 pada satu kunjungan — utang desain AB-03 untuk Modul 14).
* `p07_kueri_25430040.sql`: seluruh 10 kueri dilengkapi komentar kode KI, pertanyaan, dan hasil yang diharapkan sebelum dijalankan.
