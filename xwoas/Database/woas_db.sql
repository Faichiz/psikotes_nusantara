-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 27 Bulan Mei 2025 pada 11.48
-- Versi server: 10.4.20-MariaDB
-- Versi PHP: 8.0.8

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `woas_db`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `branch`
--

CREATE TABLE `branch` (
  `id_branch` int(11) NOT NULL,
  `nama_branch` varchar(30) NOT NULL,
  `departemen_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `branch`
--

INSERT INTO `branch` (`id_branch`, `nama_branch`, `departemen_id`) VALUES
(14, 'Cibubur', 10),
(20, 'Antasari', 10),
(21, 'Bali', 10),
(22, 'Bandung', 10),
(23, 'Bintaro', 10),
(24, 'Depok', 10),
(25, 'Surabaya', 10),
(26, 'Banjarmasin', 10);

-- --------------------------------------------------------

--
-- Struktur dari tabel `branch_trainer`
--

CREATE TABLE `branch_trainer` (
  `id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `trainer_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `branch_trainer`
--

INSERT INTO `branch_trainer` (`id`, `branch_id`, `trainer_id`) VALUES
(40, 20, 13),
(41, 21, 13),
(42, 22, 13),
(43, 26, 13),
(44, 23, 13),
(45, 14, 13),
(46, 24, 13),
(47, 25, 13);

-- --------------------------------------------------------

--
-- Struktur dari tabel `course`
--

CREATE TABLE `course` (
  `id_course` int(11) NOT NULL,
  `nama_course` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `course`
--

INSERT INTO `course` (`id_course`, `nama_course`) VALUES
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
-- Struktur dari tabel `departemen`
--

CREATE TABLE `departemen` (
  `id_departemen` int(11) NOT NULL,
  `nama_departemen` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `departemen`
--

INSERT INTO `departemen` (`id_departemen`, `nama_departemen`) VALUES
(10, 'Sales');

-- --------------------------------------------------------

--
-- Struktur dari tabel `departemen_course`
--

CREATE TABLE `departemen_course` (
  `id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `departemen_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `departemen_course`
--

INSERT INTO `departemen_course` (`id`, `course_id`, `departemen_id`) VALUES
(36, 15, 10),
(37, 17, 10),
(38, 19, 10),
(39, 20, 10),
(40, 16, 10),
(41, 18, 10),
(42, 21, 10),
(43, 22, 10);

-- --------------------------------------------------------

--
-- Struktur dari tabel `groups`
--

CREATE TABLE `groups` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `name` varchar(20) NOT NULL,
  `description` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `groups`
--

INSERT INTO `groups` (`id`, `name`, `description`) VALUES
(1, 'admin', 'Administrator'),
(2, 'Trainer', 'For making and checking Questions. And also conducting examinations'),
(3, 'Karyawan', 'Exam Participants');

-- --------------------------------------------------------

--
-- Struktur dari tabel `h_assessment`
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

-- --------------------------------------------------------

--
-- Struktur dari tabel `karyawan`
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
-- Dumping data untuk tabel `karyawan`
--

INSERT INTO `karyawan` (`id_karyawan`, `nama`, `nip`, `email`, `jenis_kelamin`, `branch_id`) VALUES
(1, 'Dega Lundy Ramadhan', '619080025', 'degalundyramadhan@nusantara-group.com', 'M', 20),
(2, 'Arasy Syaftia Baharuddin', '92000209', 'arasysyaftiabaharuddin@nusantara-group.com', 'M', 20),
(3, 'Putra Triansyah', '92000580', 'putratriansyah@nusantara-group.com', 'M', 20),
(4, 'Andaru Soedary', '217030140', 'andarusoendary@nusantara-group.com', 'M', 20),
(5, 'Imam Barkah', '216110130', 'imambarkah@nusantara-group.com', 'M', 20),
(7, 'Ario Dipo Prawiro', '92000981', 'ariodipoprawiro@nusantara-group.com', 'M', 20),
(8, 'Iwan Ridwan', '920000017', 'IwanRidwan@nusantara-group.com', 'M', 20),
(11, 'Yusuf Ardhi Purnama', '92001387', 'YusufArdhiPurnama@nusantara-group.com', 'M', 20),
(12, 'Larios Jaya Abadi', '92001220', 'LariosJayaAbadi@nusantara-group.com', 'M', 20),
(13, 'Okie Nurcahyo', '92001130', 'OkieNurcahyo@nusantara-group.com', 'M', 20),
(14, 'Syahfian Noor', '92001167', 'SyahfianNoor@nusantara-group.com', 'M', 20),
(15, 'Yusup Sri Wahyudi', '92001219', 'YusupSriWahyudi@nusantara-group.com', 'M', 20),
(16, 'Prasetio Kurniawan Wibowo', '92001267', 'PrasetioKurniawanWibowo@nusantara-group.com', 'M', 20),
(18, 'Eko Fredy Setiawan', '11110404', 'EkoFredySetiawan@nusantara-group.com', 'M', 21),
(19, 'Wawan Firmansyah', '17011574', 'WawanFirmansyah@nusantara-group.com', 'M', 21),
(20, 'Moh. Muzakir', '92000563', 'Moh.Muzakir@nusantara-group.com', 'M', 21),
(21, 'Haykal Rizky Aprillio', '92000598', 'HaykalRizkyAprillio@nusantara-group.com', 'M', 21),
(22, 'Faozah', '92000982', 'Faozah@nusantara-group.com', 'M', 21),
(23, 'Nanda Pranata', '92001275', 'NandaPranata@nusantara-group.com', 'M', 21),
(24, 'Nadya Surya Winata', '92000984', 'NadyaSuryaWinata@nusantara-group.com', 'M', 22),
(25, 'Duwi Nurani Sari', '92001378', 'DuwiNuraniSari@nusantara-group.com', 'M', 22),
(27, 'Runi Nuraeni', '92000822', 'RuniNuraeni@nusantara-group.com', 'M', 24),
(28, 'Aji Cahyadi', '92000852', 'AjiCahyadi@nusantara-group.com', 'M', 24),
(29, 'Gani Nugraha', '92000870', 'GaniNugraha@nusantara-group.com', 'M', 24),
(30, 'Acep Tedi Kurnia', '92001085', 'AcepTediKurnia@nusantara-group.com', 'M', 24),
(32, 'Farian Fadly', '92001223', 'FarianFadly@nusantara-group.com', 'M', 24),
(33, 'Iqbal Maulana', '92000853', 'IqbalMaulana@nusantara-group.com', 'M', 24),
(35, 'Indra Permana', '92001233', 'IndraPermana@nusantara-group.com', 'M', 24),
(36, 'Anwar', '92001348', 'Anwar@nusantara-group.com', 'M', 24),
(39, 'Rafael Donnic K', '92001025', 'RafaelDonnicK@nusantara-group.com', 'M', 25),
(41, 'Anandra Aulia Akbar', '92001291', 'AnandraAuliaAkbar@nusantara-group.com', 'M', 25),
(42, 'Kevin', '92001266', 'Kevin@nusantara-group.com', 'M', 25),
(43, 'Abigail Jans Mien', '92001285', 'AbigailJansMien@nusantara-group.com', 'M', 25),
(44, 'Eldo Ade Pratikta', '92001278', 'EldoAdePratikta@nusantara-group.com', 'M', 25),
(45, 'Ivendro Ezra', '92001416', 'IvendroEzra@nusantara-group.com', 'M', 25),
(46, 'I Made Sandi Dharmawan', '92001289', 'IMadeSandiDharmawan@nusantara-group.com', 'M', 26),
(47, 'Agung Pramartha', '92001310', 'AgungPramartha@nusantara-group.com', 'M', 26),
(48, 'Gitit Nofrinda Rainhard', '92001313', 'GititNofrindaRainhard@nusantara-group.com', 'M', 26),
(49, 'Reynaldo Jeremia Grestika', '92001354', 'ReynaldoJeremiaGrestika@nusantara-group.com', 'M', 26),
(50, 'Muhammad Ali', '92001486', 'MuhammadAli@nusantara-group.com', 'M', 25),
(51, 'Ariandy Kurniawan', '92001490', 'AriandyKurniawan@nusantara-group.com', 'M', 25),
(52, 'Baruna Adi Manggala', '92001529', 'BarunaAdiManggala@nusantara-group.com', 'M', 20),
(53, 'Muhammad Ghani Muzakki', '92001473', 'MuhammadGhaniMuzakki@nusantara-group.com', 'M', 20),
(54, 'Andrie Noor Tanri', '92001531', 'AndrieNoorTanri@nusantara-group.com', 'M', 20),
(55, 'Devan Andyfa Susanto', '92001478', 'DevanAndyfaSusanto@nusantara-group.com', 'M', 23),
(56, 'Irfan Gilbert Sihotang', '92001488', 'IrfanGilbertSihotang@nusantara-group.com', 'M', 14),
(57, 'Juan Fahira Januar Ariyadi', '92001455', 'JuanFahiraJanuarAriyadi@nusantara-group.com', 'M', 22),
(58, 'Ramdhan Tri Putra', '92001456', 'RamdhanTriPutra@nusantara-group.com', 'M', 22),
(59, 'Harry Kusuma', '92001449', 'HarryKusuma@nusantara-group.com', 'M', 26);

-- --------------------------------------------------------

--
-- Struktur dari tabel `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` int(11) UNSIGNED NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `login` varchar(100) NOT NULL,
  `time` int(11) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `login_attempts`
--

INSERT INTO `login_attempts` (`id`, `ip_address`, `login`, `time`) VALUES
(21, '::1', 'admin', 1748328214),
(22, '::1', 'farizqi.achmad@mail.com', 1748328258),
(23, '::1', 'farizqi.achmad@mail.com', 1748328264),
(24, '::1', 'admin@mail.com', 1748328289),
(25, '::1', 'riki231@mail.com', 1748328311),
(26, '::1', 'admin@mail.com', 1748328376),
(27, '::1', 'Paijodadmin@mail.com', 1748336703);

-- --------------------------------------------------------

--
-- Struktur dari tabel `m_assessment`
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
-- Dumping data untuk tabel `m_assessment`
--

INSERT INTO `m_assessment` (`id_assessment`, `trainer_id`, `course_id`, `nama_assessment`, `jumlah_soal`, `waktu`, `jenis`, `tgl_mulai`, `terlambat`, `token`) VALUES
(17, 13, 15, 'Hunter 350 test', 10, 30, 'Random', '2023-10-09 14:45:56', '2023-10-14 14:46:23', 'QSHNN');

-- --------------------------------------------------------

--
-- Struktur dari tabel `report_trainer`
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
-- Dumping data untuk tabel `report_trainer`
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
-- Struktur dari tabel `tb_soal`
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
-- Dumping data untuk tabel `tb_soal`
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
-- Struktur dari tabel `trainer`
--

CREATE TABLE `trainer` (
  `id_trainer` int(11) NOT NULL,
  `nip` char(12) NOT NULL,
  `nama_trainer` varchar(50) NOT NULL,
  `email` varchar(254) NOT NULL,
  `course_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `trainer`
--

INSERT INTO `trainer` (`id_trainer`, `nip`, `nama_trainer`, `email`, `course_id`) VALUES
(13, '519011977', 'Ricky Arpanta Surbakti', 'trainer@nusantara-group.com', 15),
(14, '41114111', 'Himalayan Scram Trainer', 'himalayantrainer4111@mail.com', 17),
(15, '35135111', 'Hunter Trainer', 'huntertrainer351@mail.com', 15),
(16, '41141112', 'Himalayan Trainer', 'himalayantrainer411@mail.com', 18),
(17, '12345678', 'Paijo Admin', 'Paijoadmin@mail.com', 15);

--
-- Trigger `trainer`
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
-- Struktur dari tabel `users`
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
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `ip_address`, `username`, `password`, `email`, `activation_selector`, `activation_code`, `forgotten_password_selector`, `forgotten_password_code`, `forgotten_password_time`, `remember_selector`, `remember_code`, `created_on`, `last_login`, `active`, `first_name`, `last_name`, `company`, `phone`) VALUES
(1, '127.0.0.1', 'Administrator', '$2y$12$aTsgXcSk5/tRvKSd43pSDecnk7A7ct/Gkb5Kr3d83vsDIq95U0aCO', 'admin@mail.com', NULL, '', NULL, NULL, NULL, NULL, NULL, 1268889823, 1706585325, 1, 'Paijo', 'Tampan', 'ADMIN', '0'),
(29, '::1', '519011977', '$2y$12$nqWTdeCFvV6Pww7kYWF7aujMeXa9LZ1ClouTnwHntHA9QrfbS3pDu', 'trainer@nusantara-group.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1696577013, 1748336592, 1, 'Ricky', 'Surbakti', NULL, NULL),
(30, '::1', '11110404', '$2y$10$7E4rbalM823LIO7L7qmTfu8OyF1OsCfDBhd15oCBrLzNZzMgiq0mK', 'EkoFredySetiawan@nusantara-group.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1703063083, NULL, 1, 'Eko', 'Setiawan', NULL, NULL),
(31, '::1', '41114111', '$2y$10$RhsnMEpvgCJxUiJkGiwND.XSJGD7/5EidIV.igK2mFheY2Uj.qoXO', 'himalayantrainer4111@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1703063138, 1703063165, 1, 'Tester', 'Trainer', NULL, NULL),
(32, '::1', '35135111', '$2y$10$UJfU8/3Ao3oZIDBzCcWbDuPI9Y8iJYIDYKH.P8iXkJhXLhCxAbACy', 'huntertrainer351@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1703074673, NULL, 1, 'Hunter', 'Trainer', NULL, NULL),
(33, '::1', '41141112', '$2y$10$VISrr5k.KwdSBBVUZxsYdu2Sl47J6XAo532YDy3QGXAxp1JOhejBC', 'himalayantrainer411@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1703074742, NULL, 1, 'Himalayan', 'Trainer', NULL, NULL),
(34, '::1', '12345678', '$2y$12$t6bi7l2n/P71XmwZv6vcU.z.4mShmu/Dt6Qh.Oe9uSI9DiHdT4GnS', 'Paijoadmin@mail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1748336598, 1748336709, 1, 'Paijo', 'Admin', NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users_groups`
--

CREATE TABLE `users_groups` (
  `id` int(11) UNSIGNED NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `group_id` mediumint(8) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `users_groups`
--

INSERT INTO `users_groups` (`id`, `user_id`, `group_id`) VALUES
(3, 1, 1),
(16, 14, 2),
(18, 16, 3),
(26, 24, 2),
(28, 26, 2),
(31, 29, 1),
(32, 30, 3),
(33, 31, 2),
(34, 32, 2),
(35, 33, 2),
(36, 34, 1);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `branch`
--
ALTER TABLE `branch`
  ADD PRIMARY KEY (`id_branch`),
  ADD KEY `jurusan_id` (`departemen_id`);

--
-- Indeks untuk tabel `branch_trainer`
--
ALTER TABLE `branch_trainer`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kelas_id` (`branch_id`),
  ADD KEY `dosen_id` (`trainer_id`);

--
-- Indeks untuk tabel `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`id_course`);

--
-- Indeks untuk tabel `departemen`
--
ALTER TABLE `departemen`
  ADD PRIMARY KEY (`id_departemen`);

--
-- Indeks untuk tabel `departemen_course`
--
ALTER TABLE `departemen_course`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jurusan_id` (`departemen_id`),
  ADD KEY `matkul_id` (`course_id`);

--
-- Indeks untuk tabel `groups`
--
ALTER TABLE `groups`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `h_assessment`
--
ALTER TABLE `h_assessment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ujian_id` (`assessment_id`),
  ADD KEY `mahasiswa_id` (`karyawan_id`);

--
-- Indeks untuk tabel `karyawan`
--
ALTER TABLE `karyawan`
  ADD PRIMARY KEY (`id_karyawan`),
  ADD UNIQUE KEY `nim` (`nip`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `kelas_id` (`branch_id`);

--
-- Indeks untuk tabel `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `m_assessment`
--
ALTER TABLE `m_assessment`
  ADD PRIMARY KEY (`id_assessment`),
  ADD KEY `matkul_id` (`course_id`),
  ADD KEY `dosen_id` (`trainer_id`);

--
-- Indeks untuk tabel `report_trainer`
--
ALTER TABLE `report_trainer`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tb_soal`
--
ALTER TABLE `tb_soal`
  ADD PRIMARY KEY (`id_soal`),
  ADD KEY `matkul_id` (`course_id`),
  ADD KEY `dosen_id` (`trainer_id`);

--
-- Indeks untuk tabel `trainer`
--
ALTER TABLE `trainer`
  ADD PRIMARY KEY (`id_trainer`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `nip` (`nip`),
  ADD KEY `matkul_id` (`course_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uc_activation_selector` (`activation_selector`),
  ADD UNIQUE KEY `uc_forgotten_password_selector` (`forgotten_password_selector`),
  ADD UNIQUE KEY `uc_remember_selector` (`remember_selector`),
  ADD UNIQUE KEY `uc_email` (`email`) USING BTREE;

--
-- Indeks untuk tabel `users_groups`
--
ALTER TABLE `users_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uc_users_groups` (`user_id`,`group_id`),
  ADD KEY `fk_users_groups_users1_idx` (`user_id`),
  ADD KEY `fk_users_groups_groups1_idx` (`group_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `branch`
--
ALTER TABLE `branch`
  MODIFY `id_branch` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT untuk tabel `branch_trainer`
--
ALTER TABLE `branch_trainer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT untuk tabel `course`
--
ALTER TABLE `course`
  MODIFY `id_course` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT untuk tabel `departemen`
--
ALTER TABLE `departemen`
  MODIFY `id_departemen` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `departemen_course`
--
ALTER TABLE `departemen_course`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT untuk tabel `groups`
--
ALTER TABLE `groups`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `h_assessment`
--
ALTER TABLE `h_assessment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT untuk tabel `karyawan`
--
ALTER TABLE `karyawan`
  MODIFY `id_karyawan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT untuk tabel `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT untuk tabel `m_assessment`
--
ALTER TABLE `m_assessment`
  MODIFY `id_assessment` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT untuk tabel `report_trainer`
--
ALTER TABLE `report_trainer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT untuk tabel `tb_soal`
--
ALTER TABLE `tb_soal`
  MODIFY `id_soal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT untuk tabel `trainer`
--
ALTER TABLE `trainer`
  MODIFY `id_trainer` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT untuk tabel `users_groups`
--
ALTER TABLE `users_groups`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `branch_trainer`
--
ALTER TABLE `branch_trainer`
  ADD CONSTRAINT `branch_trainer_ibfk_1` FOREIGN KEY (`trainer_id`) REFERENCES `trainer` (`id_trainer`) ON DELETE CASCADE,
  ADD CONSTRAINT `branch_trainer_ibfk_2` FOREIGN KEY (`branch_id`) REFERENCES `branch` (`id_branch`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `departemen_course`
--
ALTER TABLE `departemen_course`
  ADD CONSTRAINT `departemen_course_ibfk_1` FOREIGN KEY (`departemen_id`) REFERENCES `departemen` (`id_departemen`) ON DELETE CASCADE,
  ADD CONSTRAINT `departemen_course_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `course` (`id_course`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `h_assessment`
--
ALTER TABLE `h_assessment`
  ADD CONSTRAINT `h_assessment_ibfk_1` FOREIGN KEY (`assessment_id`) REFERENCES `m_assessment` (`id_assessment`) ON DELETE CASCADE,
  ADD CONSTRAINT `h_assessment_ibfk_2` FOREIGN KEY (`karyawan_id`) REFERENCES `karyawan` (`id_karyawan`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `m_assessment`
--
ALTER TABLE `m_assessment`
  ADD CONSTRAINT `m_assessment_ibfk_1` FOREIGN KEY (`trainer_id`) REFERENCES `trainer` (`id_trainer`) ON DELETE CASCADE,
  ADD CONSTRAINT `m_assessment_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `course` (`id_course`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `trainer`
--
ALTER TABLE `trainer`
  ADD CONSTRAINT `trainer_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `course` (`id_course`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
