# Praktikum Basis Data — Klinik Restu Farma (RF)

## Identitas Mahasiswa & Proyek
* **Nama**          : Restu Kurniawan
* **NPM**           : 25430040
* **Kelas**         : B
* **Program Studi** : S1 Ilmu Komputer, Fakultas Ilmu Komputer (FIKOM) — Universitas Muhammadiyah Metro
* **Tema Proyek**   : Klinik (`klinik_040`)
* **Organisasi**    : Klinik Restu Farma (RF)
* **Parameter $P$** : $P = (40 \bmod 9) + 1 = 5$ (batas resep maksimal $P + 2 = 7$ jenis obat per kunjungan; diskon pasien khusus $5\%$; target data uji $10 \times P = 50$ kunjungan)

## Lingkup Layanan
Lingkup layanan klinik umum meliputi pemeriksaan kesehatan dan konsultasi oleh dokter, tindakan medis dasar, penanganan luka dan nebulisasi, layanan farmasi atau apotek, pemeriksaan laboratorium sederhana (gula darah, asam urat, kolesterol), serta layanan kesehatan ibu, anak, dan vaksinasi.

## Daftar Berkas Repositori (Modul 1–8)
* **Modul 1 (Lingkungan Kerja & Keamanan)**
  * `p01_lingkungan_25430040.sql` — Pembuatan database `kopma_040`, `klinik_040`, dan akun kerja terpisah (`mhs_040` -> `kopma_040`, `dev_040` -> `klinik_040`, `tamu_040` -> `SELECT` `kopma_040`).
  * `.gitignore` — Pengecualian berkas kredensial dan berkas sementara.
* **Modul 2 (Analisis Kebutuhan Data)**
  * `p02_kebutuhan_data_kopma_25430040.md` — Analisis kebutuhan studi kasus Kopma (7 PB, 8 entitas, AB-01 s.d. AB-07, KI-01 s.d. KI-05, CRUD lengkap, kamus data berpenanggung jawab).
  * `p02_kebutuhan_data_25430040.md` — Analisis kebutuhan proyek Klinik Restu Farma (6 PB, 6 entitas, 8 AB, 5 KI, dokumen sumber fiktif, kamus data 30 elemen berpenanggung jawab).
* **Modul 3 (Pemodelan Konseptual / ERD)**
  * `p03_erd_kopma_25430040.drawio` & `.png` — ERD konseptual Kopma (8 entitas).
  * `p03_erd_25430040.drawio` & `.png` — ERD konseptual Klinik Restu Farma (6 entitas).
* **Modul 4 (Normalisasi & Skema Relasional)**
  * `p04_normalisasi_kopma_25430040.md` — Normalisasi UNF hingga 3NF/BCNF Kopma (FD1–FD6).
  * `p04_normalisasi_25430040.md` — Normalisasi UNF hingga 3NF/BCNF Klinik Restu Farma (FD1–FD7).
* **Modul 5 (Desain Fisik / DDL)**
  * `p05_ddl_kopma_25430040.sql` — Skrip DDL 8 tabel `kopma_040`.
  * `p05_ddl_25430040.sql` — Skrip DDL 6 tabel `klinik_040`.
  * `p05_erd_fisik_kopma_25430040.drawio` & `.png` — ERD fisik Kopma.
  * `p05_erd_fisik_25430040.drawio` & `.png` — ERD fisik Klinik Restu Farma.
* **Modul 6 (Manipulasi Data / DML)**
  * `p06_data_kopma_25430040.sql` — Data awal dan uji transaksi `kopma_040`.
  * `p06_data_25430040.sql` — Data uji operasional `klinik_040`: **7 petugas, 15 pasien, 10 obat, 50 kunjungan (10 tanggal), 69 detail tindakan, 66 detail resep** (termasuk 2 kunjungan `id_kasir IS NULL`).
  * `p06_dml_25430040.sql` — Operasi DML operasional (`UJ-K08`, `UJ-K09`), skenario uji negatif/gagal terkomentar (`UJ-K01..K06, K10, K11`), dan latihan Kopma E.1–E.2.
  * `p06_uji_kopma_25430040.md` (10 skenario, termasuk `UJ-10` GAGAL) & `p06_uji_25430040.md` (11 skenario, termasuk `UJ-K11` GAGAL utang desain Modul 14).
* **Modul 7 (Kueri Dasar / SELECT)**
  * `p07_kueri_kopma_25430040.sql` — Kueri dasar & fungsi skalar `kopma_040`.
  * `p07_kueri_25430040.sql` — 10 kueri satu tabel lengkap dengan komentar KI, pertanyaan, dan hasil yang diharapkan untuk `klinik_040`.
* **Modul 8 (Evaluasi Tengah Semester)**
  * `install_uts_25430040.sql` — Instalasi ulang bersih satu perintah (DDL + Data 50 kunjungan + DML + hitung baris).
  * `p08_persiapan_uts_25430040.md` — Panduan demo dan tanya-jawab Evaluasi UTS.
* **Laporan Pertemuan (`laporan/`)**
  * `laporan/p01_laporan_25430040.md` s.d. `laporan/p08_laporan_25430040.md`

## Urutan Eksekusi Skrip SQL Proyek (`klinik_040`)
1. `p01_lingkungan_25430040.sql` (sebagai `root`, setelah mengganti `<PASSWORD_...>`)
2. **Opsi cepat instalasi bersih:** `SOURCE install_uts_25430040.sql;` (sebagai `dev_040`) — otomatis menjalankan `p05_ddl_25430040.sql`, `p06_data_25430040.sql`, dan `p06_dml_25430040.sql` secara berurutan, lalu menampilkan jumlah baris tiap tabel.
3. **Opsi manual bertahap:**
   1. `p05_ddl_25430040.sql` (sebagai `dev_040`)
   2. `p06_data_25430040.sql` (sebagai `dev_040`)
   3. `p06_dml_25430040.sql` (sebagai `dev_040`)
4. `p07_kueri_25430040.sql` (sebagai `dev_040`)
