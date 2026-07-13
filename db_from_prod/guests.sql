-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 09, 2026 at 11:21 PM
-- Server version: 8.0.45-cll-lve
-- PHP Version: 8.4.21

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hotelify_balehinggil_prod_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `guests`
--

CREATE TABLE `guests` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_type` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_number` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT 'Indonesia',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `total_orders` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `guests`
--

INSERT INTO `guests` (`id`, `name`, `email`, `phone`, `id_type`, `id_number`, `address`, `city`, `country`, `notes`, `total_orders`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Yogi', 'anwar@itats.ac.id', '081217294648', 'KTP', '1234567891011', 'Surabaya', NULL, 'Indonesia', NULL, 1, '2026-04-07 12:58:47', '2026-05-11 16:16:58', NULL),
(2, 'GUEST TEST', 'gptbot153@gmail.com', '017013576868', 'Passport', '827', 'Est asperiores est i', NULL, 'Indonesia', NULL, 1, '2026-04-13 11:38:25', '2026-04-13 11:38:25', NULL),
(3, 'Gilang Ganteng', 'berliantino@gmail.com', '081297930315', 'KTP', '35710001123123', NULL, NULL, 'Indonesia', NULL, 1, '2026-04-25 07:17:16', '2026-04-25 07:17:16', NULL),
(4, 'nabila', 'ziadatunnabila@gmail.com', '087859982245', 'KTP', '000000', NULL, NULL, 'Indonesia', NULL, 1, '2026-04-25 07:48:16', '2026-04-25 07:48:16', NULL),
(5, 'Irfan Muzammil', 'farelhaha@gmail.com', '082334963324', 'KTP', '3526041908020001', 'Dsn. Sumber, Gili Timur, Kamal, Bangkalan', NULL, 'Indonesia', NULL, 1, '2026-05-01 16:18:34', '2026-05-11 16:16:58', NULL),
(6, 'Dinda', 'lia@gmail.id', '085959102398', 'KTP', '3515136706998002', 'Perum taman pono- Sidoarjo', NULL, 'Indonesia', NULL, 1, '2026-05-02 05:36:50', '2026-05-11 16:16:58', NULL),
(7, 'Andre', 'navy.kkp0624@gmail.com', '089529538388', 'KTP', '6112010210010005', 'Jl.adi sucipto Gg.usaha no.2 kubu raya kalimantan barat', NULL, 'Indonesia', NULL, 1, '2026-05-02 05:40:25', '2026-05-11 16:16:58', NULL),
(8, 'Fahmi', 'nabila@hotelify.id', '085646824736', 'KTP', '3506173008060001', NULL, NULL, 'Indonesia', NULL, 1, '2026-05-03 02:59:36', '2026-05-11 16:16:58', NULL),
(9, 'Ahmad umar', 'umar@gmail.id', '08122354855', 'KTP', '3512020903060002', 'Jl Trunojoyo no 10 Kauman', NULL, 'Indonesia', NULL, 1, '2026-05-03 14:35:25', '2026-05-11 16:16:58', NULL),
(10, 'Berliana', 'lia@gmail.id', '085649269962', 'KTP', '3517125108040002', 'Dsn Kesamben jombang', NULL, 'Indonesia', NULL, 2, '2026-05-05 07:01:21', '2026-06-03 11:07:45', NULL),
(11, 'Nabilah Martha Putri', 'farelkkpabh@gmail.com', '082340390481', 'KTP', '3515137003040006', NULL, NULL, 'Indonesia', NULL, 1, '2026-05-05 15:26:30', '2026-05-05 15:26:30', NULL),
(12, 'Wafi', 'wafi@Yahoo.id', '082140101088', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 1, '2026-05-05 16:13:17', '2026-05-05 16:13:17', NULL),
(13, 'Gunawan', 'wkwkfarel@gmail.com', '081331842122', 'KTP', '3508170612830003', 'Dusun Kemirahan, Pasuruan', NULL, 'Indonesia', NULL, 2, '2026-05-06 14:56:23', '2026-06-02 13:11:31', NULL),
(14, 'Nasrulloh', 'nas@gmail.id', '082334975423', 'KTP', '3526090807910003', 'Dusun jambangan kan Bangkalan', NULL, 'Indonesia', NULL, 1, '2026-05-06 20:03:37', '2026-05-06 20:03:37', NULL),
(15, 'Fahrul', 'Fahrul@gmail.id', '085730615403', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 1, '2026-05-07 04:25:23', '2026-05-07 04:25:23', NULL),
(16, 'Anda Pradana', 'wkwkfarel@gmail.co', '087787413970', 'KTP', '3578161010920013', NULL, NULL, 'Indonesia', NULL, 1, '2026-05-07 09:32:09', '2026-06-02 13:10:04', NULL),
(17, 'Jimmy', 'jimmy@gmail.id', '082141208402', 'KTP', '3578260412070002', 'Dukuh setro surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-08 03:12:08', '2026-05-08 03:12:08', NULL),
(18, 'Yani', 'lia@gmail.id', '088210833343', 'KTP', '3201012107020013', 'Kamp kandang bogor', NULL, 'Indonesia', NULL, 3, '2026-05-08 16:14:46', '2026-05-23 01:17:07', NULL),
(19, 'Tangguh Era Lesmana', 'tangguhlesmn@gmail.com', '087751277728', 'KTP', '3514110206870007', NULL, NULL, 'Indonesia', NULL, 1, '2026-05-11 04:13:28', '2026-05-11 04:13:28', NULL),
(20, 'Imam Hanafi Al Mufti', 'hansdixon@gmail.com', '082142659346', 'KTP', '3323032806970004', NULL, NULL, 'Indonesia', NULL, 1, '2026-05-11 04:16:31', '2026-05-11 04:16:31', NULL),
(21, 'Abdul Rachman Mewar', 'abdmewari@gmail.com', '081906771578', 'KTP', '1271153001830001', NULL, NULL, 'Indonesia', NULL, 1, '2026-05-11 04:23:06', '2026-05-11 04:23:06', NULL),
(22, 'Weny Auliya Damayanti', 'wendauld@gmail.com', '083349008867', 'KTP', '3507085604030001', NULL, NULL, 'Indonesia', NULL, 1, '2026-05-11 05:45:26', '2026-05-11 05:45:26', NULL),
(23, 'Yudith Bagus', 'yudithb56@gmail.com', '087855524333', 'KTP', '3578200407860001', NULL, NULL, 'Indonesia', NULL, 1, '2026-05-11 14:21:57', '2026-05-11 14:21:57', NULL),
(24, 'Alvina Damayanti', 'alvinadamayantiad09@gmail.com', '0895329360806', 'KTP', '3578034209000002', NULL, NULL, 'Indonesia', NULL, 1, '2026-05-11 14:26:14', '2026-05-11 14:26:14', NULL),
(25, 'Anwar XXX', 'anwar@itats.ac.id', '081234567', 'KTP', '0123456789', 'Surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-11 16:16:57', '2026-05-11 16:16:58', NULL),
(26, 'Anda Pradana', 'farelhaha@gmail.com', '082334963324', 'KTP', NULL, 'Kalijudan Taruna 5/15-A RT 005 RW 003, Kalijudan, Mulyorejo, Surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-11 16:16:57', '2026-05-11 16:16:58', NULL),
(27, 'Rumny', 'lia@hoyelify.id', '085959102398', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 0, '2026-05-11 16:16:57', '2026-05-11 16:16:58', NULL),
(28, 'Muhammad riski', 'navy.kkp0624@gmail.com', '089680924876', 'KTP', '3578031406040002', 'Wonorejo indah timur 4/4 rungkut sby', NULL, 'Indonesia', NULL, 1, '2026-05-11 16:16:57', '2026-05-11 16:16:58', NULL),
(29, 'Anita', 'navy.kkp0624@gmail.com', '082313172882', 'KTP', '3302204507830005', 'Ringin asri 33/007 tegal dlimo BWI', NULL, 'Indonesia', NULL, 1, '2026-05-11 16:16:58', '2026-05-11 16:16:58', NULL),
(30, 'Runny', 'runny@gmail.id', '085959102398', 'KTP', NULL, 'Sumenep', NULL, 'Indonesia', NULL, 1, '2026-05-11 16:16:58', '2026-05-11 16:16:58', NULL),
(31, 'Sulis', 'navy.kkp0624@gmail.com', '083180323877', 'KTP', '3578045503860005', 'Kapas lor 2/35-B tambaksari sby', NULL, 'Indonesia', NULL, 1, '2026-05-11 16:16:58', '2026-05-11 16:16:58', NULL),
(32, 'Yasviena', 'navy.kkp0624@gmail.com', '085726689249', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 0, '2026-05-11 16:16:58', '2026-05-11 16:16:58', NULL),
(33, 'Rohimatul', 'lma@gmail.id', '085959102398', 'KTP', NULL, 'Sidotopo Surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-11 16:16:58', '2026-05-11 16:16:58', NULL),
(34, 'Mutiara Rizky', 'lia@gmail.id', '081217882605', 'KTP', '3526046902040002', 'Jl nangka Kamal - Bangkalan', NULL, 'Indonesia', NULL, 2, '2026-05-11 16:16:58', '2026-05-28 13:02:10', NULL),
(35, 'Muammad Firman Sanjaya', 'nabila@hotelify.id', '088901456386', 'KTP', '3525102504030803', NULL, NULL, 'Indonesia', NULL, 1, '2026-05-11 16:16:58', '2026-05-11 16:16:58', NULL),
(36, 'Zidan', 'zidan@gmail.id', '08122354855', 'KTP', '127113231202003', 'Medan labuhan Blok E no 12', NULL, 'Indonesia', NULL, 1, '2026-05-11 16:16:58', '2026-05-11 16:16:58', NULL),
(37, 'Senjani/irahwati', 'navy.kkp0624@gmail.com', '0895339343776', 'KTP', NULL, 'Gubeng klinsingan 1 KA/27 Sby', NULL, 'Indonesia', NULL, 1, '2026-05-11 16:16:58', '2026-05-11 16:16:58', NULL),
(38, 'Zendi', 'navy.kkp0624@gmail.com', '0895339343776', 'KTP', NULL, 'Sby', NULL, 'Indonesia', NULL, 1, '2026-05-11 16:16:58', '2026-05-11 16:16:58', NULL),
(39, 'Lukman', 'navy.kkp0624@gmail.com', '0811342174', 'KTP', NULL, 'Pamekasan', NULL, 'Indonesia', NULL, 3, '2026-05-11 16:16:58', '2026-05-13 21:09:50', NULL),
(40, 'Malvaleno', 'navy.kkp0624@gmail.com', '089692401155', 'KTP', NULL, 'Wonorejo rungkut sby', NULL, 'Indonesia', NULL, 1, '2026-05-11 16:16:58', '2026-05-11 16:16:58', NULL),
(41, 'Sulis/jupri', 'navy.kkp0624@gmail.com', '083180323877', 'KTP', '3578090308720001', 'Klampis ngasem sukolilo surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-11 16:16:58', '2026-05-11 16:16:58', NULL),
(42, 'Runny', 'lia@gmail.id', '085959102398', 'KTP', '3529185002050002', 'Dusungiriseneng', NULL, 'Indonesia', NULL, 2, '2026-05-11 17:29:05', '2026-06-03 13:14:02', NULL),
(43, 'Feni Yunita', 'fenita90@gmail.com', '085748965613', 'KTP', '3522105306900003', NULL, NULL, 'Indonesia', NULL, 1, '2026-05-12 01:42:19', '2026-05-12 01:42:19', NULL),
(44, 'Vegananda', 'navy.kkp0624@gmail.com', '089692401155', 'KTP', '3516170907050001', 'Dusun tanjung Rt.01Rw.04 dawar Mojokerto', NULL, 'Indonesia', NULL, 3, '2026-05-12 21:37:20', '2026-05-21 20:52:42', NULL),
(45, 'Efendi', 'navy.kkp0624@gmail.com', '083830777438', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 0, '2026-05-13 09:06:19', '2026-05-13 09:06:19', NULL),
(46, 'Runny', 'lia@gmail.id', '085959102398', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 1, '2026-05-13 21:11:13', '2026-05-13 21:11:13', NULL),
(47, 'Rafi', 'lia@gmail.id', '089514236161', 'KTP', '3578030608050001', 'Kedung Baruk Surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-13 21:15:34', '2026-05-13 21:15:34', NULL),
(48, 'Firza', 'lia@gmail.id', '0895337269003', 'KTP', '3515136008960009', 'Manyar sabrangan ,Mulyorejo  Surabaya', NULL, 'Indonesia', NULL, 2, '2026-05-14 07:51:34', '2026-05-15 09:28:24', NULL),
(49, 'Damus', 'navy.kkp0624@gmail.com', '085726689240', 'KTP', NULL, 'Hutari dolok pusuk II humbang hasundutan Sumut', NULL, 'Indonesia', NULL, 1, '2026-05-14 09:10:15', '2026-05-14 09:10:15', NULL),
(50, 'Calista', 'navy.kkp0624@gmail.com', '081231014555', 'KTP', NULL, 'Rungkut asri timur Sby', NULL, 'Indonesia', NULL, 1, '2026-05-14 12:29:31', '2026-05-14 12:29:31', NULL),
(51, 'Edo septyanto', 'navy.kkp0624@gmail.com', '081210814811', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 1, '2026-05-14 13:06:17', '2026-05-14 13:06:17', NULL),
(52, 'Shintya', 'lia@gmail.id', '087866142392', 'KTP', '3578276107010004', 'Putat gede Timur Surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-14 18:12:30', '2026-05-14 18:12:30', NULL),
(53, 'Syarifuddin', 'lia@gmail.id', '082314986004', 'KTP', '3529033001860001', 'Dusun giring barat Rt 003 Rw 001 Giring,Mading Sumenep', NULL, 'Indonesia', NULL, 1, '2026-05-15 09:05:07', '2026-05-15 09:05:07', NULL),
(54, 'Adi', 'lia@gmail.id', '085959102398', 'KTP', '357824604050001', 'Kutisari Utara Tenggilis Mejoyo surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-15 17:10:33', '2026-05-15 17:10:33', NULL),
(55, 'Lidya', 'navy.kkp0624@gmail.com', '085858436394', 'KTP', '3518036112060003', 'Tiripan berbek nganjuk jatim', NULL, 'Indonesia', NULL, 1, '2026-05-15 21:22:38', '2026-05-15 21:22:38', NULL),
(56, 'Wahyu Agung', 'lia@gmail.id', '081915450852', 'KTP', '3517172602030001', 'jombang', NULL, 'Indonesia', NULL, 1, '2026-05-16 08:31:52', '2026-05-16 08:31:52', NULL),
(57, 'Chaisyah Rani', 'lia@gmail.id', '085895812998', 'KTP', '3578114604020002', 'Rusun sombo Siwalankerto surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-17 00:44:08', '2026-05-17 00:44:08', NULL),
(58, 'Achmad', 'lia@gmail.id', '082147902451', 'KTP', '3525092111050001', 'Sunan Ampel Wadeng Sidayu-Gresik', NULL, 'Indonesia', NULL, 1, '2026-05-17 17:27:27', '2026-05-17 17:27:27', NULL),
(59, 'Saddam', 'lia@gmail.id', '085374202242', 'KTP', '2101072003030905', 'Jl indunsuri Tanjung permai kuala logam', NULL, 'Indonesia', NULL, 2, '2026-05-18 16:06:11', '2026-06-02 03:45:47', NULL),
(60, 'Verza Hilman', 'rockyverz18@yahoo.co.id', '081818675888', 'KTP', '3529201703900002', NULL, NULL, 'Indonesia', NULL, 1, '2026-05-19 05:57:11', '2026-05-19 05:57:11', NULL),
(61, 'Aini', 'navy.kkp0624@gmail.com', '081553745616', 'KTP', '3578154707030002', 'Kedinding kenjeran sby', NULL, 'Indonesia', NULL, 1, '2026-05-19 14:18:01', '2026-05-19 14:18:01', NULL),
(62, 'Aab', 'lia@gmail.id', '082331007394', 'KTP', '1111111111111', 'Pamekasan', NULL, 'Indonesia', NULL, 1, '2026-05-21 16:23:11', '2026-06-02 13:16:16', NULL),
(63, 'Dita', 'lia@gmail.id', '085641553364', 'KTP', '3519026504060001', 'Glonggong madiun', NULL, 'Indonesia', NULL, 2, '2026-05-21 16:26:00', '2026-06-04 04:46:34', NULL),
(64, 'Vegananda', 'navy.kkp0624@gmail.com', '089692401155', 'KTP', NULL, 'Dusun tanjung Rt.01Rw.04 dawar Mojokerto', NULL, 'Indonesia', NULL, 1, '2026-05-21 20:48:33', '2026-05-21 20:48:33', NULL),
(65, 'Nabila', 'lia@gmail.id', '085959102398', 'KTP', '3678276607030002', 'Simorejo sari B surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-22 06:13:16', '2026-05-22 06:13:16', NULL),
(66, 'Arif', 'navy.kkp0624@gmail.com', '081330096274', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 1, '2026-05-22 09:41:32', '2026-05-22 09:41:32', NULL),
(67, 'Nia', 'lia@gmail.id', '08983353474', 'KTP', '3578174712980001', 'Gading Tambaksari surabaya', NULL, 'Indonesia', NULL, 2, '2026-05-22 16:31:14', '2026-06-04 06:37:00', NULL),
(68, 'Zaidan', 'zaida03@gmail.com', '087728148028', 'KTP', '1271132312020003', NULL, NULL, 'Indonesia', NULL, 1, '2026-05-23 04:42:18', '2026-05-23 04:42:18', NULL),
(69, 'Arif', 'navy.kkp0624@gmail.com', '089692401155', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 1, '2026-05-23 05:25:37', '2026-05-23 05:25:37', NULL),
(70, 'Muhammad Adi', 'lia@gmail.id', '081558711866', 'KTP', '15140504000725', 'Kutisari Utara Surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-23 17:38:21', '2026-05-23 17:38:21', NULL),
(71, 'Putri', 'navy.kkp0624@gmail.com', '085856426260', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 1, '2026-05-23 19:07:22', '2026-05-23 19:07:22', NULL),
(72, 'Dimas', 'lia@gmail.id', '085959102398', 'KTP', '3578112811040002', 'Donorejo kapasan Surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-23 23:16:15', '2026-05-23 23:16:15', NULL),
(73, 'Dhani', 'lia@gmail.id', '081249438903', 'KTP', '3527121611030002', 'Dsn sumber Bhakti sampang', NULL, 'Indonesia', NULL, 1, '2026-05-23 23:18:44', '2026-05-23 23:18:44', NULL),
(74, 'Moh. Rohid', 'mrohid231@gmail.com', '083388901278', 'KTP', '3526100111050007', NULL, NULL, 'Indonesia', NULL, 1, '2026-05-24 07:53:43', '2026-05-24 07:53:43', NULL),
(75, 'I Nyoman Sudarsana', 'sudarsananyoman23@gmail.com', '082139009181', 'KTP', '7309012607660001', NULL, NULL, 'Indonesia', NULL, 1, '2026-05-24 07:58:44', '2026-05-24 07:58:44', NULL),
(76, 'Girion Jikwa', 'jikwaeze@gmail.com', '085707771948', NULL, NULL, NULL, NULL, 'Indonesia', NULL, 1, '2026-05-24 13:12:29', '2026-05-24 13:12:29', NULL),
(77, 'Rima', 'navy.kkp0624@gmail.com', '082223457643', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 1, '2026-05-25 10:59:04', '2026-05-25 10:59:04', NULL),
(78, 'Berliantino Muhammad Elsyaputera', 'berliantino@gmail.com', '081297930315', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 0, '2026-05-26 04:14:31', '2026-05-26 04:14:31', NULL),
(79, 'Rizky Kartika', 'lia@gmail.id', '088210833343', 'KTP', '3578035510970003', 'Panjang jiwo  Tenggilis Mejoyo Surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-26 06:27:46', '2026-05-26 06:27:46', NULL),
(80, 'Agus Triyono', 'nabila@hotelify.id', '087880566252', NULL, NULL, NULL, NULL, 'Indonesia', NULL, 0, '2026-05-26 06:59:10', '2026-05-26 06:59:10', NULL),
(81, 'Rini', 'lia@gmail.id', '088210833343', 'KTP', NULL, 'Panjang jiwo Tenggilis mejoyo Surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-27 04:58:02', '2026-05-27 04:58:02', NULL),
(82, 'Hans', 'lia@gmail.id', '085959102398', 'KTP', '3571020307710005', 'Brawijaya pocana Kediri Jawa Timur', NULL, 'Indonesia', NULL, 1, '2026-05-27 07:02:15', '2026-05-27 07:02:15', NULL),
(83, 'Hasto', 'lia@gmail.id', '081281105742', 'KTP', '3175030301780008', 'Jl harapan jaya Cipinang Melayu  jakarta timur', NULL, 'Indonesia', NULL, 1, '2026-05-28 04:08:53', '2026-05-28 04:08:53', NULL),
(84, 'Jimmy antonius', 'lia@gmail.id', '082141208402', 'KTP', NULL, 'Kapas gading Masya dukuh setro tambaksari surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-28 11:31:48', '2026-05-28 11:31:48', NULL),
(85, 'Fitriya', 'lia@gmail.id', '085780445816', 'KTP', '3216205901970001', 'Jl Anda Cikarang Baru Bekasi', NULL, 'Indonesia', NULL, 2, '2026-05-29 05:31:15', '2026-05-30 10:50:20', NULL),
(86, 'Lia', 'lia@gmail.id', '085546497763', 'KTP', '3213225311940001', 'Gambiran Prigen Pasuruan', NULL, 'Indonesia', NULL, 1, '2026-05-29 13:09:18', '2026-05-29 13:09:18', NULL),
(87, 'Muhammad Rizky', 'lia@gmail.id', '089680924876', 'KTP', NULL, 'Surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-29 15:27:08', '2026-05-29 15:27:08', NULL),
(88, 'Ima', 'lia@gmail.id', '081359737639', 'KTP', '3578166701020001', 'Sidotopo sekolahan', NULL, 'Indonesia', NULL, 1, '2026-05-30 12:17:44', '2026-05-30 12:17:44', NULL),
(89, 'Tya', 'lia@gmail.id', '087866142392', 'KTP', NULL, 'Putat gede surabaya', NULL, 'Indonesia', NULL, 1, '2026-05-30 15:06:06', '2026-05-30 15:06:06', NULL),
(90, 'Yufi', 'lia@gmail.id', '081935145276', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 1, '2026-05-31 09:26:01', '2026-05-31 09:26:01', NULL),
(91, 'Dimas', 'navy.kkp0624@gmail.com', '081334098077', 'KTP', '3526016201940001', 'Kemayoran bangkalan madura', NULL, 'Indonesia', NULL, 1, '2026-05-31 10:44:57', '2026-05-31 10:44:57', NULL),
(92, 'Musa', 'navy.kkp0624@gmail.com', '085726689249', 'KTP', NULL, 'Sidowayan beji pasuruan', NULL, 'Indonesia', NULL, 1, '2026-06-01 00:09:06', '2026-06-01 00:09:06', NULL),
(93, 'Robi', 'navy.kkp0624@gmail.com', '08891962165', 'KTP', NULL, 'Tambak wedi surabaya', NULL, 'Indonesia', NULL, 1, '2026-06-01 03:38:45', '2026-06-01 03:38:45', NULL),
(94, 'Pras/jaywali', 'navy.kkp0624@gmail.com', '0811342174', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 1, '2026-06-01 19:57:31', '2026-06-01 19:57:31', NULL),
(95, 'M Tri Wahyudi', 'wahyuditri33@gmail.com', '082147902451', 'KTP', '3524072801960001', NULL, NULL, 'Indonesia', NULL, 1, '2026-06-02 00:08:30', '2026-06-02 00:08:30', NULL),
(96, 'Dimas Prawiraharja', 'dimsharja@gmail.com', '085648866533', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 1, '2026-06-02 00:10:51', '2026-06-02 00:10:51', NULL),
(97, 'Anisa nur', 'lia@gmail.id', '088210833343', 'KTP', '32040642050500001', 'Knp Babakan Saluyu Cimenya Bandung', NULL, 'Indonesia', NULL, 1, '2026-06-02 09:50:34', '2026-06-02 09:50:34', NULL),
(98, 'Anisa', 'lia@gmail.id', '08999279687', 'KTP', NULL, 'Kp Babakan Saluyu Cimenyan Bandung', NULL, 'Indonesia', NULL, 1, '2026-06-03 11:11:09', '2026-06-03 11:11:09', NULL),
(99, 'Yudith', 'lia@gmail.id', '087855524333', 'KTP', '3578100407860010', 'Ploso tambak surabaya', NULL, 'Indonesia', NULL, 1, '2026-06-03 13:11:06', '2026-06-03 13:11:06', NULL),
(100, 'Danny Sadewa', 'dannyhars48@gmail.com', '081252241248', 'KTP', '3578062905020005', 'Banyu Urip Kidul 2/127', NULL, 'Indonesia', NULL, 0, '2026-06-05 14:51:28', '2026-06-05 14:51:28', NULL),
(101, 'Rizki sugeng', 'lia@gmail.id', '089680924876', 'KTP', '36780314060002', 'Wonorejo indah timur Surabaya', NULL, 'Indonesia', NULL, 1, '2026-06-05 16:16:43', '2026-06-05 16:16:43', NULL),
(102, 'Putri', 'navy.kkp0624@gmail.com', '0882019774412', 'KTP', NULL, NULL, NULL, 'Indonesia', NULL, 1, '2026-06-05 17:57:37', '2026-06-05 17:57:37', NULL),
(103, 'Zaidan', 'lia@gmail.id', '0895401153168', 'KTP', NULL, 'Medan labuhan', NULL, 'Indonesia', NULL, 1, '2026-06-05 23:58:03', '2026-06-05 23:58:03', NULL),
(104, 'Fatmawati', 'fatmahirai@gmail.com', '082221795988', 'KTP', '3526104502050005', NULL, NULL, 'Indonesia', NULL, 1, '2026-06-06 14:53:53', '2026-06-06 14:53:53', NULL),
(105, 'Winda puji', 'lia@gmail.id', '087851755196', 'KTP', '3529054804990002', 'Perum Bantuan Sumenep', NULL, 'Indonesia', NULL, 1, '2026-06-06 16:24:37', '2026-06-06 16:24:37', NULL),
(106, 'M indra', 'lia@gmail.id', '087764135995', 'KTP', '3520161105000002', 'Mojopurno magetan', NULL, 'Indonesia', NULL, 1, '2026-06-06 16:30:57', '2026-06-06 16:30:57', NULL),
(107, 'M Adi', 'lia@gmail.id', '081558711866', 'KTP', '357824260405000', 'Kutisari Utara Tenggilis Mejoyo', NULL, 'Indonesia', NULL, 1, '2026-06-06 22:06:42', '2026-06-06 22:06:42', NULL),
(108, 'Dimas', 'lia@gmail.id', '085648866533', 'KTP', '35781112811040002', 'Kapasan Simokerto surabaya', NULL, 'Indonesia', NULL, 1, '2026-06-06 22:11:17', '2026-06-06 22:11:17', NULL),
(109, 'Nanda', 'navy.kkp0624@gmail.com', '0895383615200', 'KTP', '3578091205050002', 'Menur pumpungan sukolilo sby', NULL, 'Indonesia', NULL, 1, '2026-06-07 04:28:59', '2026-06-07 04:28:59', NULL),
(110, 'Jihan Umaira', 'jihanmaira@gmail.com', '081572971364', 'KTP', '6303157012970001', NULL, NULL, 'Indonesia', NULL, 1, '2026-06-07 18:14:19', '2026-06-07 18:14:19', NULL),
(111, 'Habib', 'bellagagarinsukma@gmail.com', '087850880877', 'KTP', '3578212002990001', NULL, NULL, 'Indonesia', NULL, 1, '2026-06-08 09:46:27', '2026-06-08 09:46:27', NULL),
(112, 'Rafi', 'bellagagarinsukma@gmail.com', '081392312285', 'KTP', '3578043005070001', NULL, NULL, 'Indonesia', NULL, 1, '2026-06-08 09:50:00', '2026-06-08 09:50:00', NULL),
(113, 'Adelia t', 'lia@gmail.id', '0881026256625', 'KTP', '3578106701040004', 'Lebak indah Utara Surabaya', NULL, 'Indonesia', NULL, 1, '2026-06-08 10:34:59', '2026-06-08 10:34:59', NULL),
(114, 'Hartanto Karti Raharjo', 'nabila@hotelify.id', '081289177654', 'KTP', '3201020904710006', NULL, NULL, 'Indonesia', NULL, 1, '2026-06-08 12:37:07', '2026-06-08 12:37:07', NULL),
(115, 'Satrio', 'lia@gmail.id', '082332880987', 'KTP', '3523122609020001', 'Dsn Remen Tuban', NULL, 'Indonesia', NULL, 1, '2026-06-08 13:03:46', '2026-06-08 13:03:46', NULL),
(116, 'Quena', 'lia@gmail.id', '085157356686', 'KTP', '3512064204070004', 'Pb Sudirman Situbondo', NULL, 'Indonesia', NULL, 1, '2026-06-08 13:08:17', '2026-06-08 13:08:17', NULL),
(117, 'Nabilah', 'lia@gmail.id', '081230732696', 'KTP', '357827660603002', 'Simorejo sari surabaya', NULL, 'Indonesia', NULL, 1, '2026-06-08 17:16:32', '2026-06-08 17:16:32', NULL),
(118, 'Danny', 'navy.kkp0624@gmail.com', '081252241248', 'KTP', '3578052905020005', 'Banyu urip kidul sawahan surabaya', NULL, 'Indonesia', NULL, 1, '2026-06-08 21:54:34', '2026-06-08 21:54:34', NULL),
(119, 'Huda', 'navy.kkp0624@gmail.com', '08819074281', 'KTP', '3578070409070001', 'Pacar kembang sby', NULL, 'Indonesia', NULL, 1, '2026-06-09 03:13:45', '2026-06-09 03:13:45', NULL),
(120, 'Iqbal', 'bellagagarinsukma@gmail.com', '089524584816', 'KTP', '3578166907060013', NULL, NULL, 'Indonesia', NULL, 1, '2026-06-09 07:31:20', '2026-06-09 07:31:20', NULL),
(121, 'Leo', 'bellagagarinsukma@gmail.com', '085748139681', 'KTP', '3522040903070002', NULL, NULL, 'Indonesia', NULL, 1, '2026-06-09 07:33:24', '2026-06-09 07:33:24', NULL),
(122, 'Daffa', 'bellagagarinsukma@gmail.com', '085157356686', 'KTP', '3523162312040002', NULL, NULL, 'Indonesia', NULL, 1, '2026-06-09 07:38:12', '2026-06-09 07:38:12', NULL),
(123, 'Rian', 'bellagagarinsukma@gmail.com', '088994039536', 'KTP', '3577012507040002', NULL, NULL, 'Indonesia', NULL, 1, '2026-06-09 07:40:18', '2026-06-09 07:40:18', NULL),
(124, 'Achmad', 'bellagagarinsukma@gmail.com', '081234837317', 'KTP', '3515070209920001', NULL, NULL, 'Indonesia', NULL, 1, '2026-06-09 07:42:34', '2026-06-09 07:42:34', NULL),
(125, 'Digdaya', 'lia@gmail.id', '085641553364', 'KTP', '14240704000011', 'DS Karanglewas Purbalingga', NULL, 'Indonesia', NULL, 1, '2026-06-09 07:53:45', '2026-06-09 07:53:45', NULL),
(126, 'Ilham', 'bellagagarinsukma@gmail.com', '081358722001', 'KTP', '3578103007010003', NULL, NULL, 'Indonesia', NULL, 1, '2026-06-09 09:00:45', '2026-06-09 09:00:45', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `guests`
--
ALTER TABLE `guests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `guests_id_number_unique` (`id_number`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `guests`
--
ALTER TABLE `guests`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=127;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
