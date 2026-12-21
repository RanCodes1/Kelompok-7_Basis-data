-- queries.sql — Query Mission Objectives (Q1 s.d. Q13) TokoTikTok
USE `TokoTikTok`;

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

-- Q6. Menampilkan pesanan dengan pengajuan retur yang belum ditanggapi admin
SELECT r.ID_Retur, r.ID_Pesanan, u.Nama AS Pembeli, r.Alasan_Retur,
       r.Tanggal_Diajukan, r.Status_Retur
FROM retur r
JOIN pesanan p ON p.ID_Pesanan = r.ID_Pesanan
JOIN pengguna u ON u.ID_Pengguna = p.ID_Pengguna
WHERE r.ID_Admin IS NULL
ORDER BY r.Tanggal_Diajukan;

-- Q7. Menghitung total harga setiap pesanan dari rincian barang (Total_Harga tidak disimpan)
SELECT p.ID_Pesanan, u.Nama AS Pembeli, p.Status_Pesanan,
       SUM(d.Jumlah * d.Harga_Satuan) AS Total_Harga
FROM pesanan p
JOIN pengguna u ON u.ID_Pengguna = p.ID_Pengguna
JOIN detail_pesanan d ON d.ID_Pesanan = p.ID_Pesanan
GROUP BY p.ID_Pesanan, u.Nama, p.Status_Pesanan
ORDER BY p.ID_Pesanan;

-- Q8. Menampilkan ringkasan total transaksi dan statistik retur per bulan
SELECT DATE_FORMAT(p.Tanggal_Pesan, '%Y-%m') AS Bulan,
       COUNT(DISTINCT p.ID_Pesanan) AS Jumlah_Pesanan,
       SUM(d.Jumlah * d.Harga_Satuan) AS Total_Transaksi,
       COUNT(DISTINCT r.ID_Retur) AS Jumlah_Retur
FROM pesanan p
JOIN detail_pesanan d ON d.ID_Pesanan = p.ID_Pesanan
LEFT JOIN retur r ON r.ID_Pesanan = p.ID_Pesanan
GROUP BY DATE_FORMAT(p.Tanggal_Pesan, '%Y-%m')
ORDER BY Bulan;

-- Q9. Menampilkan distribusi jumlah pesanan berdasarkan urutan tahapan status pesanan
SELECT Status_Pesanan, COUNT(*) AS Jumlah_Pesanan
FROM pesanan
GROUP BY Status_Pesanan
ORDER BY FIELD(Status_Pesanan, 'Menunggu Pembayaran','Diproses','Dikemas','Dikirim','Selesai');

-- Q10. Menampilkan rekapitulasi status pembayaran berdasarkan metode COD atau Transfer
SELECT Metode_Bayar, Status_Bayar, COUNT(*) AS Jumlah_Pesanan
FROM pembayaran
GROUP BY Metode_Bayar, Status_Bayar
ORDER BY Metode_Bayar, Status_Bayar;

-- Q11. Menampilkan informasi posisi pengiriman berdasarkan data ekspedisi
SELECT Nama_Ekspedisi, Status_Paket, COUNT(*) AS Jumlah_Paket
FROM pengiriman
WHERE Nama_Ekspedisi IS NOT NULL
GROUP BY Nama_Ekspedisi, Status_Paket
ORDER BY Nama_Ekspedisi, Status_Paket;

-- Q12. Menampilkan seluruh pesanan beserta identitas pembeli, pembayaran, dan pengiriman
SELECT p.ID_Pesanan, u.Nama AS Pembeli, p.Status_Pesanan,
       b.Metode_Bayar, b.Status_Bayar,
       COALESCE(g.Nomor_Resi, '(belum ada resi)') AS Nomor_Resi,
       COALESCE(g.Status_Paket, 'Menunggu Pengiriman') AS Status_Paket
FROM pesanan p
JOIN pengguna u ON u.ID_Pengguna = p.ID_Pengguna
LEFT JOIN pembayaran b ON b.ID_Pesanan = p.ID_Pesanan
LEFT JOIN pengiriman g ON g.ID_Pesanan = p.ID_Pesanan
ORDER BY p.ID_Pesanan;

-- Q13. Memantau status masa berlaku diskon produk secara real-time beserta sisa jam
SELECT ID_Produk, Nama_Produk, Persentase_Diskon, Masa_Berlaku_Diskon,
       CASE
         WHEN Persentase_Diskon = 0 THEN 'Tanpa Diskon'
         WHEN Masa_Berlaku_Diskon > NOW() THEN CONCAT('Aktif (Sisa ', TIMESTAMPDIFF(HOUR, NOW(), Masa_Berlaku_Diskon), ' jam)')
         ELSE 'Berakhir'
       END AS Status_Diskon
FROM produk
ORDER BY ID_Produk;

