-- Schema.sql — Perancangan Fisik Basis Data TokoTikTok (MySQL 8.0)
CREATE DATABASE IF NOT EXISTS `TokoTikTok` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `TokoTikTok`;

SET FOREIGN_KEY_CHECKS = 0;

-- tabel: pengguna
DROP TABLE IF EXISTS `pengguna`;
CREATE TABLE `pengguna` (
  `ID_Pengguna` int NOT NULL AUTO_INCREMENT,
  `Nama` varchar(100) NOT NULL,
  `Nomor_HP` varchar(15) NOT NULL,
  PRIMARY KEY (`ID_Pengguna`),
  CONSTRAINT `chk_pengguna_hp` CHECK (regexp_like(`Nomor_HP`,_utf8mb4'^[0-9]{10,15}$'))
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- tabel: admin
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin` (
  `ID_Pengguna` int NOT NULL,
  `Shift_Kerja` varchar(10) NOT NULL,
  PRIMARY KEY (`ID_Pengguna`),
  CONSTRAINT `fk_admin_pengguna` FOREIGN KEY (`ID_Pengguna`) REFERENCES `pengguna` (`ID_Pengguna`) ON DELETE CASCADE,
  CONSTRAINT `chk_admin_shift` CHECK ((`Shift_Kerja` in (_utf8mb4'Pagi',_utf8mb4'Siang',_utf8mb4'Malam')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- tabel: pembeli
DROP TABLE IF EXISTS `pembeli`;
CREATE TABLE `pembeli` (
  `ID_Pengguna` int NOT NULL,
  `Alamat_Lengkap` varchar(255) NOT NULL,
  PRIMARY KEY (`ID_Pengguna`),
  CONSTRAINT `fk_pembeli_pengguna` FOREIGN KEY (`ID_Pengguna`) REFERENCES `pengguna` (`ID_Pengguna`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- tabel: kategori
DROP TABLE IF EXISTS `kategori`;
CREATE TABLE `kategori` (
  `ID_Kategori` int NOT NULL AUTO_INCREMENT,
  `Nama_Kategori` varchar(50) NOT NULL,
  PRIMARY KEY (`ID_Kategori`),
  UNIQUE KEY `uq_kategori_nama` (`Nama_Kategori`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- tabel: produk
DROP TABLE IF EXISTS `produk`;
CREATE TABLE `produk` (
  `ID_Produk` int NOT NULL AUTO_INCREMENT,
  `Nama_Produk` varchar(100) NOT NULL,
  `Deskripsi` text,
  `Persentase_Diskon` decimal(5,2) NOT NULL DEFAULT '0.00',
  `Masa_Berlaku_Diskon` datetime DEFAULT NULL,
  `Batas_Beli_Min` int NOT NULL DEFAULT '1',
  `Batas_Beli_Maks` int NOT NULL DEFAULT '10',
  `ID_Kategori` int NOT NULL,
  PRIMARY KEY (`ID_Produk`),
  KEY `fk_produk_kategori` (`ID_Kategori`),
  KEY `idx_produk_nama` (`Nama_Produk`),
  CONSTRAINT `fk_produk_kategori` FOREIGN KEY (`ID_Kategori`) REFERENCES `kategori` (`ID_Kategori`) ON DELETE RESTRICT,
  CONSTRAINT `chk_produk_batas` CHECK ((`Batas_Beli_Min` <= `Batas_Beli_Maks`)),
  CONSTRAINT `chk_produk_batas_min` CHECK ((`Batas_Beli_Min` >= 1)),
  CONSTRAINT `chk_produk_diskon` CHECK ((`Persentase_Diskon` between 0 and 100))
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- tabel: varian_produk
DROP TABLE IF EXISTS `varian_produk`;
CREATE TABLE `varian_produk` (
  `ID_Produk` int NOT NULL,
  `Kode_Varian` varchar(10) NOT NULL,
  `Warna` varchar(30) NOT NULL,
  `Ukuran` varchar(10) NOT NULL,
  `Harga` decimal(12,2) NOT NULL,
  `Stok` int NOT NULL DEFAULT '0',
  `Berat_Paket` int NOT NULL,
  `Kode_SKU` varchar(30) NOT NULL,
  PRIMARY KEY (`ID_Produk`,`Kode_Varian`),
  UNIQUE KEY `uq_varian_sku` (`Kode_SKU`),
  KEY `idx_varian_stok` (`Stok`),
  KEY `idx_varian_warna_ukuran` (`Warna`,`Ukuran`),
  CONSTRAINT `fk_varian_produk` FOREIGN KEY (`ID_Produk`) REFERENCES `produk` (`ID_Produk`) ON DELETE CASCADE,
  CONSTRAINT `chk_varian_berat` CHECK ((`Berat_Paket` > 0)),
  CONSTRAINT `chk_varian_harga` CHECK ((`Harga` > 0)),
  CONSTRAINT `chk_varian_stok` CHECK ((`Stok` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- tabel: keranjang
DROP TABLE IF EXISTS `keranjang`;
CREATE TABLE `keranjang` (
  `ID_Keranjang` int NOT NULL AUTO_INCREMENT,
  `ID_Pengguna` int NOT NULL,
  `Status_Keranjang` varchar(15) NOT NULL DEFAULT 'Aktif',
  PRIMARY KEY (`ID_Keranjang`),
  UNIQUE KEY `uq_keranjang_pembeli` (`ID_Pengguna`),
  CONSTRAINT `fk_keranjang_pembeli` FOREIGN KEY (`ID_Pengguna`) REFERENCES `pembeli` (`ID_Pengguna`) ON DELETE RESTRICT,
  CONSTRAINT `chk_keranjang_status` CHECK ((`Status_Keranjang` in (_utf8mb4'Aktif',_utf8mb4'Checkout')))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- tabel: isi_keranjang
DROP TABLE IF EXISTS `isi_keranjang`;
CREATE TABLE `isi_keranjang` (
  `ID_Keranjang` int NOT NULL,
  `ID_Produk` int NOT NULL,
  `Kode_Varian` varchar(10) NOT NULL,
  `Jumlah` int NOT NULL,
  PRIMARY KEY (`ID_Keranjang`,`ID_Produk`,`Kode_Varian`),
  KEY `fk_isi_varian` (`ID_Produk`,`Kode_Varian`),
  CONSTRAINT `fk_isi_keranjang` FOREIGN KEY (`ID_Keranjang`) REFERENCES `keranjang` (`ID_Keranjang`) ON DELETE CASCADE,
  CONSTRAINT `fk_isi_varian` FOREIGN KEY (`ID_Produk`, `Kode_Varian`) REFERENCES `varian_produk` (`ID_Produk`, `Kode_Varian`) ON DELETE CASCADE,
  CONSTRAINT `chk_isi_jumlah` CHECK ((`Jumlah` >= 1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- tabel: pesanan
DROP TABLE IF EXISTS `pesanan`;
CREATE TABLE `pesanan` (
  `ID_Pesanan` int NOT NULL AUTO_INCREMENT,
  `ID_Pengguna` int NOT NULL,
  `Tanggal_Pesan` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Status_Pesanan` varchar(20) NOT NULL DEFAULT 'Menunggu Pembayaran',
  `Alamat_Pengiriman` varchar(255) NOT NULL,
  PRIMARY KEY (`ID_Pesanan`),
  KEY `fk_pesanan_pembeli` (`ID_Pengguna`),
  KEY `idx_pesanan_status` (`Status_Pesanan`),
  KEY `idx_pesanan_tanggal` (`Tanggal_Pesan`),
  CONSTRAINT `fk_pesanan_pembeli` FOREIGN KEY (`ID_Pengguna`) REFERENCES `pembeli` (`ID_Pengguna`) ON DELETE RESTRICT,
  CONSTRAINT `chk_pesanan_status` CHECK ((`Status_Pesanan` in (_utf8mb4'Menunggu Pembayaran',_utf8mb4'Diproses',_utf8mb4'Dikemas',_utf8mb4'Dikirim',_utf8mb4'Selesai')))
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- tabel: detail_pesanan
DROP TABLE IF EXISTS `detail_pesanan`;
CREATE TABLE `detail_pesanan` (
  `ID_Pesanan` int NOT NULL,
  `ID_Produk` int NOT NULL,
  `Kode_Varian` varchar(10) NOT NULL,
  `Jumlah` int NOT NULL,
  `Harga_Satuan` decimal(12,2) NOT NULL,
  PRIMARY KEY (`ID_Pesanan`,`ID_Produk`,`Kode_Varian`),
  KEY `fk_detail_varian` (`ID_Produk`,`Kode_Varian`),
  CONSTRAINT `fk_detail_pesanan` FOREIGN KEY (`ID_Pesanan`) REFERENCES `pesanan` (`ID_Pesanan`) ON DELETE CASCADE,
  CONSTRAINT `fk_detail_varian` FOREIGN KEY (`ID_Produk`, `Kode_Varian`) REFERENCES `varian_produk` (`ID_Produk`, `Kode_Varian`) ON DELETE RESTRICT,
  CONSTRAINT `chk_detail_harga` CHECK ((`Harga_Satuan` > 0)),
  CONSTRAINT `chk_detail_jumlah` CHECK ((`Jumlah` >= 1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- tabel: pembayaran
DROP TABLE IF EXISTS `pembayaran`;
CREATE TABLE `pembayaran` (
  `ID_Pesanan` int NOT NULL,
  `Metode_Bayar` varchar(10) NOT NULL,
  `Status_Bayar` varchar(20) NOT NULL DEFAULT 'Menunggu Pembayaran',
  `Tanggal_Bayar` datetime DEFAULT NULL,
  PRIMARY KEY (`ID_Pesanan`),
  KEY `idx_bayar_metode_status` (`Metode_Bayar`,`Status_Bayar`),
  CONSTRAINT `fk_pembayaran_pesanan` FOREIGN KEY (`ID_Pesanan`) REFERENCES `pesanan` (`ID_Pesanan`) ON DELETE CASCADE,
  CONSTRAINT `chk_bayar_metode` CHECK ((`Metode_Bayar` in (_utf8mb4'COD',_utf8mb4'Transfer'))),
  CONSTRAINT `chk_bayar_status` CHECK ((`Status_Bayar` in (_utf8mb4'Menunggu Pembayaran',_utf8mb4'Dibayar')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- tabel: pengiriman
DROP TABLE IF EXISTS `pengiriman`;
CREATE TABLE `pengiriman` (
  `ID_Pengiriman` int NOT NULL AUTO_INCREMENT,
  `ID_Pesanan` int NOT NULL,
  `Nomor_Resi` varchar(30) DEFAULT NULL,
  `Nama_Ekspedisi` varchar(30) DEFAULT NULL,
  `Status_Paket` varchar(25) NOT NULL DEFAULT 'Menunggu Pengiriman',
  `Tanggal_Kirim` datetime DEFAULT NULL,
  `Tanggal_Diterima` datetime DEFAULT NULL,
  PRIMARY KEY (`ID_Pengiriman`),
  UNIQUE KEY `uq_pengiriman_pesanan` (`ID_Pesanan`),
  UNIQUE KEY `uq_pengiriman_resi` (`Nomor_Resi`),
  KEY `idx_kirim_status_ekspedisi` (`Status_Paket`,`Nama_Ekspedisi`),
  CONSTRAINT `fk_pengiriman_pesanan` FOREIGN KEY (`ID_Pesanan`) REFERENCES `pesanan` (`ID_Pesanan`) ON DELETE RESTRICT,
  CONSTRAINT `chk_paket_resi` CHECK (((`Status_Paket` = _utf8mb4'Menunggu Pengiriman') or (`Nomor_Resi` is not null))),
  CONSTRAINT `chk_paket_status` CHECK ((`Status_Paket` in (_utf8mb4'Menunggu Pengiriman',_utf8mb4'Dikirim',_utf8mb4'Diterima',_utf8mb4'Gagal Kirim'))),
  CONSTRAINT `chk_paket_tanggal` CHECK (((`Tanggal_Diterima` is null) or (`Tanggal_Kirim` is null) or (`Tanggal_Diterima` >= `Tanggal_Kirim`)))
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- tabel: retur
DROP TABLE IF EXISTS `retur`;
CREATE TABLE `retur` (
  `ID_Retur` int NOT NULL AUTO_INCREMENT,
  `ID_Pesanan` int NOT NULL,
  `ID_Admin` int DEFAULT NULL,
  `Alasan_Retur` varchar(255) NOT NULL,
  `Status_Retur` varchar(15) NOT NULL DEFAULT 'Diajukan',
  `Tanggal_Diajukan` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Tanggal_Respons` datetime DEFAULT NULL,
  PRIMARY KEY (`ID_Retur`),
  UNIQUE KEY `uq_retur_pesanan` (`ID_Pesanan`),
  KEY `fk_retur_admin` (`ID_Admin`),
  KEY `idx_retur_status` (`Status_Retur`,`Tanggal_Diajukan`),
  CONSTRAINT `fk_retur_admin` FOREIGN KEY (`ID_Admin`) REFERENCES `admin` (`ID_Pengguna`) ON DELETE RESTRICT,
  CONSTRAINT `fk_retur_pesanan` FOREIGN KEY (`ID_Pesanan`) REFERENCES `pesanan` (`ID_Pesanan`) ON DELETE RESTRICT,
  CONSTRAINT `chk_retur_respons` CHECK (((`ID_Admin` is null) = (`Tanggal_Respons` is null))),
  CONSTRAINT `chk_retur_status` CHECK ((`Status_Retur` in (_utf8mb4'Diajukan',_utf8mb4'Disetujui',_utf8mb4'Ditolak',_utf8mb4'Banding'))),
  CONSTRAINT `chk_retur_urutan` CHECK (((`Tanggal_Respons` is null) or (`Tanggal_Respons` >= `Tanggal_Diajukan`)))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SET FOREIGN_KEY_CHECKS = 1;
