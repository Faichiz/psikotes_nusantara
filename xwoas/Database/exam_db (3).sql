-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 09, 2023 at 12:01 PM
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
-- Table structure for table `branch`
--

CREATE TABLE `branch` (
  `id_branch` int(11) NOT NULL,
  `nama_branch` varchar(30) NOT NULL,
  `departemen_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `branch`
--

INSERT INTO `branch` (`id_branch`, `nama_branch`, `departemen_id`) VALUES
(14, 'Bekasi', 10),
(15, 'M T Haryono', 10),
(17, 'M T Haryono', 8),
(18, 'MT Haryono', 9);

-- --------------------------------------------------------

--
-- Table structure for table `branch_trainer`
--

CREATE TABLE `branch_trainer` (
  `id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `trainer_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `branch_trainer`
--

INSERT INTO `branch_trainer` (`id`, `branch_id`, `trainer_id`) VALUES
(26, 14, 9),
(27, 15, 9),
(28, 17, 9),
(31, 14, 13),
(32, 15, 13);

-- --------------------------------------------------------

--
-- Table structure for table `course`
--

CREATE TABLE `course` (
  `id_course` int(11) NOT NULL,
  `nama_course` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `course`
--

INSERT INTO `course` (`id_course`, `nama_course`) VALUES
(11, 'Product Knowledge'),
(12, 'Leadership'),
(13, 'Communication Skill'),
(15, 'Hunter 350'),
(16, 'Classic 350'),
(17, 'Himalayan Scram 411'),
(18, 'Himalayan 411'),
(19, 'Meteor 350'),
(20, 'Interceptor 650'),
(21, 'Continental GT 650'),
(22, 'Super Meteor 650');

-- --------------------------------------------------------

--
-- Table structure for table `departemen`
--

CREATE TABLE `departemen` (
  `id_departemen` int(11) NOT NULL,
  `nama_departemen` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `departemen`
--

INSERT INTO `departemen` (`id_departemen`, `nama_departemen`) VALUES
(8, 'HRD'),
(9, 'Admin'),
(10, 'Sales');

-- --------------------------------------------------------

--
-- Table structure for table `departemen_course`
--

CREATE TABLE `departemen_course` (
  `id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `departemen_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `departemen_course`
--

INSERT INTO `departemen_course` (`id`, `course_id`, `departemen_id`) VALUES
(24, 13, 9),
(25, 13, 8),
(26, 13, 10),
(30, 11, 9),
(31, 11, 8),
(32, 11, 10),
(33, 12, 8),
(34, 12, 9),
(35, 12, 10),
(36, 15, 10);

-- --------------------------------------------------------

--
-- Table structure for table `groups`
--

CREATE TABLE `groups` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `name` varchar(20) NOT NULL,
  `description` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `groups`
--

INSERT INTO `groups` (`id`, `name`, `description`) VALUES
(1, 'admin', 'Administrator'),
(2, 'Trainer', 'For making and checking Questions. And also conducting examinations'),
(3, 'Karyawan', 'Exam Participants');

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
-- Table structure for table `h_bobot_saw`
--

CREATE TABLE `h_bobot_saw` (
  `id_bobot` int(11) NOT NULL,
  `nama_kriteria` varchar(10) NOT NULL,
  `id_kriteria` int(11) NOT NULL,
  `bobot` float NOT NULL,
  `jenis` enum('Benefit','Cost') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `h_bobot_saw`
--

INSERT INTO `h_bobot_saw` (`id_bobot`, `nama_kriteria`, `id_kriteria`, `bobot`, `jenis`) VALUES
(1, 'C1', 13, 50, 'Benefit'),
(2, 'C2', 14, 20, 'Benefit'),
(3, 'C3', 15, 20, 'Benefit'),
(4, 'C4', 2, 10, 'Cost');

-- --------------------------------------------------------

--
-- Table structure for table `h_saw`
--

CREATE TABLE `h_saw` (
  `id` int(11) NOT NULL,
  `id_karyawan` int(11) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `Preferensi` float NOT NULL,
  `status` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `h_saw`
--

INSERT INTO `h_saw` (`id`, `id_karyawan`, `nama`, `Preferensi`, `status`) VALUES
(1, 7, 'Achmad Farizqi', 53, 'Batal Promosi'),
(2, 8, 'Mohammed Messi', 57.83, 'Batal Promosi'),
(3, 9, 'Cristiano Rojaliooo', 46.67, 'Batal Promosi');

-- --------------------------------------------------------

--
-- Table structure for table `karyawan`
--

CREATE TABLE `karyawan` (
  `id_karyawan` int(11) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `nip` char(20) NOT NULL,
  `email` varchar(254) NOT NULL,
  `jenis_kelamin` enum('M','F') NOT NULL,
  `branch_id` int(11) NOT NULL COMMENT 'kelas&jurusan'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `karyawan`
--

INSERT INTO `karyawan` (`id_karyawan`, `nama`, `nip`, `email`, `jenis_kelamin`, `branch_id`) VALUES
(7, 'Achmad Farizqi', '1319039123', 'farizqi.achmad@mail.com', 'M', 15),
(8, 'Mohammed Messi', '11111111', 'messigoat@mail.com', 'M', 14),
(9, 'Cristiano Rojaliooo', '22222222', 'cr7goat@mail.com', 'M', 15);

-- --------------------------------------------------------

--
-- Table structure for table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` int(11) UNSIGNED NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `login` varchar(100) NOT NULL,
  `time` int(11) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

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

-- --------------------------------------------------------

--
-- Table structure for table `on_job_training`
--

CREATE TABLE `on_job_training` (
  `id` int(11) NOT NULL,
  `karyawan_id` int(11) NOT NULL,
  `periode` int(11) NOT NULL,
  `total_biaya` int(100) NOT NULL,
  `keterangan` varchar(1000) NOT NULL,
  `unit_terjual` int(25) NOT NULL,
  `total_ojt` int(100) NOT NULL,
  `verifikasi` enum('Terverifikasi','Belum Terverifikasi','Ditolak') DEFAULT 'Belum Terverifikasi'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `on_job_training`
--

INSERT INTO `on_job_training` (`id`, `karyawan_id`, `periode`, `total_biaya`, `keterangan`, `unit_terjual`, `total_ojt`, `verifikasi`) VALUES
(1, 9, 9, 100000, '', 2, 50000, 'Terverifikasi'),
(6, 9, 1, 300000, 'Pemanasan', 4, 75000, 'Terverifikasi'),
(8, 9, 2, 300000, 'Terserah', 4, 75000, 'Terverifikasi'),
(9, 9, 10, 500000, 'Omagad', 0, 0, 'Terverifikasi'),
(10, 7, 2, 250000, 'Test', 1, 250000, 'Terverifikasi'),
(12, 7, 4, 2300000, 'Mencoba mengajukan', 0, 0, 'Terverifikasi'),
(13, 9, 12, 300000, 'Ohayoo', 0, 0, 'Terverifikasi'),
(14, 9, 5, 2300000, 'Nyoba input', 0, 0, 'Ditolak'),
(15, 8, 2, 500000, 'Pembuatan Flyer', 3, 166667, 'Terverifikasi');

-- --------------------------------------------------------

--
-- Table structure for table `report_trainer`
--

CREATE TABLE `report_trainer` (
  `id` int(11) NOT NULL,
  `periode_bulan` varchar(11) DEFAULT NULL,
  `periode_semester` int(11) DEFAULT NULL,
  `periode_tahun` int(11) DEFAULT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `nip` int(11) DEFAULT NULL,
  `join_date` date DEFAULT NULL,
  `placement` varchar(100) DEFAULT NULL,
  `jabatan` varchar(100) DEFAULT NULL,
  `sales_manager` varchar(100) DEFAULT NULL,
  `ach_avg` float(11,2) DEFAULT NULL,
  `ach_grade` varchar(5) DEFAULT NULL,
  `ach_final` int(11) NOT NULL,
  `sosmed_practical_account` int(11) NOT NULL,
  `sosmed_practical_grade` varchar(5) NOT NULL,
  `sosmed_practical_final` int(11) NOT NULL,
  `sosmed_teori_score` int(11) NOT NULL,
  `sosmed_teori_grade` varchar(5) NOT NULL,
  `sosmed_teori_final` int(11) NOT NULL,
  `dot_score_test` int(11) NOT NULL,
  `dot_grade` varchar(5) NOT NULL,
  `dot_final` int(11) NOT NULL,
  `dot_freq` int(11) NOT NULL,
  `dot_freq_grade` varchar(5) NOT NULL,
  `dot_freq_final` int(11) NOT NULL,
  `selling_skill_skor` int(11) NOT NULL,
  `selling_skill_grade` varchar(5) NOT NULL,
  `selling_skill_final` int(11) NOT NULL,
  `roleplay_skor` int(11) NOT NULL,
  `roleplay_grade` varchar(5) NOT NULL,
  `roleplay_final` int(11) NOT NULL,
  `final_score` int(11) NOT NULL,
  `final_grade` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `report_trainer`
--

INSERT INTO `report_trainer` (`id`, `periode_bulan`, `periode_semester`, `periode_tahun`, `nama`, `nip`, `join_date`, `placement`, `jabatan`, `sales_manager`, `ach_avg`, `ach_grade`, `ach_final`, `sosmed_practical_account`, `sosmed_practical_grade`, `sosmed_practical_final`, `sosmed_teori_score`, `sosmed_teori_grade`, `sosmed_teori_final`, `dot_score_test`, `dot_grade`, `dot_final`, `dot_freq`, `dot_freq_grade`, `dot_freq_final`, `selling_skill_skor`, `selling_skill_grade`, `selling_skill_final`, `roleplay_skor`, `roleplay_grade`, `roleplay_final`, `final_score`, `final_grade`) VALUES
(11, 'September', 2, 2023, 'Dega Lundy Ramadhan', 619080025, '0000-00-00', 'Antasari', 'sales Force', 'Arrif Facrudin', 3.00, 'B', 450, 60, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 80, 'B', 50, 0, '', 0, 0, ''),
(12, 'September', 2, 2023, 'Arasy Syaftia Baharuddin', 92000209, '0000-00-00', 'Antasari', 'sales Force', 'Arrif Facrudin', 4.00, 'B', 450, 60, 'D', 5, 100, 'A', 75, 0, '', 0, 0, '', 0, 90, 'A', 75, 0, '', 0, 0, ''),
(13, 'September', 2, 2023, 'Putra Triansyah', 92000580, '0000-00-00', 'Antasari', 'sales Force', 'Arrif Facrudin', 5.00, 'A', 600, 70, 'C', 25, 90, 'A', 75, 0, '', 0, 0, '', 0, 90, 'A', 75, 90, 'A', 75, 850, 'B'),
(14, 'September', 2, 2023, 'Andaru Soedary', 217030140, '0000-00-00', 'Antasari', 'sales Force', 'Arrif Facrudin', 4.00, 'B', 450, 40, 'D', 5, 90, 'A', 75, 0, '', 0, 0, '', 0, 90, 'A', 75, 98, 'A', 75, 680, 'D'),
(15, 'September', 2, 2023, 'Imam Barkah', 216110130, '0000-00-00', 'Antasari', 'sales Force', 'Arrif Facrudin', 3.00, 'B', 450, 70, 'C', 25, 90, 'A', 75, 0, '', 0, 0, '', 0, 80, 'B', 50, 90, 'A', 75, 675, 'D'),
(16, 'September', 2, 2023, 'Gamal Tri Cahyo', 92000722, '0000-00-00', 'Antasari', 'sales Force', 'Arrif Facrudin', 2.00, 'C', 300, 40, 'D', 5, 90, 'A', 75, 0, '', 0, 0, '', 0, 80, 'B', 50, 0, '', 0, 0, ''),
(17, 'September', 2, 2023, 'Ario Dipo Prawiro', 92000981, '0000-00-00', 'Antasari', 'sales Force', 'Arrif Facrudin', 3.00, 'B', 450, 50, 'D', 5, 100, 'A', 75, 0, '', 0, 0, '', 0, 80, 'B', 50, 0, '', 0, 0, ''),
(18, 'September', 2, 2023, 'Iwan Ridwan', 920000017, '0000-00-00', 'Antasari', 'sales Force', 'Redy Kurniawan', 4.00, 'B', 450, 60, 'D', 5, 90, 'A', 75, 0, '', 0, 0, '', 0, 80, 'B', 50, 90, 'A', 75, 655, 'D'),
(19, 'September', 2, 2023, 'Iskandar Syah', 92001060, '0000-00-00', 'Antasari', 'sales Force', 'Redy Kurniawan', 2.00, 'C', 300, 50, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 70, 'C', 25, 0, '#N/A', 0, 0, '#N/A'),
(20, 'September', 2, 2023, 'Rian Rachman', 92001386, '0000-00-00', 'Antasari', 'sales Force', 'Redy Kurniawan', 1.00, 'C', 300, 40, 'D', 5, 80, 'B', 50, 0, '', 0, 0, '', 0, 70, 'C', 25, 0, '#N/A', 0, 0, '#N/A'),
(21, 'September', 2, 2023, 'Yusuf Ardhi Purnama', 92001387, '0000-00-00', 'Antasari', 'sales Force', 'Redy Kurniawan', 3.00, 'B', 450, 40, 'D', 5, 90, 'A', 75, 0, '', 0, 0, '', 0, 80, 'B', 50, 0, '#N/A', 0, 0, '#N/A'),
(22, 'September', 2, 2023, 'Larios Jaya Abadi', 92001220, '0000-00-00', 'Antasari', 'sales Force', 'Redy Kurniawan', 1.00, 'C', 300, 60, 'D', 5, 70, 'C', 25, 0, '', 0, 0, '', 0, 80, 'B', 50, 76, 'C', 25, 405, 'E'),
(23, 'September', 2, 2023, 'Okie Nurcahyo', 92001130, '0000-00-00', 'Antasari', 'sales Force', 'Galih Paratiawan', 3.00, 'B', 450, 30, 'D', 5, 100, 'A', 75, 0, '', 0, 0, '', 0, 80, 'B', 50, 80, 'C', 25, 605, 'D'),
(24, 'September', 2, 2023, 'Syahfian Noor', 92001167, '0000-00-00', 'Antasari', 'sales Force', 'Galih Paratiawan', 1.00, 'C', 300, 50, 'D', 5, 90, 'A', 75, 0, '', 0, 0, '', 0, 70, 'C', 25, 0, '#N/A', 0, 0, '#N/A'),
(25, 'September', 2, 2023, 'Yusup Sri Wahyudi', 92001219, '0000-00-00', 'Antasari', 'sales Force', 'Galih Paratiawan', 1.00, 'C', 300, 80, 'B', 50, 80, 'B', 50, 0, '', 0, 0, '', 0, 80, 'B', 50, 0, '#N/A', 0, 0, '#N/A'),
(26, 'September', 2, 2023, 'Prasetio Kurniawan Wibowo', 92001267, '0000-00-00', 'Antasari', 'sales Force', 'Galih Paratiawan', 5.00, 'A', 600, 40, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 90, 'A', 75, 78, 'C', 25, 710, 'C'),
(27, 'September', 2, 2023, 'Ghani', 0, '0000-00-00', 'Antasari', 'sales Force', 'Galih Paratiawan', 0.00, '#N/A', 0, 0, '#N/A', 0, 0, '#N/A', 0, 0, '', 0, 0, '', 0, 80, 'B', 50, 0, '#N/A', 0, 0, '#N/A'),
(28, 'September', 2, 2023, 'Eko Fredy Setiawan', 11110404, '0000-00-00', 'Depok', 'sales Force', 'Sunarso Biantoro', 3.00, 'B', 450, 0, 'D', 5, 100, 'A', 75, 0, '', 0, 0, '', 0, 90, 'A', 75, 0, '#N/A', 0, 0, '#N/A'),
(29, 'September', 2, 2023, 'Wawan Firmansyah', 17011574, '0000-00-00', 'Depok', 'sales Force', 'Sunarso Biantoro', 5.00, 'A', 600, 70, 'C', 25, 90, 'A', 75, 0, '', 0, 0, '', 0, 90, 'A', 75, 0, '#N/A', 0, 0, '#N/A'),
(30, 'September', 2, 2023, 'Moh. Muzakir', 92000563, '0000-00-00', 'Depok', 'sales Force', 'Sunarso Biantoro', 2.00, 'C', 300, 50, 'D', 5, 70, 'C', 25, 0, '', 0, 0, '', 0, 80, 'B', 50, 0, '#N/A', 0, 0, '#N/A'),
(31, 'September', 2, 2023, 'Haykal Rizky Aprillio', 92000598, '0000-00-00', 'Depok', 'sales Force', 'Sunarso Biantoro', 1.00, 'C', 300, 50, 'D', 5, 80, 'B', 50, 0, '', 0, 0, '', 0, 70, 'C', 25, 0, '#N/A', 0, 0, '#N/A'),
(32, 'September', 2, 2023, 'Faozah', 92000982, '0000-00-00', 'Depok', 'sales Force', 'Sunarso Biantoro', 1.00, 'C', 300, 30, 'D', 5, 100, 'A', 75, 0, '', 0, 0, '', 0, 60, 'D', 0, 0, '#N/A', 0, 0, '#N/A'),
(33, 'September', 2, 2023, 'Nanda Pranata', 92001275, '0000-00-00', 'Depok', 'sales Force', 'Sunarso Biantoro', 1.00, 'C', 300, 50, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 70, 'C', 25, 0, '#N/A', 0, 0, '#N/A'),
(34, 'September', 2, 2023, 'Nadya Surya Winata', 92000984, '0000-00-00', 'Bintaro', 'sales Force', 'Ambar Retno Widyawati', 4.00, 'B', 450, 60, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 90, 'A', 75, 0, '#N/A', 0, 0, '#N/A'),
(35, 'September', 2, 2023, 'Duwi Nurani Sari', 92001378, '0000-00-00', 'Bintaro', 'sales Force', 'Ambar Retno Widyawati', 1.00, 'C', 300, 40, 'D', 5, 90, 'A', 75, 0, '', 0, 0, '', 0, 70, 'C', 25, 0, '#N/A', 0, 0, '#N/A'),
(36, 'September', 2, 2023, 'Devan', 0, '0000-00-00', 'Bintaro', 'sales Force', 'Ambar Retno Widyawati', 0.00, '#N/A', 0, 0, '#N/A', 0, 0, '#N/A', 0, 0, '', 0, 0, '', 0, 80, 'B', 50, 0, '#N/A', 0, 0, '#N/A'),
(37, 'September', 2, 2023, 'Irfan Gilbert', 0, '0000-00-00', '', 'sales Force', 'Roy Hasiholan Sitompul', 0.00, '#N/A', 0, 0, '#N/A', 0, 0, '#N/A', 0, 0, '', 0, 0, '', 0, 0, 'D', 0, 0, '#N/A', 0, 0, '#N/A'),
(38, 'September', 2, 2023, 'Runi Nuraeni', 92000822, '0000-00-00', 'Bandung', 'sales Force', 'Bina Kurniawan', 0.00, 'D', 150, 50, 'D', 5, 70, 'C', 25, 0, '', 0, 0, '', 0, 80, 'B', 50, 72, 'C', 25, 255, 'E'),
(39, 'September', 2, 2023, 'Aji Cahyadi', 92000852, '0000-00-00', 'Bandung', 'sales Force', 'Bina Kurniawan', 1.00, 'C', 300, 50, 'D', 5, 70, 'C', 25, 0, '', 0, 0, '', 0, 70, 'C', 25, 84, 'B', 50, 405, 'E'),
(40, 'September', 2, 2023, 'Gani Nugraha', 92000870, '0000-00-00', 'Bandung', 'sales Force', 'Bina Kurniawan', 1.00, 'C', 300, 40, 'D', 5, 60, 'D', 5, 0, '', 0, 0, '', 0, 60, 'D', 0, 77, 'C', 25, 335, 'E'),
(41, 'September', 2, 2023, 'Acep Tedi Kurnia', 92001085, '0000-00-00', 'Bandung', 'sales Force', 'Bina Kurniawan', 1.00, 'C', 300, 70, 'C', 25, 80, 'B', 50, 0, '', 0, 0, '', 0, 100, 'A', 75, 83, 'B', 50, 500, 'E'),
(42, 'September', 2, 2023, 'Gugun wiguna', 0, '0000-00-00', 'Bandung', 'sales Force', 'Bina Kurniawan', 1.00, 'C', 300, 50, 'D', 5, 70, 'C', 25, 0, '', 0, 0, '', 0, 80, 'B', 50, 83, 'B', 50, 430, 'E'),
(43, 'September', 2, 2023, 'Farian Fadly', 92001223, '0000-00-00', 'Bandung', 'sales Force', 'Bina Kurniawan', 1.00, 'C', 300, 50, 'D', 5, 90, 'A', 75, 0, '', 0, 0, '', 0, 70, 'C', 25, 77, 'C', 25, 430, 'E'),
(44, 'September', 2, 2023, 'Iqbal Maulana', 92000853, '0000-00-00', 'Bandung', 'sales Force', 'Aminullah', 2.00, 'C', 300, 60, 'D', 5, 50, 'D', 5, 0, '', 0, 0, '', 0, 70, 'C', 25, 59, 'D', 5, 340, 'E'),
(45, 'September', 2, 2023, 'Syifa Dwi Putri Ramdani', 92001192, '0000-00-00', 'Bandung', 'sales Force', 'Aminullah', 0.00, 'E', 0, 0, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 0, 'D', 0, 0, '#N/A', 0, 0, '#N/A'),
(46, 'September', 2, 2023, 'Indra Permana', 92001233, '0000-00-00', 'Bandung', 'sales Force', 'Aminullah', 1.00, 'C', 300, 70, 'C', 25, 60, 'D', 5, 0, '', 0, 0, '', 0, 70, 'C', 25, 79, 'C', 25, 380, 'E'),
(47, 'September', 2, 2023, 'Anwar', 92001348, '0000-00-00', 'Bandung', 'sales Force', 'Aminullah', 2.00, 'C', 300, 70, 'C', 25, 60, 'D', 5, 0, '', 0, 0, '', 0, 90, 'A', 75, 84, 'B', 50, 455, 'E'),
(48, 'September', 2, 2023, 'Juan Fahira Januar Riyadi', 0, '0000-00-00', 'Bandung', 'sales Force', 'Aminullah', 0.00, '#N/A', 0, 70, 'C', 25, 80, 'B', 50, 0, '', 0, 0, '', 0, 80, 'B', 50, 86, 'B', 50, 0, '#N/A'),
(49, 'September', 2, 2023, 'Ramdhan Tri Putra', 0, '0000-00-00', 'Bandung', 'sales Force', 'Aminullah', 0.00, 'D', 150, 0, 'D', 5, 80, 'B', 50, 0, '', 0, 0, '', 0, 100, 'A', 75, 86, 'B', 50, 330, 'E'),
(50, 'September', 2, 2023, 'Rafael Donnic K', 92001025, '0000-00-00', 'Surabaya', 'sales Force', 'Carlo John', 5.00, 'A', 600, 70, 'C', 25, 0, 'D', 5, 0, '', 0, 0, '', 0, 0, '', 0, 0, '#N/A', 0, 0, '#N/A'),
(51, 'September', 2, 2023, 'Setiyo Rachwanto', 92001204, '0000-00-00', 'Surabaya', 'sales Force', 'Carlo John', 0.00, 'E', 0, 40, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 0, '', 0, 0, '#N/A', 0, 0, '#N/A'),
(52, 'September', 2, 2023, 'Anandra Aulia Akbar', 92001291, '0000-00-00', 'Surabaya', 'sales Force', 'Carlo John', 1.00, 'C', 300, 40, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 0, '', 0, 0, '#N/A', 0, 0, '#N/A'),
(53, 'September', 2, 2023, 'Kevin', 92001266, '0000-00-00', 'Surabaya', 'sales Force', 'Carlo John', 0.00, 'E', 0, 20, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 0, '', 0, 0, '#N/A', 0, 0, '#N/A'),
(54, 'September', 2, 2023, 'Abigail Jans Mien', 92001285, '0000-00-00', 'Surabaya', 'sales Force', 'Carlo John', 1.00, 'C', 300, 40, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 0, '', 0, 0, '#N/A', 0, 0, '#N/A'),
(55, 'September', 2, 2023, 'Eldo Ade Pratikta', 92001278, '0000-00-00', 'Surabaya', 'sales Force', 'Carlo John', 1.00, 'C', 300, 20, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 0, '', 0, 0, '#N/A', 0, 0, '#N/A'),
(56, 'September', 2, 2023, 'Ivendro Ezra', 92001416, '0000-00-00', 'Surabaya', 'sales Force', 'Carlo John', 1.00, 'C', 300, 30, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 0, '', 0, 0, '#N/A', 0, 0, '#N/A'),
(57, 'September', 2, 2023, 'I Made Sandi Dharmawan', 92001289, '0000-00-00', 'Bali', 'sales Force', 'Patrick R. Sampetoding', 1.00, 'C', 300, 30, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 0, '', 0, 0, '#N/A', 0, 0, '#N/A'),
(58, 'September', 2, 2023, 'Agung Pramartha', 92001310, '0000-00-00', 'Bali', 'sales Force', 'Patrick R. Sampetoding', 2.00, 'C', 300, 60, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 0, '', 0, 0, '#N/A', 0, 0, '#N/A'),
(59, 'September', 2, 2023, 'Gitit Nofrinda Rainhard', 92001313, '0000-00-00', 'Bali', 'sales Force', 'Patrick R. Sampetoding', 1.00, 'C', 300, 50, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 0, '', 0, 0, '#N/A', 0, 0, '#N/A'),
(60, 'September', 2, 2023, 'Reynaldo Jeremia Grestika', 92001354, '0000-00-00', 'Bali', 'sales Force', 'Patrick R. Sampetoding', 1.00, 'C', 300, 0, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 0, '', 0, 0, '#N/A', 0, 0, '#N/A');

-- --------------------------------------------------------

--
-- Table structure for table `tb_soal`
--

CREATE TABLE `tb_soal` (
  `id_soal` int(11) NOT NULL,
  `trainer_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `bobot` int(11) NOT NULL,
  `file` varchar(255) NOT NULL,
  `tipe_file` varchar(50) NOT NULL,
  `soal` longtext NOT NULL,
  `opsi_a` longtext NOT NULL,
  `opsi_b` longtext NOT NULL,
  `opsi_c` longtext NOT NULL,
  `opsi_d` longtext NOT NULL,
  `opsi_e` longtext NOT NULL,
  `file_a` varchar(255) NOT NULL,
  `file_b` varchar(255) NOT NULL,
  `file_c` varchar(255) NOT NULL,
  `file_d` varchar(255) NOT NULL,
  `file_e` varchar(255) NOT NULL,
  `jawaban` varchar(5) NOT NULL,
  `created_on` int(11) NOT NULL,
  `updated_on` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `tb_soal`
--

INSERT INTO `tb_soal` (`id_soal`, `trainer_id`, `course_id`, `bobot`, `file`, `tipe_file`, `soal`, `opsi_a`, `opsi_b`, `opsi_c`, `opsi_d`, `opsi_e`, `file_a`, `file_b`, `file_c`, `file_d`, `file_e`, `jawaban`, `created_on`, `updated_on`) VALUES
(37, 13, 15, 10, '', '', '<p><span id=\"docs-internal-guid-0873bf70-7fff-ab99-7246-9e99d400cd22\"><span xss=removed>Manakah Spesifikasi Mesin Honter 350 yang benar?</span></span><br></p>', '<p><span id=\"docs-internal-guid-e5dbea9d-7fff-dc0a-444e-0f7b490b4c0b\"><span xss=removed>Air Cooled, 4 Langkah, Single Cylinder with DOHC</span></span><br></p>', '<p><span id=\"docs-internal-guid-4605239f-7fff-f9d0-8f79-7b88731de3d0\"><span xss=removed>Oil Cooled, 4 Langkah, Single Cylinder with SOHC</span></span><br></p>', '<p><span id=\"docs-internal-guid-2cb90806-7fff-1b9f-0a25-a7d9851cb39d\"><span xss=removed>Air-Oil Cooled, 4 Langkah, Single Cylinder with SOHC</span></span><br></p>', '<p><span id=\"docs-internal-guid-e175e515-7fff-7b4f-c084-962cd7549aec\"><span xss=removed>Air-Oil Cooled, 4 Langkah, Single Cylinder with DOHC</span></span><br></p>', '<p><span id=\"docs-internal-guid-98606051-7fff-a1e8-9a75-40b027b67051\"><span xss=removed>Air-Oil Cooled, 2 Langkah, double Cylinder with SOHC</span></span><br></p>', '', '', '', '', '', 'C', 1696577342, 1696577383),
(38, 13, 15, 10, '', '', '<p><span id=\"docs-internal-guid-9f39c2df-7fff-ad73-5b7c-380980368b85\"><span xss=removed>Berpakah Dimensi Ukuran ban Depan Motor Hunter 350 </span></span><br></p>', '<p><span id=\"docs-internal-guid-37a8af1b-7fff-e419-0b44-94b16fe8ce25\"><span xss=removed>110/70 x 17\"</span></span><br></p>', '<p><span id=\"docs-internal-guid-6b928790-7fff-1474-236d-070f53e6e14a\"><span xss=removed>110/80 x 16\"</span></span><br></p>', '<p><span id=\"docs-internal-guid-903f6284-7fff-2c5c-dfa3-010efd81435f\"><span xss=removed>110/60 x 18</span></span><br></p>', '<p><span id=\"docs-internal-guid-72379d44-7fff-52db-01a4-dfeeb5cebf42\"><span xss=removed>110/70 x 15\"</span></span><br></p>', '<p><span id=\"docs-internal-guid-3dba06a4-7fff-738b-dbb5-0bd366aae7eb\"><span xss=removed>110/60 x 17\"</span></span><br></p>', '', '', '', '', '', 'A', 1696577528, 1696577528),
(39, 13, 15, 10, '', '', '<p><span id=\"docs-internal-guid-a649ec0f-7fff-e4fd-5c06-c21ea4e9a557\"><span xss=removed>Berpakah Dimensi Ukuran ban belakang Motor Hunter 350 </span></span><br></p>', '<p><span id=\"docs-internal-guid-2fbf95e0-7fff-1db3-5d44-4d5460e6b12c\"><span xss=removed>160/70 x 17\" </span></span><br></p>', '<p><span id=\"docs-internal-guid-dde40ade-7fff-38d2-21d4-9620cdc9f933\"><span xss=removed>150/70 x 18\" </span></span><br></p>', '<p><span id=\"docs-internal-guid-25e2b535-7fff-5a37-1e86-dddc9af8f572\"><span xss=removed>140/70 x 17\" </span></span><br></p>', '<p><span id=\"docs-internal-guid-809f2b3e-7fff-7370-e9fe-62721a6dfbd2\"><span xss=removed>120/70 x 15\" </span></span><br></p>', '<p><span id=\"docs-internal-guid-b2c4d193-7fff-99ef-c9d1-4ae6a656b356\"><span xss=removed>140/70 x 17\"</span></span><br></p>', '', '', '', '', '', 'E', 1696577605, 1696577605),
(40, 13, 15, 10, '', '', '<p><span id=\"docs-internal-guid-ba81eae7-7fff-250e-d0e6-c9bb031d2006\"><span xss=removed>Casis dengan mode hapa yang digunakan pada Motor Hunter 350</span></span><br></p>', '<p><span id=\"docs-internal-guid-491f0b92-7fff-58e8-d0e5-70471231aa6f\"><span xss=removed>Turbo Downtube Spine Frame</span></span><br></p>', '<p><span id=\"docs-internal-guid-55c39b9b-7fff-7471-ac8f-e6d81afe53bf\"><span xss=removed>Triple Downtube Spine Frame</span></span><br></p>', '<p><span id=\"docs-internal-guid-7df9fb1e-7fff-9702-e1cc-192863c8b1e4\"><span xss=removed>Single Downtube Spine Frame</span></span><br></p>', '<p><span id=\"docs-internal-guid-089b6369-7fff-b84d-959c-36126b068b35\"><span xss=removed>Twin Downtube special Frame</span></span><br></p>', '<p><span id=\"docs-internal-guid-f7e941b3-7fff-d1ae-f09d-561a6d4bb630\"><span xss=removed>Twin Downtube Spine Frame</span></span><br></p>', '', '', '', '', '', 'E', 1696577693, 1696577693),
(41, 13, 15, 10, '', '', '<p><span id=\"docs-internal-guid-152274d2-7fff-5b3c-95a9-688a7c8ec0b1\"><span xss=removed>Berapakah ukuran tangka full dari hunter 350</span></span><br></p>', '<p><span id=\"docs-internal-guid-606279d5-7fff-9181-8b6b-32610660289a\"><span xss=removed>12,5 Liter</span></span><br></p>', '<p><span id=\"docs-internal-guid-e619d60d-7fff-b517-74c8-830e561edc8e\"><span xss=removed>13 Liter</span></span><br></p>', '<p><span id=\"docs-internal-guid-3d9d435d-7fff-f637-7080-b81f72201a3a\"><span xss=removed>13,5 Liter</span></span><br></p>', '<p><span id=\"docs-internal-guid-232d3b91-7fff-200d-181a-4f83b934c65f\"><span xss=removed>12 Liter</span></span><br></p>', '<p><span id=\"docs-internal-guid-a6449b15-7fff-4181-0395-a0a12c365d91\"><span xss=removed>14 Liter</span></span><br></p>', '', '', '', '', '', 'B', 1696577777, 1696577777),
(42, 13, 15, 10, '', '', '<p><span id=\"docs-internal-guid-18b53351-7fff-81dd-4787-eb01f7c60e19\"><span xss=removed>Berapa Output Tenaga yang dikluarkan dari mesin 350 cc ppada motor Hunter</span></span><br></p>', '<p><span id=\"docs-internal-guid-4231f81f-7fff-a643-f1ed-6644387dee1e\"><span xss=removed>20,5 Bhp @ 6100 rpm Maks. Torsi: 27 Nm @ 4500 rpm </span></span><br></p>', '<p><span id=\"docs-internal-guid-2511ac22-7fff-c0ca-fc43-cdb02652113b\"><span xss=removed>20,2 Bhp @ 6000 rpm Maks. Torsi: 27 Nm @ 4500 rpm </span></span><br></p>', '<p><span id=\"docs-internal-guid-2f253b2d-7fff-eabc-22f7-60320387a91a\"><span xss=removed>20  Bhp @ 6100 rpm Maks. Torsi: 27 Nm @ 4500 rpm </span></span><br></p>', '<p><span id=\"docs-internal-guid-e946720d-7fff-0c42-42bf-02e3672109ef\"><span xss=removed>20,2 Bhp @ 6100 rpm Maks. Torsi: 27 Nm @ 4500 rpm</span></span><br></p>', '<p><span id=\"docs-internal-guid-d9adccee-7fff-4451-ffdc-b4c9370ae30f\"><span xss=removed>20,2 Bhp @ 6100 rpm Maks. Torsi: 28 Nm @ 4500 rpm</span></span><br></p>', '', '', '', '', '', 'D', 1696577905, 1696577905),
(43, 13, 15, 10, '', '', '<p><span id=\"docs-internal-guid-d6338781-7fff-a164-f3df-e8b7facf2434\"><span xss=removed>Fork Gaiters, merupakan salah satu fitur pada motor Hunter 350. Apakah Fungsi dari fitur tersebut</span></span><br></p>', '<p><span id=\"docs-internal-guid-fced2f71-7fff-bb5c-6523-797bea162604\"><span xss=removed>Melindungi sil minyak dengan melindungi area garpu yang terbuka</span></span><br></p>', '<p><span id=\"docs-internal-guid-056d21c5-7fff-0741-f808-4de7b71e8a9d\"><span xss=removed>Melindungi Suspensi depan agar tidak terkena sinar matahari langsung</span></span><br></p>', '<p><span id=\"docs-internal-guid-777042a5-7fff-2dec-b1e2-f01540210e1f\"><span xss=removed>Melindungi sil minyak dengan melindungi area yang tertutup</span></span><br></p>', '<p><span id=\"docs-internal-guid-2ac47bc4-7fff-4809-eece-aa664f365595\"><span xss=removed>Melindungi cakram depan kendaraan</span></span><br></p>', '<p><span id=\"docs-internal-guid-277abcd7-7fff-7895-a145-54c42a401e7b\"><span xss=removed>Melindungi frame kendaraan agar tidak terkena benda asing</span></span><br></p>', '', '', '', '', '', 'A', 1696577988, 1696577988),
(44, 13, 15, 10, '', '', '<ol><li>Tampilan digital dengan indikasi Speedometer </li><li>Speedo analog dengan motor stepper dan z Tipe pointer </li><li>Round segmented floating LCD </li><li>8 - LED based tell tales </li><li> Dua varian kmph dan mph </li><li> Fitur tampilan - a) Odometer b) Trip A dan Trip B c) Trip F d) Grafik balok bahan bakar e) Indikasi roda gigi (melalui GPS) f) Mode ECO g) Pengingat Layanan h) Jam<br><br><span id=\"docs-internal-guid-cc0dd382-7fff-de4f-3141-a98db7cdb477\"><span xss=removed>Informasi apasajakah yang tersedia pada meter cluster Hunter 350 .</span></span><br></li></ol>', '<p><span id=\"docs-internal-guid-dd315242-7fff-0935-103a-57fd510b2a79\"><span xss=removed>1,2,3,4,6</span></span><br></p>', '<p><span id=\"docs-internal-guid-3510d4c0-7fff-2f98-a7f8-be91f032b250\"><span xss=removed>1,2,4,5,6</span></span><br></p>', '<p><span id=\"docs-internal-guid-4c7f238d-7fff-4aa6-4cdd-a82d83908ebd\"><span xss=removed>1,2,3,4,5,6</span></span><br></p>', '<p><span id=\"docs-internal-guid-c0df0c49-7fff-76bc-b9fc-ce8fa7c60e17\"><span xss=removed>1,3,4,5,6</span></span><br></p>', '<p><span id=\"docs-internal-guid-a04e4b54-7fff-9aa0-4f36-d3a766552084\"><span xss=removed>2,3,4,5,6</span></span><br></p>', '', '', '', '', '', 'C', 1696578129, 1696578129),
(45, 13, 15, 10, '', '', '<p><span id=\"docs-internal-guid-82168b95-7fff-f3a2-08be-11b5f50b02e4\"><span xss=removed>Untuk mendapatkan jarak tempuh optimal dengan informasi tentang roda gigi aktif saat ini, Royal Enfield telah memperkenalkan</span></span><br></p>', '<p><span id=\"docs-internal-guid-c87ca4b2-7fff-2126-e80a-78603fd7144d\"><span xss=removed>Gear Position Sensor</span></span><br></p>', '<p><span id=\"docs-internal-guid-6632b185-7fff-4b39-7c79-7d9a1b9f598d\"><span xss=removed>Gear Indikator</span></span><br></p>', '<p><span id=\"docs-internal-guid-63b7c698-7fff-69b5-b5c3-a90a2f3292c0\"><span xss=removed>Gear Performance</span></span><br></p>', '<p><span id=\"docs-internal-guid-3133bf04-7fff-7aa9-d3a0-1d23b212a09e\"><span xss=removed>Gear Oil</span></span><br></p>', '<p><span id=\"docs-internal-guid-9a90a720-7fff-8d73-4236-2e7d8885c468\"><span xss=removed>Gear Switch Control</span></span><br></p>', '', '', '', '', '', 'A', 1696578186, 1696578186),
(46, 13, 15, 10, '', '', '<p><span id=\"docs-internal-guid-df5ba95e-7fff-cb7b-3173-f7ce521f32de\"><span xss=removed>Ada Berpakah Variant Warna Pada Hunter 350</span></span><br></p>', '<p>9</p>', '<p>5</p>', '<p>6</p>', '<p><span id=\"docs-internal-guid-3ca3c56a-7fff-8ff0-bb08-0b6c47456bca\"><span xss=removed>7</span></span><br></p>', '<p>8</p>', '', '', '', '', '', 'C', 1696578268, 1696578268);

-- --------------------------------------------------------

--
-- Table structure for table `trainer`
--

CREATE TABLE `trainer` (
  `id_trainer` int(11) NOT NULL,
  `nip` char(12) NOT NULL,
  `nama_trainer` varchar(50) NOT NULL,
  `email` varchar(254) NOT NULL,
  `course_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `trainer`
--

INSERT INTO `trainer` (`id_trainer`, `nip`, `nama_trainer`, `email`, `course_id`) VALUES
(9, '123456789', 'Riki', 'Riki231@mail.com', 13),
(13, '519011977', 'Ricky Arpanta Surbakti', 'trainer@nusantara-group.com', 15);

--
-- Triggers `trainer`
--
DELIMITER $$
CREATE TRIGGER `edit_user_dosen` BEFORE UPDATE ON `trainer` FOR EACH ROW UPDATE `users` SET `email` = NEW.email, `username` = NEW.nip WHERE `users`.`username` = OLD.nip
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `hapus_user_dosen` BEFORE DELETE ON `trainer` FOR EACH ROW DELETE FROM `users` WHERE `users`.`username` = OLD.nip
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) UNSIGNED NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `password` text NOT NULL,
  `email` varchar(254) DEFAULT NULL,
  `activation_selector` varchar(255) DEFAULT NULL,
  `activation_code` varchar(255) DEFAULT NULL,
  `forgotten_password_selector` varchar(255) DEFAULT NULL,
  `forgotten_password_code` varchar(255) DEFAULT NULL,
  `forgotten_password_time` int(11) UNSIGNED DEFAULT NULL,
  `remember_selector` varchar(255) DEFAULT NULL,
  `remember_code` varchar(255) DEFAULT NULL,
  `created_on` int(11) UNSIGNED NOT NULL,
  `last_login` int(11) UNSIGNED DEFAULT NULL,
  `active` tinyint(1) UNSIGNED DEFAULT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `company` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `ip_address`, `username`, `password`, `email`, `activation_selector`, `activation_code`, `forgotten_password_selector`, `forgotten_password_code`, `forgotten_password_time`, `remember_selector`, `remember_code`, `created_on`, `last_login`, `active`, `first_name`, `last_name`, `company`, `phone`) VALUES
(1, '127.0.0.1', 'Administrator', '$2y$12$aTsgXcSk5/tRvKSd43pSDecnk7A7ct/Gkb5Kr3d83vsDIq95U0aCO', 'admin@mail.com', NULL, '', NULL, NULL, NULL, NULL, NULL, 1268889823, 1696821114, 1, 'Paijo', 'Tampan', 'ADMIN', '0'),
(19, '::1', '123456789', '$2y$10$vlL5QNGf7YURCxntjxo.ce/Ypm9NQSzKHBV9ddU4UT6WRgweO7mDq', 'Riki231@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1686374216, 1696219397, 1, 'Riki', 'Trainer', NULL, NULL),
(21, '::1', '1319039123', '$2y$10$MuKxhULUwQutOlLJsMJvqe6ViGOIZAnBAIz93EQ3.zoafa20gEc2a', 'farizqi.achmad@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1686375195, 1696578543, 1, 'Achmad', 'Farizqi', NULL, NULL),
(22, '::1', '11111111', '$2y$10$jzSJz/ESRXlMSvQB4mMclefeK57r3rQJZxRnDA5v8H79OFTdOLl2e', 'messigoat@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1687254256, 1696392833, 1, 'Mohammed', 'Messi', NULL, NULL),
(23, '::1', '22222222', '$2y$10$Gr3AeDqg.npA9orLvkO21etOI0Q/gXk4rZN58Nb8AK1MHfclmTCYe', 'cr7goat@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1687254260, 1696576727, 1, 'Cristiano', 'Rojali', NULL, NULL),
(27, '::1', '12312312', '$2y$10$CFTJqK94wzHknuynccdEe.0ozJHvEWgZBGmG6uGFkNo9zkUMC77aq', 'Naldasu@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1692187248, NULL, 1, 'Rinaldo', 'Oktriando', NULL, NULL),
(29, '::1', '519011977', '$2y$10$elN3zlYGSfWHXdqElLPIbun7ibokrNr21alTR7Rr8Pyltv5sxnGSq', 'trainer@nusantara-group.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1696577013, 1696578322, 1, 'Ricky', 'Surbakti', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users_groups`
--

CREATE TABLE `users_groups` (
  `id` int(11) UNSIGNED NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `group_id` mediumint(8) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `users_groups`
--

INSERT INTO `users_groups` (`id`, `user_id`, `group_id`) VALUES
(3, 1, 1),
(16, 14, 2),
(18, 16, 3),
(21, 19, 2),
(23, 21, 3),
(24, 22, 3),
(25, 23, 3),
(26, 24, 2),
(28, 26, 2),
(29, 27, 3),
(31, 29, 2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `branch`
--
ALTER TABLE `branch`
  ADD PRIMARY KEY (`id_branch`),
  ADD KEY `jurusan_id` (`departemen_id`);

--
-- Indexes for table `branch_trainer`
--
ALTER TABLE `branch_trainer`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kelas_id` (`branch_id`),
  ADD KEY `dosen_id` (`trainer_id`);

--
-- Indexes for table `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`id_course`);

--
-- Indexes for table `departemen`
--
ALTER TABLE `departemen`
  ADD PRIMARY KEY (`id_departemen`);

--
-- Indexes for table `departemen_course`
--
ALTER TABLE `departemen_course`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jurusan_id` (`departemen_id`),
  ADD KEY `matkul_id` (`course_id`);

--
-- Indexes for table `groups`
--
ALTER TABLE `groups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `h_assessment`
--
ALTER TABLE `h_assessment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ujian_id` (`assessment_id`),
  ADD KEY `mahasiswa_id` (`karyawan_id`);

--
-- Indexes for table `h_saw`
--
ALTER TABLE `h_saw`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nama_karyawan` (`id_karyawan`);

--
-- Indexes for table `karyawan`
--
ALTER TABLE `karyawan`
  ADD PRIMARY KEY (`id_karyawan`),
  ADD UNIQUE KEY `nim` (`nip`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `kelas_id` (`branch_id`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `m_assessment`
--
ALTER TABLE `m_assessment`
  ADD PRIMARY KEY (`id_assessment`),
  ADD KEY `matkul_id` (`course_id`),
  ADD KEY `dosen_id` (`trainer_id`);

--
-- Indexes for table `on_job_training`
--
ALTER TABLE `on_job_training`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `report_trainer`
--
ALTER TABLE `report_trainer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_soal`
--
ALTER TABLE `tb_soal`
  ADD PRIMARY KEY (`id_soal`),
  ADD KEY `matkul_id` (`course_id`),
  ADD KEY `dosen_id` (`trainer_id`);

--
-- Indexes for table `trainer`
--
ALTER TABLE `trainer`
  ADD PRIMARY KEY (`id_trainer`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `nip` (`nip`),
  ADD KEY `matkul_id` (`course_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uc_activation_selector` (`activation_selector`),
  ADD UNIQUE KEY `uc_forgotten_password_selector` (`forgotten_password_selector`),
  ADD UNIQUE KEY `uc_remember_selector` (`remember_selector`),
  ADD UNIQUE KEY `uc_email` (`email`) USING BTREE;

--
-- Indexes for table `users_groups`
--
ALTER TABLE `users_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uc_users_groups` (`user_id`,`group_id`),
  ADD KEY `fk_users_groups_users1_idx` (`user_id`),
  ADD KEY `fk_users_groups_groups1_idx` (`group_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `branch`
--
ALTER TABLE `branch`
  MODIFY `id_branch` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `branch_trainer`
--
ALTER TABLE `branch_trainer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `course`
--
ALTER TABLE `course`
  MODIFY `id_course` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `departemen`
--
ALTER TABLE `departemen`
  MODIFY `id_departemen` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `departemen_course`
--
ALTER TABLE `departemen_course`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `groups`
--
ALTER TABLE `groups`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `h_assessment`
--
ALTER TABLE `h_assessment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `h_saw`
--
ALTER TABLE `h_saw`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `karyawan`
--
ALTER TABLE `karyawan`
  MODIFY `id_karyawan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `m_assessment`
--
ALTER TABLE `m_assessment`
  MODIFY `id_assessment` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `on_job_training`
--
ALTER TABLE `on_job_training`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `report_trainer`
--
ALTER TABLE `report_trainer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `tb_soal`
--
ALTER TABLE `tb_soal`
  MODIFY `id_soal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `trainer`
--
ALTER TABLE `trainer`
  MODIFY `id_trainer` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `users_groups`
--
ALTER TABLE `users_groups`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `branch_trainer`
--
ALTER TABLE `branch_trainer`
  ADD CONSTRAINT `branch_trainer_ibfk_1` FOREIGN KEY (`trainer_id`) REFERENCES `trainer` (`id_trainer`) ON DELETE CASCADE,
  ADD CONSTRAINT `branch_trainer_ibfk_2` FOREIGN KEY (`branch_id`) REFERENCES `branch` (`id_branch`) ON DELETE CASCADE;

--
-- Constraints for table `departemen_course`
--
ALTER TABLE `departemen_course`
  ADD CONSTRAINT `departemen_course_ibfk_1` FOREIGN KEY (`departemen_id`) REFERENCES `departemen` (`id_departemen`) ON DELETE CASCADE,
  ADD CONSTRAINT `departemen_course_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `course` (`id_course`) ON DELETE CASCADE;

--
-- Constraints for table `h_assessment`
--
ALTER TABLE `h_assessment`
  ADD CONSTRAINT `h_assessment_ibfk_1` FOREIGN KEY (`assessment_id`) REFERENCES `m_assessment` (`id_assessment`) ON DELETE CASCADE,
  ADD CONSTRAINT `h_assessment_ibfk_2` FOREIGN KEY (`karyawan_id`) REFERENCES `karyawan` (`id_karyawan`) ON DELETE CASCADE;

--
-- Constraints for table `h_saw`
--
ALTER TABLE `h_saw`
  ADD CONSTRAINT `Ambil_mahasisswa` FOREIGN KEY (`id_karyawan`) REFERENCES `karyawan` (`id_karyawan`);

--
-- Constraints for table `m_assessment`
--
ALTER TABLE `m_assessment`
  ADD CONSTRAINT `m_assessment_ibfk_1` FOREIGN KEY (`trainer_id`) REFERENCES `trainer` (`id_trainer`) ON DELETE CASCADE,
  ADD CONSTRAINT `m_assessment_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `course` (`id_course`) ON DELETE CASCADE;

--
-- Constraints for table `trainer`
--
ALTER TABLE `trainer`
  ADD CONSTRAINT `trainer_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `course` (`id_course`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
