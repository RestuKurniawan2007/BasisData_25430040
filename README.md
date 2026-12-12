# Praktikum Basis Data — Klinik Restu Farma (RF)

## Identitas Mahasiswa & Proyek
* **Nama**         : Restu Kurniawan
* **NPM**          : 25430040
* **Kelas**        : B
* **Tema Proyek**  : Klinik (`klinik_040`)
* **Organisasi**   : Klinik Restu Farma (RF)
* **Parameter $P$**: $P = (40 \bmod 9) + 1 = 5$ (batas resep maksimal $P + 2 = 7$ jenis obat per kunjungan; diskon pasien khusus $5\%$)

## Lingkup Layanan
Lingkup layanan klinik umum meliputi pemeriksaan kesehatan dan konsultasi oleh dokter, tindakan medis dasar, penanganan luka dan nebulisasi, layanan farmasi atau apotek, pemeriksaan laboratorium sederhana (gula darah, asam urat, kolesterol), serta layanan kesehatan ibu, anak, dan vaksinasi.

## Daftar Berkas Repositori (Modul 1–7)
* **Modul 1 (Lingkungan Kerja & Keamanan)**
  * `p01_lingkungan_25430040.sql` — Pembuatan database `kopma_040`, `klinik_040`, dan akun kerja (`mhs_040`, `tamu_040`, `dev_040`).
  * `.gitignore` — Pengecualian berkas kredensial dan berkas sementara.
* **Modul 2 (Analisis Kebutuhan Data)**
  * `p02_kebutuhan_data_Kopma_25430040.md` — Analisis kebutuhan studi kasus Kopma.
  * `p02_kebutuhan_data_25430040.md` — Analisis kebutuhan proyek Klinik Restu Farma.
* **Modul 3 (Pemodelan Konseptual / ERD)**
  * `p03_erd_kopma_25430040.drawio` & `.png` — ERD konseptual Kopma (8 entitas).
  * `p03_erd_25430040.drawio` & `.png` — ERD konseptual Klinik Restu Farma (6 entitas).
* **Modul 4 (Normalisasi & Skema Relasional)**
  * `p04_normalisasi_kopma_25430040.md` — Normalisasi UNF hingga 3NF/BCNF Kopma.
  * `p04_normalisasi_25430040.md` — Normalisasi UNF hingga 3NF/BCNF Klinik Restu Farma.
* **Modul 5 (Desain Fisik / DDL)**
  * `p05_ddl_kopma_25430040.sql` — Skrip DDL 8 tabel `kopma_040`.
  * `p05_ddl_25430040.sql` — Skrip DDL 6 tabel `klinik_040`.
  * `p05_erd_fisik_kopma_25430040.drawio` & `.png` — ERD fisik Kopma.
  * `p05_erd_fisik_25430040.drawio` & `.png` — ERD fisik Klinik Restu Farma.
* **Modul 6 (Manipulasi Data / DML)**
  * `p06_data_kopma_25430040.sql` — Data awal dan uji transaksi `kopma_040`.
  * `p06_data_25430040.sql` — Data awal 5 baris per tabel untuk `klinik_040`.
  * `p06_dml_25430040.sql` — Operasi DML operasional & skenario uji negatif `klinik_040`.
  * `p06_uji_kopma_25430040.md` & `p06_uji_25430040.md` — Matriks pengujian positif/negatif & utang desain Modul 14.
* **Modul 7 (Kueri Dasar / SELECT)**
  * `p07_kueri_kopma_25430040.sql` — Kueri dasar & fungsi skalar `kopma_040`.
  * `p07_kueri_25430040.sql` — Kueri dasar & fungsi skalar untuk kebutuhan informasi `klinik_040`.
* **Laporan Pertemuan (`laporan/`)**
  * `laporan/p01_laporan_25430040.md` s.d. `laporan/p07_laporan_25430040.md`

## Urutan Eksekusi Skrip SQL Proyek (`klinik_040`)
1. `p01_lingkungan_25430040.sql` (sebagai `root`)
2. `p05_ddl_25430040.sql` (sebagai `dev_040`)
3. `p06_data_25430040.sql` (sebagai `dev_040`)
4. `p06_dml_25430040.sql` (sebagai `dev_040`)
5. `p07_kueri_25430040.sql` (sebagai `dev_040`)