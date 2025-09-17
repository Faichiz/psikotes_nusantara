-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 11, 2023 at 04:27 AM
-- Server version: 10.4.20-MariaDB
-- PHP Version: 8.0.8

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `exam_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `h_assessment`
--

CREATE TABLE `h_assessment` (
  `id` int(11) NOT NULL,
  `assessment_id` int(11) NOT NULL,
  `karyawan_id` int(11) NOT NULL,
  `list_soal` longtext NOT NULL,
  `list_jawaban` longtext NOT NULL,
  `jml_benar` int(11) NOT NULL,
  `nilai` decimal(10,2) NOT NULL,
  `nilai_bobot` decimal(10,2) NOT NULL,
  `tgl_mulai` datetime NOT NULL,
  `tgl_selesai` datetime NOT NULL,
  `status` enum('Y','N') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `h_assessment`
--

INSERT INTO `h_assessment` (`id`, `assessment_id`, `karyawan_id`, `list_soal`, `list_jawaban`, `jml_benar`, `nilai`, `nilai_bobot`, `tgl_mulai`, `tgl_selesai`, `status`) VALUES
(10, 13, 7, '31,32,33,29,30', '31:D:N,32:B:N,33:A:N,29:B:N,30:B:N', 3, '60.00', '1.00', '2023-06-20 17:30:43', '2023-06-20 19:10:43', 'N'),
(11, 13, 9, '33,30,29,31,32', '33:A:N,30:D:N,29:C:N,31:B:N,32:C:N', 1, '20.00', '1.00', '2023-06-20 17:46:23', '2023-06-20 19:26:23', 'N'),
(12, 13, 8, '33,30,32,29,31', '33:B:N,30:D:N,32:D:N,29:B:N,31:C:N', 2, '40.00', '1.00', '2023-06-20 17:47:00', '2023-06-20 19:27:00', 'N'),
(14, 15, 9, '31,34', '31:D:N,34:D:N', 2, '100.00', '1.00', '2023-07-02 15:54:58', '2023-07-02 17:54:58', 'N'),
(15, 14, 8, '31,34', '31:D:N,34:D:N', 2, '100.00', '1.00', '2023-07-07 18:02:58', '2023-07-07 20:02:58', 'N'),
(16, 16, 7, '31,34,35', '31:B:Y,34:C:N,35:B:N', 0, '0.00', '700.00', '2023-08-08 10:17:11', '2023-08-08 11:57:11', 'N'),
(20, 16, 9, '34,31,35', '34:A:N,31:A:N,35:A:N', 1, '33.00', '700.00', '2023-08-16 20:25:16', '2023-08-16 22:05:16', 'N'),
(21, 17, 7, '46,38,40,44,43,39,41,42,37,45', '46:A:N,38:C:N,40:B:N,44:C:N,43:E:N,39:B:N,41:C:N,42:B:N,37:D:N,45:C:N', 1, '10.00', '1.00', '2023-10-06 15:49:25', '2023-10-06 16:19:25', 'N');

-- --------------------------------------------------------

--
-- Table structure for table `m_assessment`
--

CREATE TABLE `m_assessment` (
  `id_assessment` int(11) NOT NULL,
  `trainer_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `nama_assessment` varchar(200) NOT NULL,
  `jumlah_soal` int(11) NOT NULL,
  `waktu` int(11) NOT NULL,
  `jenis` enum('Random','Sort') NOT NULL,
  `tgl_mulai` datetime NOT NULL,
  `terlambat` datetime NOT NULL,
  `token` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `m_assessment`
--

INSERT INTO `m_assessment` (`id_assessment`, `trainer_id`, `course_id`, `nama_assessment`, `jumlah_soal`, `waktu`, `jenis`, `tgl_mulai`, `terlambat`, `token`) VALUES
(13, 9, 12, 'Assessment Tester', 5, 100, 'Random', '2023-06-20 16:29:01', '2023-06-20 16:29:04', 'OHYCA'),
(14, 9, 13, 'Assessment Tester 2', 5, 120, 'Random', '2023-07-02 14:51:59', '2023-07-02 14:52:01', 'JRQIC'),
(15, 9, 13, 'Assessment Tester 3', 5, 120, 'Sort', '2023-07-02 14:52:26', '2023-07-02 14:52:27', 'SYXZL'),
(16, 9, 13, 'Exam Communication', 3, 100, 'Random', '2023-08-08 09:15:35', '2023-08-08 09:15:41', 'RSMNO'),
(17, 13, 15, 'Hunter 350 test', 10, 30, 'Random', '2023-10-09 14:45:56', '2023-10-14 14:46:23', 'QSHNN');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `h_assessment`
--
ALTER TABLE `h_assessment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ujian_id` (`assessment_id`),
  ADD KEY `mahasiswa_id` (`karyawan_id`);

--
-- Indexes for table `m_assessment`
--
ALTER TABLE `m_assessment`
  ADD PRIMARY KEY (`id_assessment`),
  ADD KEY `matkul_id` (`course_id`),
  ADD KEY `dosen_id` (`trainer_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `h_assessment`
--
ALTER TABLE `h_assessment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `m_assessment`
--
ALTER TABLE `m_assessment`
  MODIFY `id_assessment` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `h_assessment`
--
ALTER TABLE `h_assessment`
  ADD CONSTRAINT `h_assessment_ibfk_1` FOREIGN KEY (`assessment_id`) REFERENCES `m_assessment` (`id_assessment`) ON DELETE CASCADE,
  ADD CONSTRAINT `h_assessment_ibfk_2` FOREIGN KEY (`karyawan_id`) REFERENCES `karyawan` (`id_karyawan`) ON DELETE CASCADE;

--
-- Constraints for table `m_assessment`
--
ALTER TABLE `m_assessment`
  ADD CONSTRAINT `m_assessment_ibfk_1` FOREIGN KEY (`trainer_id`) REFERENCES `trainer` (`id_trainer`) ON DELETE CASCADE,
  ADD CONSTRAINT `m_assessment_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `course` (`id_course`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
