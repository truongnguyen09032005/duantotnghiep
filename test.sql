-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Sep 14, 2025 at 12:07 PM
-- Server version: 8.0.30
-- PHP Version: 8.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `test`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `logo`, `description`, `website`, `email`, `phone`, `status`, `created_at`, `updated_at`) VALUES
(1, 'PHÙNG ĐĂNG HUY', 'phung-dang-huy', 'brands/Mfzq5gbeTYa8yXqxCV3Mahh4C9g4TFjPWbfymQC5.png', 'huy', 'http://127.0.0.1:8000/admin/brands/create', 'admin@example.com', '0989758', 1, '2025-09-13 23:54:42', '2025-09-14 00:06:40');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `icon`, `created_at`, `updated_at`, `is_active`, `description`) VALUES
(1, 'Áo phông/ Áo thun', NULL, NULL, NULL, 0, ''),
(2, 'Áo polo', NULL, NULL, NULL, 0, ''),
(3, 'Áo sơ mi', NULL, NULL, '2025-08-23 05:28:08', 1, ''),
(4, 'Áo chống nắng', NULL, NULL, '2025-08-23 05:28:04', 1, ''),
(5, 'john smit', NULL, '2025-08-23 05:27:29', '2025-09-06 01:31:26', 0, 'sdaf'),
(6, 'huy', NULL, '2025-09-13 22:11:19', '2025-09-13 22:11:19', 1, 'huy'),
(7, 'PHÙNG ĐĂNG HUY', NULL, '2025-09-13 22:27:01', '2025-09-13 22:27:01', 1, 'asfar'),
(8, 'huy', NULL, '2025-09-13 22:31:26', '2025-09-13 22:31:26', 1, 'sdaf');

-- --------------------------------------------------------

--
-- Table structure for table `colors`
--

CREATE TABLE `colors` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `colors`
--

INSERT INTO `colors` (`id`, `name`, `code`, `created_at`, `updated_at`) VALUES
(1, 'Trắng', '#f0f0f0', NULL, NULL),
(2, 'Xanh', '#46cf4b', NULL, NULL),
(3, 'Đỏ', '#cf5046', NULL, NULL),
(4, 'Tím', '#cb26cc', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `reply` text COLLATE utf8mb4_unicode_ci,
  `replied_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `user_id`, `name`, `email`, `phone`, `message`, `created_at`, `updated_at`, `reply`, `replied_at`) VALUES
(1, NULL, 'PHÙNG ĐĂNG HUY', 'admin@example.com', '1111111', 'hjgsjfdsgjfvhsd', '2025-09-02 01:00:21', '2025-09-02 01:00:21', NULL, NULL),
(8, NULL, 'huy nè', 'phungdanghuy2000@gmail.com', '0989758', 'sản phẩm còn không shop', '2025-09-05 23:26:57', '2025-09-05 23:26:57', NULL, NULL),
(9, NULL, 'tớ là huy', 'phungdanghuy2000@gmail.com', '0989758', 'hkdkajgfjshd\r\njdgfjgsdjgfsdgkfjdg\r\nhjdsgfhsd\r\nhdsgfjsd\r\njhgdfjsgd\r\ndjdsgfjsgd\r\njhgsdfjsgd\r\nhkjdgsfjsgdfj', '2025-09-05 23:27:35', '2025-09-05 23:36:44', 'cảm ơn bạn đã phản hồi', '2025-09-05 23:36:44'),
(10, NULL, 'PHÙNG ĐĂNG HUYhhahahah', 'phungdanghuy2000@gmail.com', '98794836', 'hahahah', '2025-09-05 23:45:22', '2025-09-05 23:46:14', 'cam ơn', '2025-09-05 23:46:14'),
(11, NULL, 'PHÙNG ĐĂNG HUY', 'huypdph50403@gmail.com', '0344768675', 'hahahhah', '2025-09-05 23:51:11', '2025-09-05 23:51:36', 'cảm ơn bạn đã phản hồi về shop', '2025-09-05 23:51:36'),
(12, 2, 'PHÙNG ĐĂNG HUY', 'admin@example.com', '0989758', 'dkdsfv', '2025-09-05 23:59:41', '2025-09-06 00:16:14', 'jagjags', '2025-09-05 23:59:57'),
(13, 2, 'PHÙNG ĐĂNG HUY', 'phungdanghuy2000@gmail.com', '0989758', 'jjsbfsdb', '2025-09-06 00:16:40', '2025-09-06 00:16:50', 'bds,fbkdsj', NULL),
(14, 2, 'PHÙNG ĐĂNG HUY', 'phungdanghuy2000@gmail.com', '98794836', 'lhkfgsdkg', '2025-09-06 00:20:13', '2025-09-06 00:37:28', 'sgdjgasd', NULL),
(15, 4, 'PHÙNG ĐĂNG HUY', 'huypdph50403@gmail.com', '0989758', 'khfksdgf', '2025-09-06 00:40:01', '2025-09-06 01:09:28', 'huy', NULL),
(16, 2, 'PHÙNG ĐĂNG HUY nè', 'admin@example.com', '1111111', 'hahahahha', '2025-09-10 01:07:17', '2025-09-10 01:07:30', 'cảm ơn', NULL),
(17, 2, 'PHÙNG ĐĂNG HUYhhhhhhhhhhhhhhhhhhhhhhhhhh', 'admin@example.com', '98794836', 'gghjf', '2025-09-14 02:11:13', '2025-09-14 02:11:13', NULL, NULL),
(18, 4, 'PHÙNG ĐĂNG HUY', 'admin@example.com', '0344768675', 'ghfhgfhgd', '2025-09-14 02:17:01', '2025-09-14 02:18:48', 'thank you', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_07_18_094149_create_categories_table', 1),
(5, '2025_07_18_094239_create_products_table', 1),
(6, '2025_07_18_094255_create_colors_table', 1),
(7, '2025_07_18_094314_create_sizes_table', 1),
(8, '2025_07_18_094428_create_product_variants_table', 1),
(9, '2025_07_18_094509_create_orders_table', 1),
(10, '2025_07_18_094528_create_order_details_table', 1),
(11, '2025_07_18_094615_create_vorchers_table', 1),
(12, '2025_09_02_074616_alter_orders_change_pay_amount_column', 2),
(13, '2025_09_02_075300_create_contacts_table', 3),
(14, '2025_09_06_063002_add_reply_to_contacts_table', 4),
(15, '2025_09_06_065527_add_user_id_to_contacts_table', 5),
(16, 'add_images_to_products_table', 6),
(17, '2025_09_14_054535_create_admins_table', 7),
(18, '2025_09_14_064121_create_brands_table', 8),
(19, '2025_09_14_071259_create_vouchers_table', 9),
(20, '2025_09_14_072153_create_vouchers_table', 10),
(21, '2025_09_14_104815_add_payment_status_to_orders_table', 11);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` int NOT NULL,
  `payment_method` tinyint(1) NOT NULL,
  `note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `total` decimal(10,2) NOT NULL,
  `vorcher_code` int DEFAULT NULL,
  `sale_price` decimal(8,2) DEFAULT NULL,
  `pay_amount` decimal(15,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `payment_status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `address`, `phone`, `email`, `status`, `payment_method`, `note`, `total`, `vorcher_code`, `sale_price`, `pay_amount`, `created_at`, `updated_at`, `payment_status`) VALUES
(12, 2, 'Thôn Quy Mông, Phú Sơn, Ba Vì, Hà Nội', '0989758', 'phungdanghuy2000@gmail.com', 1, 1, NULL, '6831.00', NULL, '0.00', '6831.00', '2025-08-16 00:58:34', '2025-08-23 07:23:37', 'unpaid'),
(13, 2, 'Thôn Quy Mông, Phú Sơn, Ba Vì, Hà Nội', '0989758', 'phungdanghuy2000@gmail.com', 4, 0, NULL, '16.00', NULL, '0.00', '16.00', '2025-08-16 01:57:41', '2025-09-14 01:59:22', 'unpaid'),
(14, 2, 'Thôn Quy Mông, Phú Sơn, Ba Vì, Hà Nội', '0989758', 'phungdanghuy2000@gmail.com', 1, 0, NULL, '69.00', NULL, '0.00', '69.00', '2025-08-23 04:37:53', '2025-08-23 06:28:16', 'unpaid'),
(15, 2, 'Thôn Quy Mông, Phú Sơn, Ba Vì, Hà Nội', '0989758', 'phungdanghuy2000@gmail.com', 0, 1, NULL, '6900.00', NULL, '0.00', '6900.00', '2025-08-23 07:24:35', '2025-08-23 07:24:35', 'unpaid'),
(16, 2, 'Thôn Quy Mông, Phú Sơn, Ba Vì, Hà Nội', '1111111', 'huypdph50403@gmail.com', 0, 0, NULL, '58.00', NULL, '0.00', '58.00', '2025-09-01 20:20:54', '2025-09-01 20:20:54', 'unpaid'),
(17, 2, 'Thôn Quy Mông, Phú Sơn, Ba Vì, Hà Nội', '0989758', 'huypdph50403@gmail.com', 0, 0, NULL, '16.00', NULL, '0.00', '16.00', '2025-09-01 20:21:22', '2025-09-01 20:21:22', 'unpaid'),
(18, 2, 'Thôn Quy Mông, Phú Sơn, Ba Vì, Hà Nội', '0989758', 'phungdanghuy2000@gmail.com', 0, 1, NULL, '69.00', NULL, '0.00', '69.00', '2025-09-01 23:17:14', '2025-09-01 23:17:14', 'unpaid'),
(19, 2, 'Thôn Quy Mông, Phú Sơn, Ba Vì, Hà Nội', '1111111', 'admin@example.com', 1, 1, NULL, '1379931.00', NULL, '0.00', '1379931.00', '2025-09-02 00:47:21', '2025-09-06 01:11:50', 'unpaid'),
(20, 2, 'Thôn Quy Mông, Phú Sơn, Ba Vì, Hà Nội', '0989758', 'huypdph50403@gmail.com', 0, 1, NULL, '14012544.00', NULL, '0.00', '14012544.00', '2025-09-06 01:18:04', '2025-09-06 01:53:03', 'unpaid'),
(21, 2, 'Thôn Quy Mông, Phú Sơn, Ba Vì, Hà Nội', '1111111', 'huypdph50403@gmail.com', 0, 1, NULL, '69.00', NULL, '0.00', '69.00', '2025-09-13 22:59:02', '2025-09-13 22:59:02', 'unpaid'),
(22, 2, 'Thôn Quy Mông, Phú Sơn, Ba Vì, Hà Nội', '1111111', 'example@example.com', 6, 1, NULL, '6969.00', NULL, '0.00', '6969.00', '2025-09-13 23:00:23', '2025-09-14 01:36:21', 'unpaid'),
(23, 2, 'Thôn Quy Mông, Phú Sơn, Ba Vì, Hà Nội', '0989758', 'example@example.com', 0, 1, NULL, '1600.00', NULL, '0.00', '1600.00', '2025-09-14 02:09:21', '2025-09-14 02:09:21', 'unpaid'),
(24, 2, 'hà nội', '98794836', 'client@gmail.com', 0, 1, 'bvvhg', '59.00', NULL, NULL, '59.00', '2025-09-14 03:57:20', '2025-09-14 03:57:20', 'unpaid'),
(25, 2, 'Thôn Quy Mông, Phú Sơn, Ba Vì, Hà Nội', '0344768675', 'client@gmail.com', 0, 0, 'mhjg', '1000.00', NULL, NULL, '1000.00', '2025-09-14 03:59:32', '2025-09-14 03:59:32', 'unpaid'),
(26, 2, 'Thôn Quy Mông, Phú Sơn, Ba Vì, Hà Nội', '0989758', 'client@gmail.com', 0, 1, NULL, '69.00', NULL, NULL, '69.00', '2025-09-14 04:01:28', '2025-09-14 04:01:28', 'unpaid'),
(27, 2, 'jhgjf', '98794836', 'client@gmail.com', 0, 1, NULL, '2658.00', NULL, NULL, '2658.00', '2025-09-14 04:08:33', '2025-09-14 04:08:33', '0'),
(28, 2, 'jhg', '98794836', 'client@gmail.com', 0, 1, 'vjh', '59.00', NULL, NULL, '59.00', '2025-09-14 04:09:59', '2025-09-14 04:09:59', 'unpaid'),
(29, 2, 'hjh', '0344768675', 'client@gmail.com', 0, 1, 'hjgh', '59.00', NULL, NULL, '59.00', '2025-09-14 04:10:54', '2025-09-14 04:10:54', 'unpaid'),
(30, 2, 'kjhgjh', '1111111', 'client@gmail.com', 0, 0, 'mnvjh', '59.00', NULL, NULL, '59.00', '2025-09-14 04:11:27', '2025-09-14 04:11:27', 'unpaid');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` bigint UNSIGNED NOT NULL,
  `product_variant_id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `product_variant_id`, `order_id`, `price`, `quantity`, `created_at`, `updated_at`) VALUES
(8, 24, 12, '69.00', 99, '2025-08-16 00:58:34', '2025-08-16 00:58:34'),
(9, 4, 13, '16.00', 1, '2025-08-16 01:57:41', '2025-08-16 01:57:41'),
(10, 24, 14, '69.00', 1, '2025-08-23 04:37:53', '2025-08-23 04:37:53'),
(11, 24, 15, '69.00', 100, '2025-08-23 07:24:35', '2025-08-23 07:24:35'),
(12, 25, 16, '58.00', 1, '2025-09-01 20:20:54', '2025-09-01 20:20:54'),
(13, 4, 17, '16.00', 1, '2025-09-01 20:21:22', '2025-09-01 20:21:22'),
(14, 24, 18, '69.00', 1, '2025-09-01 23:17:14', '2025-09-01 23:17:14'),
(15, 24, 19, '69.00', 19999, '2025-09-02 00:47:21', '2025-09-02 00:47:21'),
(16, 4, 20, '16.00', 875784, '2025-09-06 01:18:04', '2025-09-06 01:18:04'),
(17, 24, 21, '69.00', 1, '2025-09-13 22:59:02', '2025-09-13 22:59:02'),
(18, 24, 22, '69.00', 101, '2025-09-13 23:00:23', '2025-09-13 23:00:23'),
(19, 4, 23, '16.00', 100, '2025-09-14 02:09:21', '2025-09-14 02:09:21'),
(20, 40, 24, '59.00', 1, '2025-09-14 03:57:20', '2025-09-14 03:57:20'),
(21, 14, 25, '10.00', 100, '2025-09-14 03:59:32', '2025-09-14 03:59:32'),
(22, 24, 26, '69.00', 1, '2025-09-14 04:01:28', '2025-09-14 04:01:28'),
(23, 14, 27, '10.00', 100, '2025-09-14 04:08:33', '2025-09-14 04:08:33'),
(24, 4, 27, '16.00', 100, '2025-09-14 04:08:33', '2025-09-14 04:08:33'),
(25, 25, 27, '58.00', 1, '2025-09-14 04:08:33', '2025-09-14 04:08:33'),
(26, 40, 28, '59.00', 1, '2025-09-14 04:09:59', '2025-09-14 04:09:59'),
(27, 40, 29, '59.00', 1, '2025-09-14 04:10:54', '2025-09-14 04:10:54'),
(28, 40, 30, '59.00', 1, '2025-09-14 04:11:27', '2025-09-14 04:11:27');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `metarial` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instrut` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `category_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `images` json DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `code`, `name`, `image`, `description`, `metarial`, `instrut`, `status`, `category_id`, `created_at`, `updated_at`, `images`) VALUES
(3, 'MN16253P', 'huy', 'products/abc.jpg', 'Deleniti sint molestiae est quae dolores sequi voluptate.', 'Fuga et ut nihil facilis.', 'Rerum aut placeat a ad suscipit molestias distinctio. Earum adipisci et quasi consequatur dolorem.', 1, 6, '2025-08-15 22:07:08', '2025-09-13 22:28:13', NULL),
(4, 'KF50561F', 'In sint veritatis fugit.', 'products/abc.jpg', 'Soluta tempora voluptatem aperiam.', 'Quia quis ullam suscipit ad.', 'Officiis eum sit voluptates accusamus in. Quia eum quia maiores laboriosam excepturi.', 1, 3, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(5, 'PE59541H', 'Ut atque eum dolorum ut.', 'products/abc.jpg', 'Laborum qui eius inventore laborum.', 'Nam tenetur qui dolores fuga.', 'Aspernatur suscipit culpa quis sequi placeat. Ab est aut sint nostrum corrupti occaecati.', 1, 2, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(6, 'ZU18955W', 'Quia nihil alias amet.', 'products/abc.jpg', 'Molestiae corporis non ipsa.', 'Eius rem doloribus ut ut.', 'Et facere nisi asperiores sit autem ut nisi saepe. Cumque rem voluptatem molestiae aut iusto.', 0, 3, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(7, 'IJ74782H', 'Ea voluptates et in.', 'products/abc.jpg', 'Et placeat maxime non velit id ullam officiis sunt.', 'Aut itaque illo id.', 'Ad voluptatum modi quia ea. Illum sunt velit accusantium est.', 0, 2, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(8, 'HK16337Q', 'Non sit aut dolores et.', 'products/abc.jpg', 'Quo possimus odit sit nihil quibusdam.', 'Et quo est architecto.', 'Non sequi blanditiis perferendis iste nulla et quis. Nostrum nam esse magni omnis.', 0, 3, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(9, 'ME16931L', 'Et et incidunt quisquam.', 'products/abc.jpg', 'In consequatur ea totam sed soluta illum minima.', 'Est veniam est suscipit.', 'Enim optio dolore suscipit aliquid dolorem. Facilis enim illo est.', 1, 1, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(10, 'XJ42818M', 'Optio minus in neque.', 'products/abc.jpg', 'Sit est sed voluptate vel id est error.', 'Dicta harum quidem dolore.', 'Nobis illum voluptatibus natus reprehenderit omnis voluptas.', 0, 3, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(11, 'PD05356N', 'Rerum veritatis et illo.', 'products/abc.jpg', 'Consectetur expedita voluptatem ducimus laborum.', 'Aut iure voluptas ut hic.', 'Incidunt voluptas commodi qui. Doloremque consectetur sed atque sint.', 0, 1, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(12, 'GQ17685X', 'Debitis sed qui quia.', 'products/abc.jpg', 'Nisi repellat qui ipsam a quis sunt eius.', 'Et et voluptatem nobis aut.', 'Ut aut voluptas et magnam doloremque. Aut et ad non quia. Animi quis ut ad.', 0, 3, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(13, 'YX66993F', 'Eos minima nulla ut.', 'products/abc.jpg', 'Sapiente officia adipisci aut aliquid eum qui est.', 'Est id non est impedit.', 'Cupiditate aut sunt modi et occaecati. Ut aut voluptas voluptatum nam rerum.', 1, 4, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(14, 'RX55954F', 'Quia voluptas cumque ut.', 'products/abc.jpg', 'Rerum est veniam ducimus eveniet.', 'Iste dolor sed et quis.', 'Expedita recusandae et harum dolor dolorem iure quia. Est qui culpa quod non modi tempore.', 0, 4, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(15, 'BL20374M', 'Expedita vel ea saepe.', 'products/abc.jpg', 'Voluptatem velit qui similique dolorum.', 'Omnis nobis neque in quis id.', 'Et repellat tempore facilis et est optio.', 0, 4, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(16, 'RL29045C', 'Non placeat eius ab id.', 'products/abc.jpg', 'Sint repellat architecto consequatur voluptatem sit repudiandae blanditiis vitae.', 'Beatae esse id veritatis.', 'Deserunt non porro iste id. Similique et officiis nemo esse.', 1, 4, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(17, 'ZX47191R', 'Non debitis qui et aut.', 'products/abc.jpg', 'Qui ipsam et dolorem molestias consequatur modi quia.', 'Et ut enim ut nulla.', 'Accusamus voluptate adipisci qui aperiam non nulla. Rerum aut quia error id.', 1, 4, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(18, 'NW06178L', 'Quis iste sit libero.', 'products/abc.jpg', 'Quasi rerum reprehenderit pariatur accusantium assumenda asperiores.', 'Dolorum fugit sed maxime.', 'Quo nostrum rerum sapiente ratione natus quia rem. Eaque odit laboriosam et earum.', 1, 3, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(19, 'XP96582E', 'Non ut non fuga est sit.', 'products/abc.jpg', 'Iusto molestias doloremque quod tempora.', 'Maxime omnis neque sed ut et.', 'Voluptatem iusto alias dolorum rerum. Magnam eos ut ut quia officiis accusamus cumque.', 0, 2, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL),
(20, 'XK37963T', 'Asperiores ex quo sit.', 'products/abc.jpg', 'Quo ut laboriosam sit minus inventore repellendus minima.', 'Et odit autem sit.', 'Molestias molestias ut facilis architecto sint. Voluptas rerum perspiciatis in autem et quasi.', 0, 1, '2025-08-15 22:07:08', '2025-08-15 22:07:08', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_variants`
--

CREATE TABLE `product_variants` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `color_id` bigint UNSIGNED NOT NULL,
  `size_id` bigint UNSIGNED NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `sale` decimal(10,2) DEFAULT NULL,
  `stock` int NOT NULL DEFAULT '0',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_variants`
--

INSERT INTO `product_variants` (`id`, `product_id`, `color_id`, `size_id`, `price`, `sale`, `stock`, `image`, `created_at`, `updated_at`) VALUES
(1, 18, 2, 4, '78.00', NULL, 412, 'https://via.placeholder.com/640x480.png/0055bb?text=voluptatem', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(2, 15, 2, 4, '85.00', NULL, 333, 'https://via.placeholder.com/640x480.png/00dd22?text=quia', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(3, 8, 3, 2, '98.00', NULL, 135, 'https://via.placeholder.com/640x480.png/0022aa?text=dolorum', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(4, 13, 4, 5, '16.00', NULL, 433, 'https://via.placeholder.com/640x480.png/001111?text=omnis', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(5, 14, 3, 4, '77.00', NULL, 323, 'https://via.placeholder.com/640x480.png/00cc44?text=expedita', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(6, 10, 4, 3, '13.00', NULL, 287, 'https://via.placeholder.com/640x480.png/0044ff?text=eaque', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(7, 20, 3, 1, '13.00', NULL, 283, 'https://via.placeholder.com/640x480.png/00aa22?text=cum', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(8, 20, 4, 4, '87.00', NULL, 560, 'https://via.placeholder.com/640x480.png/0099bb?text=est', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(9, 6, 3, 4, '63.00', NULL, 512, 'https://via.placeholder.com/640x480.png/00aadd?text=sed', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(10, 6, 2, 3, '15.00', NULL, 18, 'https://via.placeholder.com/640x480.png/00eebb?text=modi', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(11, 8, 4, 4, '50.00', NULL, 740, 'https://via.placeholder.com/640x480.png/00aadd?text=ut', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(12, 7, 4, 3, '38.00', NULL, 91, 'https://via.placeholder.com/640x480.png/009977?text=impedit', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(14, 4, 1, 3, '10.00', NULL, 409, 'https://via.placeholder.com/640x480.png/00bb88?text=modi', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(16, 17, 4, 4, '61.00', NULL, 23, 'https://via.placeholder.com/640x480.png/004455?text=quaerat', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(17, 14, 2, 3, '19.00', NULL, 954, 'https://via.placeholder.com/640x480.png/00ddcc?text=excepturi', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(18, 11, 4, 1, '77.00', NULL, 705, 'https://via.placeholder.com/640x480.png/001188?text=in', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(19, 11, 4, 5, '57.00', NULL, 899, 'https://via.placeholder.com/640x480.png/0011ff?text=impedit', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(20, 12, 2, 4, '64.00', NULL, 975, 'https://via.placeholder.com/640x480.png/007722?text=voluptatibus', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(22, 19, 3, 4, '51.00', NULL, 92, 'https://via.placeholder.com/640x480.png/008899?text=voluptatem', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(23, 20, 1, 4, '86.00', NULL, 700, 'https://via.placeholder.com/640x480.png/000044?text=veniam', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(24, 17, 3, 1, '69.00', NULL, 812, 'https://via.placeholder.com/640x480.png/002255?text=corrupti', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(25, 18, 3, 3, '58.00', NULL, 338, 'https://via.placeholder.com/640x480.png/00ff33?text=repellendus', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(27, 11, 1, 5, '54.00', NULL, 624, 'https://via.placeholder.com/640x480.png/0055aa?text=suscipit', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(28, 11, 1, 2, '13.00', NULL, 15, 'https://via.placeholder.com/640x480.png/00ff99?text=assumenda', '2025-08-15 22:07:08', '2025-08-15 22:07:08'),
(39, 3, 3, 1, '26.00', NULL, 8888, NULL, '2025-09-13 22:29:41', '2025-09-13 22:29:41'),
(40, 3, 2, 3, '59.00', NULL, 360, NULL, '2025-09-13 22:29:41', '2025-09-13 22:29:41');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sizes`
--

CREATE TABLE `sizes` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sizes`
--

INSERT INTO `sizes` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'S', NULL, NULL),
(2, 'M', NULL, NULL),
(3, 'L', NULL, NULL),
(4, 'XL', NULL, NULL),
(5, 'XXL', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('0','1') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `role` enum('admin','user') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `phone`, `address`, `status`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'tranhung05', 'tranhung05gh@gmail.com', NULL, '$2y$12$x8/EfAfXRVi67vjQNJhHI.t/4dfKs2Zi8PbF669pMdo2aVD2TCnu2', '0989758', NULL, '0', 'user', NULL, '2025-08-15 22:08:17', '2025-09-06 01:14:37'),
(2, 'PHÙNG ĐĂNG HUY', 'client@gmail.com', NULL, '$2y$12$Z4TGLcJDWENXQZKd9kO4PeXFBo9z9UOKRRkCluGSA/8ucdeBveg.G', '0989758', NULL, '1', 'user', NULL, '2025-08-15 23:57:19', '2025-09-02 00:11:12'),
(3, 'PHÙNG ĐĂNG HUY2', 'admin@gmail.com', NULL, '$2y$12$Y1RddtBm9BomqRBii.hZ6OJJEwlje2Tb2lmhFPyTuVucRvyoAV6lG', '98794836', NULL, '1', 'admin', NULL, '2025-08-23 07:25:51', '2025-08-31 05:16:58'),
(4, 'huy nè', 'huypdph50403@gmail.com', NULL, '$2y$12$yowwXFZXenJlHHiI6m7bGe7o1DHjkoobovhvq5vUaUr12EhUnbW7W', '0989758', NULL, '1', 'user', NULL, '2025-09-05 23:50:44', '2025-09-06 01:14:29');

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

CREATE TABLE `vouchers` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('fixed','percent') COLLATE utf8mb4_unicode_ci NOT NULL,
  `sale_price` decimal(10,2) NOT NULL,
  `min_order` decimal(10,2) NOT NULL,
  `max_price` decimal(10,2) NOT NULL,
  `quantity` int NOT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vouchers`
--

INSERT INTO `vouchers` (`id`, `name`, `code`, `type`, `sale_price`, `min_order`, `max_price`, `quantity`, `start_date`, `end_date`, `created_at`, `updated_at`) VALUES
(2, 'huy', 'VCSBCD1HVDMA', 'percent', '10.00', '500000.00', '20.00', 100, '2025-09-13 07:27:00', '2025-10-14 07:27:00', '2025-09-14 00:27:58', '2025-09-14 01:03:00'),
(3, 'john smit', 'VCWHBBRQA9BI', 'fixed', '10.00', '566666.00', '15.00', 1, '2025-09-15 07:54:00', '2025-10-14 07:54:00', '2025-09-14 00:55:02', '2025-09-14 00:55:23'),
(4, 'PHÙNG ĐĂNG HUY', 'VCSDTMB7FDT5', 'fixed', '111.00', '50000.00', '11111.00', 1, '2025-09-11 08:08:00', '2025-10-14 08:08:00', '2025-09-14 01:09:10', '2025-09-14 01:09:10'),
(5, 'jhsdfhsbd', 'VCILWM8KE4IE', 'percent', '10.00', '777777.00', '12.00', 1, '2025-09-15 08:13:00', '2025-10-14 08:13:00', '2025-09-14 01:13:57', '2025-09-14 01:13:57');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `colors`
--
ALTER TABLE `colors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `contacts_user_id_foreign` (`user_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_details_product_variant_id_foreign` (`product_variant_id`),
  ADD KEY `order_details_order_id_foreign` (`order_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_code_unique` (`code`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- Indexes for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_variants_product_id_foreign` (`product_id`),
  ADD KEY `product_variants_color_id_foreign` (`color_id`),
  ADD KEY `product_variants_size_id_foreign` (`size_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `sizes`
--
ALTER TABLE `sizes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `vouchers_code_unique` (`code`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `colors`
--
ALTER TABLE `colors`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `product_variants`
--
ALTER TABLE `product_variants`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `sizes`
--
ALTER TABLE `sizes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `contacts`
--
ALTER TABLE `contacts`
  ADD CONSTRAINT `contacts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_details_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD CONSTRAINT `product_variants_color_id_foreign` FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`),
  ADD CONSTRAINT `product_variants_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `product_variants_size_id_foreign` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
