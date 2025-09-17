-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 07, 2023 at 11:35 AM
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
-- Table structure for table `dosen`
--

CREATE TABLE `dosen` (
  `id_dosen` int(11) NOT NULL,
  `nip` char(12) NOT NULL,
  `nama_dosen` varchar(50) NOT NULL,
  `email` varchar(254) NOT NULL,
  `matkul_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `dosen`
--

INSERT INTO `dosen` (`id_dosen`, `nip`, `nama_dosen`, `email`, `matkul_id`) VALUES
(9, '123456789', 'Riki', 'Riki231@mail.com', 13),
(10, '11223344', 'Fatchur', 'Fatchur123@mail.com', 11);

--
-- Triggers `dosen`
--
DELIMITER $$
CREATE TRIGGER `edit_user_dosen` BEFORE UPDATE ON `dosen` FOR EACH ROW UPDATE `users` SET `email` = NEW.email, `username` = NEW.nip WHERE `users`.`username` = OLD.nip
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `hapus_user_dosen` BEFORE DELETE ON `dosen` FOR EACH ROW DELETE FROM `users` WHERE `users`.`username` = OLD.nip
$$
DELIMITER ;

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
(2, 'Rekruter', 'For making and checking Questions. And also conducting examinations'),
(3, 'Kandidat', 'Exam Participants');

-- --------------------------------------------------------

--
-- Table structure for table `h_saw`
--

CREATE TABLE `h_saw` (
  `id` int(11) NOT NULL,
  `id_mahasiswa` int(11) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `Preferensi` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `h_saw`
--

INSERT INTO `h_saw` (`id`, `id_mahasiswa`, `nama`, `Preferensi`) VALUES
(1, 7, 'Achmad Farizqi', 0.35),
(2, 8, 'Mohammed Messi', 0.583333),
(3, 9, 'Cristiano Rojali', 0.416667),
(4, 10, 'Mas Tester', 0);

-- --------------------------------------------------------

--
-- Table structure for table `h_ujian`
--

CREATE TABLE `h_ujian` (
  `id` int(11) NOT NULL,
  `ujian_id` int(11) NOT NULL,
  `mahasiswa_id` int(11) NOT NULL,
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
-- Dumping data for table `h_ujian`
--

INSERT INTO `h_ujian` (`id`, `ujian_id`, `mahasiswa_id`, `list_soal`, `list_jawaban`, `jml_benar`, `nilai`, `nilai_bobot`, `tgl_mulai`, `tgl_selesai`, `status`) VALUES
(10, 13, 7, '31,32,33,29,30', '31:D:N,32:B:N,33:A:N,29:B:N,30:B:N', 3, '60.00', '1.00', '2023-06-20 17:30:43', '2023-06-20 19:10:43', 'N'),
(11, 13, 9, '33,30,29,31,32', '33:A:N,30:D:N,29:C:N,31:B:N,32:C:N', 1, '20.00', '1.00', '2023-06-20 17:46:23', '2023-06-20 19:26:23', 'N'),
(12, 13, 8, '33,30,32,29,31', '33:B:N,30:D:N,32:D:N,29:B:N,31:C:N', 2, '40.00', '1.00', '2023-06-20 17:47:00', '2023-06-20 19:27:00', 'N'),
(14, 15, 9, '31,34', '31:D:N,34:D:N', 2, '100.00', '1.00', '2023-07-02 15:54:58', '2023-07-02 17:54:58', 'N'),
(15, 14, 8, '31,34', '31:D:N,34:D:N', 2, '100.00', '1.00', '2023-07-07 18:02:58', '2023-07-07 20:02:58', 'N');

-- --------------------------------------------------------

--
-- Table structure for table `jurusan`
--

CREATE TABLE `jurusan` (
  `id_jurusan` int(11) NOT NULL,
  `nama_jurusan` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `jurusan`
--

INSERT INTO `jurusan` (`id_jurusan`, `nama_jurusan`) VALUES
(8, 'HRD'),
(9, 'Admin'),
(10, 'Sales');

-- --------------------------------------------------------

--
-- Table structure for table `jurusan_matkul`
--

CREATE TABLE `jurusan_matkul` (
  `id` int(11) NOT NULL,
  `matkul_id` int(11) NOT NULL,
  `jurusan_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `jurusan_matkul`
--

INSERT INTO `jurusan_matkul` (`id`, `matkul_id`, `jurusan_id`) VALUES
(24, 13, 9),
(25, 13, 8),
(26, 13, 10),
(27, 12, 9),
(28, 12, 8),
(29, 12, 10),
(30, 11, 9),
(31, 11, 8),
(32, 11, 10);

-- --------------------------------------------------------

--
-- Table structure for table `kelas`
--

CREATE TABLE `kelas` (
  `id_kelas` int(11) NOT NULL,
  `nama_kelas` varchar(30) NOT NULL,
  `jurusan_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `kelas`
--

INSERT INTO `kelas` (`id_kelas`, `nama_kelas`, `jurusan_id`) VALUES
(14, 'Bekasi', 10),
(15, 'M T Haryono', 10),
(17, 'M T Haryono', 8);

-- --------------------------------------------------------

--
-- Table structure for table `kelas_dosen`
--

CREATE TABLE `kelas_dosen` (
  `id` int(11) NOT NULL,
  `kelas_id` int(11) NOT NULL,
  `dosen_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `kelas_dosen`
--

INSERT INTO `kelas_dosen` (`id`, `kelas_id`, `dosen_id`) VALUES
(26, 14, 9),
(27, 15, 9),
(28, 17, 9);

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
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id_mahasiswa` int(11) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `nim` char(20) NOT NULL,
  `email` varchar(254) NOT NULL,
  `jenis_kelamin` enum('M','F') NOT NULL,
  `kelas_id` int(11) NOT NULL COMMENT 'kelas&jurusan'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`id_mahasiswa`, `nama`, `nim`, `email`, `jenis_kelamin`, `kelas_id`) VALUES
(7, 'Achmad Farizqi', '1319039123', 'farizqi.achmad@mail.com', 'M', 15),
(8, 'Mohammed Messi', '11111111', 'messigoat@mail.com', 'M', 14),
(9, 'Cristiano Rojali', '22222222', 'cr7goat@mail.com', 'M', 15),
(10, 'Mas Tester', '122344566788', 'tester123@mail.com', 'M', 14);

-- --------------------------------------------------------

--
-- Table structure for table `matkul`
--

CREATE TABLE `matkul` (
  `id_matkul` int(11) NOT NULL,
  `nama_matkul` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `matkul`
--

INSERT INTO `matkul` (`id_matkul`, `nama_matkul`) VALUES
(11, 'Product Knowledge'),
(12, 'Leadership'),
(13, 'Communication Skill');

-- --------------------------------------------------------

--
-- Table structure for table `m_ujian`
--

CREATE TABLE `m_ujian` (
  `id_ujian` int(11) NOT NULL,
  `dosen_id` int(11) NOT NULL,
  `matkul_id` int(11) NOT NULL,
  `nama_ujian` varchar(200) NOT NULL,
  `jumlah_soal` int(11) NOT NULL,
  `waktu` int(11) NOT NULL,
  `jenis` enum('Random','Sort') NOT NULL,
  `tgl_mulai` datetime NOT NULL,
  `terlambat` datetime NOT NULL,
  `token` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `m_ujian`
--

INSERT INTO `m_ujian` (`id_ujian`, `dosen_id`, `matkul_id`, `nama_ujian`, `jumlah_soal`, `waktu`, `jenis`, `tgl_mulai`, `terlambat`, `token`) VALUES
(13, 9, 12, 'Psikotes Tester', 5, 100, 'Random', '2023-06-20 16:29:01', '2023-06-20 16:29:04', 'OHYCA'),
(14, 9, 13, 'Psikotes Tester 2', 5, 120, 'Random', '2023-07-02 14:51:59', '2023-07-02 14:52:01', 'JRQIC'),
(15, 9, 13, 'Psikotes Tester 3', 5, 120, 'Sort', '2023-07-02 14:52:26', '2023-07-02 14:52:27', 'SYXZL');

-- --------------------------------------------------------

--
-- Table structure for table `tb_soal`
--

CREATE TABLE `tb_soal` (
  `id_soal` int(11) NOT NULL,
  `dosen_id` int(11) NOT NULL,
  `matkul_id` int(11) NOT NULL,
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

INSERT INTO `tb_soal` (`id_soal`, `dosen_id`, `matkul_id`, `bobot`, `file`, `tipe_file`, `soal`, `opsi_a`, `opsi_b`, `opsi_c`, `opsi_d`, `opsi_e`, `file_a`, `file_b`, `file_c`, `file_d`, `file_e`, `jawaban`, `created_on`, `updated_on`) VALUES
(29, 9, 12, 10, '', '', '<p>Menjadi seorang sales consultant yang baik dapat mempresentasikan suatu produk sesuai dengan kebutuhan dari konsumen agar bisa di percaya oleh konsumen, metode apa yang cocok digunakan untuk menguasai produk & mempresentasikan produk ke konsumen, yaitu .....<br></p>', '<p>Menguasai Produk : EPWA (Eight Point Walking Around) & Mempresentasikan Fitur : F.A.B.E (Features, Advantage, Benefit, Evidence)<br></p>', '<p>Menguasai Produk : EPWA (Eight Position Walking Around) & Mempresentasikan Fitur : F.A.B.E (Features, Advantage, Benefit, Evidence)<br></p>', '<p>Menguasai Produk : EPWA (Eight Position Walking Around) & Mempresentasikan Fitur : F.A.B.E (Features, Adjustable, Benefit, Evidence)<br></p>', '<p>Menguasai Produk : EPWA (Eight Point Walking Around) & Mempresentasikan Fitur : F.A.B.E (Features, Adjustable, Benefit, Evidence)<br></p>', '<p>-</p>', '', '', '', '', '', 'B', 1687252717, 1687252717),
(30, 9, 12, 10, '', '', '<p><span xss=removed>Salah satu keunggulan All New Honda BR-V adalah fitur keselamatan Honda Sensing yang diadopsi dari mobil mewah Honda. Berikut ini fitur Honda Sensing yang tersedia pada All New Honda BR-V, kecuali : *</span><br></p>', '<p>Low Speed Follow (LSF).<br></p>', '<p>Lane Keeping Assist System &#40;LKAS&#41;.<br></p>', '<p>Lead Car Departure Notification (LCDN).<br></p>', '<p>Adaptive Cruise Control (ACC).<br></p>', '<p>-</p>', '', '', '', '', '', 'A', 1687252782, 1687252782),
(31, 9, 13, 10, '', '', '<p>Dalam berjualan sebagai sales consultant HONDA tidak dibenarkan untuk jual putus, dimana harus memiliki sudut pandang bahwa konsumen adalah marketing berjalan Anda maka dari itu Anda harus terus menjaga konsumen Anda dengan cara follow up , berikut beberapa contoh untuk menjaga konsumen kita, kecuali .....<br></p>', '<p>Mengingatkan service<br></p>', '<p>Mengucapkan ulang tahun<br></p>', '<p>Mengirimkan undangan pameran mobil<br></p>', '<p>Memaksa untuk membeli mobil baru<br></p>', '', '', '', '', '', '', 'D', 1687252853, 1687675323),
(32, 9, 12, 10, '', '', '<p>Bagaimanakah cara kerja fitur Oil Life Indicator pada Honda Civic Sedan?<br></p>', '<p>Ketika umur oli sudah habis, oil life indicator akan membuat mobil melambat dan harus dibawa ke dealer terdekat<br></p>', '<p>Indikator akan menyala dan berkedip dengan cepat ketika umur oli sudah habis.<br></p>', '<p>Indikator akan memberikan peringatan suara ketika umur oli sudah habis<br></p>', '<p>Indikator akan menyala jika umur oli sudah rendah & nominal indikator akan menyala terus menerus saat umur oli sudah habis<br></p>', '', '', '', '', '', '', 'D', 1687253068, 1687253068),
(33, 9, 12, 10, 'a52c3de907b27791d3768b748dddc6de.jpg', 'image/jpeg', '<p><font color=\"#202124\" face=\"docs-Roboto\"><span xss=removed>Apa benefit dari penggunaan Fitur dengan simbol (P) diatas? </span></font><br></p>', '<p>Untuk mempermudah Parking Brake karena cukup dengan satu sentuhan mobil akan berhenti dengan sempurna<br></p>', '<p>Untuk mempermudah pengemudi karena tidak perlu menginjak rem secara terus menerus<br></p>', '<p>Untuk menggantikan fungsi P pada transmisi<br></p>', '<p>Untuk menambah kecepetan<br></p>', '', '', '', '', '', '', 'A', 1687253280, 1687253280),
(34, 9, 13, 10, '', '', '<p><span xss=removed>Dalam berjualan sebagai sales consultant HONDA tidak dibenarkan untuk jual putus, dimana harus memiliki sudut pandang bahwa konsumen adalah marketing berjalan Anda maka dari itu Anda harus terus menjaga konsumen Anda dengan cara </span><i xss=removed>follow up </i><span xss=removed>, berikut beberapa contoh untuk menjaga konsumen kita, </span><i xss=removed>kecuali</i><span xss=removed> .....</span><br></p>', '<p>Mengingatkan service<br></p>', '<p>Mengucapkan ulang tahun<br></p>', '<p>Mengirimkan undangan pameran mobil<br></p>', '<p>Memaksa untuk membeli mobil baru<br></p>', '', '', '', '', '', '', 'D', 1688284174, 1688284174);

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
(1, '127.0.0.1', 'Administrator', '$2y$12$aTsgXcSk5/tRvKSd43pSDecnk7A7ct/Gkb5Kr3d83vsDIq95U0aCO', 'admin@mail.com', NULL, '', NULL, NULL, NULL, NULL, NULL, 1268889823, 1691344693, 1, 'Paijo', 'Tampan', 'ADMIN', '0'),
(19, '::1', '123456789', '$2y$10$vlL5QNGf7YURCxntjxo.ce/Ypm9NQSzKHBV9ddU4UT6WRgweO7mDq', 'Riki231@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1686374216, 1690877215, 1, 'Riki', 'Rekruter', NULL, NULL),
(21, '::1', '1319039123', '$2y$10$MuKxhULUwQutOlLJsMJvqe6ViGOIZAnBAIz93EQ3.zoafa20gEc2a', 'farizqi.achmad@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1686375195, 1690877252, 1, 'Achmad', 'Farizqi', NULL, NULL),
(22, '::1', '11111111', '$2y$10$jzSJz/ESRXlMSvQB4mMclefeK57r3rQJZxRnDA5v8H79OFTdOLl2e', 'messigoat@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1687254256, 1690352192, 1, 'Mohammed', 'Messi', NULL, NULL),
(23, '::1', '22222222', '$2y$10$Gr3AeDqg.npA9orLvkO21etOI0Q/gXk4rZN58Nb8AK1MHfclmTCYe', 'cr7goat@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1687254260, 1690210111, 1, 'Cristiano', 'Rojali', NULL, NULL),
(24, '::1', '11223344', '$2y$10$jcaH8lEl.EiH0NKE7o.rKedWv.AFocroGYaP.LY8cIOMDJtToQf36', 'Fatchur123@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1689609929, 1689609943, 1, 'Fatchur', 'Fatchur', NULL, NULL),
(25, '::1', '122344566788', '$2y$10$0ZqcGkVd0ldjxRR42CGW9OZswD600Jn9PmS7kW0CK3GgAJfaP8afS', 'tester123@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1689868851, NULL, 1, 'Mas', 'Tester', NULL, NULL);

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
(27, 25, 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`id_dosen`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `nip` (`nip`),
  ADD KEY `matkul_id` (`matkul_id`);

--
-- Indexes for table `groups`
--
ALTER TABLE `groups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `h_saw`
--
ALTER TABLE `h_saw`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Ambil_mahasisswa` (`id_mahasiswa`);

--
-- Indexes for table `h_ujian`
--
ALTER TABLE `h_ujian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ujian_id` (`ujian_id`),
  ADD KEY `mahasiswa_id` (`mahasiswa_id`);

--
-- Indexes for table `jurusan`
--
ALTER TABLE `jurusan`
  ADD PRIMARY KEY (`id_jurusan`);

--
-- Indexes for table `jurusan_matkul`
--
ALTER TABLE `jurusan_matkul`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jurusan_id` (`jurusan_id`),
  ADD KEY `matkul_id` (`matkul_id`);

--
-- Indexes for table `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id_kelas`),
  ADD KEY `jurusan_id` (`jurusan_id`);

--
-- Indexes for table `kelas_dosen`
--
ALTER TABLE `kelas_dosen`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kelas_id` (`kelas_id`),
  ADD KEY `dosen_id` (`dosen_id`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id_mahasiswa`),
  ADD UNIQUE KEY `nim` (`nim`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `kelas_id` (`kelas_id`);

--
-- Indexes for table `matkul`
--
ALTER TABLE `matkul`
  ADD PRIMARY KEY (`id_matkul`);

--
-- Indexes for table `m_ujian`
--
ALTER TABLE `m_ujian`
  ADD PRIMARY KEY (`id_ujian`),
  ADD KEY `matkul_id` (`matkul_id`),
  ADD KEY `dosen_id` (`dosen_id`);

--
-- Indexes for table `tb_soal`
--
ALTER TABLE `tb_soal`
  ADD PRIMARY KEY (`id_soal`),
  ADD KEY `matkul_id` (`matkul_id`),
  ADD KEY `dosen_id` (`dosen_id`);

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
-- AUTO_INCREMENT for table `dosen`
--
ALTER TABLE `dosen`
  MODIFY `id_dosen` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `groups`
--
ALTER TABLE `groups`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `h_saw`
--
ALTER TABLE `h_saw`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `h_ujian`
--
ALTER TABLE `h_ujian`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `jurusan`
--
ALTER TABLE `jurusan`
  MODIFY `id_jurusan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `jurusan_matkul`
--
ALTER TABLE `jurusan_matkul`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `kelas`
--
ALTER TABLE `kelas`
  MODIFY `id_kelas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `kelas_dosen`
--
ALTER TABLE `kelas_dosen`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `id_mahasiswa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `matkul`
--
ALTER TABLE `matkul`
  MODIFY `id_matkul` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `m_ujian`
--
ALTER TABLE `m_ujian`
  MODIFY `id_ujian` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tb_soal`
--
ALTER TABLE `tb_soal`
  MODIFY `id_soal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `users_groups`
--
ALTER TABLE `users_groups`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `dosen`
--
ALTER TABLE `dosen`
  ADD CONSTRAINT `dosen_ibfk_1` FOREIGN KEY (`matkul_id`) REFERENCES `matkul` (`id_matkul`) ON DELETE CASCADE;

--
-- Constraints for table `h_saw`
--
ALTER TABLE `h_saw`
  ADD CONSTRAINT `Ambil_mahasisswa` FOREIGN KEY (`id_mahasiswa`) REFERENCES `mahasiswa` (`id_mahasiswa`);

--
-- Constraints for table `h_ujian`
--
ALTER TABLE `h_ujian`
  ADD CONSTRAINT `h_ujian_ibfk_1` FOREIGN KEY (`ujian_id`) REFERENCES `m_ujian` (`id_ujian`) ON DELETE CASCADE,
  ADD CONSTRAINT `h_ujian_ibfk_2` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswa` (`id_mahasiswa`) ON DELETE CASCADE;

--
-- Constraints for table `jurusan_matkul`
--
ALTER TABLE `jurusan_matkul`
  ADD CONSTRAINT `jurusan_matkul_ibfk_1` FOREIGN KEY (`jurusan_id`) REFERENCES `jurusan` (`id_jurusan`) ON DELETE CASCADE,
  ADD CONSTRAINT `jurusan_matkul_ibfk_2` FOREIGN KEY (`matkul_id`) REFERENCES `matkul` (`id_matkul`) ON DELETE CASCADE;

--
-- Constraints for table `kelas_dosen`
--
ALTER TABLE `kelas_dosen`
  ADD CONSTRAINT `kelas_dosen_ibfk_1` FOREIGN KEY (`dosen_id`) REFERENCES `dosen` (`id_dosen`) ON DELETE CASCADE,
  ADD CONSTRAINT `kelas_dosen_ibfk_2` FOREIGN KEY (`kelas_id`) REFERENCES `kelas` (`id_kelas`) ON DELETE CASCADE;

--
-- Constraints for table `m_ujian`
--
ALTER TABLE `m_ujian`
  ADD CONSTRAINT `m_ujian_ibfk_1` FOREIGN KEY (`dosen_id`) REFERENCES `dosen` (`id_dosen`) ON DELETE CASCADE,
  ADD CONSTRAINT `m_ujian_ibfk_2` FOREIGN KEY (`matkul_id`) REFERENCES `matkul` (`id_matkul`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
