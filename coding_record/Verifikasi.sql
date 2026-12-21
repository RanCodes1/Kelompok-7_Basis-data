-- Verifikasi.sql — Verifikasi Jumlah Baris 13 Tabel & Daftar Trigger
USE `TokoTikTok`;

SELECT 'PENGGUNA' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `pengguna`
UNION ALL
SELECT 'ADMIN' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `admin`
UNION ALL
SELECT 'PEMBELI' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `pembeli`
UNION ALL
SELECT 'KATEGORI' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `kategori`
UNION ALL
SELECT 'PRODUK' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `produk`
UNION ALL
SELECT 'VARIAN_PRODUK' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `varian_produk`
UNION ALL
SELECT 'KERANJANG' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `keranjang`
UNION ALL
SELECT 'ISI_KERANJANG' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `isi_keranjang`
UNION ALL
SELECT 'PESANAN' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `pesanan`
UNION ALL
SELECT 'DETAIL_PESANAN' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `detail_pesanan`
UNION ALL
SELECT 'PEMBAYARAN' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `pembayaran`
UNION ALL
SELECT 'PENGIRIMAN' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `pengiriman`
UNION ALL
SELECT 'RETUR' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `retur`;

-- Verifikasi seluruh trigger aktif
SELECT TRIGGER_NAME, EVENT_MANIPULATION, EVENT_OBJECT_TABLE, ACTION_TIMING
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'TokoTikTok'
ORDER BY TRIGGER_NAME;
