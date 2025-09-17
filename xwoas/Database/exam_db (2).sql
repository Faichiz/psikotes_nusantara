-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 04, 2023 at 05:29 AM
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
(28, 17, 9);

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
(13, 'Communication Skill');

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
(35, 12, 10);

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
(20, 16, 9, '34,31,35', '34:A:N,31:A:N,35:A:N', 1, '33.00', '700.00', '2023-08-16 20:25:16', '2023-08-16 22:05:16', 'N');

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
(1, 7, 'Achmad Farizqi', 50, 'Batal Promosi'),
(2, 8, 'Mohammed Messi', 53.33, 'Batal Promosi'),
(3, 9, 'Cristiano Rojaliooo', 36.67, 'Batal Promosi'),
(4, 10, 'Mas Tester', 0, 'Batal Promosi'),
(5, 15, 'Paijo', 0, 'Batal Promosi');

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
(9, 'Cristiano Rojaliooo', '22222222', 'cr7goat@mail.com', 'M', 15),
(10, 'Mas Tester', '122344566788', 'tester123@mail.com', 'M', 14),
(15, 'Paijo', '12312388', 'Paijo123@RE.com', 'F', 14);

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
(16, 9, 13, 'Exam Communication', 3, 100, 'Random', '2023-08-08 09:15:35', '2023-08-08 09:15:41', 'RSMNO');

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
(4, 0, 0, 0, '', 4, 0, 'Terverifikasi'),
(5, 0, 0, 0, '', 4, 0, 'Terverifikasi'),
(6, 9, 1, 300000, 'Pemanasan', 4, 75000, 'Terverifikasi'),
(8, 9, 2, 300000, 'Terserah', 4, 75000, 'Terverifikasi'),
(9, 9, 10, 500000, 'Omagad', 0, 0, 'Terverifikasi'),
(10, 7, 2, 250000, 'Test', 1, 250000, 'Terverifikasi'),
(11, 8, 2, 300000, 'Tester anjir capek', 0, 0, 'Ditolak'),
(12, 7, 4, 2300000, 'Mencoba mengajukan', 0, 0, 'Terverifikasi'),
(13, 9, 12, 300000, 'Ohayoo', 0, 0, 'Belum Terverifikasi'),
(14, 9, 5, 2300000, 'Nyoba input', 0, 0, 'Ditolak');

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
(3, '9', 2, 2023, 'Dega Lundy Ramadhan', 619080025, '0000-00-00', 'Antasari', 'sales Force', 'Arrif Facrudin', 3.00, 'B', 450, 60, 'D', 5, 0, 'D', 5, 0, '', 0, 0, '', 0, 80, 'B', 50, 0, '', 0, 0, ''),
(4, '9', 2, 2023, 'Arasy Syaftia Baharuddin', 92000209, '0000-00-00', 'Antasari', 'sales Force', 'Arrif Facrudin', 4.00, 'B', 450, 60, 'D', 5, 100, 'A', 75, 0, '', 0, 0, '', 0, 90, 'A', 75, 0, '', 0, 0, ''),
(5, '9', 2, 2023, 'Putra Triansyah', 92000580, '0000-00-00', 'Antasari', 'sales Force', 'Arrif Facrudin', 5.00, 'A', 600, 70, 'C', 25, 90, 'A', 75, 0, '', 0, 0, '', 0, 90, 'A', 75, 90, 'A', 75, 850, 'B'),
(6, '9', 2, 2023, 'Andaru Soedary', 217030140, '0000-00-00', 'Antasari', 'sales Force', 'Arrif Facrudin', 4.00, 'B', 450, 40, 'D', 5, 90, 'A', 75, 0, '', 0, 0, '', 0, 90, 'A', 75, 98, 'A', 75, 680, 'D'),
(7, '9', 2, 2023, 'Imam Barkah', 216110130, '0000-00-00', 'Antasari', 'sales Force', 'Arrif Facrudin', 3.00, 'B', 450, 70, 'C', 25, 90, 'A', 75, 0, '', 0, 0, '', 0, 80, 'B', 50, 90, 'A', 75, 675, 'D'),
(8, '9', 2, 2023, 'Gamal Tri Cahyo', 92000722, '0000-00-00', 'Antasari', 'sales Force', '', 2.00, 'C', 300, 40, 'D', 5, 90, 'A', 75, 0, '', 0, 0, '', 0, 80, 'B', 50, 0, '', 0, 0, ''),
(9, '9', 2, 2023, 'Ario Dipo Prawiro', 92000981, '0000-00-00', 'Antasari', 'sales Force', 'Arrif Facrudin', 3.00, 'B', 450, 50, 'D', 5, 100, 'A', 75, 0, '', 0, 0, '', 0, 80, 'B', 50, 0, '', 0, 0, '');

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
(29, 9, 12, 10, '', '', '<p>Menjadi seorang sales consultant yang baik dapat mempresentasikan suatu produk sesuai dengan kebutuhan dari konsumen agar bisa di percaya oleh konsumen, metode apa yang cocok digunakan untuk menguasai produk & mempresentasikan produk ke konsumen, yaitu .....<br></p>', '<p>Menguasai Produk : EPWA (Eight Point Walking Around) & Mempresentasikan Fitur : F.A.B.E (Features, Advantage, Benefit, Evidence)<br></p>', '<p>Menguasai Produk : EPWA (Eight Position Walking Around) & Mempresentasikan Fitur : F.A.B.E (Features, Advantage, Benefit, Evidence)<br></p>', '<p>Menguasai Produk : EPWA (Eight Position Walking Around) & Mempresentasikan Fitur : F.A.B.E (Features, Adjustable, Benefit, Evidence)<br></p>', '<p>Menguasai Produk : EPWA (Eight Point Walking Around) & Mempresentasikan Fitur : F.A.B.E (Features, Adjustable, Benefit, Evidence)<br></p>', '<p>-</p>', '', '', '', '', '', 'B', 1687252717, 1687252717),
(30, 9, 12, 10, '', '', '<p><span xss=removed>Salah satu keunggulan All New Honda BR-V adalah fitur keselamatan Honda Sensing yang diadopsi dari mobil mewah Honda. Berikut ini fitur Honda Sensing yang tersedia pada All New Honda BR-V, kecuali : *</span><br></p>', '<p>Low Speed Follow (LSF).<br></p>', '<p>Lane Keeping Assist System &#40;LKAS&#41;.<br></p>', '<p>Lead Car Departure Notification (LCDN).<br></p>', '<p>Adaptive Cruise Control (ACC).<br></p>', '<p>-</p>', '', '', '', '', '', 'A', 1687252782, 1687252782),
(31, 9, 13, 10, '', '', '<p>Dalam berjualan sebagai sales consultant HONDA tidak dibenarkan untuk jual putus, dimana harus memiliki sudut pandang bahwa konsumen adalah marketing berjalan Anda maka dari itu Anda harus terus menjaga konsumen Anda dengan cara follow up , berikut beberapa contoh untuk menjaga konsumen kita, kecuali .....<br></p>', '<p>Mengingatkan service<br></p>', '<p>Mengucapkan ulang tahun<br></p>', '<p>Mengirimkan undangan pameran mobil<br></p>', '<p>Memaksa untuk membeli mobil baru<br></p>', '', '', '', '', '', '', 'D', 1687252853, 1687675323),
(32, 9, 12, 10, '', '', '<p>Bagaimanakah cara kerja fitur Oil Life Indicator pada Honda Civic Sedan?<br></p>', '<p>Ketika umur oli sudah habis, oil life indicator akan membuat mobil melambat dan harus dibawa ke dealer terdekat<br></p>', '<p>Indikator akan menyala dan berkedip dengan cepat ketika umur oli sudah habis.<br></p>', '<p>Indikator akan memberikan peringatan suara ketika umur oli sudah habis<br></p>', '<p>Indikator akan menyala jika umur oli sudah rendah & nominal indikator akan menyala terus menerus saat umur oli sudah habis<br></p>', '', '', '', '', '', '', 'D', 1687253068, 1687253068),
(33, 9, 12, 10, 'a52c3de907b27791d3768b748dddc6de.jpg', 'image/jpeg', '<p><font color=\"#202124\" face=\"docs-Roboto\"><span xss=removed>Apa benefit dari penggunaan Fitur dengan simbol (P) diatas? </span></font><br></p>', '<p>Untuk mempermudah Parking Brake karena cukup dengan satu sentuhan mobil akan berhenti dengan sempurna<br></p>', '<p>Untuk mempermudah pengemudi karena tidak perlu menginjak rem secara terus menerus<br></p>', '<p>Untuk menggantikan fungsi P pada transmisi<br></p>', '<p>Untuk menambah kecepetan<br></p>', '', '', '', '', '', '', 'A', 1687253280, 1687253280),
(34, 9, 13, 10, '', '', '<p><span xss=removed>Dalam berjualan sebagai sales consultant HONDA tidak dibenarkan untuk jual putus, dimana harus memiliki sudut pandang bahwa konsumen adalah marketing berjalan Anda maka dari itu Anda harus terus menjaga konsumen Anda dengan cara </span><i xss=removed>follow up </i><span xss=removed>, berikut beberapa contoh untuk menjaga konsumen kita, </span><i xss=removed>kecuali</i><span xss=removed> .....</span><br></p>', '<p>Mengingatkan service<br></p>', '<p>Mengucapkan ulang tahun<br></p>', '<p>Mengirimkan undangan pameran mobil<br></p>', '<p>Memaksa untuk membeli mobil baru<br></p>', '', '', '', '', '', '', 'D', 1688284174, 1688284174),
(35, 9, 13, 1, '', '', '<p>Bagimana cara berkomunikasi dengan bawahan yang baik?</p>', '<p>Bicara dengan lantang</p>', '<p>Tidak ada</p>', '<p>Apa</p>', '<p>p</p>', '<p>P</p>', '', '', '', '', '', 'A', 1691460872, 1691460872);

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
(10, '11223344', 'Fatchur', 'Fatchur123@mail.com', 11);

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
(1, '127.0.0.1', 'Administrator', '$2y$12$aTsgXcSk5/tRvKSd43pSDecnk7A7ct/Gkb5Kr3d83vsDIq95U0aCO', 'admin@mail.com', NULL, '', NULL, NULL, NULL, NULL, NULL, 1268889823, 1696325539, 1, 'Paijo', 'Tampan', 'ADMIN', '0'),
(19, '::1', '123456789', '$2y$10$vlL5QNGf7YURCxntjxo.ce/Ypm9NQSzKHBV9ddU4UT6WRgweO7mDq', 'Riki231@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1686374216, 1696219397, 1, 'Riki', 'Trainer', NULL, NULL),
(21, '::1', '1319039123', '$2y$10$MuKxhULUwQutOlLJsMJvqe6ViGOIZAnBAIz93EQ3.zoafa20gEc2a', 'farizqi.achmad@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1686375195, 1696324306, 1, 'Achmad', 'Farizqi', NULL, NULL),
(22, '::1', '11111111', '$2y$10$jzSJz/ESRXlMSvQB4mMclefeK57r3rQJZxRnDA5v8H79OFTdOLl2e', 'messigoat@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1687254256, 1695891806, 1, 'Mohammed', 'Messi', NULL, NULL),
(23, '::1', '22222222', '$2y$10$Gr3AeDqg.npA9orLvkO21etOI0Q/gXk4rZN58Nb8AK1MHfclmTCYe', 'cr7goat@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1687254260, 1695900545, 1, 'Cristiano', 'Rojali', NULL, NULL),
(24, '::1', '11223344', '$2y$10$jcaH8lEl.EiH0NKE7o.rKedWv.AFocroGYaP.LY8cIOMDJtToQf36', 'Fatchur123@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1689609929, 1692959112, 1, 'Fatchur', 'Fatchur', NULL, NULL),
(25, '::1', '122344566788', '$2y$10$0ZqcGkVd0ldjxRR42CGW9OZswD600Jn9PmS7kW0CK3GgAJfaP8afS', 'tester123@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1689868851, NULL, 1, 'Mas', 'Tester', NULL, NULL),
(27, '::1', '12312312', '$2y$10$CFTJqK94wzHknuynccdEe.0ozJHvEWgZBGmG6uGFkNo9zkUMC77aq', 'Naldasu@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1692187248, NULL, 1, 'Rinaldo', 'Oktriando', NULL, NULL),
(28, '::1', '12312388', '$2y$10$IMJrRkpKpwkH0x/3F7xItOyev7OL4c1zTZnQeJz/R7/eS.Xlg4RWu', 'Paijo123@RE.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1696313519, 1696313547, 1, 'Paijo', 'Paijo', NULL, NULL);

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
(27, 25, 3),
(28, 26, 2),
(29, 27, 3),
(30, 28, 3);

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
  ADD KEY `Ambil_mahasisswa` (`id_karyawan`);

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `course`
--
ALTER TABLE `course`
  MODIFY `id_course` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `departemen`
--
ALTER TABLE `departemen`
  MODIFY `id_departemen` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `departemen_course`
--
ALTER TABLE `departemen_course`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `groups`
--
ALTER TABLE `groups`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `h_assessment`
--
ALTER TABLE `h_assessment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `h_saw`
--
ALTER TABLE `h_saw`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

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
  MODIFY `id_assessment` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `on_job_training`
--
ALTER TABLE `on_job_training`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `report_trainer`
--
ALTER TABLE `report_trainer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tb_soal`
--
ALTER TABLE `tb_soal`
  MODIFY `id_soal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `trainer`
--
ALTER TABLE `trainer`
  MODIFY `id_trainer` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `users_groups`
--
ALTER TABLE `users_groups`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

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
