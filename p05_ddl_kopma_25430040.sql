-- p05_ddl_kopma_25430040.sql
-- Pertemuan 5 - Implementasi Desain Fisik studi kasus Kopma (database kopma_040)
-- Nama: Restu Kurniawan | NPM: 25430040 | Kelas: B

CREATE DATABASE IF NOT EXISTS kopma_040
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE kopma_040;

DROP TABLE IF EXISTS detail_pembelian;
DROP TABLE IF EXISTS detail_penjualan;
DROP TABLE IF EXISTS pembelian;
DROP TABLE IF EXISTS penjualan;
DROP TABLE IF EXISTS pemasok;
DROP TABLE IF EXISTS barang;
DROP TABLE IF EXISTS anggota;
DROP TABLE IF EXISTS petugas;

CREATE TABLE petugas (
  id_petugas     INT(4)     NOT NULL AUTO_INCREMENT,
  kode_petugas   VARCHAR(10)  NOT NULL,
  nama_petugas   VARCHAR(100) NOT NULL,
  peran_petugas  ENUM('Kasir','Petugas Gudang','Ketua Koperasi') NOT NULL,
  PRIMARY KEY (id_petugas),
  UNIQUE KEY uq_petugas_kode (kode_petugas)
) ENGINE=InnoDB;

CREATE TABLE anggota (
  id_anggota            INT(6)          NOT NULL AUTO_INCREMENT,
  no_anggota            CHAR(6)      NOT NULL,                 -- contoh A-0457
  npm_anggota           CHAR(8)      NOT NULL,
  nama_anggota          VARCHAR(100) NOT NULL,
  prodi_anggota         VARCHAR(60)  NOT NULL,
  no_hp_anggota         VARCHAR(15)  NULL,                     -- data pribadi
  status_aktif_anggota  ENUM('Aktif','Nonaktif') NOT NULL DEFAULT 'Aktif',
  tgl_daftar_anggota    DATE         NOT NULL DEFAULT (CURRENT_DATE),
  PRIMARY KEY (id_anggota),
  UNIQUE KEY uq_anggota_no  (no_anggota),
  UNIQUE KEY uq_anggota_npm (npm_anggota)                      -- AB-05
) ENGINE=InnoDB;

CREATE TABLE barang (
  id_barang          INT(5)           NOT NULL AUTO_INCREMENT,
  kode_barang        VARCHAR(10)   NOT NULL,
  nama_barang        VARCHAR(100)  NOT NULL,
  kategori_barang    VARCHAR(30)   NOT NULL,
  harga_jual_barang  DECIMAL(12,2) NOT NULL,
  stok_barang        INT(5)           NOT NULL DEFAULT 0,
  stok_min_barang    INT(3)           NOT NULL DEFAULT 5,
  PRIMARY KEY (id_barang),
  UNIQUE KEY uq_barang_kode (kode_barang),
  CONSTRAINT ck_barang_stok     CHECK (stok_barang >= 0),      -- AB-03
  CONSTRAINT ck_barang_harga    CHECK (harga_jual_barang >= 0),
  CONSTRAINT ck_barang_stok_min CHECK (stok_min_barang >= 0)
) ENGINE=InnoDB;

CREATE TABLE pemasok (
  id_pemasok       INT(4)          NOT NULL AUTO_INCREMENT,
  kode_pemasok     VARCHAR(10)  NOT NULL,
  nama_pemasok     VARCHAR(100) NOT NULL,
  telepon_pemasok  VARCHAR(15)  NULL,
  alamat_pemasok   VARCHAR(200) NULL,
  PRIMARY KEY (id_pemasok),
  UNIQUE KEY uq_pemasok_kode (kode_pemasok)
) ENGINE=InnoDB;

CREATE TABLE penjualan (
  id_penjualan       INT(7)           NOT NULL AUTO_INCREMENT,
  no_nota_penjualan  CHAR(12)      NOT NULL,                   -- AB-01, contoh PJ-2609-0142
  tgl_penjualan      DATETIME      NOT NULL,
  id_petugas         INT(4)      NOT NULL,
  id_anggota         INT(6)           NULL,                       -- NULL = pembeli umum (AB-02)
  bayar_penjualan    DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (id_penjualan),
  UNIQUE KEY uq_penjualan_nota (no_nota_penjualan),
  CONSTRAINT ck_penjualan_bayar CHECK (bayar_penjualan >= 0),
  CONSTRAINT fk_penjualan_petugas FOREIGN KEY (id_petugas) REFERENCES petugas (id_petugas)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_penjualan_anggota FOREIGN KEY (id_anggota) REFERENCES anggota (id_anggota)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE detail_penjualan (
  id_detail_penjualan            INT(8)           NOT NULL AUTO_INCREMENT,
  id_penjualan                   INT(7)           NOT NULL,
  id_barang                      INT(5)           NOT NULL,
  qty_detail_penjualan           SMALLINT(4)      NOT NULL,
  harga_satuan_detail_penjualan  DECIMAL(12,2) NOT NULL,       -- harga saat transaksi (AB-04)
  PRIMARY KEY (id_detail_penjualan),
  UNIQUE KEY uq_detail_penjualan (id_penjualan, id_barang),
  CONSTRAINT ck_detail_qty   CHECK (qty_detail_penjualan > 0),
  CONSTRAINT ck_detail_harga CHECK (harga_satuan_detail_penjualan >= 0),
  CONSTRAINT fk_detail_penjualan FOREIGN KEY (id_penjualan) REFERENCES penjualan (id_penjualan)
    ON DELETE CASCADE,
  CONSTRAINT fk_detail_barang FOREIGN KEY (id_barang) REFERENCES barang (id_barang)
    ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE pembelian (
  id_pembelian         INT(6)          NOT NULL AUTO_INCREMENT,
  no_faktur_pembelian  VARCHAR(20)  NOT NULL,
  tgl_pembelian        DATE         NOT NULL,
  id_pemasok           INT(4)          NOT NULL,
  status_pembelian     ENUM('Dipesan','Diterima') NOT NULL DEFAULT 'Dipesan',  -- AB-06
  PRIMARY KEY (id_pembelian),
  UNIQUE KEY uq_pembelian_faktur (no_faktur_pembelian),
  CONSTRAINT fk_pembelian_pemasok FOREIGN KEY (id_pemasok) REFERENCES pemasok (id_pemasok)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE detail_pembelian (
  id_detail_pembelian          INT(8)           NOT NULL AUTO_INCREMENT,
  id_pembelian                 INT(6)           NOT NULL,
  id_barang                    INT(5)           NOT NULL,
  qty_detail_pembelian         INT(5)           NOT NULL,
  harga_beli_detail_pembelian  DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (id_detail_pembelian),
  UNIQUE KEY uq_detail_pembelian (id_pembelian, id_barang),
  CONSTRAINT ck_dbeli_qty   CHECK (qty_detail_pembelian > 0),
  CONSTRAINT ck_dbeli_harga CHECK (harga_beli_detail_pembelian >= 0),
  CONSTRAINT fk_dbeli_pembelian FOREIGN KEY (id_pembelian) REFERENCES pembelian (id_pembelian)
    ON DELETE CASCADE,
  CONSTRAINT fk_dbeli_barang FOREIGN KEY (id_barang) REFERENCES barang (id_barang)
    ON DELETE RESTRICT
) ENGINE=InnoDB;
