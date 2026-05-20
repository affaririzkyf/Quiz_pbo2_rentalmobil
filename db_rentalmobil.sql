-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 20, 2026 at 09:23 AM
-- Server version: 10.4.32-MariaDB-log
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_rentalmobil`
--

-- --------------------------------------------------------

--
-- Table structure for table `mobil`
--

CREATE TABLE `mobil` (
  `kode_mobil` varchar(10) NOT NULL,
  `nama_mobil` varchar(50) DEFAULT NULL,
  `merk` varchar(30) DEFAULT NULL,
  `harga_sewa` double DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mobil`
--

INSERT INTO `mobil` (`kode_mobil`, `nama_mobil`, `merk`, `harga_sewa`, `status`) VALUES
('asd22', 'test22', 'Toyota', 20000, '20'),
('MB001', 'Avanza', 'Toyota', 350000, 'Tersedia'),
('MB002', 'Xenia', 'Daihatsu', 300000, 'Tersedia'),
('MB004', 'Innova', 'Toyota', 500000, 'Tersedia'),
('MB005', 'Pajero', 'Mitsubishi', 750000, 'Tersedia');

-- --------------------------------------------------------

--
-- Table structure for table `rental`
--

CREATE TABLE `rental` (
  `no_rental` varchar(10) NOT NULL,
  `tanggal_sewa` varchar(20) DEFAULT NULL,
  `nama_pelanggan` varchar(50) DEFAULT NULL,
  `kode_mobil` varchar(10) DEFAULT NULL,
  `tanggal_kembali` varchar(20) DEFAULT NULL,
  `lama_sewa` int(11) DEFAULT NULL,
  `total_bayar` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rental`
--

INSERT INTO `rental` (`no_rental`, `tanggal_sewa`, `nama_pelanggan`, `kode_mobil`, `tanggal_kembali`, `lama_sewa`, `total_bayar`) VALUES
('test123', 'test123', 'test123', 'test123', 'test123', 2, 4000);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `mobil`
--
ALTER TABLE `mobil`
  ADD PRIMARY KEY (`kode_mobil`);

--
-- Indexes for table `rental`
--
ALTER TABLE `rental`
  ADD PRIMARY KEY (`no_rental`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
