-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 20, 2025 at 06:24 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `alfa_shop`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `username` varchar(125) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `name`, `username`, `password`, `role`) VALUES
(1, 'Gaspar', 'admin', '$2y$10$bc5ifF3UpFtkVEUQDju.SO1h6GC92zt2nqFXfhKQWN.DMOPYplKly', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_product` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `message` text NOT NULL,
  `sub_total` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `title`, `slug`) VALUES
(11, 'Alat Cek Kesehatan', 'alat-cek-kesehatan'),
(12, 'Alat Operasi', 'alat-operasi'),
(13, 'Alat P3K', 'alat-p3k'),
(14, 'Obat', 'obat'),
(15, 'Sepak Bola/Futsal', 'sepak-bola-futsal'),
(16, 'Alat Renang', 'alat-renang'),
(17, 'Bola', 'bola'),
(18, 'Bulu Tangkis', 'bulu-tangkis'),
(19, 'Fitness', 'fitness'),
(20, 'Ping Pong', 'ping-pong'),
(21, 'Bela Diri', 'bela-diri'),
(22, 'Sepatu', 'sepatu');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `date` date NOT NULL,
  `invoice` varchar(100) NOT NULL,
  `total` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `city` varchar(125) NOT NULL,
  `province` varchar(255) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `courier` varchar(125) NOT NULL,
  `cost_courier` int(11) NOT NULL,
  `waybill` varchar(125) DEFAULT NULL,
  `status` enum('waiting','paid','process','delivered','cancel') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `id_user`, `date`, `invoice`, `total`, `name`, `address`, `city`, `province`, `phone`, `courier`, `cost_courier`, `waybill`, `status`) VALUES
(8, 4, '2025-01-13', '420250113201358', 10000, 'Gaspar Ferdiansyah', 'Jl. Hidayah No.38', 'Jakarta Timur', 'DKI Jakarta', '082175280763', 'JNE', 30000, NULL, 'cancel'),
(9, 4, '2025-01-13', '420250113202049', 1000000, 'Iqbal Syaputra', 'Jl. Depok Timur No.11', 'Bogor', 'Jawa Barat', '081268180741', 'JNE', 99000, NULL, 'waiting'),
(10, 4, '2025-01-13', '420250113204150', 30000, 'Gaspar Ferdiansyah', 'Jl. Hidayah No.38', 'Jakarta Timur', 'DKI Jakarta', '082175280763', 'TIKI', 100000, NULL, 'process'),
(11, 4, '2025-01-14', '420250114010050', 10000, 'Gaspar06', 'Jl.gabek 1', 'Jakarta Timur', 'DKI Jakarta', '082175280763', 'JNE', 30000, NULL, 'waiting'),
(12, 4, '2025-01-14', '420250114014115', 12000, 'Gaspar06', 'Jl.gabek 1', 'Jakarta Selatan', 'DKI Jakarta', '082175280763', 'JNE', 30000, NULL, 'waiting'),
(13, 4, '2025-01-14', '420250114081054', 48000, 'Gaspar06', 'Jl.gabek 1', 'Jakarta Pusat', 'DKI Jakarta', '082175280763', 'JNE', 30000, NULL, 'waiting'),
(14, 1, '2025-01-14', '120250114083400', 10000, 'gaspar', 'jl. depok', 'Bogor', 'Jawa Barat', '082175280763', 'JNE', 33000, NULL, 'waiting'),
(16, 1, '2025-01-20', '120250120230945', 10000, 'alya', 'Jl. Cimanggis', 'Depok', 'Jawa Barat', '082175280763', 'JNE', 33000, NULL, 'delivered'),
(17, 1, '2025-01-20', '120250120233839', 120000, 'favian', 'Jl. Cikeas', 'Bogor', 'Jawa Barat', '082175280762', 'JNE', 33000, NULL, 'paid');

-- --------------------------------------------------------

--
-- Table structure for table `order_confirm`
--

CREATE TABLE `order_confirm` (
  `id` int(11) NOT NULL,
  `id_orders` int(11) NOT NULL,
  `account_name` varchar(255) NOT NULL,
  `account_number` int(50) NOT NULL,
  `nominal` int(11) NOT NULL,
  `note` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_confirm`
--

INSERT INTO `order_confirm` (`id`, `id_orders`, `account_name`, `account_number`, `nominal`, `note`, `image`) VALUES
(6, 17, 'Favian', 1226991633, 120000, '-', '120250120233839-20250120233946.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `order_detail`
--

CREATE TABLE `order_detail` (
  `id` int(11) NOT NULL,
  `id_orders` int(11) NOT NULL,
  `id_product` int(11) NOT NULL,
  `quantity` int(4) NOT NULL,
  `message` text NOT NULL,
  `sub_total` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_detail`
--

INSERT INTO `order_detail` (`id`, `id_orders`, `id_product`, `quantity`, `message`, `sub_total`) VALUES
(8, 8, 14, 1, '-', 10000),
(9, 9, 15, 5, 'Hitam dan 41', 1000000),
(10, 10, 14, 3, '50 mL', 30000),
(11, 11, 14, 1, 'asd', 10000),
(12, 12, 38, 1, 'warna', 12000),
(13, 13, 42, 1, '-', 48000),
(14, 14, 43, 1, '-', 10000),
(15, 15, 43, 1, '-', 10000),
(16, 16, 14, 1, '-', 10000),
(17, 17, 40, 1, '-', 120000);

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `id` int(11) NOT NULL,
  `id_category` int(11) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `size` varchar(125) NOT NULL,
  `color` varchar(255) NOT NULL,
  `type` enum('K','O') NOT NULL,
  `price` int(11) NOT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 1,
  `image` varchar(255) NOT NULL,
  `delete` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`id`, `id_category`, `slug`, `title`, `description`, `size`, `color`, `type`, `price`, `is_available`, `image`, `delete`) VALUES
(14, 12, 'suntikan', 'Suntikan', 'Alat untuk mendapat sample', '-', '-', 'K', 10000, 1, 'suntikan-20250114012043.jpeg', 1),
(15, 22, 'sepatu-sneakers', 'Sepatu Sneakers', 'Sepatu yang dapat digunakan diberbagai tempat', '37-45', 'Merah, Kuning, Hijau, Biru, Putih, Hitam', 'O', 200000, 1, 'sepatu-sneakers-20250114001643.jpeg', 1),
(16, 19, 'barbel', 'Barbel', 'Alat berat untuk membantu membesarkan otot', '2Kg, 3Kg, 5Kg, 10Kg, 20Kg', 'Putih, Biru, Hitam', 'O', 50000, 1, 'barbel-20250113225636.jpeg', 1),
(17, 15, 'jersey', 'Jersey', 'Berbagai jenis jersey unisex', 'S, M, L, XL, 2XL', 'Merah, Kuning, Hijau, Biru, Putih, Hitam', 'O', 60000, 1, 'jersey-20250113230017.jpeg', 1),
(18, 16, 'kacamata-renang', 'Kacamata Renang', 'Kacamata yang digunakan dalam air untuk berenang', 'M, L, XL', 'Merah, Kuning, Hijau, Biru, Putih, Hitam', 'O', 50000, 1, 'kacamata-renang-20250113230123.jpeg', 1),
(19, 15, 'dekker', 'Dekker', 'Alat pelindung tulang kering dalam permainan bola kaki/futsal', 'M, XL', 'Merah, Kuning, Hijau, Biru, Putih, Hitam', 'O', 30000, 1, 'dekker-20250113230238.jpeg', 1),
(20, 19, 'hand-grip', 'Hand Grip', 'alat yang membantu memperkuat genggaman tangan', '-', 'Merah, Kuning, Hijau, Biru, Putih, Hitam', 'O', 40000, 1, 'hand-grip-20250113230341.jpeg', 1),
(21, 19, 'skipping', 'Skipping', 'alat olahraga yang digunakan dengan dua tangan', '-', 'Merah, Kuning, Hijau, Biru, Putih, Hitam', 'O', 50000, 1, 'skipping-20250113230430.jpeg', 1),
(22, 15, 'sepatu-futsal', 'Sepatu Futsal', 'Sepatu yang digunakan dalam permainan bola futsal', '37-45', 'Merah, Kuning, Hijau, Biru, Putih, Hitam', 'O', 200000, 1, 'sepatu-futsal-20250113230520.jpeg', 1),
(23, 20, 'bet', 'Bet', 'Alat yang dgunakan dalam permainan pingpong', '-', 'Merah, Kuning, Hijau, Biru, Putih, Hitam', 'O', 50000, 1, 'bet-20250113230635.jpeg', 1),
(24, 17, 'bola-basket', 'Bola Basket', 'Bola yang digunakan dalam permainan basket', '-', 'Merah, Kuning, Hijau, Biru, Putih, Hitam', 'O', 250000, 1, 'bola-basket-20250113230718.jpeg', 1),
(25, 17, 'bola-kaki', 'Bola Kaki', 'Bola yang digunakan dalam permainan sepak bola', '-', 'Merah, Kuning, Hijau, Biru, Putih, Hitam', 'O', 250000, 1, 'bola-kaki-20250113230815.jpeg', 1),
(26, 21, 'target-pad', 'Target Pad', 'Alat yang digunakan sebagai alat latihan bela diri', '-', 'Merah, Kuning, Hijau, Biru, Putih, Hitam', 'O', 30000, 1, 'target-pad-20250113231017.jpeg', 1),
(27, 18, 'raket-bulutangkis', 'Raket Bulutangkis', 'Alat yang digunakan dalam permainan bulu tangkis', '-', 'Merah, Kuning, Hijau, Biru, Putih, Hitam', 'O', 100000, 1, 'raket-bulutangkis-20250113231107.jpeg', 1),
(28, 11, 'thermometer', 'Thermometer', 'Alat pengecekan Suhu', '-', '-', 'K', 16000, 1, 'thermometer-20250114012154.jpeg', 1),
(29, 12, 'gunting-benang-operasi', 'Gunting Benang Operasi', 'Alat bantu dalam penangan operasi', '-', '-', 'K', 28000, 1, 'gunting-benang-operasi-20250114012250.jpeg', 1),
(30, 12, 'gunting-operasi', 'Gunting Operasi', 'Alat bantu dalam operasi', '-', '-', 'K', 35000, 1, 'gunting-operasi-20250114013919.jpeg', 1),
(31, 11, 'stetoskop', 'Stetoskop', 'Alat untuk pengecekan organ dalam', '-', '-', 'K', 250000, 1, 'stetoskop-20250114012431.jpeg', 1),
(32, 13, 'hansaplast', 'Hansaplast', 'Alat yang digunakan untuk menutup luka', '-', '-', 'K', 10000, 1, 'hansaplast-20250114012525.jpeg', 1),
(33, 11, 'alat-cek-gula-darah', 'Alat cek gula darah', 'alat untuk mengecek darah', '-', '-', 'K', 150000, 1, 'alat-cek-gula-darah-20250114012628.jpeg', 1),
(34, 12, 'jarum-bedah', 'Jarum Bedah', 'untuk digunakan dalam operasi', '-', '-', 'K', 109000, 1, 'jarum-bedah-20250114012719.jpeg', 1),
(35, 13, 'betadine', 'Betadine', 'Alat untuk membersihkan luka', '-', '-', 'K', 10000, 1, 'betadine-20250114012758.jpeg', 1),
(36, 11, 'tensimeter', 'Tensimeter', 'alat untuk mengukur tekanan darah', '-', '-', 'K', 250000, 1, 'tensimeter-20250114012858.jpeg', 1),
(37, 11, 'tes-pack', 'Tes pack', 'untuk mengetahui kehamilan', '-', '-', 'K', 2500, 1, 'tes-pack-20250114012954.jpeg', 1),
(38, 12, 'infusion-set', 'Infusion Set', 'alat untuk memberikan cairan infus ke dalam tubuh pasien melalui intravena.', '-', '-', 'K', 12000, 1, 'infusion-set-20250114013108.jpeg', 1),
(39, 13, 'kasa-steril', 'Kasa Steril', 'alat yang digunakan untuk operasi besar/kecil, khitan, penutup luka, dan bebat pusar bayi.', '-', '-', 'K', 15000, 1, 'kasa-steril-20250114013320.jpeg', 1),
(40, 11, 'timbangan', 'Timbangan', 'Alat pengukur berat badan', '-', '-', 'K', 120000, 1, 'timbangan-20250114013550.jpeg', 1),
(41, 13, 'kapas', 'Kapas', 'Alat untuk membersihkan luka', '-', '-', 'K', 30000, 1, 'kapas-20250114013700.jpeg', 1),
(42, 12, 'sarung-tangan-karet', 'Sarung Tangan Karet', 'alat untuk mensterilkan tangan', '-', '-', 'K', 48000, 1, 'sarung-tangan-karet-20250114013800.jpeg', 1),
(43, 9, 'suntik', 'suntik', 'suntikan', '5 mL', '-', '', 10000, 1, 'suntik-20250114081238.jpeg', 0),
(44, 10, 'bola-volly', 'bola volly', 'bola yang digunakan untuk pertandingan bola volly', '-', '-', '', 240000, 1, 'bola-volly-20250120223235.jpeg', 0);

-- --------------------------------------------------------

--
-- Table structure for table `slider`
--

CREATE TABLE `slider` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `sequence` int(11) NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `slider`
--

INSERT INTO `slider` (`id`, `title`, `sequence`, `image`) VALUES
(6, 'slider1', 1, 'slider1-20250113213103.png'),
(9, 'slider2', 2, 'slider2-20250113221140.png');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `date_register` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `name`, `email`, `password`, `image`, `is_active`, `date_register`) VALUES
(4, 'Gaspar Ferdiansyah', 'gaspar.ferdiansyah@gmail.com', '$2y$10$DZsNL3M6ZbXptrkW1CoENuLjLToyeeifraZjMXMgDOiqqohuizB2q', 'gaspar-ferdiansyah-20250120223049.jpg', 1, 1736172847),
(5, 'Iqbal Syaputra', 'iqbal@gmail.com', '$2y$10$xijgXv77DU7cVTCruFtFoO2CNkhV/Yt6z3R57XnrrpHKH.Me4Yk3m', '', 1, 1737387366);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_confirm`
--
ALTER TABLE `order_confirm`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_detail`
--
ALTER TABLE `order_detail`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `slider`
--
ALTER TABLE `slider`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `order_confirm`
--
ALTER TABLE `order_confirm`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `order_detail`
--
ALTER TABLE `order_detail`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `slider`
--
ALTER TABLE `slider`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
