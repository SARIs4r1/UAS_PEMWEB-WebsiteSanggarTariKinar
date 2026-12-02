-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 02, 2026 at 09:27 PM
-- Server version: 8.0.45
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_sanggar`
--

-- --------------------------------------------------------

--
-- Table structure for table `galeri`
--

CREATE TABLE `galeri` (
  `id` int NOT NULL,
  `judul` varchar(150) DEFAULT NULL,
  `foto` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `galeri`
--

INSERT INTO `galeri` (`id`, `judul`, `foto`, `created_at`) VALUES
(2, 'Sanggar Tari Kinar Angkatan 2022', 'uploads/daa13c77cde1484f7132.jpg', '2026-12-02 19:47:28'),
(3, 'Lomba Panji Menari Panji Camp 2023', 'uploads/5c7bb73e607eeac8a3e1.jpg', '2026-12-02 19:48:21'),
(4, 'Lomba Tari Sambas Mendunie Tahun 2023', 'uploads/42fb30494ab0ff6690a9.jpg', '2026-12-02 19:49:07'),
(5, 'Tim Tari SMAN 1 Tekarang dan SMKN 1 Tebas', 'uploads/6f35a426edf29b850fd3.jpg', '2026-12-02 19:49:38'),
(6, 'Lomba Panji Menari Panji Camp 2024', 'uploads/53d93ae5114c9915bf02.jpg', '2026-12-02 19:50:28'),
(7, 'MTQ Sekabupaten Sambas Tahun 2025', 'uploads/aab55b2c73ed9780b820.jpg', '2026-12-02 19:51:36'),
(8, NULL, 'uploads/8720afd21e359b2341dc.jpg', '2026-12-02 20:00:59'),
(9, NULL, 'uploads/18fe1dba6844d2b81173.jpg', '2026-12-02 20:05:36'),
(10, NULL, 'uploads/36b482be2e1a0fbef432.jpg', '2026-12-02 20:05:45'),
(11, NULL, 'uploads/66065146e324095ee757.jpg', '2026-12-02 20:05:52'),
(12, NULL, 'uploads/6879d75b65be2b32d459.jpg', '2026-12-02 20:05:59'),
(13, NULL, 'uploads/66847eeaa28f291231c4.jpg', '2026-12-02 20:06:39'),
(14, NULL, 'uploads/be81066c7d10fe7d4bbd.jpg', '2026-12-02 20:57:14'),
(15, NULL, 'uploads/035136b7671ecb9346c8.jpg', '2026-12-02 20:57:35'),
(16, NULL, 'uploads/a86cb0e0701015ee2f39.jpg', '2026-12-02 20:57:48'),
(18, NULL, 'uploads/e1020869b75671bb6ae4.jpg', '2026-12-02 21:01:52'),
(19, NULL, 'uploads/a4581627ab3f9e95a694.jpg', '2026-12-02 21:07:16');

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `id` int NOT NULL,
  `nama` varchar(150) NOT NULL,
  `kategori` enum('Kostum Tari','Properti Tari') NOT NULL,
  `deskripsi` text,
  `harga_sewa_per_hari` decimal(10,2) NOT NULL DEFAULT '0.00',
  `stok` int NOT NULL DEFAULT '0',
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`id`, `nama`, `kategori`, `deskripsi`, `harga_sewa_per_hari`, `stok`, `foto`, `created_at`, `updated_at`) VALUES
(1, 'Baju Kurung Melayu (Putri)', 'Kostum Tari', 'Baju kurung lengkap untuk penari putri, tersedia beberapa ukuran.', 75000.00, 5, 'uploads/5873cff32e75da33e584.jpg', '2026-11-27 08:45:49', '2026-12-02 20:09:41'),
(2, 'Baju Teluk Belanga (Putra)', 'Kostum Tari', 'Setelan teluk belanga untuk penari putra.', 70000.00, 5, 'uploads/3ca5bd83898753e41ca7.jpg', '2026-11-27 08:45:49', '2026-12-02 20:10:23'),
(3, 'Selendang Songket', 'Properti Tari', 'Selendang bermotif songket untuk pelengkap busana tari.', 25000.00, 10, 'uploads/e926dbc3780b016f52de.jpg', '2026-11-27 08:45:49', '2026-12-02 20:11:00'),
(4, 'Kipas Tari', 'Properti Tari', 'Kipas tari untuk pementasan tari kreasi.', 15000.00, 15, 'uploads/ea38e401ed0a9d52f86b.jpg', '2026-11-27 08:45:49', '2026-12-02 20:10:37'),
(8, 'Baju Dayak Merah (Putri)', 'Kostum Tari', '', 90000.00, 9, 'uploads/b8ade555470428863f7f.jpg', '2026-11-27 11:16:13', '2026-12-02 20:09:02'),
(9, 'Baju Adat Batak (Putri)', 'Kostum Tari', '', 80000.00, 8, 'uploads/108c530ed26f1be2b051.jpg', '2026-12-02 20:11:54', '2026-12-02 20:11:54'),
(10, 'Baju Etnis Tionghoa (Putri)', 'Kostum Tari', '', 75000.00, 9, 'uploads/fb5f67baa8464f3bf9f4.jpg', '2026-12-02 21:04:47', '2026-12-02 21:21:53');

-- --------------------------------------------------------

--
-- Table structure for table `kegiatan`
--

CREATE TABLE `kegiatan` (
  `id` int NOT NULL,
  `judul` varchar(200) NOT NULL,
  `tanggal` date NOT NULL,
  `lokasi` varchar(150) DEFAULT NULL,
  `ringkasan` varchar(300) DEFAULT NULL,
  `isi` text,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kegiatan`
--

INSERT INTO `kegiatan` (`id`, `judul`, `tanggal`, `lokasi`, `ringkasan`, `isi`, `foto`, `created_at`) VALUES
(1, 'Lomba Lagu dan Tari Sambas Mendunie Tahun 2023', '2023-10-21', 'Aula Dinas Pendidikan dan Kebudayaan Kabupaten Sambas', 'Lomba Lagu dan Gerak Tari Sambas Mendunie adalah kompetisi seni budaya di Kabupaten Sambas yang menggunakan lagu \"Sambas MenDunie\" ciptaan Muda Mahendrawan (dengan aransemen Firman) untuk mempromosikan budaya Sambas.', 'Lomba Lagu dan Gerak Tari Sambas Mendunie adalah kompetisi seni budaya di Kabupaten Sambas yang menggunakan lagu \"Sambas MenDunie\" ciptaan Muda Mahendrawan (dengan aransemen Firman) untuk mempromosikan budaya Sambas serta mendorong kreativitas generasi muda dan senam sekolah. Terdapat total 281 peserta yang terbagi ke dalam lomba tari (40 tim kategori SMA/sederajat dan umum) serta lomba lagu (41 peserta)', 'uploads/54a4c7b76357740e8c23.jpg', '2026-12-02 19:44:28'),
(2, 'Festival Lomba Seni Budaya Cabang Lomba Tari Kreasi Daerah (TIDAYU)', '2026-11-22', 'Kecamatan Tekarang', 'Festival Lomba Seni Budaya SMP dan SMA se-Kabupaten Sambas Tahun 2026', 'Festival Lomba Seni Budaya SMP dan SMA se-Kabupaten Sambas Tahun 2026', 'uploads/6e1cf2eb9e08c7a91904.jpg', '2026-12-02 21:16:25'),
(3, 'MTQ ke-32 se-Kabupaten Sambas Tahun 2025', '2025-06-30', 'Desa Tekarang, Kecamatan Tekarang', 'MTQ ke-32 se-Kabupaten Sambas Tahun 2025', 'MTQ ke-32 se-Kabupaten Sambas Tahun 2025', 'uploads/25041caded3daf90a1fd.jpg', '2026-12-02 21:17:50'),
(4, 'Panji Camp 2024', '2024-12-27', 'SMAN 1 Singkawang', 'Lomba Panji Menari Panji Camp 2024', '', 'uploads/6daa29de53e6d2829e4a.jpg', '2026-12-02 21:26:10');

-- --------------------------------------------------------

--
-- Table structure for table `rental_requests`
--

CREATE TABLE `rental_requests` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `item_id` int NOT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date NOT NULL,
  `jumlah` int NOT NULL DEFAULT '1',
  `catatan` text,
  `status` enum('menunggu','disetujui','ditolak') NOT NULL DEFAULT 'menunggu',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `rental_requests`
--

INSERT INTO `rental_requests` (`id`, `user_id`, `item_id`, `tanggal_mulai`, `tanggal_selesai`, `jumlah`, `catatan`, `status`, `created_at`) VALUES
(1, 2, 8, '2026-12-15', '2026-12-17', 1, '', 'disetujui', '2026-12-02 20:19:52');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `k` varchar(50) NOT NULL,
  `v` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`k`, `v`) VALUES
('about_foto', 'uploads/c18749fdfdb2f7f19be2.jpg'),
('alamat', 'SMAN 1 Tekarang, Kec. Tekarang, Kab. Sambas, Kalimantan Barat'),
('email', ''),
('hero_foto', 'uploads/05384914a856bcb3184d.jpg'),
('instagram', ''),
('jadwal_latihan', 'Setiap Sabtu, 13.00 WIB.'),
('latihan_foto', 'uploads/678df0f1db093572553b.jpg'),
('misi', 'Menyelenggarakan latihan tari secara rutin dan terarah di SMAN 1 Tekarang.\r\nMelestarikan seni tari tradisional Melayu Sambas serta mengembangkan tari kreasi daerah.\r\nBerpartisipasi aktif dalam berbagai festival, perlombaan, dan ajang gelar seni tari tingkat daerah maupun provinsi.\r\nMenyediakan jasa pementasan tari untuk berbagai acara adat, seremonial, penyambutan tamu, dan kegiatan masyarakat.\r\nMenyediakan layanan penyewaan kostum dan properti tari sebagai pendukung kebutuhan pentas seni.'),
('nama_sanggar', 'Sanggar Tari Kinar'),
('tagline', 'Sanggar seni tari dari Kecamatan Tekarang, Kabupaten Sambas, Kalimantan Barat.'),
('tentang', 'Sanggar Tari Kinar adalah sanggar seni tari yang berpusat di Kecamatan Tekarang, Kabupaten Sambas, Kalimantan Barat, dengan pusat latihan di SMAN 1 Tekarang.\r\n\r\nSanggar ini menjadi wadah pembinaan dan pelestarian seni tari daerah bagi pelajar serta generasi muda. Selain aktif mengikuti berbagai kompetisi dan festival seni tari, Sanggar Tari Kinar juga menerima permintaan pementasan tari untuk memeriahkan acara penyambutan tamu, pernikahan, peresmian, maupun kegiatan budaya lainnya, serta menyediakan layanan penyewaan kostum dan properti tari.'),
('visi', 'Menjadi sanggar tari yang melestarikan seni budaya daerah dan membanggakan masyarakat Tekarang dan Kabupaten Sambas.'),
('whatsapp', '083198067803');

-- --------------------------------------------------------

--
-- Table structure for table `tari`
--

CREATE TABLE `tari` (
  `id` int NOT NULL,
  `nama` varchar(150) NOT NULL,
  `asal` varchar(100) DEFAULT NULL,
  `deskripsi` text,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tari`
--

INSERT INTO `tari` (`id`, `nama`, `asal`, `deskripsi`, `foto`, `created_at`) VALUES
(1, 'Tari Jepin Lembut', 'Melayu Sambas', 'Tari pergaulan Melayu yang dibawakan berpasangan dengan gerak kaki lincah dan diiringi musik khas.', 'uploads/7aaef01a31186bcccc55.jpg', '2026-11-27 08:45:49'),
(2, 'Tari Tandak Sambas', 'Melayu Sambas', 'Tari tradisional Melayu Sambas yang sering tampil dalam acara adat dan penyambutan tamu.', 'uploads/7a026268fc7ad7b7f2fb.jpg', '2026-11-27 08:45:49'),
(3, 'Tari Kreasi', 'Karya sanggar', 'Garapan baru yang memadukan gerak tradisi dengan penataan panggung masa kini untuk festival dan lomba.', 'uploads/6ca90f916ff9a3725ed6.jpg', '2026-11-27 08:45:49');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','pelanggan') NOT NULL DEFAULT 'pelanggan',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'Admin Sanggar', 'admin@sanggar.test', '$2y$12$wWhYd.BZPQcmaehsyYlSqOr9NABUG0TAot5mH9F5Do3NmN1.Orpay', 'admin', '2026-11-27 08:45:49'),
(2, 'satsumu', 'sarisnel194@gmail.com', '$2y$10$kK3kI5ILnO4qfFDe0TOrbuQX3thbjrpeuDRYu9y/rKAq7Fhs5isBG', 'pelanggan', '2026-12-02 20:18:46');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `galeri`
--
ALTER TABLE `galeri`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kegiatan`
--
ALTER TABLE `kegiatan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rental_requests`
--
ALTER TABLE `rental_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `item_id` (`item_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`k`);

--
-- Indexes for table `tari`
--
ALTER TABLE `tari`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `galeri`
--
ALTER TABLE `galeri`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `kegiatan`
--
ALTER TABLE `kegiatan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `rental_requests`
--
ALTER TABLE `rental_requests`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tari`
--
ALTER TABLE `tari`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `rental_requests`
--
ALTER TABLE `rental_requests`
  ADD CONSTRAINT `rental_requests_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `rental_requests_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
