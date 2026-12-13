-- p05_ddl_25430040.sql
-- Pertemuan 5 - Implementasi Desain Fisik (proyek Klinik Restu Farma, database klinik_040)
-- Nama: Restu Kurniawan | NPM: 25430040 | Kelas: B

CREATE DATABASE IF NOT EXISTS klinik_040
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE klinik_040;

DROP TABLE IF EXISTS detail_resep;
DROP TABLE IF EXISTS detail_tindakan;
DROP TABLE IF EXISTS kunjungan;
DROP TABLE IF EXISTS obat;
DROP TABLE IF EXISTS petugas;
DROP TABLE IF EXISTS pasien;

CREATE TABLE pasien (
  id_pasien             INT(6)          NOT NULL AUTO_INCREMENT,
  no_rm_pasien          VARCHAR(12)  NOT NULL,
  nik_pasien            CHAR(16)     NOT NULL,
  nama_pasien           VARCHAR(100) NOT NULL,
  no_hp_pasien          VARCHAR(15)  NOT NULL,
  status_diskon_pasien  ENUM('Ya','Tidak') NOT NULL,
  PRIMARY KEY (id_pasien),
  UNIQUE KEY uq_pasien_rm  (no_rm_pasien),
  UNIQUE KEY uq_pasien_nik (nik_pasien),
  CONSTRAINT ck_pasien_nik CHECK (CHAR_LENGTH(nik_pasien) = 16)
) ENGINE=InnoDB;

CREATE TABLE petugas (
  id_petugas     INT(4)          NOT NULL AUTO_INCREMENT,
  nama_petugas   VARCHAR(100) NOT NULL,
  peran_petugas  ENUM('Dokter','Kasir','Apoteker') NOT NULL,
  PRIMARY KEY (id_petugas)
) ENGINE=InnoDB;

CREATE TABLE obat (
  id_obat          INT(5)          NOT NULL AUTO_INCREMENT,
  kode_obat        VARCHAR(10)  NOT NULL,
  nama_obat        VARCHAR(100) NOT NULL,
  kategori_obat    VARCHAR(50)  NOT NULL,
  harga_jual_obat  INT(8)          NOT NULL,
  stok_obat        SMALLINT(4)     NOT NULL,
  stok_min_obat    TINYINT(3)      NOT NULL,
  PRIMARY KEY (id_obat),
  UNIQUE KEY uq_obat_kode (kode_obat),
  CONSTRAINT ck_obat_harga    CHECK (harga_jual_obat >= 0),
  CONSTRAINT ck_obat_stok     CHECK (stok_obat >= 0),
  CONSTRAINT ck_obat_stok_min CHECK (stok_min_obat >= 0)
) ENGINE=InnoDB;

CREATE TABLE kunjungan (
  id_kunjungan         INT(7)          NOT NULL AUTO_INCREMENT,
  no_kunjungan         VARCHAR(18)  NOT NULL,
  tgl_kunjungan        DATETIME     NOT NULL,
  id_pasien            INT(6)          NOT NULL,
  id_dokter            INT(4)          NOT NULL,
  id_kasir             INT(4)          NULL,
  keluhan_kunjungan    TEXT         NOT NULL,
  diagnosis_kunjungan  TEXT         NOT NULL,
  bayar_kunjungan      INT(9)          NOT NULL,
  PRIMARY KEY (id_kunjungan),
  UNIQUE KEY uq_kunjungan_no (no_kunjungan),
  CONSTRAINT ck_kunjungan_bayar CHECK (bayar_kunjungan >= 0),
  CONSTRAINT fk_kunjungan_pasien FOREIGN KEY (id_pasien) REFERENCES pasien (id_pasien)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_kunjungan_dokter FOREIGN KEY (id_dokter) REFERENCES petugas (id_petugas)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_kunjungan_kasir FOREIGN KEY (id_kasir) REFERENCES petugas (id_petugas)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE detail_tindakan (
  id_detail_tindakan     INT(8)          NOT NULL AUTO_INCREMENT,
  id_kunjungan           INT(7)          NOT NULL,
  nama_detail_tindakan   VARCHAR(100) NOT NULL,
  biaya_detail_tindakan  INT(8)          NOT NULL,
  PRIMARY KEY (id_detail_tindakan),
  UNIQUE KEY uq_tindakan_kunjungan_nama (id_kunjungan, nama_detail_tindakan),
  CONSTRAINT ck_tindakan_biaya CHECK (biaya_detail_tindakan >= 0),
  CONSTRAINT fk_tindakan_kunjungan FOREIGN KEY (id_kunjungan) REFERENCES kunjungan (id_kunjungan)
    ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE detail_resep (
  id_detail_resep            INT(8)      NOT NULL AUTO_INCREMENT,
  id_kunjungan               INT(7)      NOT NULL,
  id_obat                    INT(5)      NOT NULL,
  qty_detail_resep           TINYINT(2)  NOT NULL,
  harga_satuan_detail_resep  INT(8)      NOT NULL,
  PRIMARY KEY (id_detail_resep),
  UNIQUE KEY uq_resep_kunjungan_obat (id_kunjungan, id_obat),
  CONSTRAINT ck_resep_qty   CHECK (qty_detail_resep >= 1 AND qty_detail_resep <= 7),
  CONSTRAINT ck_resep_harga CHECK (harga_satuan_detail_resep >= 0),
  CONSTRAINT fk_resep_kunjungan FOREIGN KEY (id_kunjungan) REFERENCES kunjungan (id_kunjungan)
    ON DELETE CASCADE,
  CONSTRAINT fk_resep_obat FOREIGN KEY (id_obat) REFERENCES obat (id_obat)
    ON DELETE RESTRICT
) ENGINE=InnoDB;