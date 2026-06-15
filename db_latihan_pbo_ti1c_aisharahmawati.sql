-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 15, 2026 at 06:04 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_latihan_pbo_ti1c_aisharahmawati`
--

-- --------------------------------------------------------

--
-- Table structure for table `tabel_tiket`
--

CREATE TABLE `tabel_tiket` (
  `id_tiket` int NOT NULL,
  `nama_film` varchar(100) NOT NULL,
  `jadwal_tayang` datetime NOT NULL,
  `jumlah_kursi` int NOT NULL,
  `harga_dasar_tiket` decimal(10,2) NOT NULL,
  `jenis_studio` enum('regular','IMAX','velvet') NOT NULL,
  `tipe_audio` varchar(50) DEFAULT NULL,
  `lokasi_baris` varchar(10) DEFAULT NULL,
  `kacamata_3d_id` varchar(50) DEFAULT NULL,
  `efek_gerak_fitur` varchar(100) DEFAULT NULL,
  `bantal_selimut_pack` varchar(50) DEFAULT NULL,
  `layanan_butler` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tabel_tiket`
--

INSERT INTO `tabel_tiket` (`id_tiket`, `nama_film`, `jadwal_tayang`, `jumlah_kursi`, `harga_dasar_tiket`, `jenis_studio`, `tipe_audio`, `lokasi_baris`, `kacamata_3d_id`, `efek_gerak_fitur`, `bantal_selimut_pack`, `layanan_butler`) VALUES
(1, 'The Batman', '2026-06-16 13:00:00', 2, '50000.00', 'regular', 'Dolby Digital 5.1', 'Row G', NULL, NULL, NULL, NULL),
(2, 'The Batman', '2026-06-16 16:00:00', 1, '50000.00', 'regular', 'Dolby Digital 5.1', 'Row F', NULL, NULL, NULL, NULL),
(3, 'Avatar: The Way of Water', '2026-06-16 14:15:00', 4, '55000.00', 'regular', 'Dolby Atmos', 'Row E', NULL, NULL, NULL, NULL),
(4, 'Avatar: The Way of Water', '2026-06-16 19:30:00', 2, '60000.00', 'regular', 'Dolby Atmos', 'Row D', NULL, NULL, NULL, NULL),
(5, 'Inception', '2026-06-17 11:00:00', 1, '45000.00', 'regular', 'Standard Stereo', 'Row C', NULL, NULL, NULL, NULL),
(6, 'Interstellar', '2026-06-17 14:00:00', 3, '45000.00', 'regular', 'Dolby Digital 5.1', 'Row H', NULL, NULL, NULL, NULL),
(7, 'Spiderman: No Way Home', '2026-06-17 17:00:00', 2, '50000.00', 'regular', 'Dolby Atmos', 'Row A', NULL, NULL, NULL, NULL),
(8, 'Dune: Part Two', '2026-06-16 12:00:00', 2, '95000.00', 'IMAX', 'IMAX 12-Channel', 'Row K', 'GOGGLE-3D-01', 'Standard Bass Shaker', NULL, NULL),
(9, 'Dune: Part Two', '2026-06-16 15:30:00', 2, '95000.00', 'IMAX', 'IMAX 12-Channel', 'Row J', 'GOGGLE-3D-02', 'Standard Bass Shaker', NULL, NULL),
(10, 'Oppenheimer', '2026-06-16 19:00:00', 1, '100000.00', 'IMAX', 'IMAX 6-Track', 'Row L', NULL, 'Subwoofer Intense', NULL, NULL),
(11, 'Oppenheimer', '2026-06-17 13:00:00', 2, '90000.00', 'IMAX', 'IMAX 6-Track', 'Row M', NULL, 'Subwoofer Intense', NULL, NULL),
(12, 'Avengers: Endgame', '2026-06-17 16:30:00', 4, '110000.00', 'IMAX', 'IMAX 12-Channel', 'Row K', 'GOGGLE-3D-15', 'Full Motion Pro', NULL, NULL),
(13, 'Avengers: Endgame', '2026-06-17 20:30:00', 2, '110000.00', 'IMAX', 'IMAX 12-Channel', 'Row J', 'GOGGLE-3D-16', 'Full Motion Pro', NULL, NULL),
(14, 'Doctor Strange', '2026-06-18 10:00:00', 2, '85000.00', 'IMAX', 'IMAX 12-Channel', 'Row I', 'GOGGLE-3D-09', 'Standard Bass Shaker', NULL, NULL),
(15, 'KKN di Desa Penari', '2026-06-16 14:00:00', 2, '150000.00', 'velvet', NULL, 'Sofa A1', NULL, NULL, 'Premium Quilt Pack', 'Personal Butler Active'),
(16, 'KKN di Desa Penari', '2026-06-16 17:00:00', 2, '150000.00', 'velvet', NULL, 'Sofa A2', NULL, NULL, 'Premium Quilt Pack', 'Personal Butler Active'),
(17, 'Top Gun: Maverick', '2026-06-16 20:00:00', 2, '175000.00', 'velvet', NULL, 'Sofa B1', NULL, NULL, 'Luxury Silk Pack', 'Call-Button Butler'),
(18, 'Top Gun: Maverick', '2026-06-17 15:00:00', 2, '160000.00', 'velvet', NULL, 'Sofa B2', NULL, NULL, 'Luxury Silk Pack', 'Call-Button Butler'),
(19, 'La La Land', '2026-06-17 18:30:00', 2, '150000.00', 'velvet', NULL, 'Sofa C1', NULL, NULL, 'Standard Blanket', 'On-Demand Butler'),
(20, 'Past Lives', '2026-06-17 21:00:00', 2, '150000.00', 'velvet', NULL, 'Sofa C2', NULL, NULL, 'Standard Blanket', 'On-Demand Butler');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tabel_tiket`
--
ALTER TABLE `tabel_tiket`
  ADD PRIMARY KEY (`id_tiket`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tabel_tiket`
--
ALTER TABLE `tabel_tiket`
  MODIFY `id_tiket` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
