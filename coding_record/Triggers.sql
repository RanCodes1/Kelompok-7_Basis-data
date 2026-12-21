-- Triggers.sql — 9 Trigger Penegakan Aturan Bisnis TokoTikTok
USE `TokoTikTok`;

DELIMITER $$

-- trigger: trg_admin_disjoint
DROP TRIGGER IF EXISTS `trg_admin_disjoint`$$
CREATE TRIGGER `trg_admin_disjoint` BEFORE INSERT ON `admin` FOR EACH ROW BEGIN
  IF EXISTS (SELECT 1 FROM pembeli WHERE ID_Pengguna = NEW.ID_Pengguna) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Pengguna sudah terdaftar sebagai Pembeli, tidak boleh menjadi Admin';
  END IF;
END$$

-- trigger: trg_pembeli_disjoint
DROP TRIGGER IF EXISTS `trg_pembeli_disjoint`$$
CREATE TRIGGER `trg_pembeli_disjoint` BEFORE INSERT ON `pembeli` FOR EACH ROW BEGIN
  IF EXISTS (SELECT 1 FROM admin WHERE ID_Pengguna = NEW.ID_Pengguna) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Pengguna sudah terdaftar sebagai Admin, tidak boleh menjadi Pembeli';
  END IF;
END$$

-- trigger: trg_pesanan_urutan_status
DROP TRIGGER IF EXISTS `trg_pesanan_urutan_status`$$
CREATE TRIGGER `trg_pesanan_urutan_status` BEFORE UPDATE ON `pesanan` FOR EACH ROW BEGIN
  IF NEW.Status_Pesanan <> OLD.Status_Pesanan THEN
    IF FIELD(NEW.Status_Pesanan, 'Menunggu Pembayaran','Diproses','Dikemas','Dikirim','Selesai')
       <> FIELD(OLD.Status_Pesanan, 'Menunggu Pembayaran','Diproses','Dikemas','Dikirim','Selesai') + 1 THEN
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Status pesanan harus berurutan: Menunggu Pembayaran, Diproses, Dikemas, Dikirim, Selesai';
    END IF;
  END IF;
END$$

-- trigger: trg_produk_diskon_tanggal_ins
DROP TRIGGER IF EXISTS `trg_produk_diskon_tanggal_ins`$$
CREATE TRIGGER `trg_produk_diskon_tanggal_ins` BEFORE INSERT ON `produk` FOR EACH ROW BEGIN
  IF NEW.Persentase_Diskon > 0 AND NEW.Masa_Berlaku_Diskon IS NOT NULL AND NEW.Masa_Berlaku_Diskon < NOW() THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Masa berlaku diskon tidak boleh menggunakan tanggal atau waktu yang sudah lewat.';
  END IF;
END$$

-- trigger: trg_produk_diskon_tanggal_upd
DROP TRIGGER IF EXISTS `trg_produk_diskon_tanggal_upd`$$
CREATE TRIGGER `trg_produk_diskon_tanggal_upd` BEFORE UPDATE ON `produk` FOR EACH ROW BEGIN
  IF NEW.Persentase_Diskon > 0 AND NEW.Masa_Berlaku_Diskon IS NOT NULL
     AND (NEW.Masa_Berlaku_Diskon <> IFNULL(OLD.Masa_Berlaku_Diskon, '1970-01-01 00:00:00') OR NEW.Persentase_Diskon <> OLD.Persentase_Diskon)
     AND NEW.Masa_Berlaku_Diskon < NOW() THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Masa berlaku diskon tidak boleh menggunakan tanggal atau waktu yang sudah lewat.';
  END IF;
END$$

-- trigger: trg_retur_batas_6hari_ins
DROP TRIGGER IF EXISTS `trg_retur_batas_6hari_ins`$$
CREATE TRIGGER `trg_retur_batas_6hari_ins` BEFORE INSERT ON `retur` FOR EACH ROW BEGIN
  DECLARE v_diterima DATETIME;
  SELECT Tanggal_Diterima INTO v_diterima
    FROM pengiriman WHERE ID_Pesanan = NEW.ID_Pesanan;
  IF v_diterima IS NULL THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Retur ditolak: barang pada pesanan ini belum tercatat diterima';
  ELSEIF NEW.Tanggal_Diajukan < v_diterima
      OR NEW.Tanggal_Diajukan > DATE_ADD(v_diterima, INTERVAL 6 DAY) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Retur ditolak: pengajuan melebihi 6 hari sejak barang diterima';
  END IF;
END$$

-- trigger: trg_retur_respons_48jam_ins
DROP TRIGGER IF EXISTS `trg_retur_respons_48jam_ins`$$
CREATE TRIGGER `trg_retur_respons_48jam_ins` BEFORE INSERT ON `retur` FOR EACH ROW BEGIN
  IF NEW.Tanggal_Respons IS NOT NULL
     AND NEW.Tanggal_Respons > DATE_ADD(NEW.Tanggal_Diajukan, INTERVAL 48 HOUR) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Respons retur melebihi batas 48 jam sejak pengajuan';
  END IF;
END$$

-- trigger: trg_retur_batas_6hari_upd
DROP TRIGGER IF EXISTS `trg_retur_batas_6hari_upd`$$
CREATE TRIGGER `trg_retur_batas_6hari_upd` BEFORE UPDATE ON `retur` FOR EACH ROW BEGIN
  DECLARE v_diterima DATETIME;
  IF NEW.Tanggal_Diajukan <> OLD.Tanggal_Diajukan OR NEW.ID_Pesanan <> OLD.ID_Pesanan THEN
    SELECT Tanggal_Diterima INTO v_diterima
      FROM pengiriman WHERE ID_Pesanan = NEW.ID_Pesanan;
    IF v_diterima IS NULL
       OR NEW.Tanggal_Diajukan < v_diterima
       OR NEW.Tanggal_Diajukan > DATE_ADD(v_diterima, INTERVAL 6 DAY) THEN
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Retur ditolak: pengajuan melebihi 6 hari sejak barang diterima';
    END IF;
  END IF;
END$$

-- trigger: trg_retur_respons_48jam_upd
DROP TRIGGER IF EXISTS `trg_retur_respons_48jam_upd`$$
CREATE TRIGGER `trg_retur_respons_48jam_upd` BEFORE UPDATE ON `retur` FOR EACH ROW BEGIN
  IF NEW.Tanggal_Respons IS NOT NULL
     AND NEW.Tanggal_Respons > DATE_ADD(NEW.Tanggal_Diajukan, INTERVAL 48 HOUR) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Respons retur melebihi batas 48 jam sejak pengajuan';
  END IF;
END$$

DELIMITER ;
