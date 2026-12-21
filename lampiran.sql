-- =====================================================================
-- 02_lampiran_siap_run.sql  |  TokoTikTok (Kelompok 7) - 10 tabel
-- CARA PAKAI (DBeaver): jalankan tiktok_shop.sql dulu (Alt+X).
-- Di file ini, letakkan kursor di dalam SATU statement (tanpa blok teks),
-- tekan Ctrl+Enter, lalu screenshot. Jangan Alt+X seluruh file.
-- =====================================================================
USE `TokoTikTok`;

-- #####################  LAMPIRAN 1: QUERY MISSION OBJECTIVES  #####################

-- Q1. Menampilkan informasi varian produk berdasarkan kode SKU
SELECT v.Kode_SKU, p.Nama_Produk, v.Warna, v.Ukuran, v.Harga, v.Stok, v.Berat_Paket
FROM varian_produk v
JOIN produk p ON p.ID_Produk = v.ID_Produk
WHERE v.Kode_SKU = 'KOP-M-HTM';

-- Q2. Menampilkan daftar pesanan yang siap dikemas (Status_Pesanan = 'Diproses')
SELECT p.ID_Pesanan, u.Nama AS Pembeli, p.Tanggal_Pesan,
       pr.Nama_Produk, v.Warna, v.Ukuran, d.Jumlah
FROM pesanan p
JOIN pembeli b ON b.ID_Pengguna = p.ID_Pengguna
JOIN pengguna u ON u.ID_Pengguna = b.ID_Pengguna
JOIN detail_pesanan d ON d.ID_Pesanan = p.ID_Pesanan
JOIN varian_produk v ON v.ID_Produk = d.ID_Produk AND v.Kode_Varian = d.Kode_Varian
JOIN produk pr ON pr.ID_Produk = v.ID_Produk
WHERE p.Status_Pesanan = 'Diproses'
ORDER BY p.Tanggal_Pesan;

-- Q3. Memantau stok tersisa per varian yang berada di bawah atau sama dengan batas minimum (10 unit)
SELECT pr.Nama_Produk, v.Kode_SKU, v.Warna, v.Ukuran, v.Stok
FROM varian_produk v
JOIN produk pr ON pr.ID_Produk = v.ID_Produk
WHERE v.Stok <= 10
ORDER BY v.Stok ASC;

-- Q4. Menampilkan daftar pesanan COD yang masih menunggu pembayaran
SELECT p.ID_Pesanan, u.Nama AS Pembeli, p.Status_Pesanan,
       b.Metode_Bayar, b.Status_Bayar
FROM pembayaran b
JOIN pesanan p ON p.ID_Pesanan = b.ID_Pesanan
JOIN pengguna u ON u.ID_Pengguna = p.ID_Pengguna
WHERE b.Metode_Bayar = 'COD' AND b.Status_Bayar = 'Menunggu Pembayaran'
ORDER BY p.ID_Pesanan;

-- Q5. Menampilkan paket yang gagal kirim beserta ekspedisi dan nomor resi
SELECT g.ID_Pesanan, u.Nama AS Pembeli, g.Nama_Ekspedisi, g.Nomor_Resi,
       g.Status_Paket, g.Tanggal_Kirim, p.Alamat_Pengiriman
FROM pengiriman g
JOIN pesanan p ON p.ID_Pesanan = g.ID_Pesanan
JOIN pengguna u ON u.ID_Pengguna = p.ID_Pengguna
WHERE g.Status_Paket = 'Gagal Kirim';

-- Q6. Menghitung total harga setiap pesanan dari rincian barang (Total_Harga tidak disimpan)
SELECT p.ID_Pesanan, u.Nama AS Pembeli, p.Status_Pesanan,
       SUM(d.Jumlah * d.Harga_Satuan) AS Total_Harga
FROM pesanan p
JOIN pengguna u ON u.ID_Pengguna = p.ID_Pengguna
JOIN detail_pesanan d ON d.ID_Pesanan = p.ID_Pesanan
GROUP BY p.ID_Pesanan, u.Nama, p.Status_Pesanan
ORDER BY p.ID_Pesanan;

-- Q7. Menampilkan ringkasan jumlah pesanan dan total transaksi per bulan
SELECT DATE_FORMAT(p.Tanggal_Pesan, '%Y-%m') AS Bulan,
       COUNT(DISTINCT p.ID_Pesanan) AS Jumlah_Pesanan,
       SUM(d.Jumlah * d.Harga_Satuan) AS Total_Transaksi
FROM pesanan p
JOIN detail_pesanan d ON d.ID_Pesanan = p.ID_Pesanan
GROUP BY DATE_FORMAT(p.Tanggal_Pesan, '%Y-%m')
ORDER BY Bulan;

-- Q8. Menampilkan distribusi jumlah pesanan berdasarkan urutan tahapan status pesanan
SELECT Status_Pesanan, COUNT(*) AS Jumlah_Pesanan
FROM pesanan
GROUP BY Status_Pesanan
ORDER BY FIELD(Status_Pesanan, 'Menunggu Pembayaran','Diproses','Dikemas','Dikirim','Selesai');

-- Q9. Menampilkan rekapitulasi status pembayaran berdasarkan metode COD atau Transfer
SELECT Metode_Bayar, Status_Bayar, COUNT(*) AS Jumlah_Pesanan
FROM pembayaran
GROUP BY Metode_Bayar, Status_Bayar
ORDER BY Metode_Bayar, Status_Bayar;

-- Q10. Menampilkan informasi posisi pengiriman berdasarkan data ekspedisi
SELECT Nama_Ekspedisi, Status_Paket, COUNT(*) AS Jumlah_Paket
FROM pengiriman
WHERE Nama_Ekspedisi IS NOT NULL
GROUP BY Nama_Ekspedisi, Status_Paket
ORDER BY Nama_Ekspedisi, Status_Paket;

-- Q11. Menampilkan seluruh pesanan beserta identitas pembeli, pembayaran, dan pengiriman
SELECT p.ID_Pesanan, u.Nama AS Pembeli, p.Status_Pesanan,
       b.Metode_Bayar, b.Status_Bayar,
       COALESCE(g.Nomor_Resi, '(belum ada resi)') AS Nomor_Resi,
       COALESCE(g.Status_Paket, 'Menunggu Pengiriman') AS Status_Paket
FROM pesanan p
JOIN pengguna u ON u.ID_Pengguna = p.ID_Pengguna
LEFT JOIN pembayaran b ON b.ID_Pesanan = p.ID_Pesanan
LEFT JOIN pengiriman g ON g.ID_Pesanan = p.ID_Pesanan
ORDER BY p.ID_Pesanan;

-- Q12. Memantau status masa berlaku diskon produk secara real-time beserta sisa jam
SELECT ID_Produk, Nama_Produk, Persentase_Diskon, Masa_Berlaku_Diskon,
       CASE
         WHEN Persentase_Diskon = 0 THEN 'Tanpa Diskon'
         WHEN Masa_Berlaku_Diskon > NOW() THEN CONCAT('Aktif (Sisa ', TIMESTAMPDIFF(HOUR, NOW(), Masa_Berlaku_Diskon), ' jam)')
         ELSE 'Berakhir'
       END AS Status_Diskon
FROM produk
ORDER BY ID_Produk;

-- #####################  LAMPIRAN 2: VERIFIKASI  #####################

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
SELECT 'PESANAN' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `pesanan`
UNION ALL
SELECT 'DETAIL_PESANAN' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `detail_pesanan`
UNION ALL
SELECT 'PEMBAYARAN' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `pembayaran`
UNION ALL
SELECT 'PENGIRIMAN' AS Nama_Tabel, COUNT(*) AS Jumlah_Baris FROM `pengiriman`;

-- Verifikasi seluruh trigger aktif
SELECT TRIGGER_NAME, EVENT_MANIPULATION, EVENT_OBJECT_TABLE, ACTION_TIMING
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'TokoTikTok'
ORDER BY TRIGGER_NAME;

-- #####################  LAMPIRAN 3: PENGUJIAN NEGATIF  #####################
-- Semua perintah SENGAJA melanggar aturan dan HARUS error (data tidak berubah).

-- N1. Status pesanan melompat Dikemas -> Selesai  [trg_pesanan_urutan_status]
UPDATE pesanan SET Status_Pesanan = 'Selesai' WHERE ID_Pesanan = 11;

-- N2. Kode_SKU duplikat  [uq_varian_sku (UNIQUE)]
INSERT INTO varian_produk (ID_Produk, Kode_Varian, Warna, Ukuran, Harga, Stok, Berat_Paket, Kode_SKU)
VALUES (1, 'UJI-1', 'Hitam', 'M', 85000, 10, 250, 'KOP-M-HTM');

-- N3. Persentase diskon 150  [chk_produk_diskon (CHECK)]
INSERT INTO produk (Nama_Produk, Persentase_Diskon, Batas_Beli_Min, Batas_Beli_Maks, ID_Kategori)
VALUES ('Uji Diskon 150', 150, 1, 5, 1);

-- N4. Stok menjadi negatif  [chk_varian_stok (CHECK)]
UPDATE varian_produk SET Stok = Stok - 999 WHERE Kode_SKU = 'DFM-S-PNK';

-- N5. Pembeli (ID 6) didaftarkan sebagai Admin  [trg_admin_disjoint]
INSERT INTO admin (ID_Pengguna, Shift_Kerja) VALUES (6, 'Pagi');

-- N6. Detail pesanan dengan varian yang tidak ada  [fk_detail_varian (FK)]
INSERT INTO detail_pesanan (ID_Pesanan, ID_Produk, Kode_Varian, Jumlah, Harga_Satuan)
VALUES (1, 1, 'ZZ-XXX', 1, 85000);

-- N7. Hapus kategori yang masih dipakai produk  [fk_produk_kategori (FK RESTRICT)]
DELETE FROM kategori WHERE ID_Kategori = 1;

-- N8. Diskon dengan masa berlaku yang sudah lewat  [trg_produk_diskon_tanggal_ins]
INSERT INTO produk (Nama_Produk, Persentase_Diskon, Masa_Berlaku_Diskon, Batas_Beli_Min, Batas_Beli_Maks, ID_Kategori)
VALUES ('Uji Diskon Lampau', 10, '2026-01-01 00:00:00', 1, 5, 1);

-- N9. Metode bayar QRIS  [chk_bayar_metode (CHECK)]
INSERT INTO pembayaran (ID_Pesanan, Metode_Bayar, Status_Bayar)
VALUES (18, 'QRIS', 'Menunggu Pembayaran');

-- #####################  LAMPIRAN 4: ISI TIAP TABEL  #####################

-- Tabel PENGGUNA
SELECT * FROM pengguna;

-- Tabel ADMIN
SELECT * FROM admin;

-- Tabel PEMBELI
SELECT * FROM pembeli;

-- Tabel KATEGORI
SELECT * FROM kategori;

-- Tabel PRODUK
SELECT * FROM produk;

-- Tabel VARIAN_PRODUK
SELECT * FROM varian_produk;

-- Tabel PESANAN
SELECT * FROM pesanan;

-- Tabel DETAIL_PESANAN
SELECT * FROM detail_pesanan;

-- Tabel PEMBAYARAN
SELECT * FROM pembayaran;

-- Tabel PENGIRIMAN
SELECT * FROM pengiriman;

