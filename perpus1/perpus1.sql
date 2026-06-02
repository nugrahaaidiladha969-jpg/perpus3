-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 02, 2026 at 04:17 AM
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
-- Database: `perpus1`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id_admin` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `nama_admin` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id_admin`, `username`, `password`, `nama_admin`) VALUES
(1, 'admin', '1234', 'Administrator Perpustakaan');

-- --------------------------------------------------------

--
-- Table structure for table `anggota`
--

CREATE TABLE `anggota` (
  `id_anggota` int(11) NOT NULL,
  `nis` varchar(20) NOT NULL,
  `nama_anggota` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `kelas` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `anggota`
--

INSERT INTO `anggota` (`id_anggota`, `nis`, `nama_anggota`, `username`, `password`, `kelas`) VALUES
(1, '123456', 'citra karisa', 'citra', '1234', 'XII RPL'),
(2, '123456', 'adelina', 'adel', '1235', 'XII RPL'),
(3, '123456', 'reno fenandzo', 'reno', '1236', 'XII RPL'),
(4, '123456', 'marco rohman', 'marco', '1237', 'XII RPL'),
(6, '123456', 'jihan chaila', 'chila', '4334', 'XII RPL'),
(8, '123456', 'zahra alawiah', 'zahra', '1234', 'XII RPL'),
(9, '12345', 'Hamdani', 'madun', '11111', 'XII oto'),
(10, '222222', 'yareu23', 'yareu', '2222', 'X TL'),
(11, '123456', 'elsa nuraini', 'elsa', '1234', 'XI PPLG');

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id_buku` int(11) NOT NULL,
  `judul_buku` varchar(100) NOT NULL,
  `pengarang` varchar(100) NOT NULL,
  `penerbit` varchar(100) NOT NULL,
  `tahun_terbit` year(4) NOT NULL,
  `status` enum('tersedia','tidak') NOT NULL,
  `gambar` varchar(100) NOT NULL,
  `stok` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id_buku`, `judul_buku`, `pengarang`, `penerbit`, `tahun_terbit`, `status`, `gambar`, `stok`) VALUES
(123456, 'Berandal Bandung', 'Ayunita Kurliansari', 'Cloud Books', '2021', 'tersedia', '1.jpg', 10),
(123457, 'Dia Angkasa', 'Nur Wyna', 'Romancious', '2021', 'tersedia', '2.jpg', 10),
(123458, 'Santri Pilihan Bunda', 'Salsyabila Falensia', 'Cloud Books', '2021', 'tersedia', '3.jpg', 10),
(1234561, 'Rasa', 'Tere Liye', 'PT Sabak Grip Nusantara', '2004', 'tersedia', '5.jpg', 10),
(1234562, 'Hujan', 'Tere Liye', 'PT Gramedia Pustaka Utama', '2016', 'tersedia', '6.jpg', 10),
(1234563, 'Dilan 1990', 'Pidi Baiq', 'Pastel Books (Mizan Group)', '2025', 'tersedia', '7.jpg', 10),
(1234564, 'Laskar Pelangi', 'Andrea Hirata', 'Bentang Pustaka', '2007', 'tersedia', '8.jpg', 9),
(1234565, 'Sendal ibu', 'Dabe', 'PT TERSAKITI', '2003', 'tersedia', '', 9),
(1234566, 'matahari', 'agf', 'qwer', '2023', 'tersedia', '', 9),
(1234567, 'wangi bayi', 'i dont know', 'KARYA SAKTI', '2017', 'tersedia', '', 8);

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` int(11) NOT NULL,
  `id_anggota` int(11) NOT NULL,
  `id_buku` int(11) NOT NULL,
  `tgl_pinjam` datetime NOT NULL,
  `tgl_kembali` datetime NOT NULL,
  `status_transaksi` enum('peminjaman','menunggu_pengembalian','pengembalian') NOT NULL,
  `denda` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id_transaksi`, `id_anggota`, `id_buku`, `tgl_pinjam`, `tgl_kembali`, `status_transaksi`, `denda`) VALUES
(2, 2, 2, '2026-02-25 00:00:00', '2026-02-25 00:00:00', '', 0),
(3, 3, 3, '2026-02-25 00:00:00', '2026-02-25 00:00:00', '', 0),
(4, 2, 2, '2026-02-25 00:00:00', '2026-02-25 00:00:00', '', 0),
(5, 2, 2, '2026-02-25 00:00:00', '2026-02-26 00:00:00', '', 0),
(6, 2, 2, '2026-02-26 00:00:00', '2026-02-26 00:00:00', '', 0),
(7, 3, 3, '2026-02-26 00:00:00', '2026-02-26 11:57:12', '', 0),
(8, 2, 3, '2026-02-26 00:00:00', '2026-02-26 12:36:49', '', 0),
(11, 2, 2, '2026-02-26 00:00:00', '2026-02-26 22:31:25', '', 0),
(12, 3, 3, '2026-02-26 00:00:00', '2026-02-26 22:32:01', '', 0),
(13, 2, 2, '2026-02-26 00:00:00', '2026-02-26 22:36:17', 'pengembalian', 0),
(21, 4, 3, '2026-03-07 21:31:58', '2026-03-07 22:29:24', 'pengembalian', 0),
(22, 4, 2, '2026-03-07 22:25:58', '2026-03-07 22:29:28', 'pengembalian', 0),
(23, 4, 2, '2026-03-07 22:26:24', '2026-03-07 22:29:20', 'pengembalian', 0),
(30, 6, 1234563, '2026-05-05 09:14:05', '2026-05-15 18:54:51', 'pengembalian', 0),
(34, 8, 123456, '2026-05-14 00:00:00', '2026-05-30 20:10:37', 'pengembalian', 0),
(35, 4, 123457, '2026-05-14 00:00:00', '2026-05-15 01:28:28', 'pengembalian', 0),
(36, 1, 1234564, '2026-05-15 01:45:19', '2026-05-30 20:10:32', 'pengembalian', 0),
(37, 1, 123457, '2026-05-15 01:47:25', '2026-05-15 19:12:47', 'pengembalian', 0),
(39, 1, 1234565, '2026-05-15 18:53:54', '2026-05-15 18:54:19', 'pengembalian', 0),
(40, 1, 1234562, '2026-05-26 06:53:31', '2026-05-30 20:10:28', 'pengembalian', 0),
(41, 1, 1234563, '2026-05-26 06:54:04', '2026-05-26 06:54:25', 'pengembalian', 0),
(42, 11, 1234561, '2026-05-26 13:53:16', '2026-05-26 14:07:09', 'pengembalian', 0),
(43, 1, 1234567, '2026-05-29 22:33:32', '2026-05-30 20:10:20', 'pengembalian', 0),
(46, 1, 1234565, '2026-05-30 20:13:58', '2026-05-30 22:02:16', '', 0),
(47, 1, 123456, '2026-05-30 20:15:58', '2026-05-30 21:40:03', '', 0),
(48, 1, 1234567, '2026-05-30 21:07:53', '2026-05-30 21:35:21', '', 0),
(49, 1, 1234562, '2026-05-30 22:23:33', '2026-06-01 21:26:06', '', 0),
(50, 1, 1234562, '2026-05-30 22:57:14', '2026-06-01 21:26:42', '', 0),
(51, 1, 1234567, '2026-06-01 21:35:32', '0000-00-00 00:00:00', 'peminjaman', 0),
(52, 1, 1234566, '2026-06-01 21:35:40', '0000-00-00 00:00:00', 'peminjaman', 0),
(53, 1, 1234565, '2026-06-01 21:35:47', '2026-06-01 21:38:02', 'menunggu_pengembalian', 0),
(54, 1, 1234564, '2026-06-01 21:35:55', '2026-06-01 21:35:58', 'menunggu_pengembalian', 0),
(55, 11, 1234564, '2026-06-02 09:05:00', '2026-06-02 09:06:40', '', 0),
(56, 11, 123458, '2026-06-02 09:07:25', '2026-06-02 09:08:10', '', 0),
(57, 11, 1234564, '2026-06-02 09:08:44', '2026-06-02 09:09:25', '', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id_admin`);

--
-- Indexes for table `anggota`
--
ALTER TABLE `anggota`
  ADD PRIMARY KEY (`id_anggota`);

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id_buku`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `anggota`
--
ALTER TABLE `anggota`
  MODIFY `id_anggota` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id_buku` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1234568;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
