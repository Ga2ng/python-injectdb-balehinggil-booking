-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 13, 2026 at 10:58 PM
-- Server version: 8.0.46-cll-lve
-- PHP Version: 8.4.22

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
-- Table structure for table `units`
--

CREATE TABLE `units` (
  `id` bigint UNSIGNED NOT NULL,
  `unit_number` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `building_tower` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `floor_level` tinyint UNSIGNED DEFAULT NULL,
  `room_number` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit_type_id` bigint UNSIGNED DEFAULT NULL,
  `unit_view_id` bigint UNSIGNED DEFAULT NULL,
  `interior_type_id` bigint UNSIGNED DEFAULT NULL,
  `owner_id` bigint UNSIGNED DEFAULT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `rental_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'vacant',
  `occupancy_count` int UNSIGNED NOT NULL DEFAULT '0',
  `issues` text COLLATE utf8mb4_unicode_ci,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `selling_daily_rate` decimal(14,2) DEFAULT NULL COMMENT 'Harga jual per malam yang bisa diatur pemilik unit; tidak boleh di bawah base rate',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `units`
--

INSERT INTO `units` (`id`, `unit_number`, `unit_name`, `building_tower`, `floor_level`, `room_number`, `unit_type_id`, `unit_view_id`, `interior_type_id`, `owner_id`, `user_id`, `rental_status`, `occupancy_count`, `issues`, `notes`, `is_active`, `selling_daily_rate`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'A-26-18', 'Studio View Pool', 'A', 26, '18', 1, 2, 3, 3, NULL, 'daily', 2, NULL, '<p>Consequatur, dolore .</p>', 1, NULL, '2026-04-03 06:53:59', '2026-04-10 08:01:57', NULL),
(2, 'A-26-21', 'Studio View Pool', 'A', 26, '21', 1, 2, 2, 2, NULL, 'flexible', 1, NULL, '<p><br></p>', 0, NULL, '2026-04-05 12:59:51', '2026-04-29 05:59:56', NULL),
(3, 'A-26-35', 'Studio View Pool', 'A', 26, '35', 1, 2, 3, 3, NULL, 'daily', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-05 13:01:41', '2026-05-06 14:53:51', NULL),
(4, 'B-06-09', 'Studio View Mountain', 'B', 6, '09', 1, 3, 2, 1, NULL, 'monthly', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-05 13:15:25', '2026-04-25 07:21:25', NULL),
(5, 'B-15-29', 'Studio View Mountain', 'B', 15, '29', 1, 3, 1, 2, NULL, 'monthly', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-05 13:16:29', '2026-04-25 07:24:45', NULL),
(6, 'B-17-29', 'Studio View Mountain', 'B', 17, '29', 1, 3, 1, 2, NULL, 'monthly', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-05 13:17:28', '2026-04-25 07:25:37', NULL),
(7, 'B-19-30', 'Studio View Mountain', 'B', 19, '30', 1, 3, 1, 2, NULL, 'monthly', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-05 13:18:28', '2026-04-25 07:27:08', NULL),
(8, 'B-25-30', 'Studio View Mountain', 'B', 25, '30', 1, 3, 1, 2, NULL, 'monthly', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-05 13:19:41', '2026-04-25 07:27:55', NULL),
(9, 'B-26-21', 'Studio View Pool', 'B', 26, '21', 1, 2, 1, 2, NULL, 'monthly', 1, NULL, '<p><br></p>', 0, NULL, '2026-04-05 13:20:29', '2026-04-30 12:54:24', NULL),
(10, 'A-11-62', '2BR View Sky Garden', 'A', 11, '62', 2, 4, 3, 1, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-05 13:21:52', '2026-04-26 07:11:17', NULL),
(11, 'B-27-32', '2BR View Sea', 'B', 27, '32', 2, 1, 3, 3, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-05 13:24:03', '2026-04-26 07:39:49', NULL),
(12, 'A-07-61', '3BR View City', 'A', 7, '61', 3, 5, 3, NULL, NULL, 'flexible', 1, NULL, '<p><br></p>', 0, NULL, '2026-04-05 13:26:35', '2026-04-29 05:56:30', NULL),
(13, 'A-03-37', 'Studio View Mountain', 'A', 3, '37', 1, 3, 1, 1, NULL, 'monthly', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 04:46:11', '2026-05-07 03:51:38', NULL),
(14, 'B-27-26', 'Studio View Mountain', 'B', 27, '26', 1, 3, 3, 4, NULL, 'flexible', 1, NULL, '<p><br></p>', 0, NULL, '2026-04-06 04:50:17', '2026-04-06 04:50:17', NULL),
(15, 'B-11-36', 'Studio View Sea Garden', 'B', 11, '36', 1, 6, 3, 1, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 04:54:30', '2026-04-06 04:54:30', NULL),
(16, 'B-12-29', 'Studio View Mountain', 'B', 12, '29', 1, 3, 2, 2, NULL, 'monthly', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 04:55:50', '2026-04-25 07:31:08', NULL),
(17, 'B-16-29', 'Studio View Mountain', 'B', 16, '29', 1, 3, 3, 2, NULL, 'flexible', 1, NULL, '<p><br></p>', 0, NULL, '2026-04-06 04:57:47', '2026-04-30 12:45:24', NULL),
(18, 'B-20-20', 'Studio View Pool', 'B', 20, '20', 1, 2, 2, 1, NULL, 'monthly', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 04:59:41', '2026-07-06 12:22:27', NULL),
(19, 'B-22-25', 'Studio View Mountain', 'B', 22, '25', 1, 3, 2, 2, NULL, 'monthly', 1, NULL, '<p><br></p>', 0, NULL, '2026-04-06 05:01:10', '2026-04-30 12:53:24', NULL),
(20, 'B-27-30', 'Studio View Mountain', 'B', 27, '30', 1, 3, 3, 4, NULL, 'flexible', 0, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:02:22', '2026-07-06 07:56:46', NULL),
(21, 'A-26-61', '2BR View City', 'A', 26, '61', 2, 5, 3, 1, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:05:37', '2026-04-26 06:46:19', NULL),
(22, 'A-31-06', '2BR View Pool', 'A', 31, '06', 2, 2, 3, 3, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:07:20', '2026-04-26 07:36:44', NULL),
(23, 'A-31-07', '2BR View Pool', 'A', 31, '07', 2, 2, 3, 3, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:12:56', '2026-04-26 07:51:49', NULL),
(24, 'A-31-08', '2BR View Pool', 'A', 31, '08', 2, 2, 3, 3, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:13:41', '2026-04-26 07:35:41', NULL),
(25, 'B-11-35', '3BR View Sea Garden', 'B', 11, '35', 3, 6, 3, 1, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:15:24', '2026-04-26 07:06:04', NULL),
(26, 'A-26-31', 'Studio View Pool', 'A', 26, '31', 1, 2, 3, 3, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:17:27', '2026-04-10 05:53:54', NULL),
(27, 'A-26-33', 'Studio View Pool', 'A', 26, '33', 1, 2, 3, 3, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:19:39', '2026-04-25 07:14:43', NULL),
(28, 'B-05-20', 'Studio View Pool', 'B', 5, '20', 1, 2, 3, 1, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:21:04', '2026-04-25 07:56:48', NULL),
(29, 'B-11-25', 'Studio View Mountain', 'B', 11, '25', 1, 3, 3, 1, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:21:48', '2026-04-06 05:21:48', NULL),
(30, 'B-16-03', 'Studio View Suramadu', 'B', 16, '03', 1, 3, 3, 2, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:23:08', '2026-04-06 05:23:08', NULL),
(31, 'B-17-02', 'Studio View Mountain', 'B', 17, '02', 1, 3, 3, 2, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:25:09', '2026-04-10 02:41:55', NULL),
(32, 'B-17-21', 'Studio View Pool', 'B', 17, '21', 1, 2, 3, 2, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:26:11', '2026-04-06 05:26:11', NULL),
(33, 'B-18-29', 'Studio View Mountain', 'B', 18, '29', 1, 3, 3, 2, NULL, 'flexible', 0, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:27:30', '2026-04-26 12:54:45', NULL),
(34, 'B-18-30', 'Studio View Mountain', 'B', 18, '30', 1, 3, 3, 2, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:40:37', '2026-04-26 07:56:12', NULL),
(35, 'B-19-21', 'Studio View Pool', 'B', 19, '21', 1, 2, 3, 3, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:41:17', '2026-04-25 07:58:58', NULL),
(36, 'B-19-26', 'Studio View Mountain', 'B', 19, '26', 1, 3, 3, 1, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:42:00', '2026-04-10 02:45:10', NULL),
(37, 'B-19-29', 'Studio View Mountain', 'B', 19, '29', 1, 3, 3, 2, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 05:42:59', '2026-04-10 02:49:38', NULL),
(38, 'B-23-26', 'Studio View Mountain', 'B', 23, '26', 1, 3, 3, 3, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:07:03', '2026-04-25 07:59:30', NULL),
(39, 'B-23-30', 'Studio View Mountain', 'B', 23, '30', 1, 3, 3, 3, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:08:09', '2026-04-25 08:00:06', NULL),
(40, 'B-26-27', 'Studio View Mountain', 'B', 26, '27', 1, 3, 3, 1, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:10:15', '2026-04-26 07:47:55', NULL),
(41, 'B-29-02', 'Studio View Mountain', 'B', 29, '02', 1, 3, 3, 4, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:12:20', '2026-04-06 07:12:20', NULL),
(42, 'B-27-28', 'Studio View Mountain', 'B', 27, '28', 1, 3, 3, 4, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:20:04', '2026-04-26 12:42:51', NULL),
(43, 'B-27-29', 'Studio View Mountain', 'B', 27, '29', 1, 3, 3, 4, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:24:44', '2026-04-26 12:53:41', NULL),
(44, 'B-27-35', 'Studio View Sea Garden', 'B', 27, '35', 1, 6, 3, 1, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:27:04', '2026-04-10 02:41:32', NULL),
(45, 'B-29-03', 'Studio View Mountain', 'B', 29, '03', 1, 3, 3, 4, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:34:16', '2026-04-06 07:34:16', NULL),
(46, 'B-29-25', 'Studio View Mountain', 'B', 29, '25', 1, 3, 3, 4, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:35:07', '2026-04-06 07:35:07', NULL),
(47, 'B-29-26', 'Studio View Mountain', 'B', 29, '26', 1, 3, 3, 4, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:37:00', '2026-04-26 07:15:09', NULL),
(48, 'B-29-28', 'Studio View Mountain', 'B', 29, '28', 1, 3, 3, 4, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:38:00', '2026-04-26 13:17:10', NULL),
(49, 'B-29-29', 'Studio View Mountain', 'B', 29, '29', 1, 3, 3, 4, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:38:43', '2026-04-06 07:38:43', NULL),
(50, 'B-29-30', 'Studio View Mountain', 'B', 29, '30', 1, 3, 3, 4, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:39:20', '2026-06-02 13:19:45', NULL),
(51, 'A-07-23', '2BR View Pool', 'A', 7, '23', 2, 2, 3, NULL, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:40:58', '2026-04-26 06:44:57', NULL),
(52, 'B-23-32', '2BR View Sea', 'B', 23, '32', 2, 3, 3, 3, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:42:09', '2026-07-13 15:57:49', NULL),
(53, 'B-27-33', '2BR View Sky Garden', 'B', 27, '33', 2, 4, 1, 3, NULL, 'yearly', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 07:43:19', '2026-06-26 10:33:00', NULL),
(54, 'A-18-36', 'Studio View Mountain', 'A', 18, '36', 1, 3, 3, NULL, NULL, 'flexible', 1, NULL, '<p><br></p>', 0, NULL, '2026-04-06 07:44:35', '2026-04-08 09:24:42', NULL),
(55, 'A-27-21', 'Studio View Pool', 'A', 27, '21', 1, 2, 2, 2, NULL, 'monthly', 1, NULL, '<p><br></p>', 0, NULL, '2026-04-06 07:45:51', '2026-04-29 06:03:41', NULL),
(56, 'B-10-29', 'Studio View Mountain', 'B', 10, '29', 1, 3, 2, 2, NULL, 'yearly', 1, NULL, '<p><br></p>', 0, NULL, '2026-04-06 07:46:55', '2026-04-30 05:51:43', NULL),
(57, 'B-15-03', 'Studio View Mountain', 'B', 15, '03', 1, 3, 3, 1, NULL, 'yearly', 1, NULL, '<p><br></p>', 0, NULL, '2026-04-06 08:32:43', '2026-04-06 08:32:43', NULL),
(58, 'B-19-20', 'Studio View Pool', 'B', 19, '20', 1, 2, 3, 3, NULL, 'yearly', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 08:33:31', '2026-07-09 02:10:04', NULL),
(59, 'B-23-29', 'Studio View Mountain', 'B', 23, '29', 1, 3, 3, 3, NULL, 'flexible', 1, NULL, '<p><br></p>', 1, NULL, '2026-04-06 08:42:59', '2026-07-06 09:07:59', NULL),
(60, 'B-27-25', 'Studio View Mountain', 'B', 27, '25', 1, 3, 3, 4, NULL, 'yearly', 1, NULL, '<p><br></p>', 0, NULL, '2026-04-06 08:44:02', '2026-04-06 08:44:02', NULL),
(61, 'TEST-99-99', 'Camille Reynolds', 'TEST', 99, '99', 1, 5, 3, 1, NULL, 'daily', 2, NULL, '<p>TEST GATEWAY</p>', 1, NULL, '2026-04-13 10:37:08', '2026-04-29 05:32:40', '2026-04-29 05:32:40'),
(62, 'B-05-36', '3BR Sea', 'B', 5, '36', 3, 1, 1, 1, NULL, 'monthly', 6, NULL, '<p><br></p>', 1, NULL, '2026-04-25 07:11:34', '2026-04-29 05:47:07', NULL),
(66, 'A-26-20', 'Studio View Pool', 'A', 26, '20', 1, 2, 3, 3, NULL, 'flexible', 0, NULL, '<p><br></p>', 1, NULL, '2026-06-15 12:17:01', '2026-06-15 16:56:15', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `units_unit_number_unique` (`unit_number`),
  ADD KEY `units_unit_type_id_foreign` (`unit_type_id`),
  ADD KEY `units_unit_view_id_foreign` (`unit_view_id`),
  ADD KEY `units_interior_type_id_foreign` (`interior_type_id`),
  ADD KEY `units_owner_id_foreign` (`owner_id`),
  ADD KEY `units_rental_status_index` (`rental_status`),
  ADD KEY `units_user_id_foreign` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `units`
--
ALTER TABLE `units`
  ADD CONSTRAINT `units_interior_type_id_foreign` FOREIGN KEY (`interior_type_id`) REFERENCES `interior_types` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `units_owner_id_foreign` FOREIGN KEY (`owner_id`) REFERENCES `owners` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `units_unit_type_id_foreign` FOREIGN KEY (`unit_type_id`) REFERENCES `unit_types` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `units_unit_view_id_foreign` FOREIGN KEY (`unit_view_id`) REFERENCES `unit_views` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `units_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
