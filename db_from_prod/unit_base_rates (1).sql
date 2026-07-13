-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 09, 2026 at 11:20 PM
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
-- Table structure for table `unit_base_rates`
--

CREATE TABLE `unit_base_rates` (
  `id` bigint UNSIGNED NOT NULL,
  `unit_id` bigint UNSIGNED NOT NULL,
  `effective_from` date NOT NULL,
  `effective_until` date DEFAULT NULL,
  `rate_type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'daily',
  `allows_flexible` tinyint(1) NOT NULL DEFAULT '0',
  `display_rate_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Untuk tipe flexible: harga mana yang ditampilkan di card (daily/monthly/yearly)',
  `daily_rate` decimal(14,2) NOT NULL,
  `monthly_rate` decimal(14,2) DEFAULT NULL,
  `yearly_rate` decimal(14,2) DEFAULT NULL,
  `currency` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'IDR',
  `min_nights` smallint UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `unit_base_rates`
--

INSERT INTO `unit_base_rates` (`id`, `unit_id`, `effective_from`, `effective_until`, `rate_type`, `allows_flexible`, `display_rate_type`, `daily_rate`, `monthly_rate`, `yearly_rate`, `currency`, `min_nights`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-04-03', NULL, 'daily', 0, NULL, 350000.00, NULL, NULL, 'IDR', NULL, 1, '2026-04-03 06:54:14', '2026-04-29 05:55:11'),
(2, 3, '2026-04-05', NULL, 'daily', 0, NULL, 350000.00, NULL, NULL, 'IDR', NULL, 1, '2026-04-05 13:02:26', '2026-04-29 05:54:55'),
(3, 2, '2026-04-05', NULL, 'flexible', 1, 'monthly', 250000.00, 1600000.00, 16000000.00, 'IDR', NULL, 1, '2026-04-05 13:12:13', '2026-04-25 08:20:45'),
(4, 13, '2026-04-06', NULL, 'monthly', 0, NULL, 0.00, 2000000.00, NULL, 'IDR', NULL, 1, '2026-04-06 08:45:34', '2026-04-06 08:45:34'),
(5, 51, '2026-04-06', NULL, 'flexible', 1, 'daily', 550000.00, 5500000.00, 45000000.00, 'IDR', NULL, 1, '2026-04-06 08:46:41', '2026-04-30 05:46:42'),
(6, 12, '2026-04-06', NULL, 'flexible', 1, 'daily', 850000.00, 9000000.00, 75000000.00, 'IDR', NULL, 1, '2026-04-06 08:47:21', '2026-04-30 05:28:49'),
(7, 10, '2026-04-06', NULL, 'flexible', 1, 'monthly', 525000.00, 5500000.00, 45000000.00, 'IDR', NULL, 1, '2026-04-06 08:47:52', '2026-04-30 05:27:55'),
(8, 54, '2026-04-06', NULL, 'flexible', 1, 'daily', 325000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 08:48:53', '2026-04-30 05:47:36'),
(9, 26, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 08:50:10', '2026-04-30 05:33:45'),
(10, 27, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 08:50:41', '2026-04-30 05:34:07'),
(11, 21, '2026-04-06', NULL, 'flexible', 1, 'daily', 500000.00, 5500000.00, 45000000.00, 'IDR', NULL, 1, '2026-04-06 08:52:02', '2026-05-19 05:18:16'),
(12, 55, '2026-04-06', NULL, 'monthly', 0, NULL, 0.00, 1700000.00, NULL, 'IDR', NULL, 1, '2026-04-06 08:52:23', '2026-04-06 08:52:23'),
(13, 22, '2026-04-06', NULL, 'flexible', 1, 'daily', 525000.00, 5500000.00, 45000000.00, 'IDR', NULL, 1, '2026-04-06 08:53:00', '2026-04-30 05:31:58'),
(14, 23, '2026-04-06', NULL, 'flexible', 1, 'daily', 525000.00, 5500000.00, 45000000.00, 'IDR', NULL, 1, '2026-04-06 08:53:23', '2026-04-30 05:32:25'),
(15, 24, '2026-04-06', NULL, 'flexible', 1, 'daily', 525000.00, 5500000.00, 45000000.00, 'IDR', NULL, 1, '2026-04-06 08:54:02', '2026-04-30 05:32:57'),
(16, 28, '2026-04-06', NULL, 'flexible', 1, 'daily', 325000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 08:54:27', '2026-04-30 05:34:48'),
(17, 4, '2026-04-06', NULL, 'monthly', 0, NULL, 0.00, 1600000.00, NULL, 'IDR', NULL, 1, '2026-04-06 08:54:51', '2026-04-06 08:54:51'),
(18, 56, '2026-04-06', NULL, 'yearly', 0, NULL, 0.00, NULL, 20000000.00, 'IDR', NULL, 1, '2026-04-06 08:55:12', '2026-04-30 05:48:20'),
(19, 29, '2026-04-06', NULL, 'flexible', 1, 'daily', 325000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 08:55:36', '2026-04-30 05:35:11'),
(20, 25, '2026-04-06', NULL, 'flexible', 1, 'daily', 825000.00, 9000000.00, 75000000.00, 'IDR', NULL, 1, '2026-04-06 08:56:06', '2026-04-30 05:33:20'),
(21, 15, '2026-04-06', NULL, 'flexible', 1, 'daily', 325000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 08:56:49', '2026-04-30 05:29:33'),
(22, 16, '2026-04-06', NULL, 'monthly', 0, NULL, 0.00, 1600000.00, NULL, 'IDR', NULL, 1, '2026-04-06 08:57:29', '2026-04-30 05:29:51'),
(23, 57, '2026-04-06', NULL, 'yearly', 0, NULL, 0.00, NULL, 25000000.00, 'IDR', NULL, 1, '2026-04-06 08:57:56', '2026-04-30 05:47:57'),
(24, 5, '2026-04-06', NULL, 'monthly', 0, NULL, 0.00, 2000000.00, NULL, 'IDR', NULL, 1, '2026-04-06 08:59:28', '2026-04-06 08:59:28'),
(25, 30, '2026-04-06', NULL, 'flexible', 1, 'daily', 325000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 08:59:48', '2026-04-30 05:35:35'),
(26, 17, '2026-04-06', NULL, 'flexible', 1, 'daily', 325000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:00:33', '2026-04-30 05:30:08'),
(27, 31, '2026-04-06', NULL, 'flexible', 1, 'daily', 325000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:00:57', '2026-04-30 05:35:52'),
(28, 32, '2026-04-06', NULL, 'flexible', 1, 'daily', 325000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:01:19', '2026-04-30 05:36:19'),
(29, 6, '2026-04-06', NULL, 'monthly', 0, NULL, 0.00, 2000000.00, NULL, 'IDR', NULL, 1, '2026-04-06 09:01:33', '2026-04-06 09:01:33'),
(30, 33, '2026-04-06', NULL, 'flexible', 1, 'daily', 325000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:01:59', '2026-04-30 05:36:38'),
(31, 34, '2026-04-06', NULL, 'flexible', 1, 'daily', 325000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:02:52', '2026-04-30 05:36:57'),
(32, 58, '2026-04-06', NULL, 'yearly', 0, NULL, 0.00, NULL, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:03:02', '2026-04-30 05:48:40'),
(33, 35, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:04:44', '2026-04-30 05:37:14'),
(34, 43, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:13:26', '2026-04-30 05:41:31'),
(35, 36, '2026-04-06', NULL, 'flexible', 1, 'daily', 325000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:13:52', '2026-04-30 05:37:30'),
(36, 37, '2026-04-06', NULL, 'flexible', 1, 'daily', 325000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:14:28', '2026-04-30 05:37:59'),
(37, 7, '2026-04-06', NULL, 'monthly', 0, NULL, 0.00, 2000000.00, NULL, 'IDR', NULL, 1, '2026-04-06 09:14:40', '2026-04-30 05:27:34'),
(38, 18, '2026-04-06', NULL, 'monthly', 0, NULL, 0.00, 1600000.00, NULL, 'IDR', NULL, 1, '2026-04-06 09:15:00', '2026-04-30 05:30:29'),
(39, 19, '2026-04-06', NULL, 'monthly', 0, NULL, 0.00, 1600000.00, NULL, 'IDR', NULL, 1, '2026-04-06 09:15:26', '2026-04-30 05:30:46'),
(40, 38, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:15:42', '2026-04-30 05:38:24'),
(41, 59, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:16:06', '2026-04-30 05:49:19'),
(42, 39, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:16:34', '2026-04-30 05:38:43'),
(43, 52, '2026-04-06', NULL, 'flexible', 1, 'daily', 550000.00, 5500000.00, 45000000.00, 'IDR', NULL, 1, '2026-04-06 09:17:22', '2026-04-30 05:47:07'),
(44, 8, '2026-04-06', NULL, 'monthly', 0, NULL, 0.00, 2000000.00, NULL, 'IDR', NULL, 1, '2026-04-06 09:17:42', '2026-04-06 09:17:42'),
(45, 9, '2026-04-06', NULL, 'monthly', 0, NULL, 0.00, 2000000.00, NULL, 'IDR', NULL, 1, '2026-04-06 09:18:44', '2026-04-30 05:27:21'),
(46, 40, '2026-04-06', NULL, 'flexible', 1, 'daily', 325000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:19:06', '2026-04-30 05:39:03'),
(47, 60, '2026-04-06', NULL, 'yearly', 0, NULL, 0.00, NULL, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:19:24', '2026-04-30 05:49:42'),
(48, 14, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:19:50', '2026-04-30 05:29:14'),
(49, 42, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:22:20', '2026-04-30 05:40:41'),
(50, 20, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:22:40', '2026-04-30 05:31:08'),
(51, 11, '2026-04-06', NULL, 'flexible', 1, 'daily', 525000.00, 5500000.00, 45000000.00, 'IDR', NULL, 1, '2026-04-06 09:23:02', '2026-04-30 05:28:17'),
(52, 53, '2026-04-06', NULL, 'monthly', 0, NULL, 0.00, 3700000.00, NULL, 'IDR', NULL, 1, '2026-04-06 09:24:57', '2026-04-06 09:24:57'),
(53, 44, '2026-04-06', NULL, 'flexible', 1, 'daily', 325000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:25:19', '2026-04-30 05:41:51'),
(54, 41, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:25:33', '2026-04-30 05:39:24'),
(55, 45, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:25:51', '2026-04-30 05:44:30'),
(56, 46, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:26:10', '2026-04-30 05:44:50'),
(57, 47, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:26:32', '2026-04-30 05:45:15'),
(58, 48, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:27:04', '2026-04-30 05:45:33'),
(59, 49, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:27:22', '2026-04-30 05:46:00'),
(60, 50, '2026-04-06', NULL, 'flexible', 1, 'daily', 350000.00, 3000000.00, 25000000.00, 'IDR', NULL, 1, '2026-04-06 09:27:41', '2026-04-30 05:46:20'),
(62, 2, '2026-04-25', NULL, 'flexible', 1, 'monthly', 250000.00, 1600000.00, 16000000.00, 'IDR', NULL, 1, '2026-04-25 08:19:35', '2026-04-25 08:19:35'),
(63, 62, '2026-04-25', NULL, 'monthly', 0, NULL, 0.00, 4500000.00, NULL, 'IDR', NULL, 1, '2026-04-25 08:19:55', '2026-04-25 08:19:55');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `unit_base_rates`
--
ALTER TABLE `unit_base_rates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `unit_base_rates_unit_id_effective_from_effective_until_index` (`unit_id`,`effective_from`,`effective_until`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `unit_base_rates`
--
ALTER TABLE `unit_base_rates`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `unit_base_rates`
--
ALTER TABLE `unit_base_rates`
  ADD CONSTRAINT `unit_base_rates_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
