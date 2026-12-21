-- Seed.sql — Data Final Basis Data TokoTikTok
USE `TokoTikTok`;

SET FOREIGN_KEY_CHECKS = 0;

-- data: pengguna
TRUNCATE TABLE `pengguna`;
INSERT INTO `pengguna` (`ID_Pengguna`, `Nama`, `Nomor_HP`) VALUES
('1', 'Ayu Wulandari', '081234560001'),
('2', 'Hendra Saputra', '081234560002'),
('3', 'Salsabila Nurhaliza', '081234560003'),
('4', 'Bagas Pratama', '081234560004'),
('5', 'Citra Maharani', '081234560005'),
('6', 'Siti Aisyah', '085712340006'),
('7', 'Rani Oktaviani', '085712340007'),
('8', 'Dimas Aditya', '085712340008'),
('9', 'Putri Ayu Lestari', '085712340009'),
('10', 'Fauzan Hakim', '085712340010'),
('11', 'Laras Ningsih', '085712340011'),
('12', 'Rizky Maulana', '085712340012'),
('13', 'Kevin Anggara', '085712340013'),
('14', 'Maman Racing', '085846610434');

-- data: admin
TRUNCATE TABLE `admin`;
INSERT INTO `admin` (`ID_Pengguna`, `Shift_Kerja`) VALUES
('1', 'Pagi'),
('2', 'Pagi'),
('3', 'Siang'),
('4', 'Siang'),
('5', 'Malam');

-- data: pembeli
TRUNCATE TABLE `pembeli`;
INSERT INTO `pembeli` (`ID_Pengguna`, `Alamat_Lengkap`) VALUES
('6', 'Jl. Raya Dramaga No. 12, Dramaga, Bogor, Jawa Barat 16680'),
('7', 'Jl. Margonda Raya No. 45, Pancoran Mas, Depok, Jawa Barat 16431'),
('8', 'Jl. Pajajaran No. 8, Bogor Tengah, Kota Bogor, Jawa Barat 16143'),
('9', 'Jl. Ciampea Udik No. 3, Ciampea, Kabupaten Bogor, Jawa Barat 16620'),
('10', 'Jl. Dewi Sartika No. 27, Cibinong, Kabupaten Bogor, Jawa Barat 16911'),
('11', 'Jl. Kebon Jeruk Raya No. 19, Kebon Jeruk, Jakarta Barat 11530'),
('12', 'Jl. Ahmad Yani No. 101, Bekasi Timur, Kota Bekasi, Jawa Barat 17113'),
('13', 'Jl. Cihampelas No. 66, Coblong, Kota Bandung, Jawa Barat 40131'),
('14', 'Anjayyani');

-- data: kategori
TRUNCATE TABLE `kategori`;
INSERT INTO `kategori` (`ID_Kategori`, `Nama_Kategori`) VALUES
('3', 'Celana'),
('5', 'Dress'),
('4', 'Jaket'),
('1', 'Kaos'),
('2', 'Kemeja');

-- data: produk
TRUNCATE TABLE `produk`;
INSERT INTO `produk` (`ID_Produk`, `Nama_Produk`, `Deskripsi`, `Persentase_Diskon`, `Masa_Berlaku_Diskon`, `Batas_Beli_Min`, `Batas_Beli_Maks`, `ID_Kategori`) VALUES
('1', 'Kaos Oversize Polos', 'Kaos katun combed 30s, potongan oversize, nyaman dipakai harian', '13.00', '2026-12-31 23:59:59', '1', '5', '1'),
('2', 'Kemeja Flanel Kotak', 'Kemeja flanel lengan panjang motif kotak, bahan tebal dan lembut', '0.00', NULL, '1', '3', '2'),
('3', 'Celana Cargo Panjang', 'Celana cargo enam saku, bahan twill tidak mudah kusut', '15.00', '2026-11-30 23:59:59', '1', '4', '3'),
('4', 'Jaket Hoodie Zipper', 'Hoodie berritsleting, bahan fleece tebal dengan dua saku depan', '20.00', '2026-11-29 23:59:59', '1', '2', '4'),
('5', 'Dress Floral Midi', 'Dress panjang selutut motif bunga, bahan rayon adem', '0.00', NULL, '1', '3', '5'),
('6', 'Kaos Polo Basic', 'Kaos polo bahan lacoste, kerah rapi untuk santai maupun kerja', '5.00', '2026-12-15 23:59:59', '1', '5', '1'),
('7', 'Celana Jeans Slim', 'Celana jeans potongan slim fit, bahan denim stretch', '0.00', NULL, '1', '3', '3'),
('8', 'Batik', 'Batik bagus dari China', '50.00', '2026-11-30 23:59:59', '1', '5', '5'),
('9', 'Buaya Darat', 'COmbad 25s', '0.00', NULL, '1', '10', '1'),
('10', 'Kaos Lucu', NULL, '50.00', '2026-12-30 23:59:59', '1', '3', '1'),
('11', 'Kaos', NULL, '10.00', '2026-12-20 23:59:59', '1', '10', '3');

-- data: varian_produk
TRUNCATE TABLE `varian_produk`;
INSERT INTO `varian_produk` (`ID_Produk`, `Kode_Varian`, `Warna`, `Ukuran`, `Harga`, `Stok`, `Berat_Paket`, `Kode_SKU`) VALUES
('1', 'L-HTM', 'Hitam', 'L', '85000.00', '35', '270', 'KOP-L-HTM'),
('1', 'L-PTH', 'Putih', 'L', '85000.00', '22', '270', 'KOP-L-PTH'),
('1', 'M-BRU', 'Biru', 'M', '100000.00', '35', '100', 'KOP-M-BRU'),
('1', 'M-HTM', 'Hitam', 'M', '85000.00', '40', '250', 'KOP-M-HTM'),
('1', 'M-PTH', 'Putih', 'M', '85000.00', '28', '250', 'KOP-M-PTH'),
('2', 'L-MRH', 'Merah', 'L', '135000.00', '12', '420', 'KFL-L-MRH'),
('2', 'M-BIR', 'Biru', 'M', '135000.00', '8', '400', 'KFL-M-BIR'),
('2', 'M-MRH', 'Merah', 'M', '135000.00', '15', '400', 'KFL-M-MRH'),
('3', '30-HTM', 'Hitam', '30', '220000.00', '18', '600', 'CCG-30-BRU'),
('3', '30-KHK', 'Khaki', '30', '220000.00', '11', '600', 'CCG-30-KHK'),
('3', '32-HTM', 'Hitam', '32', '220000.00', '14', '620', 'CCG-32-HTM'),
('3', '32-KHK', 'Khaki', '32', '220000.00', '4', '620', 'CCG-32-KHK'),
('4', 'L-ABU', 'Abu-abu', 'L', '175000.00', '16', '720', 'JHZ-L-ABU'),
('4', 'L-NVY', 'Navy', 'L', '185000.00', '6', '720', 'JHZ-L-NVY'),
('4', 'M-ABU', 'Abu-abu', 'M', '175000.00', '20', '700', 'JHZ-M-ABU'),
('5', 'M-HJU', 'Hijau', 'M', '160000.00', '13', '370', 'DFM-M-HJU'),
('5', 'M-PNK', 'Pink', 'M', '160000.00', '9', '370', 'DFM-M-PNK'),
('5', 'S-PNK', 'Pink', 'S', '160000.00', '3', '350', 'DFM-S-PNK'),
('6', 'L-NVY', 'Navy', 'L', '95000.00', '19', '300', 'KPB-L-NVY'),
('6', 'M-NVY', 'Navy', 'M', '95000.00', '25', '280', 'KPB-M-NVY'),
('6', 'M-PTH', 'Putih', 'M', '95000.00', '17', '280', 'KPB-M-PTH'),
('7', '30-BRU', 'Biru', '30', '250000.00', '10', '650', 'CJS-30-BRU'),
('7', '32-BRU', 'Biru', '32', '250000.00', '7', '670', 'CJS-32-BRU'),
('8', 'M-HJU', 'Hijau', 'M', '90000.00', '30', '200', 'B-M-HJU'),
('9', 'M-BRU', 'Biru', 'M', '90000.00', '10', '200', 'BD-M-BRU');

-- data: keranjang
TRUNCATE TABLE `keranjang`;
INSERT INTO `keranjang` (`ID_Keranjang`, `ID_Pengguna`, `Status_Keranjang`) VALUES
('1', '6', 'Aktif'),
('2', '7', 'Aktif'),
('3', '8', 'Aktif'),
('4', '9', 'Checkout'),
('5', '10', 'Aktif'),
('6', '11', 'Aktif');

-- data: isi_keranjang
TRUNCATE TABLE `isi_keranjang`;
INSERT INTO `isi_keranjang` (`ID_Keranjang`, `ID_Produk`, `Kode_Varian`, `Jumlah`) VALUES
('1', '1', 'M-HTM', '2'),
('1', '3', '30-HTM', '1'),
('2', '5', 'S-PNK', '1'),
('3', '4', 'L-ABU', '1'),
('3', '6', 'M-NVY', '2'),
('4', '2', 'M-MRH', '1'),
('5', '7', '32-BRU', '1'),
('6', '1', 'L-PTH', '3'),
('6', '6', 'M-PTH', '1');

-- data: pesanan
TRUNCATE TABLE `pesanan`;
INSERT INTO `pesanan` (`ID_Pesanan`, `ID_Pengguna`, `Tanggal_Pesan`, `Status_Pesanan`, `Alamat_Pengiriman`) VALUES
('1', '6', '2026-10-01 10:15:00', 'Selesai', 'Jl. Raya Dramaga No. 12, Dramaga, Bogor, Jawa Barat 16680'),
('2', '7', '2026-10-03 19:40:00', 'Selesai', 'Jl. Margonda Raya No. 45, Pancoran Mas, Depok, Jawa Barat 16431'),
('3', '8', '2026-10-05 21:05:00', 'Selesai', 'Jl. Pajajaran No. 8, Bogor Tengah, Kota Bogor, Jawa Barat 16143'),
('4', '9', '2026-10-08 20:30:00', 'Selesai', 'Jl. Ciampea Udik No. 3, Ciampea, Kabupaten Bogor, Jawa Barat 16620'),
('5', '10', '2026-10-12 13:20:00', 'Selesai', 'Jl. Dewi Sartika No. 27, Cibinong, Kabupaten Bogor, Jawa Barat 16911'),
('6', '11', '2026-10-20 09:50:00', 'Selesai', 'Jl. Kebon Jeruk Raya No. 19, Kebon Jeruk, Jakarta Barat 11530'),
('7', '6', '2026-11-01 20:10:00', 'Selesai', 'Jl. Raya Dramaga No. 12, Dramaga, Bogor, Jawa Barat 16680'),
('8', '12', '2026-11-07 18:25:00', 'Dikirim', 'Jl. Ahmad Yani No. 101, Bekasi Timur, Kota Bekasi, Jawa Barat 17113'),
('9', '13', '2026-11-10 20:45:00', 'Selesai', 'Jl. Cihampelas No. 66, Coblong, Kota Bandung, Jawa Barat 40131'),
('10', '7', '2026-11-12 11:30:00', 'Diproses', 'Jl. Margonda Raya No. 45, Pancoran Mas, Depok, Jawa Barat 16431'),
('11', '8', '2026-11-13 08:15:00', 'Dikemas', 'Jl. Pajajaran No. 8, Bogor Tengah, Kota Bogor, Jawa Barat 16143'),
('12', '9', '2026-11-06 21:35:00', 'Dikirim', 'Jl. Ciampea Udik No. 3, Ciampea, Kabupaten Bogor, Jawa Barat 16620'),
('13', '8', '2026-11-21 13:58:30', 'Dikirim', 'Jl. Pajajaran No. 8, Bogor Tengah, Kota Bogor, Jawa Barat 16143'),
('14', '10', '2026-11-21 14:16:49', 'Diproses', 'Jl. Dewi Sartika No. 27, Cibinong, Kabupaten Bogor, Jawa Barat 16911'),
('15', '14', '2026-11-21 14:36:51', 'Selesai', 'Mamah aku takut'),
('16', '14', '2026-11-21 14:40:38', 'Selesai', 'Anjayyani'),
('18', '10', '2026-12-02 15:00:29', 'Diproses', 'Jl. Dewi Sartika No. 27, Cibinong, Kabupaten Bogor, Jawa Barat 16911'),
('21', '10', '2026-12-02 15:03:53', 'Menunggu Pembayaran', 'Jl. Dewi Sartika No. 27, Cibinong, Kabupaten Bogor, Jawa Barat 16911');

-- data: detail_pesanan
TRUNCATE TABLE `detail_pesanan`;
INSERT INTO `detail_pesanan` (`ID_Pesanan`, `ID_Produk`, `Kode_Varian`, `Jumlah`, `Harga_Satuan`) VALUES
('1', '1', 'M-HTM', '2', '85000.00'),
('1', '2', 'M-MRH', '1', '135000.00'),
('2', '1', 'L-PTH', '1', '80000.00'),
('2', '3', '30-HTM', '1', '210000.00'),
('3', '5', 'S-PNK', '1', '160000.00'),
('4', '4', 'L-ABU', '1', '175000.00'),
('4', '6', 'M-NVY', '2', '95000.00'),
('5', '7', '32-BRU', '1', '250000.00'),
('6', '2', 'L-MRH', '2', '135000.00'),
('7', '1', 'M-PTH', '1', '85000.00'),
('7', '6', 'L-NVY', '1', '95000.00'),
('8', '3', '32-KHK', '1', '220000.00'),
('9', '5', 'M-PNK', '2', '160000.00'),
('10', '1', 'M-HTM', '1', '85000.00'),
('10', '4', 'L-NVY', '1', '185000.00'),
('11', '6', 'M-PTH', '3', '95000.00'),
('12', '7', '30-BRU', '1', '250000.00'),
('13', '4', 'L-NVY', '2', '185000.00'),
('13', '5', 'M-HJU', '1', '160000.00'),
('14', '1', 'M-BRU', '6', '100000.00'),
('15', '5', 'M-HJU', '5', '160000.00'),
('16', '9', 'M-BRU', '5', '90000.00'),
('18', '8', 'M-HJU', '1', '45000.00'),
('21', '4', 'L-ABU', '5', '175000.00');

-- data: pembayaran
TRUNCATE TABLE `pembayaran`;
INSERT INTO `pembayaran` (`ID_Pesanan`, `Metode_Bayar`, `Status_Bayar`, `Tanggal_Bayar`) VALUES
('1', 'Transfer', 'Dibayar', '2026-10-01 10:30:00'),
('2', 'COD', 'Dibayar', '2026-10-08 09:20:00'),
('3', 'Transfer', 'Dibayar', '2026-10-05 21:20:00'),
('4', 'Transfer', 'Dibayar', '2026-10-08 20:45:00'),
('5', 'COD', 'Dibayar', '2026-10-17 10:05:00'),
('6', 'Transfer', 'Dibayar', '2026-10-20 10:05:00'),
('7', 'COD', 'Dibayar', '2026-11-08 12:00:00'),
('8', 'COD', 'Menunggu Pembayaran', NULL),
('9', 'COD', 'Menunggu Pembayaran', NULL),
('10', 'Transfer', 'Dibayar', '2026-11-12 11:45:00'),
('11', 'Transfer', 'Menunggu Pembayaran', NULL),
('12', 'COD', 'Menunggu Pembayaran', NULL),
('13', 'Transfer', 'Menunggu Pembayaran', NULL),
('14', 'COD', 'Menunggu Pembayaran', NULL),
('15', 'COD', 'Menunggu Pembayaran', NULL),
('16', 'Transfer', 'Menunggu Pembayaran', NULL),
('18', 'COD', 'Menunggu Pembayaran', NULL),
('21', 'Transfer', 'Menunggu Pembayaran', NULL);

-- data: pengiriman
TRUNCATE TABLE `pengiriman`;
INSERT INTO `pengiriman` (`ID_Pengiriman`, `ID_Pesanan`, `Nomor_Resi`, `Nama_Ekspedisi`, `Status_Paket`, `Tanggal_Kirim`, `Tanggal_Diterima`) VALUES
('1', '1', 'JNE0012345601', 'JNE', 'Diterima', '2026-10-03 14:00:00', '2026-10-06 11:30:00'),
('2', '2', 'JT20260005502', 'J&T Express', 'Diterima', '2026-10-05 15:10:00', '2026-10-08 09:20:00'),
('3', '3', 'SCP00098765403', 'SiCepat', 'Diterima', '2026-10-07 13:45:00', '2026-10-10 16:45:00'),
('4', '4', 'AA11223344504', 'AnterAja', 'Diterima', '2026-10-10 10:30:00', '2026-10-13 13:10:00'),
('5', '5', 'JNE0012345605', 'JNE', 'Diterima', '2026-10-14 14:20:00', '2026-10-17 10:05:00'),
('6', '6', 'NNJ77001206', 'Ninja Xpress', 'Diterima', '2026-10-22 11:00:00', '2026-10-25 15:30:00'),
('7', '7', 'JT20260005507', 'J&T Express', 'Diterima', '2026-11-03 09:40:00', '2026-11-08 12:00:00'),
('8', '8', 'SCP00098765408', 'SiCepat', 'Dikirim', '2026-11-10 13:15:00', NULL),
('9', '9', NULL, NULL, 'Menunggu Pengiriman', NULL, NULL),
('10', '10', NULL, NULL, 'Menunggu Pengiriman', NULL, NULL),
('11', '11', NULL, NULL, 'Menunggu Pengiriman', NULL, NULL),
('12', '12', 'JNE0012345612', 'JNE', 'Gagal Kirim', '2026-11-08 10:00:00', NULL),
('13', '13', 'JT3006125', 'J&T Express', 'Dikirim', '2026-11-21 07:59:04', NULL),
('14', '15', 'JT32452464', 'J&T Express', 'Diterima', '2026-11-21 08:37:45', '2026-11-21 08:37:49'),
('15', '16', 'JT10290128390123', 'J&T Express', 'Diterima', '2026-11-21 10:25:03', '2026-11-21 10:25:10');

-- data: retur
TRUNCATE TABLE `retur`;
INSERT INTO `retur` (`ID_Retur`, `ID_Pesanan`, `ID_Admin`, `Alasan_Retur`, `Status_Retur`, `Tanggal_Diajukan`, `Tanggal_Respons`) VALUES
('1', '1', '1', 'Salah ukuran, kemeja terlalu sempit', 'Disetujui', '2026-10-08 10:00:00', '2026-10-09 09:00:00'),
('2', '2', '2', 'Produk cacat, jahitan celana lepas', 'Disetujui', '2026-10-12 14:00:00', '2026-10-13 16:00:00'),
('3', '3', '1', 'Warna dress tidak sesuai dengan foto', 'Ditolak', '2026-10-15 08:30:00', '2026-10-16 20:00:00'),
('4', '4', '3', 'Ukuran hoodie terlalu kecil', 'Banding', '2026-10-18 19:00:00', '2026-10-20 18:00:00'),
('5', '5', NULL, 'Kancing celana jeans lepas saat pertama pakai', 'Diajukan', '2026-10-21 09:00:00', NULL),
('6', '7', NULL, 'Salah ukuran, kaos polo kebesaran', 'Diajukan', '2026-11-10 15:00:00', NULL);

SET FOREIGN_KEY_CHECKS = 1;
