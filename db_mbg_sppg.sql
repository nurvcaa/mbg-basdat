-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 11, 2026 at 02:28 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_mbg_sppg`
--

-- --------------------------------------------------------

--
-- Table structure for table `bahan_baku`
--

CREATE TABLE `bahan_baku` (
  `id_bahan` int(10) UNSIGNED NOT NULL,
  `nama_bahan` varchar(100) NOT NULL,
  `satuan` varchar(20) NOT NULL,
  `stok` decimal(10,2) DEFAULT 0.00 CHECK (`stok` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bahan_baku`
--

INSERT INTO `bahan_baku` (`id_bahan`, `nama_bahan`, `satuan`, `stok`) VALUES
(1, 'Beras Putih', 'kg', 500.00),
(2, 'Daging Ayam Fillet', 'kg', 130.00),
(3, 'Telur Ayam Negeri', 'kg', 150.00),
(4, 'Ikan Kembung Segar', 'kg', 120.00),
(5, 'Daging Sapi', 'kg', 95.00),
(6, 'Wortel Segar', 'kg', 110.00),
(7, 'Buncis Segar', 'kg', 90.00),
(8, 'Susu UHT Kotak', 'liter', 250.00),
(9, 'Tahu Putih', 'kg', 130.00),
(10, 'Tempe Kedelai', 'kg', 140.00);

-- --------------------------------------------------------

--
-- Table structure for table `detail_menu_bahan`
--

CREATE TABLE `detail_menu_bahan` (
  `id_paket_menu` int(10) UNSIGNED NOT NULL,
  `id_bahan` int(10) UNSIGNED NOT NULL,
  `jumlah_bahan` decimal(10,2) NOT NULL CHECK (`jumlah_bahan` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_menu_bahan`
--

INSERT INTO `detail_menu_bahan` (`id_paket_menu`, `id_bahan`, `jumlah_bahan`) VALUES
(1, 1, 15.00),
(1, 2, 10.00),
(1, 6, 4.50),
(2, 1, 15.00),
(2, 3, 8.00),
(3, 1, 14.00),
(3, 4, 9.50),
(4, 1, 16.00),
(4, 5, 8.50),
(5, 1, 15.00),
(5, 9, 7.00),
(5, 10, 7.50),
(6, 2, 9.00),
(7, 8, 20.00),
(10, 3, 6.50);

-- --------------------------------------------------------

--
-- Table structure for table `paket_menu`
--

CREATE TABLE `paket_menu` (
  `id_paket_menu` int(10) UNSIGNED NOT NULL,
  `nama_paket` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `paket_menu`
--

INSERT INTO `paket_menu` (`id_paket_menu`, `nama_paket`, `deskripsi`) VALUES
(1, 'Paket Nasi Ayam Teriyaki', 'Nasi putih, ayam teriyaki, tumis buncis wortel, susu UHT'),
(2, 'Paket Nasi Telur Balado', 'Nasi putih, telur balado, sayur bayam, pisang'),
(3, 'Paket Nasi Ikan Kembung Bakar', 'Nasi putih, ikan kembung bakar, lalapan timun, jeruk'),
(4, 'Paket Nasi Daging Lada Hitam', 'Nasi putih, daging sapi lada hitam, capcay, susu UHT'),
(5, 'Paket Nasi Semur Tahu Tempe', 'Nasi putih, semur tahu tempe, oseng kacang panjang, apel'),
(6, 'Paket Nasi Ayam Suwir Kemangi', 'Nasi putih, ayam suwir kemangi, sayur sop, pisang'),
(7, 'Paket Nasi Rolade Daging', 'Nasi putih, rolade daging, tumis labu siam, susu UHT'),
(8, 'Paket Nasi Pepes Ikan Tongkol', 'Nasi putih, pepes tongkol, sayur asem, jeruk'),
(9, 'Paket Nasi Opor Ayam', 'Nasi putih, opor ayam, sambal goreng kentang, pisang'),
(10, 'Paket Nasi Nugget Sayur & Telur', 'Nasi putih, nugget sayur, dadar telur, susu UHT');

-- --------------------------------------------------------

--
-- Table structure for table `pengiriman`
--

CREATE TABLE `pengiriman` (
  `id_pengiriman` int(10) UNSIGNED NOT NULL,
  `id_sppg` int(10) UNSIGNED NOT NULL,
  `id_sekolah` int(10) UNSIGNED NOT NULL,
  `id_paket_menu` int(10) UNSIGNED NOT NULL,
  `tanggal_pengiriman` datetime NOT NULL,
  `jumlah_porsi` int(10) UNSIGNED NOT NULL CHECK (`jumlah_porsi` > 0),
  `porsi_diterima` int(10) UNSIGNED DEFAULT 0,
  `status` varchar(30) NOT NULL
) ;

--
-- Dumping data for table `pengiriman`
--

INSERT INTO `pengiriman` (`id_pengiriman`, `id_sppg`, `id_sekolah`, `id_paket_menu`, `tanggal_pengiriman`, `jumlah_porsi`, `porsi_diterima`, `status`) VALUES
(1, 1, 1, 1, '2026-12-10 08:00:00', 200, 198, 'Diterima'),
(2, 1, 2, 2, '2026-12-10 08:05:00', 180, 180, 'Diterima Lengkap'),
(3, 2, 3, 3, '2026-12-10 08:10:00', 220, 220, 'Diterima Lengkap'),
(4, 2, 4, 4, '2026-12-10 08:15:00', 160, 160, 'Diterima Lengkap'),
(5, 3, 5, 5, '2026-12-10 08:20:00', 175, 175, 'Diterima Lengkap'),
(6, 3, 6, 6, '2026-12-10 08:25:00', 210, 208, 'Diterima'),
(7, 4, 7, 7, '2026-12-10 08:30:00', 190, 190, 'Diterima Lengkap'),
(8, 4, 8, 8, '2026-12-10 08:35:00', 185, 180, 'Diterima'),
(9, 5, 9, 9, '2026-12-10 08:40:00', 205, 205, 'Diterima Lengkap'),
(10, 5, 10, 10, '2026-12-10 08:45:00', 195, 195, 'Diterima Lengkap'),
(11, 6, 11, 1, '2026-12-10 08:50:00', 180, 180, 'Diterima Lengkap'),
(12, 6, 12, 2, '2026-12-10 08:55:00', 200, 195, 'Diterima'),
(13, 7, 13, 3, '2026-12-10 09:00:00', 160, 160, 'Diterima Lengkap'),
(14, 7, 14, 4, '2026-12-10 09:05:00', 210, 210, 'Diterima Lengkap'),
(15, 8, 15, 5, '2026-12-10 09:10:00', 190, 185, 'Diterima'),
(16, 8, 16, 6, '2026-12-10 09:15:00', 200, 200, 'Diterima Lengkap'),
(17, 9, 17, 7, '2026-12-10 09:20:00', 180, 180, 'Diterima Lengkap'),
(18, 9, 18, 8, '2026-12-10 09:25:00', 220, 215, 'Diterima'),
(19, 10, 19, 9, '2026-12-10 09:30:00', 160, 160, 'Diterima Lengkap'),
(20, 10, 20, 10, '2026-12-10 09:35:00', 175, 175, 'Diterima Lengkap');

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_alergi`
--

CREATE TABLE `riwayat_alergi` (
  `id_riwayat_alergi` int(10) UNSIGNED NOT NULL,
  `id_siswa` int(10) UNSIGNED NOT NULL,
  `nama_alergen` varchar(100) NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `tanggal_dicatat` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `riwayat_alergi`
--

INSERT INTO `riwayat_alergi` (`id_riwayat_alergi`, `id_siswa`, `nama_alergen`, `keterangan`, `tanggal_dicatat`) VALUES
(1, 1, 'Susu Sapi', 'Ruam merah ringan saat minum susu formula', '2026-09-01'),
(2, 2, 'Kacang Tanah', 'Gatal ringan di tenggorokan, dianjurkan menu bebas kacang', '2026-12-10'),
(3, 11, 'Seafood / Ikan Laut', 'Bengkak ringan di bibir', '2026-09-05'),
(4, 21, 'Telur Ayam', 'Gatal pada kulit tangan', '2026-09-07'),
(5, 31, 'Udang', 'Ruam kulit setelah makan udang', '2026-09-10'),
(6, 41, 'Susu Sapi', 'Perut tidak nyaman / kembung', '2026-09-12'),
(7, 51, 'Kedelai', 'Gatal ringan', '2026-09-15'),
(8, 61, 'Ikan Tongkol', 'Ruam merah', '2026-09-18'),
(9, 71, 'Kacang Almond', 'Gatal di area mulut', '2026-09-20'),
(10, 81, 'Telur Ayam', 'Bintik merah di lengan', '2026-09-22'),
(11, 91, 'Kacang Tanah', 'Bersin dan gatal ringan', '2026-09-25'),
(12, 5, 'Susu Sapi', 'Mual ringan setelah minum susu', '2026-09-27'),
(13, 14, 'Seafood / Ikan Laut', 'Gatal di sekitar leher', '2026-09-29'),
(14, 25, 'Telur Ayam', 'Ruam ringan', '2026-10-01'),
(15, 35, 'Kedelai', 'Perut terasa penuh', '2026-10-03'),
(16, 44, 'Udang', 'Bintik merah di pipi', '2026-10-05'),
(17, 54, 'Ikan Kembung', 'Gatal ringan setelah makan ikan', '2026-10-07'),
(18, 64, 'Susu Sapi', 'Kembung ringan', '2026-10-09'),
(19, 75, 'Kacang Tanah', 'Gatal di tenggorokan', '2026-10-11');

-- --------------------------------------------------------

--
-- Table structure for table `sekolah`
--

CREATE TABLE `sekolah` (
  `id_sekolah` int(10) UNSIGNED NOT NULL,
  `nama_sekolah` varchar(120) NOT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `kontak` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sekolah`
--

INSERT INTO `sekolah` (`id_sekolah`, `nama_sekolah`, `alamat`, `kontak`) VALUES
(1, 'SDN Ketintang 1', 'Jl. Ketintang Madya No. 10, Gayungan, Surabaya', '0318280001'),
(2, 'SDN Menanggal 2', 'Jl. Menanggal Selatan No. 5, Gayungan, Surabaya', '0318280002'),
(3, 'SMPN 22 Surabaya', 'Jl. Gayungsari Barat No. 38, Gayungan, Surabaya', '0318280003'),
(4, 'SDN Margorejo 1', 'Jl. Margorejo Indah No. 22, Wonocolo, Surabaya', '0318410004'),
(5, 'SDN Gayungan 1', 'Jl. Gayungsari Timur No. 8, Gayungan, Surabaya', '0318280005'),
(6, 'SMPN 15 Surabaya', 'Jl. Dukuh Kupang Barat No. 6, Dukuh Pakis, Surabaya', '0315670006'),
(7, 'SDN Jambangan 1', 'Jl. Jambangan Kebon Agung No. 11, Jambangan, Surabaya', '0318290007'),
(8, 'SMPN 35 Surabaya', 'Jl. Rungkut Asri Tengah No. 40, Rungkut, Surabaya', '0318700008'),
(9, 'SDN Wonokromo 3', 'Jl. Karang Rejo No. 17, Wonokromo, Surabaya', '0318240009'),
(10, 'SDN Rungkut Kidul 1', 'Jl. Kali Rungkut No. 29, Rungkut, Surabaya', '0318710010'),
(11, 'SDN Ketintang 2', 'Jl. Ketintang Baru No. 11, Gayungan, Surabaya', '0318280011'),
(12, 'SDN Menanggal 3', 'Jl. Menanggal Utara No. 12, Gayungan, Surabaya', '0318280012'),
(13, 'SMPN 23 Surabaya', 'Jl. Gayungsari Timur No. 13, Gayungan, Surabaya', '0318280013'),
(14, 'SDN Margorejo 2', 'Jl. Margorejo Permai No. 14, Wonocolo, Surabaya', '0318410014'),
(15, 'SDN Gayungan 2', 'Jl. Gayungsari Barat No. 15, Gayungan, Surabaya', '0318280015'),
(16, 'SDN Wonokromo 1', 'Jl. Diponegoro No. 16, Wonokromo, Surabaya', '0318240016'),
(17, 'SDN Gubeng 1', 'Jl. Gubeng Kertajaya No. 17, Gubeng, Surabaya', '0315030017'),
(18, 'SMPN 12 Surabaya', 'Jl. Arif Rahman Hakim No. 18, Sukolilo, Surabaya', '0315940018'),
(19, 'SMPN 19 Surabaya', 'Jl. Kedung Cowek No. 19, Kenjeran, Surabaya', '0313710019'),
(20, 'SMAN 10 Surabaya', 'Jl. Jemursari No. 20, Tenggilis Mejoyo, Surabaya', '0318430020');

-- --------------------------------------------------------

--
-- Table structure for table `siswa`
--

CREATE TABLE `siswa` (
  `id_siswa` int(10) UNSIGNED NOT NULL,
  `id_sekolah` int(10) UNSIGNED NOT NULL,
  `nama_siswa` varchar(120) NOT NULL,
  `kelas` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `siswa`
--

INSERT INTO `siswa` (`id_siswa`, `id_sekolah`, `nama_siswa`, `kelas`) VALUES
(1, 1, 'Alya Rahmawati', '5A'),
(2, 1, 'Bima Pratama', '5A'),
(3, 1, 'Nadia Safira', '4B'),
(4, 1, 'Rafi Ahmad', '5B'),
(5, 1, 'Siti Nurhaliza', '6A'),
(6, 1, 'Teguh Santoso', '4A'),
(7, 1, 'Vina Anggraini', '6B'),
(8, 1, 'Wahyu Hidayat', '3A'),
(9, 1, 'Yuni Kartika', '3B'),
(10, 1, 'Zainal Abidin', '6A'),
(11, 2, 'Citra Lestari', '6B'),
(12, 2, 'Karina Putri', '6B'),
(13, 2, 'Raka Wijaya', '5A'),
(14, 2, 'Anisa Rahma', '4A'),
(15, 2, 'Bayu Saputra', '6A'),
(16, 2, 'Cindy Amelia', '5B'),
(17, 2, 'Doni Kurniawan', '3A'),
(18, 2, 'Elisa Permata', '4B'),
(19, 2, 'Farhan Maulana', '6B'),
(20, 2, 'Gina Marlina', '3B'),
(21, 3, 'Dimas Saputra', '7C'),
(22, 3, 'Lukman Hakim', '7C'),
(23, 3, 'Salsa Kirana', '8A'),
(24, 3, 'Aldiansyah Putra', '7A'),
(25, 3, 'Bella Safitri', '8B'),
(26, 3, 'Candra Wijaya', '9A'),
(27, 3, 'Dewi Lestari', '7B'),
(28, 3, 'Eko Prasetyo', '9B'),
(29, 3, 'Firda Aulia', '8C'),
(30, 3, 'Gilang Ramadhan', '7C'),
(31, 4, 'Eka Wulandari', '4A'),
(32, 4, 'Maya Sari', '4A'),
(33, 4, 'Bagas Aditya', '6C'),
(34, 4, 'Hana Pertiwi', '5A'),
(35, 4, 'Ilham Pratama', '6A'),
(36, 4, 'Julia Kusuma', '4B'),
(37, 4, 'Kevin Saputra', '5B'),
(38, 4, 'Laila Nuraini', '3A'),
(39, 4, 'Miko Firmansyah', '6B'),
(40, 4, 'Nabila Zahra', '3B'),
(41, 5, 'Fajar Nugroho', '6A'),
(42, 5, 'Naufal Ramadhan', '6A'),
(43, 5, 'Dinda Ayu', '3B'),
(44, 5, 'Omar Faruq', '5A'),
(45, 5, 'Putri Wulandari', '4A'),
(46, 5, 'Qori Amelia', '6B'),
(47, 5, 'Rendi Pratama', '5B'),
(48, 5, 'Shinta Maharani', '4B'),
(49, 5, 'Taufik Hidayat', '3A'),
(50, 5, 'Umi Kalsum', '6A'),
(51, 6, 'Gita Permata', '8B'),
(52, 6, 'Kevin Ardiansyah', '8B'),
(53, 6, 'Putri Maharani', '7A'),
(54, 6, 'Reza Pahlevi', '9A'),
(55, 6, 'Salsabila Putri', '8A'),
(56, 6, 'Tommy Kurniawan', '7B'),
(57, 6, 'Ulfa Rahmawati', '9B'),
(58, 6, 'Vicky Pratama', '8C'),
(59, 6, 'Wulan Sari', '7C'),
(60, 6, 'Xavier Hakim', '9A'),
(61, 7, 'Hendra Wijaya', '3B'),
(62, 7, 'Zaki Mubarak', '3B'),
(63, 7, 'Tasya Amelia', '5C'),
(64, 7, 'Ardian Saputra', '6A'),
(65, 7, 'Bunga Citra', '4A'),
(66, 7, 'Daffa Rizky', '5A'),
(67, 7, 'Eva Rosdiana', '6B'),
(68, 7, 'Fikri Haikal', '3A'),
(69, 7, 'Gracia Putri', '4B'),
(70, 7, 'Hasan Basri', '6A'),
(71, 8, 'Indah Kusuma', '7A'),
(72, 8, 'Rizky Hidayat', '7A'),
(73, 8, 'Nabila Khoirunnisa', '9B'),
(74, 8, 'Irfan Hakim', '8A'),
(75, 8, 'Jasmine Aulia', '7B'),
(76, 8, 'Kiki Pratama', '9A'),
(77, 8, 'Larasati Dewi', '8B'),
(78, 8, 'Maulana Malik', '7C'),
(79, 8, 'Nadya Putri', '8C'),
(80, 8, 'Oka Wijaya', '9B'),
(81, 9, 'Joko Santoso', '5B'),
(82, 9, 'Fadliansyah Putra', '5B'),
(83, 9, 'Cahaya Ningrum', '4A'),
(84, 9, 'Puspita Sari', '6A'),
(85, 9, 'Rizal Mahendra', '5A'),
(86, 9, 'Sari Mulyani', '3A'),
(87, 9, 'Tio Nugroho', '6B'),
(88, 9, 'Vera Anggraini', '4B'),
(89, 9, 'Wira Kusuma', '3B'),
(90, 9, 'Yulia Rahma', '6A'),
(91, 10, 'Olivia Azzahra', '5C'),
(92, 10, 'Galang Pratama', '5C'),
(93, 10, 'Aulia Rahma', '6A'),
(94, 10, 'Zidan Akbar', '4A'),
(95, 10, 'Amira Zahra', '5A'),
(96, 10, 'Bramantio Putra', '6B'),
(97, 10, 'Chika Pertiwi', '3A'),
(98, 10, 'Danu Saputra', '4B'),
(99, 10, 'Erika Putri', '3B'),
(100, 10, 'Fahmi Rizal', '6A'),
(101, 11, 'Adelia Putri', '3A'),
(102, 11, 'Alvaro Pratama', '3B'),
(103, 11, 'Aqila Zahra', '4A'),
(104, 11, 'Arsenio Wijaya', '4B'),
(105, 11, 'Azzam Fauzan', '5A'),
(106, 11, 'Cantika Maharani', '5B'),
(107, 11, 'Davin Nugroho', '6A'),
(108, 11, 'Elvina Kusuma', '6B'),
(109, 11, 'Fathan Alfarizi', '6A'),
(110, 11, 'Ghina Salsabila', '5A'),
(111, 12, 'Haidar Ramadhan', '3A'),
(112, 12, 'Hanifah Azzahra', '3B'),
(113, 12, 'Ibrahim Malik', '4A'),
(114, 12, 'Inaya Safitri', '4B'),
(115, 12, 'Kenzo Saputra', '5A'),
(116, 12, 'Khansa Nabila', '5B'),
(117, 12, 'Luthfi Hakim', '6A'),
(118, 12, 'Malika Permata', '6B'),
(119, 12, 'Nizam Hidayat', '6A'),
(120, 12, 'Qonita Rahma', '4A'),
(121, 13, 'Rafa Dirgantara', '7A'),
(122, 13, 'Raisha Kirana', '7B'),
(123, 13, 'Rayyan Mahendra', '7C'),
(124, 13, 'Sabrina Aulia', '8A'),
(125, 13, 'Satria Wibowo', '8B'),
(126, 13, 'Syifa Khairunnisa', '8C'),
(127, 13, 'Tristan Aditya', '9A'),
(128, 13, 'Vania Kartika', '9B'),
(129, 13, 'Yusuf Alghifari', '7A'),
(130, 13, 'Zahara Novita', '8B'),
(131, 14, 'Abimanyu Putra', '3A'),
(132, 14, 'Adiba Khanza', '3B'),
(133, 14, 'Akhdan Syahputra', '4A'),
(134, 14, 'Almira Rosdiana', '4B'),
(135, 14, 'Bastian Kurniawan', '5A'),
(136, 14, 'Clarissa Anggraini', '5B'),
(137, 14, 'Dzaki Firmansyah', '6A'),
(138, 14, 'Fathiya Nuraini', '6B'),
(139, 14, 'Gibran Ardiansyah', '5B'),
(140, 14, 'Humaira Lestari', '4B'),
(141, 15, 'Kayla Amelia', '3A'),
(142, 15, 'Keanu Pahlevi', '3B'),
(143, 15, 'Livia Pertiwi', '4A'),
(144, 15, 'Naufan Mubarak', '4B'),
(145, 15, 'Orlin Wulandari', '5A'),
(146, 15, 'Pradipta Santoso', '5B'),
(147, 15, 'Queena Sari', '6A'),
(148, 15, 'Raffi Basri', '6B'),
(149, 15, 'Sekar Ayu', '6A'),
(150, 15, 'Zayyan Abidin', '5A'),
(151, 16, 'Arkananta Wijaya', '5A'),
(152, 16, 'Bianca Maharani', '5A'),
(153, 16, 'Cakra Baskoro', '5B'),
(154, 16, 'Dhea Permatasari', '5B'),
(155, 16, 'Erlangga Pratama', '6A'),
(156, 16, 'Fania Azzahra', '6A'),
(157, 16, 'Gavriel Santoso', '6B'),
(158, 16, 'Hana Kusumaningrum', '6B'),
(159, 16, 'Ibra Ramadhan', '4A'),
(160, 16, 'Jelita Anggraini', '4A'),
(161, 17, 'Kaelen Putra', '5A'),
(162, 17, 'Liora Safitri', '5A'),
(163, 17, 'Mahesa Dirgantara', '5B'),
(164, 17, 'Naura Salsabila', '5B'),
(165, 17, 'Ocean Pratama', '6A'),
(166, 17, 'Pricilla Dewi', '6A'),
(167, 17, 'Raden Hidayat', '6B'),
(168, 17, 'Sasha Amelia', '6B'),
(169, 17, 'Tariq Maulana', '4A'),
(170, 17, 'Ulya Rahmawati', '4A'),
(171, 18, 'Valerio Hakim', '7A'),
(172, 18, 'Winda Lestari', '7A'),
(173, 18, 'Xander Nugroho', '7B'),
(174, 18, 'Yasmin Khairunnisa', '7B'),
(175, 18, 'Zefanya Putri', '8A'),
(176, 18, 'Aldo Firmansyah', '8A'),
(177, 18, 'Bela Kusuma', '8B'),
(178, 18, 'Cavin Saputra', '8B'),
(179, 18, 'Dara Ayuningtyas', '9A'),
(180, 18, 'Edo Prasetyo', '9A'),
(181, 19, 'Farel Aditya', '7A'),
(182, 19, 'Gisela Maharani', '7A'),
(183, 19, 'Habibi Rahman', '7B'),
(184, 19, 'Ines Permata', '7B'),
(185, 19, 'Jovan Pratama', '8A'),
(186, 19, 'Kezia Natalia', '8A'),
(187, 19, 'Leo Kurniawan', '8B'),
(188, 19, 'Marsha Amelia', '8B'),
(189, 19, 'Nando Wijaya', '9A'),
(190, 19, 'Ocha Salsabila', '9A'),
(191, 20, 'Pandu Santoso', '10A'),
(192, 20, 'Qilla Azzahra', '10A'),
(193, 20, 'Raka Pratama', '10B'),
(194, 20, 'Selena Putri', '10B'),
(195, 20, 'Tito Nugroho', '11A'),
(196, 20, 'Uma Safitri', '11A'),
(197, 20, 'Vino Ramadhan', '11B'),
(198, 20, 'Wulan Kusuma', '11B'),
(199, 20, 'Yogi Firmansyah', '12A'),
(200, 20, 'Zora Maharani', '12A');

-- --------------------------------------------------------

--
-- Table structure for table `sppg`
--

CREATE TABLE `sppg` (
  `id_sppg` int(10) UNSIGNED NOT NULL,
  `nama_sppg` varchar(100) NOT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `kontak` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sppg`
--

INSERT INTO `sppg` (`id_sppg`, `nama_sppg`, `alamat`, `kontak`) VALUES
(1, 'SPPG Ketintang 01', 'Jl. Ketintang Baru No. 12, Gayungan, Surabaya', '081230010001'),
(2, 'SPPG Menanggal 02', 'Jl. Dukuh Menanggal No. 45, Gayungan, Surabaya', '081230010002'),
(3, 'SPPG Wonokromo 03', 'Jl. Ahmad Yani No. 101, Wonokromo, Surabaya', '081230010003'),
(4, 'SPPG Gayungan 04', 'Jl. Gayungsari Barat No. 27, Gayungan, Surabaya', '081230010004'),
(5, 'SPPG Jambangan 05', 'Jl. Pagesangan No. 33, Jambangan, Surabaya', '081230010005'),
(6, 'SPPG Rungkut 06', 'Jl. Rungkut Madya No. 77, Rungkut, Surabaya', '081230010006'),
(7, 'SPPG Sukolilo 07', 'Jl. Arif Rahman Hakim No. 54, Sukolilo, Surabaya', '081230010007'),
(8, 'SPPG Gubeng 08', 'Jl. Dharmawangsa No. 88, Gubeng, Surabaya', '081230010008'),
(9, 'SPPG Sawahan 09', 'Jl. Diponegoro No. 62, Sawahan, Surabaya', '081230010009'),
(10, 'SPPG Tegalsari 10', 'Jl. Basuki Rahmat No. 95, Tegalsari, Surabaya', '081230010010');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bahan_baku`
--
ALTER TABLE `bahan_baku`
  ADD PRIMARY KEY (`id_bahan`),
  ADD UNIQUE KEY `uq_nama_bahan` (`nama_bahan`);

--
-- Indexes for table `detail_menu_bahan`
--
ALTER TABLE `detail_menu_bahan`
  ADD PRIMARY KEY (`id_paket_menu`,`id_bahan`),
  ADD KEY `fk_detail_bahan` (`id_bahan`);

--
-- Indexes for table `paket_menu`
--
ALTER TABLE `paket_menu`
  ADD PRIMARY KEY (`id_paket_menu`);

--
-- Indexes for table `pengiriman`
--
ALTER TABLE `pengiriman`
  ADD PRIMARY KEY (`id_pengiriman`),
  ADD KEY `fk_kirim_sppg` (`id_sppg`),
  ADD KEY `fk_kirim_sekolah` (`id_sekolah`),
  ADD KEY `fk_kirim_menu` (`id_paket_menu`);

--
-- Indexes for table `riwayat_alergi`
--
ALTER TABLE `riwayat_alergi`
  ADD PRIMARY KEY (`id_riwayat_alergi`),
  ADD KEY `fk_alergi_siswa` (`id_siswa`);

--
-- Indexes for table `sekolah`
--
ALTER TABLE `sekolah`
  ADD PRIMARY KEY (`id_sekolah`);

--
-- Indexes for table `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`id_siswa`),
  ADD KEY `fk_siswa_sekolah` (`id_sekolah`);

--
-- Indexes for table `sppg`
--
ALTER TABLE `sppg`
  ADD PRIMARY KEY (`id_sppg`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bahan_baku`
--
ALTER TABLE `bahan_baku`
  MODIFY `id_bahan` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `paket_menu`
--
ALTER TABLE `paket_menu`
  MODIFY `id_paket_menu` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pengiriman`
--
ALTER TABLE `pengiriman`
  MODIFY `id_pengiriman` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `riwayat_alergi`
--
ALTER TABLE `riwayat_alergi`
  MODIFY `id_riwayat_alergi` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `sekolah`
--
ALTER TABLE `sekolah`
  MODIFY `id_sekolah` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `siswa`
--
ALTER TABLE `siswa`
  MODIFY `id_siswa` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=201;

--
-- AUTO_INCREMENT for table `sppg`
--
ALTER TABLE `sppg`
  MODIFY `id_sppg` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_menu_bahan`
--
ALTER TABLE `detail_menu_bahan`
  ADD CONSTRAINT `fk_detail_bahan` FOREIGN KEY (`id_bahan`) REFERENCES `bahan_baku` (`id_bahan`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_menu` FOREIGN KEY (`id_paket_menu`) REFERENCES `paket_menu` (`id_paket_menu`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pengiriman`
--
ALTER TABLE `pengiriman`
  ADD CONSTRAINT `fk_kirim_menu` FOREIGN KEY (`id_paket_menu`) REFERENCES `paket_menu` (`id_paket_menu`),
  ADD CONSTRAINT `fk_kirim_sekolah` FOREIGN KEY (`id_sekolah`) REFERENCES `sekolah` (`id_sekolah`),
  ADD CONSTRAINT `fk_kirim_sppg` FOREIGN KEY (`id_sppg`) REFERENCES `sppg` (`id_sppg`);

--
-- Constraints for table `riwayat_alergi`
--
ALTER TABLE `riwayat_alergi`
  ADD CONSTRAINT `fk_alergi_siswa` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `siswa`
--
ALTER TABLE `siswa`
  ADD CONSTRAINT `fk_siswa_sekolah` FOREIGN KEY (`id_sekolah`) REFERENCES `sekolah` (`id_sekolah`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
