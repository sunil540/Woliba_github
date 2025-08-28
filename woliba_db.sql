-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 28, 2025 at 12:11 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `woliba_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `magic_links`
--

CREATE TABLE `magic_links` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `token` varchar(255) NOT NULL,
  `used` tinyint(1) NOT NULL DEFAULT 0,
  `expires_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `magic_links`
--

INSERT INTO `magic_links` (`id`, `user_id`, `token`, `used`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'm53OcisIZKjnocsJ8kErh6lXugUkoCoJHT6WnMWRDQP011y229HKb9azxWGp9O0r', 0, '2025-08-28 03:09:40', '2025-08-28 02:39:40', '2025-08-28 02:39:40'),
(3, 3, 'QMgJKerovoHvI8qL9aJ9BlvKgJOm1F8RNYyjFnw1zK8dQHFsFTmHSFSFGa1EZsYu', 0, '2025-08-28 04:01:54', '2025-08-28 03:31:54', '2025-08-28 03:31:54');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_08_26_150001_create_personal_access_tokens_table', 1),
(5, '2025_08_27_063311_user_invitations', 1),
(6, '2025_08_27_063646_magic_links', 1),
(7, '2025_08_27_063858_otps', 1),
(8, '2025_08_28_063319_create_wellness_interests_table', 1),
(9, '2025_08_28_063504_create_wellbeing_pillars_table', 1),
(10, '2025_08_28_063613_create_user_wellness_interests_table', 1),
(11, '2025_08_28_063749_create_user_wellbeing_pillars_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `otps`
--

CREATE TABLE `otps` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `expires_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `used` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `otps`
--

INSERT INTO `otps` (`id`, `user_id`, `code`, `expires_at`, `used`, `created_at`, `updated_at`) VALUES
(1, 3, '971552', '2025-08-28 04:23:51', 0, '2025-08-28 04:03:51', '2025-08-28 04:03:51'),
(2, 3, '764065', '2025-08-28 04:27:22', 0, '2025-08-28 04:07:22', '2025-08-28 04:07:22'),
(3, 3, '785174', '2025-08-28 09:39:43', 1, '2025-08-28 04:08:54', '2025-08-28 04:09:43');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'api-token', '44197e21e246112fb3ea843445f1310a8ec545104876e828b184b75c9e60304e', '[\"*\"]', '2025-08-28 03:20:35', NULL, '2025-08-28 02:41:11', '2025-08-28 03:20:35'),
(2, 'App\\Models\\User', 3, 'api-token', '73054ea17826e7570b6e0f580ebe56e4e8e5adc3d9fd7640fce405c657607b09', '[\"*\"]', '2025-08-28 04:27:51', NULL, '2025-08-28 04:12:24', '2025-08-28 04:27:51');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `dob` date DEFAULT NULL,
  `contact_number` varchar(255) DEFAULT NULL,
  `confirmation_flag` tinyint(1) NOT NULL DEFAULT 0,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `first_name`, `last_name`, `email`, `email_verified_at`, `password`, `dob`, `contact_number`, `confirmation_flag`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Sunil Rathore', 'Sunil', 'Rathore', 'rathore.sunil23@gmail.com', NULL, '$2y$12$F6ouSQlDQ75oeI57rH.j7uvSM8N6fw0yVB0CChTF41SEFWtmKFPcq', '2004-07-01', '7275812453', 1, NULL, '2025-08-28 02:39:40', '2025-08-28 02:41:44'),
(3, 'Sunil Rathore', 'Sunil', 'Rathore', 'rathore.sunil11@gmail.com', NULL, '$2y$12$.52C9E5ppgEqViD1J4I4TO0Lfnonu8PpJVKu/a5ijQAPoi6BPadIu', '2004-07-01', '7275812453', 1, NULL, '2025-08-28 03:31:54', '2025-08-28 04:13:47');

-- --------------------------------------------------------

--
-- Table structure for table `user_invitations`
--

CREATE TABLE `user_invitations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `accepted` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_invitations`
--

INSERT INTO `user_invitations` (`id`, `first_name`, `last_name`, `email`, `accepted`, `created_at`, `updated_at`) VALUES
(1, 'Sunil', 'Rathore', 'rathore.sunil23@gmail.com', 0, '2025-08-28 02:39:39', '2025-08-28 02:39:39'),
(3, 'Sunil', 'Rathore', 'rathore.sunil11@gmail.com', 0, '2025-08-28 03:31:54', '2025-08-28 03:31:54');

-- --------------------------------------------------------

--
-- Table structure for table `user_wellbeing_pillars`
--

CREATE TABLE `user_wellbeing_pillars` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `wellbeing_pillar_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_wellbeing_pillars`
--

INSERT INTO `user_wellbeing_pillars` (`id`, `user_id`, `wellbeing_pillar_id`, `created_at`, `updated_at`) VALUES
(1, 3, 1, '2025-08-28 04:27:51', '2025-08-28 04:27:51'),
(2, 3, 2, '2025-08-28 04:27:51', '2025-08-28 04:27:51'),
(3, 3, 3, '2025-08-28 04:27:51', '2025-08-28 04:27:51');

-- --------------------------------------------------------

--
-- Table structure for table `user_wellness_interests`
--

CREATE TABLE `user_wellness_interests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `wellness_interest_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_wellness_interests`
--

INSERT INTO `user_wellness_interests` (`id`, `user_id`, `wellness_interest_id`, `created_at`, `updated_at`) VALUES
(1, 3, 1, '2025-08-28 04:17:40', '2025-08-28 04:17:40'),
(2, 3, 2, '2025-08-28 04:17:40', '2025-08-28 04:17:40'),
(3, 3, 3, '2025-08-28 04:17:40', '2025-08-28 04:17:40');

-- --------------------------------------------------------

--
-- Table structure for table `wellbeing_pillars`
--

CREATE TABLE `wellbeing_pillars` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wellbeing_pillars`
--

INSERT INTO `wellbeing_pillars` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Physical', '2025-08-28 02:38:41', '2025-08-28 02:38:41'),
(2, 'Mental', '2025-08-28 02:38:41', '2025-08-28 02:38:41'),
(3, 'Social', '2025-08-28 02:38:41', '2025-08-28 02:38:41'),
(4, 'Financial', '2025-08-28 02:38:41', '2025-08-28 02:38:41'),
(5, 'Emotional', '2025-08-28 02:38:41', '2025-08-28 02:38:41');

-- --------------------------------------------------------

--
-- Table structure for table `wellness_interests`
--

CREATE TABLE `wellness_interests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wellness_interests`
--

INSERT INTO `wellness_interests` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Yoga', '2025-08-28 02:38:41', '2025-08-28 02:38:41'),
(2, 'Meditation', '2025-08-28 02:38:41', '2025-08-28 02:38:41'),
(3, 'Fitness', '2025-08-28 02:38:41', '2025-08-28 02:38:41'),
(4, 'Nutrition', '2025-08-28 02:38:41', '2025-08-28 02:38:41');

--
-- Indexes for dumped tables
--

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
-- Indexes for table `magic_links`
--
ALTER TABLE `magic_links`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `magic_links_token_unique` (`token`),
  ADD KEY `magic_links_user_id_foreign` (`user_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `otps`
--
ALTER TABLE `otps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `otps_user_id_foreign` (`user_id`),
  ADD KEY `otps_code_index` (`code`),
  ADD KEY `otps_expires_at_index` (`expires_at`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `user_invitations`
--
ALTER TABLE `user_invitations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_invitations_email_unique` (`email`);

--
-- Indexes for table `user_wellbeing_pillars`
--
ALTER TABLE `user_wellbeing_pillars`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_pillar_unique` (`user_id`,`wellbeing_pillar_id`),
  ADD KEY `user_wellbeing_pillars_wellbeing_pillar_id_index` (`wellbeing_pillar_id`);

--
-- Indexes for table `user_wellness_interests`
--
ALTER TABLE `user_wellness_interests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_interest_unique` (`user_id`,`wellness_interest_id`),
  ADD KEY `user_wellness_interests_wellness_interest_id_index` (`wellness_interest_id`);

--
-- Indexes for table `wellbeing_pillars`
--
ALTER TABLE `wellbeing_pillars`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `wellbeing_pillars_name_unique` (`name`);

--
-- Indexes for table `wellness_interests`
--
ALTER TABLE `wellness_interests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `wellness_interests_name_unique` (`name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `magic_links`
--
ALTER TABLE `magic_links`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `otps`
--
ALTER TABLE `otps`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_invitations`
--
ALTER TABLE `user_invitations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_wellbeing_pillars`
--
ALTER TABLE `user_wellbeing_pillars`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_wellness_interests`
--
ALTER TABLE `user_wellness_interests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `wellbeing_pillars`
--
ALTER TABLE `wellbeing_pillars`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `wellness_interests`
--
ALTER TABLE `wellness_interests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `magic_links`
--
ALTER TABLE `magic_links`
  ADD CONSTRAINT `magic_links_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `otps`
--
ALTER TABLE `otps`
  ADD CONSTRAINT `otps_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_wellbeing_pillars`
--
ALTER TABLE `user_wellbeing_pillars`
  ADD CONSTRAINT `user_wellbeing_pillars_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_wellbeing_pillars_wellbeing_pillar_id_foreign` FOREIGN KEY (`wellbeing_pillar_id`) REFERENCES `wellbeing_pillars` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_wellness_interests`
--
ALTER TABLE `user_wellness_interests`
  ADD CONSTRAINT `user_wellness_interests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_wellness_interests_wellness_interest_id_foreign` FOREIGN KEY (`wellness_interest_id`) REFERENCES `wellness_interests` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
