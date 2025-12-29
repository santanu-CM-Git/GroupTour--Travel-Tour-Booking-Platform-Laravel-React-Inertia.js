-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 29, 2025 at 12:01 PM
-- Server version: 10.11.15-MariaDB-cll-lve
-- PHP Version: 8.4.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `gewlisca_gt`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `fcm` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `mobile`, `email`, `email_verified_at`, `password`, `remember_token`, `fcm`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Admin', NULL, 'admin@admin.com', NULL, '$2y$12$LTHm//E1Dm2tfrhNhXORK.b5/NPwZZy9S.irdXvNENLK9kEdJeS1S', NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `agents`
--

CREATE TABLE `agents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `country_code` varchar(255) NOT NULL,
  `mobile` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `tag_line` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `lat` varchar(255) DEFAULT NULL,
  `long` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `website_url` varchar(255) DEFAULT NULL,
  `google_profile` varchar(255) DEFAULT NULL,
  `fb_profile` varchar(255) DEFAULT NULL,
  `profile_photo` varchar(255) DEFAULT NULL,
  `cover_photo` varchar(255) DEFAULT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `fcm` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `agents`
--

INSERT INTO `agents` (`id`, `user_id`, `country_code`, `mobile`, `name`, `tag_line`, `address`, `lat`, `long`, `country`, `email`, `website_url`, `google_profile`, `fb_profile`, `profile_photo`, `cover_photo`, `parent_id`, `fcm`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, '+91', '7003473919', 'Agency namaste', 'Travel everywhere', 'Airport Service Rd, International Airport, Dum Dum, Kolkata, West Bengal 700052, India', '22.653564', '88.4450847', 'India', NULL, 'asd@gmail.com', 'google.com', 'facebook.com', 'uploads/agents/profile_photos/mY1d6YhC8Jv9fMS7xWIPzZaTbdkPvHGbZlEMS2nU.png', 'uploads/agents/cover_photos/SFgHTtYYphrnrL6X2ZGa2UTESWALNhivwdtIhplA.jpg', NULL, 'fptoYBfZRpuXPpbcBY1lbx:APA91bHzhyb-AUUD8JD_FBU07JWirNCcPGlALSgENtEXdAsvKk_q3Hv6k6h41n4--qAa21JC-4iiupM7c3ujIYZ2idggOsMTvaBHgV8CH1WBnCdJSBem50s', NULL, '2025-06-27 05:53:17', '2025-12-27 06:23:34', NULL),
(2, 3, '+91', '9123096629', 'Agent Subhabrata', 'Travel 🧳', 'Kolkata, West Bengal, India', '22.5743545', '88.3628734', 'India', NULL, 'www.subba.com', 'gmaildhh.com', 'facebook.com', 'uploads/agents/profile_photos/L65tDnl62E0Yk1f48PmbNEyqKjfpwkN5kYjRo7EE.jpg', 'uploads/agents/cover_photos/8r02qzr6IqQzmKhVr2KNh0Uz0fE4W2w9Avocqh9h.jpg', NULL, 'fptoYBfZRpuXPpbcBY1lbx:APA91bHzhyb-AUUD8JD_FBU07JWirNCcPGlALSgENtEXdAsvKk_q3Hv6k6h41n4--qAa21JC-4iiupM7c3ujIYZ2idggOsMTvaBHgV8CH1WBnCdJSBem50s', NULL, '2025-06-27 07:26:28', '2025-12-27 06:31:04', NULL),
(3, 4, '+91', '8086832232', 'Jay Travelers', 'Best', 'Kochi, Kerala, India', '9.9312328', '76.26730409999999', 'India', NULL, 'https://j.com', NULL, NULL, 'uploads/agents/profile_photos/soENHrVAqxfDw64afJYhVMD5WWhUbV9xdrzHVrrd.png', 'uploads/agents/cover_photos/Yur2EtKWOHfp5YRrJSie1d0HItq5oyN8PrIoDN7Y.jpg', NULL, 'dCyf4v6tQBOa1rTATjGCI-:APA91bEpl733yevmSlLW532mtdaM1TEMmvRFpRCU9xR9bEplZYdnJSo391v0GZMKXnAzTFJRHcGqLpXRYsKWYtCBtH2lNS7N8POQzTbQWCpElG2ZFe7wYIo', NULL, '2025-06-30 13:49:43', '2025-12-18 10:46:18', NULL),
(4, 5, '+91', '9400416079', 'Travel agency', 'Best travel agency', 'Kochi, Kerala, India', '9.9312328', '76.26730409999999', 'India', NULL, 'www.travelagency.com', NULL, NULL, 'uploads/agents/profile_photos/PMmK9qkkt9If6z1cYXpoxlgLoliSX2XQAui2aXVC.png', 'uploads/agents/cover_photos/SGiY8OTOtiiWahEWPjadwIRAm09dab3bFZVGi9Ze.jpg', NULL, 'fdgfdgfd', NULL, '2025-06-30 15:33:49', '2025-11-15 00:51:41', NULL),
(5, 6, '+91', '8086832231', 'Jayadev', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4, NULL, NULL, '2025-07-02 06:04:57', '2025-07-02 06:04:57', NULL),
(6, 7, '+91', '3698523652', 'Ttyi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'cPICrEoM1mNTW_CDrfRtDa:APA91bGzNsiqVaZVpLa_uFxyTdMudkuA2-zfmCpS8aJFauMjUqIIJ9nIMEHcLjPRKDVxxKawu5e8Pch2xfj3JkQ0XsDRp7u61XY5zDBk9NKpKrnDUMpJCro', NULL, '2025-07-04 06:36:42', '2025-08-29 01:09:06', NULL),
(7, 8, '+91', '9999999991', 'Agent vip', 'Be you', 'Kolkata, West Bengal, India', '22.5743545', '88.3628734', 'India', NULL, 'Asdgmail.com', 'asfg.com', 'shj.com', 'uploads/agents/profile_photos/5uUnkteYivrO6RWwmLLfkSf9aSll3ocRPUd2bUcc.jpg', 'uploads/agents/cover_photos/XuIPJ0qQf1AKhiKLlh4sPNucVq9M9aLULgwyFDqK.jpg', NULL, 'd8JDcN8zQSemaCiZdWpoKd:APA91bG2A6Tx3pn7-Mxga_nV54dhmhaQ8XzjR700xjr4oLS_M7rOBcHwToWIkO0R7pstaE-rnx6zxBM7RxPJrnwdo3mJAUyAYoX4hGCKXDwrroqKgYgibRk', NULL, '2025-07-04 08:05:11', '2025-07-18 06:11:41', NULL),
(8, 24, '+91', '9400416078', 'Tour fvue', 'Sea travel', 'Kochi, Kerala, India', '9.9312328', '76.26730409999999', 'India', NULL, 'https://travel four.com', NULL, NULL, 'uploads/agents/profile_photos/yl4q6tdxdBBEssfRSY3kGPuNZmw5IzHFAqUoyLFF.webp', 'uploads/agents/cover_photos/WTQdgjp0J7Caw12FnmNLzGYg3H7gOK7vAXLx76bh.jpg', NULL, 'do-DqvN_QpyZx5oSDXmw9I:APA91bHH-ihHbnfVqJLmdH4d0DFcQN9yQR2AEJwH99qAQ7WVzCC0mfFOlRpMYQzmnS-j2qpddp-cSUDex4FAlrA2E4Dgjz5wygQ7Gmc5_AdKWa3kPFI_75Q', NULL, '2025-08-28 04:23:29', '2025-08-28 04:25:38', NULL),
(9, 26, '+91', '8989523658', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dPQrEOKxSgqh29oprgrxOA:APA91bGSP3JUVQ7Wyyt01YxUCGCvH7xuaGdY7-PQnEFUD2BZHJ4BpJkxu5jWTNrYue3AmmsfL1lO7xa12Vu_CBDRk3hlTLH7p51qVmwgbLjwTyv55K7pqj8', NULL, '2025-08-29 01:08:08', '2025-08-29 01:08:08', NULL),
(10, 27, '+91', '9123096628', 'SubAgent ( Subhabrata)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 'dPQrEOKxSgqh29oprgrxOA:APA91bGSP3JUVQ7Wyyt01YxUCGCvH7xuaGdY7-PQnEFUD2BZHJ4BpJkxu5jWTNrYue3AmmsfL1lO7xa12Vu_CBDRk3hlTLH7p51qVmwgbLjwTyv55K7pqj8', NULL, '2025-08-29 01:16:30', '2025-08-29 01:17:09', NULL),
(11, 29, '+91', '0780780874', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'fVHplEm6QuGd76hGXVwM5q:APA91bF_v4ULPBUc-ozxb9bWOZhkntTRSlOtHkY5VA6i78chvE91usGliQ_fzPXiQGPumZ45HR9rYAHPTM4wKn4y4So-KIoCme8Kl4U4UgkrDzCw--Vo3Ls', NULL, '2025-08-29 05:59:46', '2025-08-29 05:59:46', NULL),
(12, 30, '+91', '0875421585', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'f_s5sRV0RxKusbuebOD85G:APA91bHATPEen2QVo5lILv68Smu5VJn1MPZKhM_I4fzWvj-ASORAAYZFMgEF98yUsMao7dgo7GXAnkBD1RFu7OyjCPvem6RfChe1cekpqlrKvNDtRGuHX4w', NULL, '2025-08-29 06:08:22', '2025-08-29 06:08:22', NULL),
(13, 20, '+91', '8420215642', 'Coders Mind', 'Travel and tourism', 'Kolkata, West Bengal, India', '22.5743545', '88.3628734', 'India', NULL, 'www.thecodersmind.com', NULL, NULL, 'uploads/agents/profile_photos/TtDFuBlcbp0wtGSW7AnwZsLGswPR32u2NcfuX95e.jpg', 'uploads/agents/cover_photos/m26Du7sZwjLm3bUuwv6fO6lv9k8iPW11WkmQbd86.jpg', NULL, 'ciMnE5hZScikcmTnnue8NA:APA91bHV-S6jNdm_EEZaYTy6E_ZbWiKYfVbLxiZvQwHqIqyZ_E--3VEiTZabntwj7ZVHnyiSqjVqMfNvj4DbpFkvR_mGosun86PxKn5PVI9ahh1KIhZ4vAY', NULL, '2025-09-01 05:35:53', '2025-09-01 05:38:11', NULL),
(14, 22, '+91', '7003024559', 'Sourav Dutta', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13, 'dWoJ7AlqSdGcJ_xuj4yZ2s:APA91bFGCavW660bPONrx3WCBCufoLa17U12mc9JPQRO_wLSUwZpRLNxYiQoen976_7Ufs95OSlmJJogOcMRRHeDsuGouyLL1xGH9Qq8rU22PJH0UVTKJTY', NULL, '2025-09-01 06:33:44', '2025-09-01 06:34:47', NULL),
(16, 32, '+91', '9656677886', 'Occudiz', 'Ocz', 'Kannur, Kerala, India', '11.8704703', '75.367882', 'India', NULL, 'www.occudiz.in', 'null', 'null', 'uploads/agents/profile_photos/X5lpO8lgQBAmhKCLJI6YNExSSq58uCVGRY8wTVXy.jpg', 'uploads/agents/cover_photos/UQaXGGlTmNoNeyHIkazU4HzpKjF1QnvX9lQDJOMW.jpg', NULL, 'fdgfdgfd', NULL, '2025-10-17 22:53:04', '2025-12-17 08:28:17', NULL),
(17, 33, '+91', '1234567891', 'Jonny', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, '2025-11-18 00:35:47', '2025-11-18 00:35:47', NULL),
(18, 34, '+91', '9340443937', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'fdgfdgfd', NULL, '2025-12-02 09:16:40', '2025-12-02 09:16:40', NULL),
(19, 36, '+91', '7878970509', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dzhIhJI1SsafMqDtxPBoVX:APA91bEOhozsIhE05aN5r7pMJs8eBBJnfgJMxfOY4saKjykV8YqToCUPdXVsc4mrfYsvtanfGeEaFzuFnZr7oRjX8H_L9zP-zukjg2pdCHFIFEu0ufkO-gU', NULL, '2025-12-07 13:56:15', '2025-12-07 13:56:15', NULL),
(21, 35, '+91', '7012649326', 'Iamadmin agsgsgsgsgsgsggsggsgsggsgs fhfhdhd ddudhjdjd djdhdhdjjdje dbdjdjdhhdd djdjdhdd hdjdjdhjdjd', 'This is a sample tagline', 'Kannur, Kerala, India', '11.8704703', '75.367882', 'India', NULL, 'Www.www.www', 'wwww.google.com', 'www.facebook.com.', 'uploads/agents/profile_photos/6wVvP77nZD8Y9Tqh1C266iQ3CxEfROt6UGIaKh4i.jpg', 'uploads/agents/cover_photos/rWiaiKVjderIIXKNaPgdFkkcXjgHtAQ303TF8i0H.jpg', NULL, 'fdgfdgfd', NULL, '2025-12-14 23:32:34', '2025-12-15 13:13:57', NULL),
(22, 37, '+91', '7058888555', 'Greenstorm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, '2025-12-17 00:37:34', '2025-12-17 00:37:34', NULL),
(23, 38, '+91', '7012649329', 'Test', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, '2025-12-17 00:39:55', '2025-12-17 00:39:55', NULL),
(24, 39, '+91', '8590218523', 'Group IN', 'Your perfect travel partner', 'Kochi, Kerala, India', '9.9312328', '76.26730409999999', 'India', NULL, 'www.occudiz.in', NULL, NULL, 'uploads/agents/profile_photos/7T6cELDvIXsGlscfVHp3cCyRAR2uvLeju7B8zQYl.jpg', 'uploads/agents/cover_photos/SfV3DW3afMryooR9prr9l6PB3b2J7R0o2fWicKL2.webp', NULL, 'fdgfdgfd', NULL, '2025-12-17 04:59:31', '2025-12-17 05:29:56', NULL),
(25, 46, '+91', '1234565555', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'ealRp8XgRyWBCxi_dc-I42:APA91bGU_KOzr66Ca8rBAxlFHaRkO_8QD5nxfvqZh7_MTY4xSq_MfGiKPpZSp2QLV3Z6Wn43W-KqRXrNURH_s_L82PeRjiARWpnKbG19_P-4mOCqNdFQV8M', NULL, '2025-12-24 05:27:54', '2025-12-24 05:27:54', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `agents_user_types`
--

CREATE TABLE `agents_user_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `agent_id` bigint(20) UNSIGNED NOT NULL,
  `user_type_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `agents_user_types`
--

INSERT INTO `agents_user_types` (`id`, `agent_id`, `user_type_id`, `created_at`, `updated_at`) VALUES
(1, 5, 1, '2025-07-02 06:04:57', '2025-07-02 06:04:57'),
(2, 6, 2, '2025-07-04 06:36:42', '2025-07-04 06:36:42'),
(3, 10, 3, '2025-08-29 01:16:30', '2025-08-29 01:16:30'),
(4, 14, 4, '2025-09-01 06:33:44', '2025-09-01 06:33:44'),
(5, 17, 6, '2025-11-18 00:35:47', '2025-11-18 00:35:47'),
(6, 22, 7, '2025-12-17 00:37:34', '2025-12-17 00:37:34'),
(7, 23, 7, '2025-12-17 00:39:55', '2025-12-17 00:39:55');

-- --------------------------------------------------------

--
-- Table structure for table `agent_notifications`
--

CREATE TABLE `agent_notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `agent_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `agent_notifications`
--

INSERT INTO `agent_notifications` (`id`, `agent_id`, `title`, `description`, `created_at`, `updated_at`) VALUES
(1, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Jayadev for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-02 06:24:40', '2025-07-02 06:24:40'),
(2, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Jayadev for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-02 06:24:41', '2025-07-02 06:24:41'),
(3, 4, 'Refund Confirmed', 'Hey! Refund Confirmed with Jayadev for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-02 06:24:42', '2025-07-02 06:24:42'),
(4, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Subham for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:26', '2025-07-04 07:30:26'),
(5, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Subham for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:27', '2025-07-04 07:30:27'),
(6, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Subham for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:28', '2025-07-04 07:30:28'),
(7, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Subham for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:28', '2025-07-04 07:30:28'),
(8, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Subham for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:29', '2025-07-04 07:30:29'),
(9, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Subham for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:30', '2025-07-04 07:30:30'),
(10, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Subham for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:31', '2025-07-04 07:30:31'),
(11, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Subham for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:31', '2025-07-04 07:30:31'),
(12, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Subham for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:32', '2025-07-04 07:30:32'),
(13, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Subham for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:34', '2025-07-04 07:30:34'),
(14, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Subham for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:35', '2025-07-04 07:30:35'),
(15, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Subham for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:35', '2025-07-04 07:30:35'),
(16, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-25 with Subham for Package custom at Puri', '2025-07-04 07:30:36', '2025-07-04 07:30:36'),
(17, 1, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Subham for Package custom at Puri', '2025-07-04 07:30:38', '2025-07-04 07:30:38'),
(18, 1, 'Booking Accepted', 'Hey! Booking is Confirmed with Subham for Package custom at Puri', '2025-07-04 07:30:39', '2025-07-04 07:30:39'),
(19, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-28 with Prashant for Package fixed at Manali', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(20, 1, 'Refund Confirmed', 'Hey! Refund Confirmed with Prashant for Package fixed at Manali', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(21, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Prashant for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(22, 4, 'Refund Confirmed', 'Hey! Refund Confirmed with Prashant for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(23, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-06 with Subham for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(24, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-28 with Subham for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(25, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-28 with Subham for Package fixed at Manali', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(26, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-28 with Subham for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(27, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-30 with Subham for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(28, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-30 with Subham for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(29, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-09-10 with Subham for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(30, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-28 with Subham for Package fixed at Manali', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(31, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-27 with Subham for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(32, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-29 with Subham for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(33, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-30 with Subham for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(34, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-30 with Subham for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(35, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-30 with Subham for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(36, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Jayadev for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(37, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-28 with Subham for Package fixed at Manali', '2025-08-06 07:29:16', '2025-08-06 07:29:16'),
(38, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-24 with Santanu for Singing Singapore at Singapore1', '2025-08-07 07:24:10', '2025-08-07 07:24:10'),
(39, 1, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Subham for Package custom at Puri', '2025-08-07 07:33:17', '2025-08-07 07:33:17'),
(40, 1, 'Booking Accepted', 'Hey! Booking is Confirmed with Subham for Package fixed at Manali', '2025-08-07 07:34:51', '2025-08-07 07:34:51'),
(41, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-24 with Subham for Singing Singapore at Singapore1', '2025-08-07 08:43:53', '2025-08-07 08:43:53'),
(42, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-24 with Subham for Singing Singapore at Singapore1', '2025-08-07 08:46:15', '2025-08-07 08:46:15'),
(43, 1, 'Booking Accepted', 'Hey! Booking is Confirmed with Subham for Singing Singapore at Singapore1', '2025-08-07 09:10:40', '2025-08-07 09:10:40'),
(44, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-28 with Subhabrata for Package fixed at Manali', '2025-08-08 00:35:35', '2025-08-08 00:35:35'),
(45, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-28 with Subhabrata for Package fixed at Manali', '2025-08-08 00:39:47', '2025-08-08 00:39:47'),
(46, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-28 with Subhabrata for Package fixed at Manali', '2025-08-08 00:42:53', '2025-08-08 00:42:53'),
(47, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-28 with Subhabrata for Package fixed at Manali', '2025-08-08 00:43:36', '2025-08-08 00:43:36'),
(48, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-28 with Subhabrata for Package fixed at Manali', '2025-08-08 00:45:49', '2025-08-08 00:45:49'),
(49, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-28 with Subhabrata for Package fixed at Manali', '2025-08-08 00:50:59', '2025-08-08 00:50:59'),
(50, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-08 with Subham for Package custom at Puri', '2025-08-08 00:55:45', '2025-08-08 00:55:45'),
(51, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-08 with Subham for Package custom at Puri', '2025-08-08 00:57:50', '2025-08-08 00:57:50'),
(52, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-07 with Subham for Manali at Manali', '2025-08-08 01:00:21', '2025-08-08 01:00:21'),
(53, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-07 with Subham for Manali at Manali', '2025-08-08 01:01:25', '2025-08-08 01:01:25'),
(54, 1, 'Refund Confirmed', 'Hey! Refund Confirmed with Subham for Singing Singapore at Singapore1', '2025-08-08 01:15:01', '2025-08-08 01:15:01'),
(55, 1, 'Refund Confirmed', 'Hey! Refund Confirmed with Subham for Package custom at Puri', '2025-08-08 03:33:39', '2025-08-08 03:33:39'),
(56, 1, 'Refund Confirmed', 'Hey! Refund Confirmed with Subham for Package custom at Puri', '2025-08-08 04:38:33', '2025-08-08 04:38:33'),
(57, 1, 'Refund Confirmed', 'Hey! Refund Confirmed with Subham for Package custom at Puri', '2025-08-08 04:40:36', '2025-08-08 04:40:36'),
(58, 1, 'Booking Accepted', 'Hey! Booking is Confirmed with Subham for Manali at Manali', '2025-08-08 04:51:28', '2025-08-08 04:51:28'),
(59, 1, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Subham for Manali at Manali', '2025-08-08 04:54:46', '2025-08-08 04:54:46'),
(60, 4, 'Booking Accepted', 'Hey! Booking is Confirmed with Jayadev for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-08-08 05:22:54', '2025-08-08 05:22:54'),
(61, 1, 'Booking Accepted', 'Hey! Booking is Confirmed with Subham for Manali at Manali', '2025-08-08 06:59:17', '2025-08-08 06:59:17'),
(62, 1, 'Booking Accepted', 'Hey! Booking is Confirmed with Subhabrata for Package fixed at Manali', '2025-08-08 07:00:41', '2025-08-08 07:00:41'),
(63, 1, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Subham for Manali at Manali', '2025-08-08 07:00:59', '2025-08-08 07:00:59'),
(64, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-21 with Subham for Sub package at Puri', '2025-08-08 07:31:11', '2025-08-08 07:31:11'),
(65, 1, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Subham for Sub package at Puri', '2025-08-08 07:31:59', '2025-08-08 07:31:59'),
(66, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-30 with Subham for Singapore dinga at Singapore1', '2025-08-08 08:29:48', '2025-08-08 08:29:48'),
(67, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-09-04 with Subham for Singapore dinga at Singapore1', '2025-08-08 08:31:25', '2025-08-08 08:31:25'),
(68, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-09-25 with Subham for Singapore dinga at Singapore1', '2025-08-08 08:56:45', '2025-08-08 08:56:45'),
(69, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-24 with Subham for Singing Singapore at Singapore1', '2025-08-12 05:21:38', '2025-08-12 05:21:38'),
(70, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-09-08 with Subhabrata for Package custom at Puri', '2025-08-29 05:48:17', '2025-08-29 05:48:17'),
(71, 1, 'Booking has been cancelled', 'Hey! Refund Confirmed with Subhabrata for Package custom at Puri', '2025-08-29 05:48:19', '2025-08-29 05:48:19'),
(72, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-08-24 with Jayadev for Singing Singapore at Singapore1', '2025-08-29 05:48:22', '2025-08-29 05:48:22'),
(73, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-07-12 with Jayadev for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-08-29 05:48:24', '2025-08-29 05:48:24'),
(74, 4, 'Booking Accepted', 'Hey! Booking is Confirmed with Jayadev for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-08-29 05:48:26', '2025-08-29 05:48:26'),
(75, 4, 'Booking Accepted', 'Hey! Booking is Confirmed with Jayadev for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-08-29 05:48:28', '2025-08-29 05:48:28'),
(76, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-10-22 with Subhabrata for Package j&k at Jammu and Kashmir', '2025-08-29 08:45:58', '2025-08-29 08:45:58'),
(77, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-09-25 with Subhabrata for Fbh at Puri', '2025-08-29 08:51:43', '2025-08-29 08:51:43'),
(78, 1, 'Booking Accepted', 'Hey! Booking is Confirmed with Subhabrata for Fbh at Puri', '2025-08-29 08:52:03', '2025-08-29 08:52:03'),
(79, 4, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-09-04 with Jayadev for Kerala tour at Puri', '2025-08-30 07:56:28', '2025-08-30 07:56:28'),
(80, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-10-01 with Subhabrata for Switzerland at Switzerland', '2025-09-01 03:32:05', '2025-09-01 03:32:05'),
(81, 1, 'Booking Accepted', 'Hey! Booking is Confirmed with Subhabrata for Switzerland at Switzerland', '2025-09-01 04:51:13', '2025-09-01 04:51:13'),
(82, 1, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Subhabrata for Switzerland at Switzerland', '2025-09-01 05:11:50', '2025-09-01 05:11:50'),
(83, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-10-01 with Subhabrata for Switzerland at Switzerland', '2025-09-01 05:16:03', '2025-09-01 05:16:03'),
(84, 1, 'Booking Accepted', 'Hey! Booking is Confirmed with Subhabrata for Switzerland at Switzerland', '2025-09-01 05:16:49', '2025-09-01 05:16:49'),
(85, 1, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Subhabrata for Switzerland at Switzerland', '2025-09-01 05:19:21', '2025-09-01 05:19:21'),
(86, 1, 'Booking Accepted', 'Hey! Booking is Confirmed with Subhabrata for Switzerland at Switzerland', '2025-09-01 05:20:01', '2025-09-01 05:20:01'),
(87, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-10-01 with Subhabrata for Switzerland at Switzerland', '2025-09-01 05:33:42', '2025-09-01 05:33:42'),
(88, 13, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-09-08 with Subhabrata for Puri ki maza at Puri', '2025-09-01 06:29:51', '2025-09-01 06:29:51'),
(89, 13, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-09-10 with Subhabrata for Special at Singapore1', '2025-09-01 07:46:30', '2025-09-01 07:46:30'),
(90, 13, 'Booking Accepted', 'Hey! Booking is Confirmed with Subhabrata for Special at Singapore1', '2025-09-01 07:47:24', '2025-09-01 07:47:24'),
(91, 13, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-09-10 with Subhabrata for Special at Singapore1', '2025-09-01 08:01:53', '2025-09-01 08:01:53'),
(92, 13, 'Booking Accepted', 'Hey! Booking is Confirmed with Subhabrata for Special at Singapore1', '2025-09-01 08:14:39', '2025-09-01 08:14:39'),
(93, 13, 'Booking Accepted', 'Hey! Booking is Confirmed with Subhabrata for Puri ki maza at Puri', '2025-09-01 08:14:48', '2025-09-01 08:14:48'),
(94, 13, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-09-02 with Subhabrata for Singapore special at Singapore1', '2025-09-01 08:15:40', '2025-09-01 08:15:40'),
(95, 13, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Subhabrata for Special at Singapore1', '2025-09-01 08:20:47', '2025-09-01 08:20:47'),
(96, 1, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Subhabrata for Package j&k at Jammu and Kashmir', '2025-09-02 00:19:00', '2025-09-02 00:19:00'),
(97, 1, 'Booking Accepted', 'Hey! Booking is Confirmed with Subhabrata for Switzerland at Switzerland', '2025-09-02 00:26:30', '2025-09-02 00:26:30'),
(98, 1, 'Booking Accepted', 'Hey! Booking is Confirmed with Jayadev for Singing Singapore at Singapore1', '2025-09-02 00:32:28', '2025-09-02 00:32:28'),
(99, 4, 'Booking Accepted', 'Hey! Booking is Confirmed with Jayadev for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-09-02 06:18:33', '2025-09-02 06:18:33'),
(100, 1, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Subhabrata for Switzerland at Switzerland', '2025-09-02 06:47:29', '2025-09-02 06:47:29'),
(101, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-10-15 with Subhamm for Pasdf at Goa', '2025-09-02 09:11:25', '2025-09-02 09:11:25'),
(102, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-10-22 with Subham for Package j&k at Jammu and Kashmir', '2025-10-07 07:19:30', '2025-10-07 07:19:30'),
(103, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-10-22 with Subham for Package j&k at Jammu and Kashmir', '2025-10-07 07:19:31', '2025-10-07 07:19:31'),
(104, 1, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-10-15 with Subham for Pasdf at Goa', '2025-10-07 07:23:42', '2025-10-07 07:23:42'),
(105, 1, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Subham for Pasdf at Goa', '2025-10-07 07:24:09', '2025-10-07 07:24:09'),
(106, 2, 'New Booking Received', 'Hey! Congratulation A New Booking Comming to Your Account on 2025-10-09 with Subham for Kolkata Tour at Manali', '2025-10-07 07:48:50', '2025-10-07 07:48:50'),
(107, 2, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Subham for Kolkata Tour at Manali', '2025-10-07 09:06:36', '2025-10-07 09:06:36');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `agent_id` bigint(20) UNSIGNED NOT NULL,
  `sub_agent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `booking_type` enum('App','Website','Offline','Others') NOT NULL DEFAULT 'App',
  `package_id` bigint(20) UNSIGNED NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `adult` int(11) NOT NULL DEFAULT 0,
  `children` int(11) NOT NULL DEFAULT 0,
  `amount` double NOT NULL DEFAULT 0,
  `coupon_code` bigint(20) UNSIGNED DEFAULT NULL,
  `coupon_discount` double DEFAULT 0,
  `tax` double NOT NULL DEFAULT 0,
  `booking_fee` double NOT NULL DEFAULT 0,
  `booking_tax` double NOT NULL DEFAULT 0,
  `agency_received` double NOT NULL DEFAULT 0,
  `final_amount` double NOT NULL DEFAULT 0,
  `order_id` varchar(255) DEFAULT NULL,
  `transaction_no` varchar(255) DEFAULT NULL,
  `signature` varchar(255) DEFAULT NULL,
  `trf_id` varchar(255) DEFAULT NULL,
  `payment_status` enum('full','partisal') NOT NULL DEFAULT 'full',
  `paid_amount` double DEFAULT 0,
  `status` enum('pending','accepted','cancelled','rejected') NOT NULL DEFAULT 'pending',
  `refund_condition` varchar(255) DEFAULT NULL,
  `refund_amount` double DEFAULT 0,
  `admin_refund_amount` varchar(255) DEFAULT NULL,
  `agent_refund_amount` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `customer_id`, `agent_id`, `sub_agent_id`, `booking_type`, `package_id`, `start_date`, `end_date`, `adult`, `children`, `amount`, `coupon_code`, `coupon_discount`, `tax`, `booking_fee`, `booking_tax`, `agency_received`, `final_amount`, `order_id`, `transaction_no`, `signature`, `trf_id`, `payment_status`, `paid_amount`, `status`, `refund_condition`, `refund_amount`, `admin_refund_amount`, `agent_refund_amount`, `created_at`, `updated_at`) VALUES
(76, 23, 1, NULL, 'App', 16, '2025-10-22', '2025-10-24', 1, 0, 4500, NULL, 0, 810, 225, 40.5, 5044.5, 5310, 'order_RQaTialnuA21lD', 'pay_RQaTr2PxBsFFzv', '238005b269506e8f1643f2bf0336433cf56bc43120fd22bb1c1c411e02416001', 'trf_RQaTj51fTROefC', 'full', 0, 'rejected', NULL, NULL, NULL, NULL, '2025-10-07 07:14:18', '2025-10-07 07:15:16'),
(77, 23, 1, NULL, 'App', 16, '2025-10-22', '2025-10-24', 1, 0, 4500, NULL, 0, 810, 225, 40.5, 5044.5, 5310, 'order_RQaYJXe7jaeff7', 'pay_RQaYPm78GRIkhZ', '0dd28d690db47cff41744544276d822cd2ec9a471058a10f11660b88f9b416ef', 'trf_RQaYK1ZJDIsjiE', 'full', 0, 'rejected', NULL, NULL, NULL, NULL, '2025-10-07 07:18:38', '2025-10-07 07:18:51'),
(78, 23, 1, NULL, 'App', 31, '2025-10-15', '2025-10-17', 1, 0, 2800, NULL, 0, 504, 140, 25.2, 3138.8, 3304, 'order_RQadYNyym2dSRx', 'pay_RQadl0VrwFlBJM', '11f59bde01b4b826eecc79fa92a4783804d00f14374bcb188c4ebb92bb172ddf', 'trf_RQadYrOPJ6OVV1', 'full', 0, 'rejected', NULL, NULL, NULL, NULL, '2025-10-07 07:23:41', '2025-10-07 07:23:58'),
(79, 23, 2, NULL, 'App', 32, '2025-10-09', '2025-10-10', 1, 0, 1500, NULL, 0, 270, 75, 13.5, 1681.5, 1770, 'order_RQb3nqRAwWozHm', 'pay_RQb4JlejxaQ7bF', 'c77c0a01ffafbfa85adcbcc061467d6b6751a478f3e23b635acbae1e2baeb29d', 'trf_RQb3oIHrljecnX', 'full', 0, 'rejected', NULL, NULL, NULL, NULL, '2025-10-07 07:48:49', '2025-10-07 09:06:31'),
(80, 23, 1, NULL, 'App', 33, '2025-10-28', '2025-10-29', 1, 0, 1000, NULL, 0, 180, 50, 9, 1121, 1180, 'order_RQuKhGx6N5KFkc', 'pay_RQuKvmun9CgX5q', '9fd15672b9b2cc197bb97e93d22cb15577001901e7889c276f247286c40688ed', 'trf_RQuKhjChohDYGX', 'full', 0, 'rejected', 'Agency namaste-Agent-ID Reject The Booking.', 1180, 'rfnd_RQuiub9s3GT6Wd', 'rvrsl_RQuirmRTo91hwS', '2025-10-08 02:39:45', '2025-10-08 03:02:22'),
(81, 23, 1, NULL, 'App', 33, '2025-10-08', '2025-10-08', 1, 0, 1000, NULL, 0, 180, 50, 9, 1121, 1180, 'order_RQvYy3UEylw5h8', 'pay_RQvZ6W0iuftL60', '657286d767227a491ff8119a70936fd6feeef549d4de2767fd5aaf16945210fb', 'trf_RQvYyPhsfTyMi5', 'full', 0, 'rejected', NULL, NULL, NULL, NULL, '2025-10-08 03:51:51', '2025-12-09 02:38:08'),
(82, 23, 1, NULL, 'App', 33, '2025-10-08', '2025-10-08', 10, 0, 10000, 2, 1000, 1620, 900, 162, 9558, 10620, 'order_RQwQnxfjVkoDxG', 'pay_RQwQvPZAS6eY3k', 'f0cfa7816b4288a073cc191070866e90e5104f8f9729b854575e741f48ec3860', 'trf_RQwQoKEe5hSQH5', 'full', 0, 'rejected', 'Agency namaste-Agent-ID Reject The Booking.', 10620, 'rfnd_RQwTciYoaRIy4n', 'rvrsl_RQwTaBcf74GDoQ', '2025-10-08 04:42:47', '2025-10-08 04:45:17'),
(83, 23, 1, NULL, 'App', 33, '2025-10-30', '2025-10-31', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RQyrAfjtRhzBp5', 'pay_RQyrKruOMQgZ2g', '54114fced77b3cc3e4d5caf0a5656c6266938ece492e0f9f3bd1d8a36f9fbc5e', 'trf_RQyrB1lTjNW2vt', 'full', 0, 'cancelled', ' create the refund cause : ', 1034.152, 'rfnd_RQzbpkJC4CVbWL', 'rvrsl_RQzbmROuYy31PK', '2025-10-08 07:05:11', '2025-10-08 07:49:07'),
(84, 23, 1, NULL, 'App', 33, '2025-10-08', '2025-10-08', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RQzdXBudQ9b5Fl', 'pay_RQzdhccZeX1SEK', 'dd489cac50348fd3f51720d17cc71216a1e1274aeb2598cfaf7b022f5bbd7667', 'trf_RQzdXXybmcnQeO', 'full', 0, 'rejected', NULL, NULL, NULL, NULL, '2025-10-08 07:50:58', '2025-12-09 02:48:56'),
(85, 23, 1, NULL, 'App', 33, '2025-10-31', '2025-11-01', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RQziccQsipeui4', 'pay_RQzikHzH5sPwJZ', 'baf94cafdefd23bf04b1514c89aa8949f7bbe60c6699dca604c4113bc2052baa', 'trf_RQzid53PyqCa1x', 'full', 0, 'cancelled', ' create the refund cause : ', 1034.152, 'rfnd_RQzlletjoiAsyu', 'rvrsl_RQzlj770eSJb11', '2025-10-08 07:55:55', '2025-10-08 07:58:31'),
(86, 23, 1, NULL, 'App', 33, '2025-10-30', '2025-10-31', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RQzrd8EYcaSQc9', 'pay_RQzrkDug1FdJxf', 'b8be755eb3900cec2200d058aab2e39dfa3fe5e2f9f3e9ab37aadc8a0e615710', 'trf_RQzrdVYWxWgjVs', 'full', 0, 'cancelled', ' create the refund cause : ', 1152.152, NULL, 'rvrsl_RR0Kzw9cHmxQny', '2025-10-08 08:04:16', '2025-10-08 08:31:54'),
(87, 23, 1, NULL, 'App', 33, '2025-10-30', '2025-10-31', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RR03ysbhOsddPK', 'pay_RR045vxeeT1kLi', '4315a0974561158b2574d4ac98b8350a756b95f5367732b5dbdfeee0fd08d6ca', 'trf_RR03zFwRw4dq2E', 'full', 0, 'cancelled', ' create the refund cause : ', 1152.152, 'rfnd_RR063BD03Wv8II', 'rvrsl_RR060JK8aTayBL', '2025-10-08 08:15:58', '2025-10-08 08:17:44'),
(88, 23, 1, NULL, 'App', 33, '2025-10-27', '2025-10-28', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RR0BxN7rFp62Ny', 'pay_RR0C5F5nXkKDkp', '15cea9e22d4c3f63e9c26adcf6d6dcc00ff3b1ad4442041c55aef80d8459693e', 'trf_RR0BxiiFJXgFIm', 'full', 0, 'cancelled', ' create the refund cause : ', 1152.152, 'rfnd_RR0Cap4SE2AaYk', 'rvrsl_RR0CY3w2x54AkT', '2025-10-08 08:23:32', '2025-10-08 08:23:55'),
(89, 23, 1, NULL, 'App', 33, '2025-10-25', '2025-10-26', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RR0HMyFuv13nFt', 'pay_RR0HTsw3Yr47Ac', 'a8cf5fdc638778b0cb0b286d83a2482a38ab6cf42f42c229c334b7deac63e632', 'trf_RR0HNOrzx14g5B', 'full', 0, 'cancelled', ' create the refund cause : ', 1152.152, NULL, 'rvrsl_RR0INHXNHLruo5', '2025-10-08 08:28:39', '2025-10-08 08:29:25'),
(90, 23, 1, NULL, 'App', 33, '2025-10-29', '2025-10-30', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RR0POge5Z4BNlg', 'pay_RR0PbKpevYSF3k', 'a789d280bb9e223f00f85f557a489200f9d7f5a70508af5aa610ac06a89d6843', 'trf_RR0PP1U3nZqMLP', 'full', 0, 'cancelled', ' create the refund cause : ', 1152.152, NULL, 'rvrsl_RR0QfXjG4UdHK6', '2025-10-08 08:36:20', '2025-10-08 08:37:16'),
(91, 23, 1, NULL, 'App', 33, '2025-10-29', '2025-10-30', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RR0Sxzk9xqdMmA', 'pay_RR0T4e2rkZXQSO', 'cc3d6fcb085f4014a9ce3a4089dccc2e6ccc1a6ed5f9f421ad0d50dd46eaf04d', 'trf_RR0SyO45Qk74p7', 'full', 0, 'cancelled', ' create the refund cause : ', 1152.152, NULL, 'rvrsl_RR0TWEX7cwKzkG', '2025-10-08 08:39:37', '2025-10-08 08:39:58'),
(92, 23, 1, NULL, 'App', 33, '2025-10-30', '2025-10-31', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RR0Y2OQ8JfPsLO', 'pay_RR0Y9tfK7dWw4t', 'fa6e51928a990a80cb4d3a80beceae7a6067317b9b2925482cebc07a34341727', 'trf_RR0Y2mDpcLdBG5', 'full', 0, 'cancelled', ' create the refund cause : ', 1152.152, 'rfnd_RR0Yd7zqhzYrtV', 'rvrsl_RR0Yarrio40KhB', '2025-10-08 08:44:26', '2025-10-08 08:44:47'),
(93, 23, 1, NULL, 'App', 33, '2025-10-28', '2025-10-29', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RR0aUVKHcYYr9q', 'pay_RR0abZH0tQHhUi', 'c3f4bbde9761d97c7b788bacc7ef5f07f52140667af9f61fd278197f5af80d12', 'trf_RR0aUrC1z5DTAg', 'full', 0, 'rejected', 'Agency namaste-Agent-ID Reject The Booking.', 1180, 'rfnd_RR0bKlkxhglRHi', 'rvrsl_RR0bHvpyjsyHkq', '2025-10-08 08:46:44', '2025-10-08 08:47:22'),
(94, 23, 1, NULL, 'App', 33, '2025-10-13', '2025-10-13', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RSvpDFYbThN7Oq', 'pay_RSvpNgPY7icEfm', '6d43cdf6fe184952013b0476edce6c9b7f2a8d72162f8217d0e553089bb2fb63', 'trf_RSvpDc9XJHS72A', 'full', 0, 'rejected', NULL, NULL, NULL, NULL, '2025-10-13 05:25:17', '2025-12-09 02:49:56'),
(95, 23, 1, NULL, 'App', 33, '2025-10-29', '2025-10-30', 2, 0, 2000, NULL, 0, 360, 200, 36, 2124, 2360, 'order_RTFa2B0UAc54Mw', 'pay_RTFaHE62mmjv1W', '683b80b7526ee1e5aa1eacfbdc5c2885cf96f303aced50c38c36bb4d01cba02a', 'trf_RTFa2WmtkVm2CH', 'full', 0, 'rejected', NULL, NULL, NULL, NULL, '2025-10-14 00:44:50', '2025-12-09 03:23:51'),
(96, 23, 1, NULL, 'App', 33, '2025-10-23', '2025-10-24', 3, 0, 3000, NULL, 0, 540, 300, 54, 3186, 3540, 'order_RTGtrGpOexZ008', 'pay_RTGuChiTWbixNk', '83ff370209e6cdb6846a1508560ff772ff9b01da82a9641a5f2557a5ce23d698', 'trf_RTGtrcjipmpxw5', 'full', 0, 'accepted', NULL, NULL, NULL, NULL, '2025-10-14 02:02:44', '2025-10-14 02:09:10'),
(97, 23, 1, NULL, 'App', 33, '2025-10-23', '2025-10-24', 3, 0, 3000, NULL, 0, 540, 300, 54, 3186, 3540, 'order_RTH3cSnXIKXudY', 'pay_RTH3jXbPp7RhGo', 'b2ebe6affdf4a1a0836db243dc2b8ae38076969f3bf21d865c2495c0ca3769df', 'trf_RTH3cxfGIWxNqz', 'full', 0, 'accepted', NULL, NULL, NULL, NULL, '2025-10-14 02:11:25', '2025-10-14 02:12:13'),
(98, 23, 1, NULL, 'App', 33, '2025-10-14', '2025-10-14', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RTHAQWdiXV9Wga', 'pay_RTHAXzzyDiPne6', '2d4360f1be87a341340390ba9e8f047c145605eedfbc5bddc272c2dc578a933a', 'trf_RTHAQz24T94RQw', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-10-14 02:17:52', '2025-10-14 02:17:52'),
(99, 23, 1, NULL, 'App', 33, '2025-10-29', '2025-10-30', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RTHC2zz5nMstuK', 'pay_RTHCCwd4lwFloL', '42f1558b5045e2e7afef1079ed490dbe230cb231f0ab1566ee706113b3352883', 'trf_RTHC3MzElveeo7', 'full', 0, 'accepted', NULL, NULL, NULL, NULL, '2025-10-14 02:19:27', '2025-10-14 02:19:52'),
(100, 23, 1, NULL, 'App', 33, '2025-10-14', '2025-10-14', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RTHTfte5SLjepf', 'pay_RTHToliG6JWi2F', '9871671c237cba87dc410dedbd7138958db981237efe024eda6bdbcb7631759e', 'trf_RTHTgJ1I6twJXR', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-10-14 02:36:07', '2025-10-14 02:36:07'),
(101, 23, 1, NULL, 'App', 33, '2025-10-14', '2025-10-14', 2, 0, 2000, NULL, 0, 360, 200, 36, 2124, 2360, 'order_RTHWL7JfTexPP2', 'pay_RTHWT8sNFPYezb', '1586bc2e9d103129a57959feee146b8bc732748cec6464d25b9d135637d089ab', 'trf_RTHWLagmTTroGH', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-10-14 02:38:38', '2025-10-14 02:38:38'),
(102, 23, 1, NULL, 'App', 33, '2025-10-14', '2025-10-14', 3, 0, 3000, NULL, 0, 540, 300, 54, 3186, 3540, 'order_RTHYAIYZKe5EoF', 'pay_RTHYONBJRjy4zL', '0782aa2be165512aeb536a541d070a56ba7ba361436db9c759fae255ec46d76d', 'trf_RTHYAeQoqD6zqZ', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-10-14 02:40:28', '2025-10-14 02:40:28'),
(103, 23, 1, NULL, 'App', 33, '2025-10-14', '2025-10-14', 4, 0, 4000, NULL, 0, 720, 400, 72, 4248, 4720, 'order_RTHbSBVv4EEVQF', 'pay_RTHbZR9tD1sGzz', '62e43e7efcaf8962a46c00fe3b0aa78b57b72872a94daf5028a5164974419c1d', 'trf_RTHbSXri3dtFBq', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-10-14 02:43:32', '2025-10-14 02:43:32'),
(104, 23, 1, NULL, 'App', 33, '2025-10-14', '2025-10-14', 5, 0, 5000, NULL, 0, 900, 500, 90, 5310, 5900, 'order_RTHcU7b8hu1SDn', 'pay_RTHcaa3uolULDM', 'e0a2b0117b0e1229b41238525088b7e095e1052320cef3b49da594220467bed7', 'trf_RTHcUVo6PhKPZ7', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-10-14 02:44:25', '2025-10-14 02:44:25'),
(105, 23, 1, NULL, 'App', 33, '2025-10-14', '2025-10-14', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RTHdpIuBaHX0d8', 'pay_RTHdvyxA4VLBOl', '6de213393431b7374b89e6211d7209845a79749bf4509a95ffe7cabc546d9a63', 'trf_RTHdpeGnHRiAf6', 'full', 0, 'cancelled', ' create the refund cause : ', 0, NULL, NULL, '2025-10-14 02:45:41', '2025-10-14 02:50:55'),
(106, 23, 1, NULL, 'App', 34, '2025-10-22', '2025-10-23', 1, 0, 400, NULL, 0, 72, 40, 7.2, 424.8, 472, 'order_RTHqgdCDOIhZma', 'pay_RTHqnruxZRlVx6', 'b64428577f717885a34b17bb823aab60a5c864854af90054183ede732ab71f32', 'trf_RTHqgzit5WKkc2', 'full', 0, 'rejected', 'Agency namaste-Agent-ID Reject The Booking.', 472, 'rfnd_RTHslH3zCXpCon', 'rvrsl_RTHsiJwNZ3w6ct', '2025-10-14 02:57:53', '2025-10-14 02:59:38'),
(107, 23, 1, NULL, 'App', 34, '2025-10-30', '2025-10-31', 2, 0, 800, NULL, 0, 144, 80, 14.4, 849.6, 944, 'order_RTHxsoj1sMr75M', 'pay_RTHy0wDek3N1FB', '3c7b4fc8c1d497a8f8d05eac4d49dfcd1707626bfe525577905d836e2180440b', 'trf_RTHxtIZ690z2We', 'full', 0, 'cancelled', ' create the refund cause : ', 921.7216, 'rfnd_RTI2IjEgopKGFL', 'rvrsl_RTI2FxBzXHfzOt', '2025-10-14 03:04:43', '2025-10-14 03:08:41'),
(108, 23, 1, NULL, 'App', 34, '2025-10-27', '2025-10-28', 1, 0, 400, NULL, 0, 72, 40, 7.2, 424.8, 472, 'order_RTI53JaPvjcqtt', 'pay_RTI5B3PVx2yXpH', 'a1dfc370a820193be28053cf44ad1de04df6cf8411ca82014aa1b284ce29e5ec', 'trf_RTI53fhOVEJm9o', 'full', 0, 'cancelled', ' create the refund cause : ', 460.8608, 'rfnd_RTI8A8vE6qjq73', 'rvrsl_RTI87KgjAlrjXG', '2025-10-14 03:11:29', '2025-10-14 03:14:13'),
(109, 20, 1, NULL, 'App', 33, '2025-10-18', '2025-10-18', 1, 0, 1000, NULL, 0, 180, 100, 18, 1062, 1180, 'order_RUe94XZx58wC1v', 'pay_RUe9Ltisht560L', '9cc685cbddfe283e52acbeddb51e6fa030d060c7f4622634868ee732c1430074', 'trf_RUe94ueo8yGYWk', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-10-17 13:25:57', '2025-10-17 13:25:57'),
(110, 3, 1, NULL, 'App', 15, '2025-11-11', '2025-11-11', 1, 1, 10000, NULL, 0, 1800, 1000, 180, 10620, 11800, 'order_Re9fQCNjlqQc9z', 'pay_Re9fkkBW7MP2ng', 'b49738fdad78ffcc6233d43bc18392496241ebebcd61d74dfaf1f6e021350333', 'trf_Re9fQbKhvNb1uf', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-11-10 14:06:52', '2025-11-10 14:06:52'),
(111, 3, 1, NULL, 'App', 34, '2025-11-11', '2025-11-11', 2, 0, 800, NULL, 0, 144, 80, 14.4, 849.6, 944, 'order_ReT0RnZIiRhE8P', 'pay_ReT0lvmFKuhk1w', 'f5503e17154af26de8ec6d78bace3ecbbc11df7dff9951b7940be033cc4a5969', 'trf_ReT0SC0o5UpDUS', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-11-11 09:02:01', '2025-11-11 09:02:01'),
(112, 3, 1, NULL, 'App', 34, '2025-11-15', '2025-11-15', 1, 0, 400, NULL, 0, 72, 40, 7.2, 424.8, 472, 'order_RfuetdMEGR1efF', 'pay_RfufL8zPhTKCgd', '8ae84b2772c9e035c35bd87dc253cf06af584bf9d5b0dfca4f1acd4e6c04c373', 'trf_Rfueu6ls0h6rjo', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-11-15 00:44:15', '2025-11-15 00:44:15'),
(113, 23, 1, NULL, 'App', 34, '2025-11-20', '2025-11-21', 1, 0, 400, NULL, 0, 72, 40, 7.2, 424.8, 472, 'order_Rh8kwi7TImLMpN', 'pay_Rh8l9VKc5DA7im', '453cefcb3eeac6f3947c4d49ec8bf0b68c9f9d8397c93c7322fdff3cd99b2cbc', 'trf_Rh8kx5gLCK0Ivg', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-11-18 03:10:20', '2025-11-18 03:10:20'),
(114, 23, 1, NULL, 'App', 34, '2025-11-22', '2025-11-23', 1, 0, 400, NULL, 0, 72, 40, 7.2, 424.8, 472, 'order_Rh8lin4d1wv7MW', 'pay_Rh8lqF9bCRLnUe', '03c9fd290a3f4f724387a5ef80b03de7e32c58950a65c1bd623b2572123e3619', 'trf_Rh8ljIADNKy4mU', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-11-18 03:10:56', '2025-11-18 03:10:56'),
(115, 23, 1, NULL, 'App', 35, '2026-01-01', '2026-01-05', 1, 0, 4000, NULL, 0, 720, 400, 72, 4248, 4720, 'order_RhVVzdTqttwHJf', 'pay_RhVW84GaA04vE0', 'c34d6adc251754547335c03495e19edf51876deeae4fa42e760380f7487d6f3e', 'trf_RhVVzz2qz58iY1', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-11-19 01:26:02', '2025-11-19 01:26:02'),
(116, 23, 1, NULL, 'App', 35, '2026-01-01', '2026-01-05', 6, 0, 24000, NULL, 0, 4320, 2400, 432, 25488, 28320, 'order_RhVXmJq0wUyUuN', 'pay_RhVXscUYN8ERRB', 'a792c2490d0cfb95dcdcc758fc266fa6a7f0902c97bd8325f27bac981737498d', 'trf_RhVXmiCyNkAkxm', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-11-19 01:27:40', '2025-11-19 01:27:40'),
(117, 23, 1, NULL, 'App', 35, '2026-01-01', '2026-01-05', 2, 0, 8000, NULL, 0, 1440, 800, 144, 8496, 9440, 'order_RhWdgGDgGYH4c0', 'pay_RhWdrL7Ah0EqTT', '2dd5102e6359bec9eff1a239009ce80cfd555a42e31f34ef0e25e05d0a84262a', 'trf_RhWdgkQHAeBa0b', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-11-19 02:32:03', '2025-11-19 02:32:03'),
(118, 23, 1, NULL, 'App', 35, '2026-01-01', '2026-01-05', 1, 0, 1, NULL, 0, 0.18, 0.1, 0.018000000000000002, 1.0619999999999998, 1.18, 'order_RpXnScF7EErFhf', 'pay_RpXneJ3icsO4Ov', '642a4d5ed84c6ab48c5dceedc2cedb97d1a642699b6f2e93d3b9bb339c723410', 'trf_RpXnSysDaFMq4O', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-12-09 08:52:38', '2025-12-09 08:52:38'),
(119, 25, 1, NULL, 'App', 35, '2026-01-01', '2026-01-05', 1, 0, 1, NULL, 0, 0.18, 0.1, 0.018000000000000002, 1.0619999999999998, 1.18, 'order_RrAQcKxKxNPLXy', 'pay_RrARGp5dQ2NwQu', 'a262e902c54a4643e2abba9aa2bd64bae2a2fb04a07ce314e11dd0e9954d0131', 'trf_RrAQcgFzo9STGh', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-12-13 11:19:14', '2025-12-13 11:19:14'),
(120, 25, 1, NULL, 'App', 35, '2026-01-01', '2026-01-05', 2, 0, 2, NULL, 0, 0.36, 0.2, 0.036000000000000004, 2.1239999999999997, 2.36, 'order_RrAn98oVAFnbp0', 'pay_RrAow0R5tYDESi', 'c36ab9dd715bd2b94f050670c02ffed65c31c0c4e2b9056df76bc75ebfc2f267', 'trf_RrAn9V1HGfawIL', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-12-13 11:41:50', '2025-12-13 11:41:50'),
(121, 3, 3, NULL, 'App', 43, '2026-01-01', '2026-01-02', 1, 0, 1, NULL, 0, 0.18, 0.1, 0.018000000000000002, 1.0619999999999998, 1.18, 'order_Rt5REV8Cuc7g39', 'pay_Rt5RQ7qPMN5qtz', '8b2cc94025182cbea22b787c8af095576043827d7eb21a0d0fcd9d6a73b3682b', 'trf_Rt5REsHnNXm9j4', 'full', 0, 'accepted', NULL, NULL, NULL, NULL, '2025-12-18 07:43:57', '2025-12-18 07:44:43'),
(122, 25, 3, NULL, 'App', 44, '2025-12-18', '2025-12-18', 1, 0, 1, NULL, 0, 0.18, 0.1, 0.018000000000000002, 1.0619999999999998, 1.18, 'order_Rt8asMAhETAS4e', 'pay_Rt8azAfKTnNEey', '66975de92be66929b5f74bfaed86171846b0f4cf35a2521e940879231361bd20', 'trf_Rt8asMmPmWS2jl', 'full', 0, 'accepted', NULL, NULL, NULL, NULL, '2025-12-18 10:49:00', '2025-12-18 10:52:31'),
(123, 25, 3, NULL, 'App', 45, '2025-12-18', '2025-12-19', 1, 0, 1, NULL, 0, 0.18, 0.1, 0.018000000000000002, 1.0619999999999998, 1.18, 'order_Rt8mshdY5G7VE3', 'pay_Rt8nJuFKsc2bSp', '274695cb9114e1bbd887293eabeeb4bf5184ed9f9e031b54e2a065f13358b096', 'trf_Rt8msi7s1PK2Au', 'full', 0, 'pending', NULL, NULL, NULL, NULL, '2025-12-18 11:04:43', '2025-12-18 11:04:43'),
(124, 25, 3, NULL, 'App', 46, '2025-12-18', '2025-12-18', 1, 0, 1, NULL, 0, 0.18, 0.1, 0.018000000000000002, 1.0619999999999998, 1.18, 'order_Rt8tp54mhyasbQ', 'pay_Rt8tvBxg8ycn3i', 'e7b271fabf66ad7d6746d980967abfcd73457c518a2148458c076e1ab0c63171', 'trf_Rt8tp5Mc5ocAv8', 'full', 0, 'accepted', NULL, NULL, NULL, NULL, '2025-12-18 11:07:02', '2025-12-18 11:07:20'),
(125, 27, 3, NULL, 'Offline', 44, '2025-12-22', '2025-12-26', 15, 2, 2000, NULL, 0, 0, 0, 0, 0, 2000, NULL, NULL, NULL, NULL, 'partisal', NULL, 'accepted', NULL, 0, NULL, NULL, '2025-12-19 03:51:19', '2025-12-19 03:51:19'),
(126, 28, 3, NULL, 'Offline', 46, '2025-12-21', '2026-02-26', 1, 0, 120, NULL, 0, 0, 0, 0, 0, 120, NULL, NULL, NULL, NULL, 'full', NULL, 'accepted', NULL, 0, NULL, NULL, '2025-12-19 03:53:03', '2025-12-19 03:53:03');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('grouptour_cache_otp_7003473919', 'i:6209;', 1766838446),
('grouptour_cache_otp_7003473919_expires_at', 'i:1766838446;', 1766838446),
('grouptour_cache_otp_7003473919_sent_at', 'i:1766838386;', 1766838446),
('grouptour_cache_otp_9123096629', 'i:9368;', 1766836948),
('grouptour_cache_otp_9123096629_expires_at', 'i:1766836948;', 1766836948),
('grouptour_cache_otp_9123096629_sent_at', 'i:1766836888;', 1766836948);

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
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `coupon_code` varchar(255) NOT NULL,
  `coupon_type` enum('flat','percentage') NOT NULL DEFAULT 'percentage',
  `discount_unit` double NOT NULL DEFAULT 0,
  `user_type` enum('new_user','all_user') NOT NULL DEFAULT 'all_user',
  `sdate` date DEFAULT NULL,
  `edate` date DEFAULT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `available_for` int(11) NOT NULL DEFAULT 0,
  `applied` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `coupon_code`, `coupon_type`, `discount_unit`, `user_type`, `sdate`, `edate`, `status`, `available_for`, `applied`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Test', 'percentage', -123, 'all_user', '2025-06-20', '2025-12-18', 'Active', 1000, 0, '2025-06-20 05:28:27', '2025-12-17 03:24:10', NULL),
(2, 'Coupon-2', 'percentage', 10, 'all_user', '2025-06-20', '2025-10-31', 'Inactive', 100, 22, '2025-06-20 05:28:53', '2025-12-09 02:38:07', NULL),
(3, 'Coupon-3', 'percentage', 5, 'all_user', '2025-06-20', '2025-08-31', 'Inactive', 100, 0, '2025-06-20 05:28:53', '2025-09-01 01:09:51', NULL),
(4, 'Test1 asa', 'percentage', 1000, 'all_user', '2025-12-17', '2026-06-30', 'Active', 10000, 100, '2025-12-17 04:08:09', '2025-12-27 05:24:43', NULL),
(5, 'Test2', 'percentage', 17, 'new_user', '2025-12-27', '2025-12-31', 'Active', 100, 0, '2025-12-27 05:26:56', '2025-12-27 05:26:56', NULL),
(6, 'Test1', 'percentage', 17, 'new_user', '2025-12-27', '2025-12-31', 'Active', 100, 0, '2025-12-27 05:27:04', '2025-12-27 05:27:04', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `co_travellers`
--

CREATE TABLE `co_travellers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `country_code` varchar(255) DEFAULT NULL,
  `phone_no` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `co_travellers`
--

INSERT INTO `co_travellers` (`id`, `customer_id`, `booking_id`, `name`, `country_code`, `phone_no`, `created_at`, `updated_at`) VALUES
(8, 23, 76, 'Xbnd', '+91', '8998', '2025-10-07 07:14:35', '2025-10-07 07:14:35'),
(9, 23, 77, 'Ccv', '+91', '5669666', '2025-10-07 07:18:50', '2025-10-07 07:18:50'),
(10, 23, 78, 'Bbbjj', '+91', '666', '2025-10-07 07:23:52', '2025-10-07 07:23:52'),
(11, 23, 79, 'Bhh', '+91', '6666', '2025-10-07 07:49:00', '2025-10-07 07:49:00'),
(12, 3, 112, 'Test', '+91', '8086832232', '2025-11-15 00:45:54', '2025-11-15 00:45:54'),
(13, 25, 119, 'Abhiram', '+91', '7012649326', '2025-12-13 11:19:36', '2025-12-13 11:19:36'),
(14, 3, 121, 'Jay', '+91', '9400416079', '2025-12-18 07:48:27', '2025-12-18 07:48:27'),
(15, 25, 122, 'Bbb', '+91', '888555', '2025-12-18 10:49:11', '2025-12-18 10:49:11');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `country_code` varchar(255) NOT NULL,
  `mobile` varchar(255) NOT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `lat` varchar(255) DEFAULT NULL,
  `long` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `profile_photo` varchar(255) DEFAULT NULL,
  `fcm` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `user_id`, `country_code`, `mobile`, `first_name`, `last_name`, `address`, `lat`, `long`, `country`, `profile_photo`, `fcm`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 2, '+91', '5555555555', 'Subham', 'Halder', 'CROMOMON, TIMES OF INDIA, EM Block, Sector V, Bidhannagar, Kolkata, West Bengal 700091, India', '22.575276', '88.4268672', 'India', 'uploads/users/profile_photos/DbSxxELj6BTXrZEIMqYActT9NPFZYMAwpqQ7LSkF.jpg', 'd56JS-6hQQiAMpsVN0saiY:APA91bGtjiY16Q7IIVLadQ3ro59Ae4GeD7UkWnoq2Il5JlbP-iY9vU8DQ-19lzHTfWdEi6irRjudPTmOg55ifWSjEbPzUJgUzh6nB82w41QMRUDVT7QOcV4', NULL, '2025-06-27 06:00:55', '2025-09-10 01:27:40', NULL),
(2, 3, '+91', '9123096629', 'Subhabrata', 'Paul', 'Bengal Eco Intelligent Park, Unit 1526, 15th floor, EM Block, Sector V, Bidhannagar, Kolkata, West Bengal 700091, India', '22.5753216', '88.4268647', 'India', 'uploads/users/profile_photos/klAxoHJqeeUpQRgdsYRfw5EDJrgiuQf8qqz8jk9U.jpg', 'foN_88jxRWm3Ohho5rux40:APA91bEju9Qk-H6efsoSaF-XFLpWGQYHAOoPtnSza8kha4TUU1hYkySuHIVEd6RZzXoHHqhWkgNCP0UvQ29zFJ1HiC6_0DoDjXg6pdtVvUM2kW7k7HB_D0Y', NULL, '2025-06-27 07:27:42', '2025-12-27 07:38:44', NULL),
(3, 4, '+91', '8086832232', 'Jayadev', 'P p', '1809B, Vaduthala, Kochi, Ernakulam, Kerala 682023, India', '10.02317866917491', '76.27587029830948', 'India', 'uploads/users/profile_photos/MERiJcfPaQ0a70ndadJz3nAum7dWATpHmaCsrvfI.jpg', NULL, NULL, '2025-06-30 15:30:08', '2025-12-25 14:12:52', NULL),
(4, 9, '+91', '5555555551', 'Prashant', 'Singh', 'HCGG+4Q Bidhannagar, Kolkata, West Bengal, India', '22.5752875', '88.4268799', 'India', 'uploads/users/profile_photos/B2fepZU9bNytd29eLR9FdAEzrGclmU3NmRU5mlC5.jpg', 'eSNJW4qBQHmBUbAUkn2Kzh:APA91bHNjqwd9uxGDAdM5ynXX6M6yB_iDBVKTuIOM5HEtOSxzwnM4fJ6sZSITNYUPDnODeKTHWdmBvAFMVqIWgJCLMs6pySsnC6iUm3_jINT_moBqRpMX4Y', NULL, '2025-07-04 08:10:05', '2025-08-07 05:54:34', NULL),
(5, 10, '+91', '1235285236', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'eOdB2Q5LQZmsfRZCBCahwB:APA91bGJqvijelzznZz04_Xjv1mgVMJiVulcFQWMpq3VrgU5-ubdvHDzen_Uu__sthuzHNRHts7nTr0l83p8HEFBSqBfPziBlE_NIb1N3Dne9QPfYn1HaOQ', NULL, '2025-07-14 00:05:06', '2025-07-14 00:05:06', NULL),
(6, 11, '+91', '1236528523', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'eOdB2Q5LQZmsfRZCBCahwB:APA91bGJqvijelzznZz04_Xjv1mgVMJiVulcFQWMpq3VrgU5-ubdvHDzen_Uu__sthuzHNRHts7nTr0l83p8HEFBSqBfPziBlE_NIb1N3Dne9QPfYn1HaOQ', NULL, '2025-07-14 00:17:17', '2025-07-14 00:17:17', NULL),
(7, 12, '+91', '5852365212', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'eOdB2Q5LQZmsfRZCBCahwB:APA91bGJqvijelzznZz04_Xjv1mgVMJiVulcFQWMpq3VrgU5-ubdvHDzen_Uu__sthuzHNRHts7nTr0l83p8HEFBSqBfPziBlE_NIb1N3Dne9QPfYn1HaOQ', NULL, '2025-07-14 00:34:25', '2025-07-14 00:34:25', NULL),
(8, 13, '+91', '8985698523', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'eOdB2Q5LQZmsfRZCBCahwB:APA91bGJqvijelzznZz04_Xjv1mgVMJiVulcFQWMpq3VrgU5-ubdvHDzen_Uu__sthuzHNRHts7nTr0l83p8HEFBSqBfPziBlE_NIb1N3Dne9QPfYn1HaOQ', NULL, '2025-07-14 00:35:41', '2025-07-14 00:35:41', NULL),
(9, 14, '+91', '8523658999', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'eOdB2Q5LQZmsfRZCBCahwB:APA91bGJqvijelzznZz04_Xjv1mgVMJiVulcFQWMpq3VrgU5-ubdvHDzen_Uu__sthuzHNRHts7nTr0l83p8HEFBSqBfPziBlE_NIb1N3Dne9QPfYn1HaOQ', NULL, '2025-07-14 00:38:55', '2025-07-14 00:38:55', NULL),
(10, 15, '+91', '8569852369', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'eOdB2Q5LQZmsfRZCBCahwB:APA91bGJqvijelzznZz04_Xjv1mgVMJiVulcFQWMpq3VrgU5-ubdvHDzen_Uu__sthuzHNRHts7nTr0l83p8HEFBSqBfPziBlE_NIb1N3Dne9QPfYn1HaOQ', NULL, '2025-07-14 00:54:46', '2025-07-14 00:54:46', NULL),
(11, 16, '+91', '5556985236', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'cfPv0qu8TQKjVMkzw9u6r7:APA91bGyTbuG-JnhqqYCmF1EbhptLXEishwWPUi8mzeGbPA3-VAisrVofVCJCoa8vMZkVqpDPzJb81xidlwuqekXMhMfNOS1jVYy6MRLK2Xd3ATqP9ZbzDE', NULL, '2025-07-14 01:00:53', '2025-07-14 01:00:53', NULL),
(12, 17, '+91', '8965236589', 'Dfgh', 'Gghh', 'CROMOMON, TIMES OF INDIA, EM Block, Sector V, Bidhannagar, Kolkata, West Bengal 700091, India', '22.575285', '88.4268627', 'India', 'uploads/users/profile_photos/vvWsCQ6I0E15VHCnOTQmfWsqm0kMUi3mUkIPJgLv.jpg', 'cfPv0qu8TQKjVMkzw9u6r7:APA91bGyTbuG-JnhqqYCmF1EbhptLXEishwWPUi8mzeGbPA3-VAisrVofVCJCoa8vMZkVqpDPzJb81xidlwuqekXMhMfNOS1jVYy6MRLK2Xd3ATqP9ZbzDE', NULL, '2025-07-14 01:09:34', '2025-07-14 01:16:15', NULL),
(13, 18, '+91', '9966335522', 'Santanu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-08-07 07:24:07', '2025-08-07 07:24:07', NULL),
(14, 19, '+91', '8888888888', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dq_9d6HMQxelt7MnYkYwuQ:APA91bEd5aFtKQ5r5qOjoBI8ORrNID6w0u-JE2TfSwrHk8JsdQdpAJdhQn2Si_jM4TlSfo1r52SBaP4C1YdG_sihHKIvH6fAkwHMUXkZi1B9p-vXMzaQINE', NULL, '2025-08-20 00:31:48', '2025-08-21 00:25:55', NULL),
(15, 1, '+91', '9999999999', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dq_9d6HMQxelt7MnYkYwuQ:APA91bEd5aFtKQ5r5qOjoBI8ORrNID6w0u-JE2TfSwrHk8JsdQdpAJdhQn2Si_jM4TlSfo1r52SBaP4C1YdG_sihHKIvH6fAkwHMUXkZi1B9p-vXMzaQINE', NULL, '2025-08-21 00:26:12', '2025-08-21 00:26:12', NULL),
(16, 20, '+91', '8420215642', 'Ayan', 'Mukherjee', 'CROMOMON, TIMES OF INDIA, EM Block, Sector V, Bidhannagar, Kolkata, West Bengal 700091, India', '22.5751457', '88.4268715', 'India', NULL, 'dCB8-77oRGe7hviZCCkiPp:APA91bH364aQCt43qnUQNcqHi8X2F8ycb-rDWuku95D4-dRGkyxWpB7wSF4sFiiAa16M6KAjNcnG1mJKsFPZxAA5icep6wZkmQjmOZi4qgbvjLReGDzs-YY', NULL, '2025-08-21 01:02:48', '2025-12-11 05:01:26', NULL),
(17, 21, '+91', '9064904443', 'Saikat', 'CM', 'CROMOMON, TIMES OF INDIA, EM Block, Sector V, Bidhannagar, Kolkata, West Bengal 700091, India', '22.5752792', '88.4268486', 'India', NULL, 'dpQGcUx7Q7CCh8Nu4dnOzk:APA91bG_y_PsgK7JFEIpeGgoXsWLEbdOiOiAVcAviMAR7q8jkMtE0CJhJcsLpAOv6szzs6dsYMVah1ea0yjoM1FOuOCBNYiLYKAq0qweNQJU_w91h9-akII', NULL, '2025-08-21 01:14:28', '2025-10-27 00:00:55', NULL),
(18, 22, '+91', '7003024559', 'T', 'Dutta', 'CROMOMON, TIMES OF INDIA, EM Block, Sector V, Bidhannagar, Kolkata, West Bengal 700091, India', '22.5752554', '88.4268578', 'India', 'uploads/users/profile_photos/AEYVmbGsRr5nxWbpoykqVFQKbb1XPzZhOfJd6FJy.jpg', 'cHKHy94BQWqFSHiIqVdc59:APA91bEg0Fv73TzqRmVlIcN8z_ovYh3_SvXhtJSONCBH6EW4kGiOo_UPv-2MNgW-CXKtmbGFsgsOAs3a9K7kOcG_pclM8VpGhr6TXxbjTYyz2Nr_tZS5SN4', NULL, '2025-08-21 01:43:30', '2025-08-21 01:46:57', NULL),
(19, 23, '+91', '8086832235', 'Jayadev', 'P P', 'ORUMA120, Kunnummal Rd, Vaduthala, Kochi, Ernakulam, Kerala 682023, India', '10.0230735', '76.2759516', 'India', NULL, 'fYh6bCjES6SFXZ8Fmgg6Zh:APA91bGAcXYkXxhKI8mi5nfCyDxZDMH-sPhT-DRX3DGy4vkSq0MHmSIC6Hwsro1zadbgXabmgwxYwwzdBM1JyiA6IZZnT6lkdTMe4ZKi7uZDEZG2HhmBviQ', NULL, '2025-08-21 02:00:00', '2025-08-21 13:30:24', NULL),
(20, 5, '+91', '9400416079', 'Jayadev', 'P P', '2F2H+96F, Mayyil - Iritty Rd, Malapattam, Kerala 670631, India', '12.0008024', '75.4783745', 'India', NULL, 'dzJEzMW7TeaZnJwZB-XQfA:APA91bF0kkfCOVOBHBPUAJIgHNlB9OzPeLF6Fo5NFkyFXa1L5GLCb9j1XsaaTeDhn7ldamRD0uKVruyyvg-HaOtshHPFXi1K986WMekcb4WDDrLseAd36vY', NULL, '2025-08-21 13:36:29', '2025-10-17 14:14:20', NULL),
(21, 25, '+91', '7808683223', 'Jayadev', 'P P', 'ORUMA120, Kunnummal Rd, Vaduthala, Kochi, Ernakulam, Kerala 682023, India', '10.0230656', '76.2759644', 'India', 'uploads/users/profile_photos/bSNlgJ4r7rcFiaKxXN92SrL7KqGP2lyhpU25JrEc.jpg', 'da_0grPVQ96LAhWTZq5W51:APA91bE3iJdqVy3-GGFoqe9OBkNLFquGI3qQRmH0I8KSiwwue89ZxR95dFcMOjVqh2mbZMOaHDIkb0wmLP2oFuCqsT0nztNvmxelooM28rQXRborehXv3lA', NULL, '2025-08-28 04:26:19', '2025-08-30 07:26:04', NULL),
(22, 28, '+91', '9123096620', 'New Test Agent', 'Kali', 'HCGG+4Q Bidhannagar, Kolkata, West Bengal, India', '22.5752892', '88.4268758', 'India', NULL, 'fdesIVQaTGCNLfvNzE5Jc9:APA91bHEwr3ViN6vbw7wcm0dYDwtgbyYtX159pMUDeamN5EL7i1aSmQcnOvefMOsnmVteIEWuYSR1vyU3YcV4A5Lo_0BSvK7dR96nlA-XlJirX4XNVyf9UE', NULL, '2025-08-29 01:50:41', '2025-08-29 08:27:16', NULL),
(23, 1, '+91', '7003473919', 'Subham', 'Singh', 'Bengal Eco Intelligent Park, Unit 1526, 15th floor, EM Block, Sector V, Bidhannagar, Kolkata, West Bengal 700091, India', '22.5753197', '88.4268641', 'India', 'uploads/users/profile_photos/xDFYJPwTuaKRu4mbbIokpOhLcukKSiRoRFtCrlRZ.webp', 'dq2x0sHRQrKTa_20J2juY5:APA91bE6_Ua-sUHnRN3s35vg020PEhw1s7AfExniM8Br5GnA74YSMm64o6cvZKUNa8P2HuSE3sQJ1rj95USxYkoDejN2w53ukLVlt_VWM9WOrleJnjtUsnE', NULL, '2025-09-11 03:15:06', '2025-12-29 00:57:58', NULL),
(24, 32, '+91', '9656677886', 'Vaishak', 'Krishna', 'ORUMA120, Kunnummal Rd, Vaduthala, Kochi, Ernakulam, Kerala 682023, India', '10.0231495', '76.2758999', 'India', 'uploads/users/profile_photos/D97ZM05aDMoDYQPEokWLnvnt9TJ1LBeE9XSKqHeK.jpg', 'eVUB3wL-QHyb58vOtBGj84:APA91bG99MX05vDk6eohkCiGSwAcYWvFQ7fJxNlQxum7WVUq7QYRROeBNkH8DAmc8ao1GQm5fdDsx91hPdaLUOrK6pSzMQCI6ts5O_rxBrgIdqtNz2IRv_g', NULL, '2025-10-04 05:04:29', '2025-12-15 01:39:09', NULL),
(25, 35, '+91', '7012649326', 'Abhiram', 'Test', '30/VII/446, Padma Junction, Kacheripady, Kochi, Ernakulam, Kerala 682035, India', '9.9828968', '76.282014', 'India', 'uploads/users/profile_photos/UDrproKxySiIjes6WMcVkpaNiDlyRVns0akr1ZVr.jpg', 'd3Cf3tCiS0SyU5GBiS7jwm:APA91bFbrxmfSGtgh57eQJDDUbsMl93NXqEiHNa-3lJegaMy-2aoY4lJg0DJEp7kahnqUw0PRYgkKBT-CSQ9WpyLxmmn3X82ymObuaJCJadTyzeFd-NvJf8', NULL, '2025-12-04 01:37:33', '2025-12-19 04:01:00', NULL),
(26, 40, '+91', '7501063623', 'ABHIJIT', 'BISWAS', '8M83+H82, Mamjoan Rd, Harindanga, Paschim Harindanga, Haritala, West Bengal 741502, India', '23.3161304', '88.6535273', 'India', NULL, 'e5oG8Yf4RyyjZQDtqwFRgI:APA91bFLhiFV2v4MSQTUaOQoi4cK4F9pfM99vd1WBFWLhU1BYEhgH8_UwuCYuCO2ZCi6xYoCcxvrBsrZGVYu_n4GBBnTVfzNNC6FoHyxXdEzKt79SwcmATI', NULL, '2025-12-17 21:31:10', '2025-12-17 22:58:31', NULL),
(27, 41, '+91', '5894949949', 'Test', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-19 03:51:19', '2025-12-19 03:51:19', NULL),
(28, 42, '+91', '1896695555', 'Test', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-19 03:53:03', '2025-12-19 03:53:03', NULL),
(29, 43, '+91', '7021314737', 'Nooralam', 'Shaikh', '115, Station Road, Garib Nagar, Station Rd, Garib Nagar, Bairam Naupada, Bandra East, Mumbai, Maharashtra 400051, India', '19.0555347', '72.8423187', 'India', NULL, 'f8n0_HyZQSGTqVy8HUJxsA:APA91bGblpRvJE-jdVv_FgJ4nZnEtVNL7tPfDkWbvOXLj7x3srsrZk010GzVtaLPH8inQUlAxmXndx2C1c7gf-mYPJK42GW_sTjHE8QYFmF0MYD8Qg1Fz1M', NULL, '2025-12-20 06:21:39', '2025-12-20 06:21:52', NULL),
(30, 44, '+91', '9730251455', 'Kalpana', 'Marne', 'GQ8G+RR3, 1, near Vitthal Rukmai Mandir, behind E Seva Aadhar Kendra, Sagar Co-Operative Housing Society, Bavdhan, Pune, Maharashtra 411021, India', '18.5172168', '73.7769998', 'India', NULL, 'cvPsbG-9R_CiW3sVUKOb0Y:APA91bEORnLsxvtEil2T9lM3I122978vRX2ruojp2CdNeAN1IEnsPUIF0RIQdOKedIG-wPruo-_PAndDQN56RlBbG5bGzbeK64mT1i7xA9HmQMQIKHV1bIM', NULL, '2025-12-22 08:28:35', '2025-12-23 22:18:26', NULL),
(31, 45, '+91', '9001706386', 'Shilpa', 'Vijay', 'A~403, NOVA GALAXY, Infinity Business Hub, LANE, near TAPNATH MAHADEV MANDIR, Palanpur, Surat, Gujarat 395009, India', '21.2052165', '72.7720337', 'India', NULL, 'cnqG3bNsSJaQfx_h9VuN9B:APA91bGtiF3e2FJ-Alz3OpwTOV32hbGKxU0gYdTSEkIwI_yorYHeXyCo7eaBltCN4jhIF8kzy98mm3KSSSzbBoigolp0FSZKI3mc9KuzC13V633dMhYCHu8', NULL, '2025-12-23 04:03:59', '2025-12-23 04:04:17', NULL);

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

--
-- Dumping data for table `failed_jobs`
--

INSERT INTO `failed_jobs` (`id`, `uuid`, `connection`, `queue`, `payload`, `exception`, `failed_at`) VALUES
(10, '8e649498-3e2d-497a-95f4-d5917d4bcc25', 'database', 'default', '{\"uuid\":\"8e649498-3e2d-497a-95f4-d5917d4bcc25\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:41;s:6:\\\"action\\\";s:8:\\\"accepted\\\";}\"}}', 'UnexpectedValueException: The file at \'/home/gewlisca/public_html/gt1/storage/config/firebase-auth.json\' is not readable in /home/gewlisca/public_html/gt1/vendor/beste/json/src/Json.php:46\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/kreait/firebase-php/src/Firebase/Factory.php(161): Beste\\Json::decodeFile()\n#1 /home/gewlisca/public_html/gt1/app/Firebase_notification_trait.php(15): Kreait\\Firebase\\Factory->withServiceAccount()\n#2 /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php(104): App\\Jobs\\BookingAction->notification()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingAction->handle()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#28 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#29 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#30 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#33 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#35 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#36 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#37 {main}\n\nNext Kreait\\Firebase\\Exception\\InvalidArgumentException: Invalid service account: The file at \'/home/gewlisca/public_html/gt1/storage/config/firebase-auth.json\' is not readable in /home/gewlisca/public_html/gt1/vendor/kreait/firebase-php/src/Firebase/Factory.php:163\nStack trace:\n#0 /home/gewlisca/public_html/gt1/app/Firebase_notification_trait.php(15): Kreait\\Firebase\\Factory->withServiceAccount()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php(104): App\\Jobs\\BookingAction->notification()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingAction->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-08-08 07:00:41'),
(11, 'aa370b8b-4037-4a4d-906d-069c8ca6db28', 'database', 'default', '{\"uuid\":\"aa370b8b-4037-4a4d-906d-069c8ca6db28\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:44;s:6:\\\"action\\\";s:8:\\\"rejected\\\";}\"}}', 'UnexpectedValueException: The file at \'/home/gewlisca/public_html/gt1/storage/config/firebase-auth.json\' is not readable in /home/gewlisca/public_html/gt1/vendor/beste/json/src/Json.php:46\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/kreait/firebase-php/src/Firebase/Factory.php(161): Beste\\Json::decodeFile()\n#1 /home/gewlisca/public_html/gt1/app/Firebase_notification_trait.php(15): Kreait\\Firebase\\Factory->withServiceAccount()\n#2 /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php(104): App\\Jobs\\BookingAction->notification()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingAction->handle()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#28 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#29 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#30 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#33 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#35 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#36 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#37 {main}\n\nNext Kreait\\Firebase\\Exception\\InvalidArgumentException: Invalid service account: The file at \'/home/gewlisca/public_html/gt1/storage/config/firebase-auth.json\' is not readable in /home/gewlisca/public_html/gt1/vendor/kreait/firebase-php/src/Firebase/Factory.php:163\nStack trace:\n#0 /home/gewlisca/public_html/gt1/app/Firebase_notification_trait.php(15): Kreait\\Firebase\\Factory->withServiceAccount()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php(104): App\\Jobs\\BookingAction->notification()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingAction->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-08-08 07:00:59'),
(12, '6c9b5cc5-ed6e-4d50-aa1f-65729b2dad6f', 'database', 'default', '{\"uuid\":\"6c9b5cc5-ed6e-4d50-aa1f-65729b2dad6f\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:48;}\"}}', 'UnexpectedValueException: The file at \'/home/gewlisca/public_html/gt1/storage/config/firebase-auth.json\' is not readable in /home/gewlisca/public_html/gt1/vendor/beste/json/src/Json.php:46\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/kreait/firebase-php/src/Firebase/Factory.php(161): Beste\\Json::decodeFile()\n#1 /home/gewlisca/public_html/gt1/app/Firebase_notification_trait.php(15): Kreait\\Firebase\\Factory->withServiceAccount()\n#2 /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php(84): App\\Jobs\\BookingNotification->notification()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingNotification->handle()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#28 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#29 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#30 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#33 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#35 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#36 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#37 {main}\n\nNext Kreait\\Firebase\\Exception\\InvalidArgumentException: Invalid service account: The file at \'/home/gewlisca/public_html/gt1/storage/config/firebase-auth.json\' is not readable in /home/gewlisca/public_html/gt1/vendor/kreait/firebase-php/src/Firebase/Factory.php:163\nStack trace:\n#0 /home/gewlisca/public_html/gt1/app/Firebase_notification_trait.php(15): Kreait\\Firebase\\Factory->withServiceAccount()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php(84): App\\Jobs\\BookingNotification->notification()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingNotification->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-08-08 08:31:25');
INSERT INTO `failed_jobs` (`id`, `uuid`, `connection`, `queue`, `payload`, `exception`, `failed_at`) VALUES
(13, '64f61e00-a483-4c4c-925c-b3b7ba799e7c', 'database', 'default', '{\"uuid\":\"64f61e00-a483-4c4c-925c-b3b7ba799e7c\",\"displayName\":\"App\\\\Jobs\\\\SendQuotesNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendQuotesNotification\",\"command\":\"O:31:\\\"App\\\\Jobs\\\\SendQuotesNotification\\\":0:{}\"}}', 'PDOException: SQLSTATE[42S22]: Column not found: 1054 Unknown column \'user_id\' in \'INSERT INTO\' in /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php:47\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php(47): PDO->prepare()\n#1 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php(810): Illuminate\\Database\\MySqlConnection->Illuminate\\Database\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php(777): Illuminate\\Database\\Connection->runQueryCallback()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php(42): Illuminate\\Database\\Connection->run()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Processors/MySqlProcessor.php(35): Illuminate\\Database\\MySqlConnection->insert()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3767): Illuminate\\Database\\Query\\Processors\\MySqlProcessor->processInsertGetId()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(2141): Illuminate\\Database\\Query\\Builder->insertGetId()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1359): Illuminate\\Database\\Eloquent\\Builder->__call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1324): Illuminate\\Database\\Eloquent\\Model->insertAndSetId()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1163): Illuminate\\Database\\Eloquent\\Model->performInsert()\n#10 /home/gewlisca/public_html/gt1/app/Jobs/SendQuotesNotification.php(32): Illuminate\\Database\\Eloquent\\Model->save()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\SendQuotesNotification->handle()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#28 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#30 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#31 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#32 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#35 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#36 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#37 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#38 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#39 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#40 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#41 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#42 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#43 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#44 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#45 {main}\n\nNext Illuminate\\Database\\QueryException: SQLSTATE[42S22]: Column not found: 1054 Unknown column \'user_id\' in \'INSERT INTO\' (Connection: mysql, SQL: insert into `agent_notifications` (`user_id`, `title`, `description`, `updated_at`, `created_at`) values (?, Agent Send a Tour Suggeation For You, Visit Your Quotes Suggation Page., 2025-08-29 14:20:58, 2025-08-29 14:20:58)) in /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php:823\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php(777): Illuminate\\Database\\Connection->runQueryCallback()\n#1 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php(42): Illuminate\\Database\\Connection->run()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Processors/MySqlProcessor.php(35): Illuminate\\Database\\MySqlConnection->insert()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3767): Illuminate\\Database\\Query\\Processors\\MySqlProcessor->processInsertGetId()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(2141): Illuminate\\Database\\Query\\Builder->insertGetId()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1359): Illuminate\\Database\\Eloquent\\Builder->__call()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1324): Illuminate\\Database\\Eloquent\\Model->insertAndSetId()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1163): Illuminate\\Database\\Eloquent\\Model->performInsert()\n#8 /home/gewlisca/public_html/gt1/app/Jobs/SendQuotesNotification.php(32): Illuminate\\Database\\Eloquent\\Model->save()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\SendQuotesNotification->handle()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#28 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#30 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#31 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#32 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#35 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#36 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#37 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#38 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#39 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#40 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#41 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#42 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#43 {main}', '2025-08-29 08:50:58'),
(14, '1ffbc16c-eb1e-4c61-8f6c-200a40af816c', 'database', 'default', '{\"uuid\":\"1ffbc16c-eb1e-4c61-8f6c-200a40af816c\",\"displayName\":\"App\\\\Jobs\\\\SendQuotesNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendQuotesNotification\",\"command\":\"O:31:\\\"App\\\\Jobs\\\\SendQuotesNotification\\\":0:{}\"}}', 'PDOException: SQLSTATE[42S22]: Column not found: 1054 Unknown column \'user_id\' in \'INSERT INTO\' in /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php:47\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php(47): PDO->prepare()\n#1 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php(810): Illuminate\\Database\\MySqlConnection->Illuminate\\Database\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php(777): Illuminate\\Database\\Connection->runQueryCallback()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php(42): Illuminate\\Database\\Connection->run()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Processors/MySqlProcessor.php(35): Illuminate\\Database\\MySqlConnection->insert()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3767): Illuminate\\Database\\Query\\Processors\\MySqlProcessor->processInsertGetId()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(2141): Illuminate\\Database\\Query\\Builder->insertGetId()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1359): Illuminate\\Database\\Eloquent\\Builder->__call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1324): Illuminate\\Database\\Eloquent\\Model->insertAndSetId()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1163): Illuminate\\Database\\Eloquent\\Model->performInsert()\n#10 /home/gewlisca/public_html/gt1/app/Jobs/SendQuotesNotification.php(32): Illuminate\\Database\\Eloquent\\Model->save()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\SendQuotesNotification->handle()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#28 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#30 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#31 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#32 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#35 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#36 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#37 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#38 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#39 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#40 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#41 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#42 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#43 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#44 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#45 {main}\n\nNext Illuminate\\Database\\QueryException: SQLSTATE[42S22]: Column not found: 1054 Unknown column \'user_id\' in \'INSERT INTO\' (Connection: mysql, SQL: insert into `agent_notifications` (`user_id`, `title`, `description`, `updated_at`, `created_at`) values (?, Agent Send a Tour Suggeation For You, Visit Your Quotes Suggation Page., 2025-09-01 12:15:21, 2025-09-01 12:15:21)) in /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php:823\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php(777): Illuminate\\Database\\Connection->runQueryCallback()\n#1 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php(42): Illuminate\\Database\\Connection->run()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Processors/MySqlProcessor.php(35): Illuminate\\Database\\MySqlConnection->insert()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3767): Illuminate\\Database\\Query\\Processors\\MySqlProcessor->processInsertGetId()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(2141): Illuminate\\Database\\Query\\Builder->insertGetId()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1359): Illuminate\\Database\\Eloquent\\Builder->__call()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1324): Illuminate\\Database\\Eloquent\\Model->insertAndSetId()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1163): Illuminate\\Database\\Eloquent\\Model->performInsert()\n#8 /home/gewlisca/public_html/gt1/app/Jobs/SendQuotesNotification.php(32): Illuminate\\Database\\Eloquent\\Model->save()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\SendQuotesNotification->handle()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#28 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#30 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#31 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#32 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#35 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#36 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#37 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#38 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#39 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#40 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#41 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#42 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#43 {main}', '2025-09-01 06:45:21'),
(15, 'b53452e8-14d7-4c6f-9a27-4d0ca537f7bc', 'database', 'default', '{\"uuid\":\"b53452e8-14d7-4c6f-9a27-4d0ca537f7bc\",\"displayName\":\"App\\\\Jobs\\\\SendQuotesNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendQuotesNotification\",\"command\":\"O:31:\\\"App\\\\Jobs\\\\SendQuotesNotification\\\":0:{}\"}}', 'PDOException: SQLSTATE[42S22]: Column not found: 1054 Unknown column \'user_id\' in \'INSERT INTO\' in /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php:47\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php(47): PDO->prepare()\n#1 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php(810): Illuminate\\Database\\MySqlConnection->Illuminate\\Database\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php(777): Illuminate\\Database\\Connection->runQueryCallback()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php(42): Illuminate\\Database\\Connection->run()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Processors/MySqlProcessor.php(35): Illuminate\\Database\\MySqlConnection->insert()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3767): Illuminate\\Database\\Query\\Processors\\MySqlProcessor->processInsertGetId()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(2141): Illuminate\\Database\\Query\\Builder->insertGetId()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1359): Illuminate\\Database\\Eloquent\\Builder->__call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1324): Illuminate\\Database\\Eloquent\\Model->insertAndSetId()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1163): Illuminate\\Database\\Eloquent\\Model->performInsert()\n#10 /home/gewlisca/public_html/gt1/app/Jobs/SendQuotesNotification.php(32): Illuminate\\Database\\Eloquent\\Model->save()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\SendQuotesNotification->handle()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#28 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#30 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#31 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#32 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#35 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#36 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#37 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#38 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#39 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#40 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#41 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#42 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#43 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#44 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#45 {main}\n\nNext Illuminate\\Database\\QueryException: SQLSTATE[42S22]: Column not found: 1054 Unknown column \'user_id\' in \'INSERT INTO\' (Connection: mysql, SQL: insert into `agent_notifications` (`user_id`, `title`, `description`, `updated_at`, `created_at`) values (?, Agent Send a Tour Suggeation For You, Visit Your Quotes Suggation Page., 2025-09-01 13:09:39, 2025-09-01 13:09:39)) in /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php:823\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php(777): Illuminate\\Database\\Connection->runQueryCallback()\n#1 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php(42): Illuminate\\Database\\Connection->run()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Processors/MySqlProcessor.php(35): Illuminate\\Database\\MySqlConnection->insert()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3767): Illuminate\\Database\\Query\\Processors\\MySqlProcessor->processInsertGetId()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(2141): Illuminate\\Database\\Query\\Builder->insertGetId()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1359): Illuminate\\Database\\Eloquent\\Builder->__call()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1324): Illuminate\\Database\\Eloquent\\Model->insertAndSetId()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1163): Illuminate\\Database\\Eloquent\\Model->performInsert()\n#8 /home/gewlisca/public_html/gt1/app/Jobs/SendQuotesNotification.php(32): Illuminate\\Database\\Eloquent\\Model->save()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\SendQuotesNotification->handle()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#28 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#30 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#31 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#32 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#35 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#36 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#37 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#38 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#39 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#40 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#41 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#42 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#43 {main}', '2025-09-01 07:39:39');
INSERT INTO `failed_jobs` (`id`, `uuid`, `connection`, `queue`, `payload`, `exception`, `failed_at`) VALUES
(16, '80385f24-adf8-4c09-bacc-85bdc7d333c3', 'database', 'default', '{\"uuid\":\"80385f24-adf8-4c09-bacc-85bdc7d333c3\",\"displayName\":\"App\\\\Jobs\\\\SendQuotesNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendQuotesNotification\",\"command\":\"O:31:\\\"App\\\\Jobs\\\\SendQuotesNotification\\\":0:{}\"}}', 'PDOException: SQLSTATE[42S22]: Column not found: 1054 Unknown column \'user_id\' in \'INSERT INTO\' in /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php:47\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php(47): PDO->prepare()\n#1 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php(810): Illuminate\\Database\\MySqlConnection->Illuminate\\Database\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php(777): Illuminate\\Database\\Connection->runQueryCallback()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php(42): Illuminate\\Database\\Connection->run()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Processors/MySqlProcessor.php(35): Illuminate\\Database\\MySqlConnection->insert()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3767): Illuminate\\Database\\Query\\Processors\\MySqlProcessor->processInsertGetId()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(2141): Illuminate\\Database\\Query\\Builder->insertGetId()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1359): Illuminate\\Database\\Eloquent\\Builder->__call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1324): Illuminate\\Database\\Eloquent\\Model->insertAndSetId()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1163): Illuminate\\Database\\Eloquent\\Model->performInsert()\n#10 /home/gewlisca/public_html/gt1/app/Jobs/SendQuotesNotification.php(32): Illuminate\\Database\\Eloquent\\Model->save()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\SendQuotesNotification->handle()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#28 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#30 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#31 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#32 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#35 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#36 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#37 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#38 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#39 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#40 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#41 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#42 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#43 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#44 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#45 {main}\n\nNext Illuminate\\Database\\QueryException: SQLSTATE[42S22]: Column not found: 1054 Unknown column \'user_id\' in \'INSERT INTO\' (Connection: mysql, SQL: insert into `agent_notifications` (`user_id`, `title`, `description`, `updated_at`, `created_at`) values (?, Agent Send a Tour Suggeation For You, Visit Your Quotes Suggation Page., 2025-09-01 13:09:44, 2025-09-01 13:09:44)) in /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php:823\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php(777): Illuminate\\Database\\Connection->runQueryCallback()\n#1 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php(42): Illuminate\\Database\\Connection->run()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Processors/MySqlProcessor.php(35): Illuminate\\Database\\MySqlConnection->insert()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3767): Illuminate\\Database\\Query\\Processors\\MySqlProcessor->processInsertGetId()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(2141): Illuminate\\Database\\Query\\Builder->insertGetId()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1359): Illuminate\\Database\\Eloquent\\Builder->__call()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1324): Illuminate\\Database\\Eloquent\\Model->insertAndSetId()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1163): Illuminate\\Database\\Eloquent\\Model->performInsert()\n#8 /home/gewlisca/public_html/gt1/app/Jobs/SendQuotesNotification.php(32): Illuminate\\Database\\Eloquent\\Model->save()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\SendQuotesNotification->handle()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#28 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#30 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#31 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#32 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#35 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#36 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#37 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#38 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#39 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#40 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#41 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#42 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#43 {main}', '2025-09-01 07:39:44'),
(17, '900ea525-9dea-4e7c-8881-4acbb88a2094', 'database', 'default', '{\"uuid\":\"900ea525-9dea-4e7c-8881-4acbb88a2094\",\"displayName\":\"App\\\\Jobs\\\\SendQuotesNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendQuotesNotification\",\"command\":\"O:31:\\\"App\\\\Jobs\\\\SendQuotesNotification\\\":0:{}\"}}', 'PDOException: SQLSTATE[42S22]: Column not found: 1054 Unknown column \'user_id\' in \'INSERT INTO\' in /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php:47\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php(47): PDO->prepare()\n#1 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php(810): Illuminate\\Database\\MySqlConnection->Illuminate\\Database\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php(777): Illuminate\\Database\\Connection->runQueryCallback()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php(42): Illuminate\\Database\\Connection->run()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Processors/MySqlProcessor.php(35): Illuminate\\Database\\MySqlConnection->insert()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3767): Illuminate\\Database\\Query\\Processors\\MySqlProcessor->processInsertGetId()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(2141): Illuminate\\Database\\Query\\Builder->insertGetId()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1359): Illuminate\\Database\\Eloquent\\Builder->__call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1324): Illuminate\\Database\\Eloquent\\Model->insertAndSetId()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1163): Illuminate\\Database\\Eloquent\\Model->performInsert()\n#10 /home/gewlisca/public_html/gt1/app/Jobs/SendQuotesNotification.php(32): Illuminate\\Database\\Eloquent\\Model->save()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\SendQuotesNotification->handle()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#28 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#30 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#31 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#32 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#35 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#36 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#37 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#38 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#39 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#40 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#41 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#42 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#43 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#44 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#45 {main}\n\nNext Illuminate\\Database\\QueryException: SQLSTATE[42S22]: Column not found: 1054 Unknown column \'user_id\' in \'INSERT INTO\' (Connection: mysql, SQL: insert into `agent_notifications` (`user_id`, `title`, `description`, `updated_at`, `created_at`) values (?, Agent Send a Tour Suggeation For You, Visit Your Quotes Suggation Page., 2025-09-01 13:09:52, 2025-09-01 13:09:52)) in /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php:823\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Connection.php(777): Illuminate\\Database\\Connection->runQueryCallback()\n#1 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/MySqlConnection.php(42): Illuminate\\Database\\Connection->run()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Processors/MySqlProcessor.php(35): Illuminate\\Database\\MySqlConnection->insert()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3767): Illuminate\\Database\\Query\\Processors\\MySqlProcessor->processInsertGetId()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(2141): Illuminate\\Database\\Query\\Builder->insertGetId()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1359): Illuminate\\Database\\Eloquent\\Builder->__call()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1324): Illuminate\\Database\\Eloquent\\Model->insertAndSetId()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(1163): Illuminate\\Database\\Eloquent\\Model->performInsert()\n#8 /home/gewlisca/public_html/gt1/app/Jobs/SendQuotesNotification.php(32): Illuminate\\Database\\Eloquent\\Model->save()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\SendQuotesNotification->handle()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#28 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#30 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#31 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#32 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#35 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#36 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#37 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#38 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#39 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#40 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#41 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#42 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#43 {main}', '2025-09-01 07:39:52'),
(18, 'cdb5d5cb-4284-4453-a1d2-5a3f0115da65', 'database', 'default', '{\"uuid\":\"cdb5d5cb-4284-4453-a1d2-5a3f0115da65\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:66;}\"}}', 'ErrorException: Attempt to read property \"id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php:36\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php(36): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingNotification->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(19, '932fcb6d-1d38-4f43-bc7c-b2f176e6f673', 'database', 'default', '{\"uuid\":\"932fcb6d-1d38-4f43-bc7c-b2f176e6f673\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:67;}\"}}', 'ErrorException: Attempt to read property \"id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php:36\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php(36): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingNotification->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(20, 'be8180e0-804b-41be-a193-66692e23ae46', 'database', 'default', '{\"uuid\":\"be8180e0-804b-41be-a193-66692e23ae46\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:68;}\"}}', 'ErrorException: Attempt to read property \"id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php:36\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php(36): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingNotification->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30');
INSERT INTO `failed_jobs` (`id`, `uuid`, `connection`, `queue`, `payload`, `exception`, `failed_at`) VALUES
(21, '4379102c-9f8e-411b-a351-567fb8ba26a5', 'database', 'default', '{\"uuid\":\"4379102c-9f8e-411b-a351-567fb8ba26a5\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:68;s:6:\\\"action\\\";s:8:\\\"accepted\\\";}\"}}', 'ErrorException: Attempt to read property \"user_id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php:38\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php(38): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingAction->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(22, '150ba74c-b5a1-40a7-8d7d-2f1f1ca93155', 'database', 'default', '{\"uuid\":\"150ba74c-b5a1-40a7-8d7d-2f1f1ca93155\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:67;s:6:\\\"action\\\";s:8:\\\"accepted\\\";}\"}}', 'ErrorException: Attempt to read property \"user_id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php:38\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php(38): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingAction->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(23, 'c33da4d2-821a-4cd9-b06b-bbf2bbac61f8', 'database', 'default', '{\"uuid\":\"c33da4d2-821a-4cd9-b06b-bbf2bbac61f8\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:69;}\"}}', 'ErrorException: Attempt to read property \"id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php:36\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php(36): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingNotification->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(24, 'ee35dc32-0cf8-48a1-af09-35125338f873', 'database', 'default', '{\"uuid\":\"ee35dc32-0cf8-48a1-af09-35125338f873\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:69;s:6:\\\"action\\\";s:8:\\\"accepted\\\";}\"}}', 'ErrorException: Attempt to read property \"user_id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php:38\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php(38): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingAction->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(25, '6086718e-c16e-4d9d-9c4b-5ad966f8d1f7', 'database', 'default', '{\"uuid\":\"6086718e-c16e-4d9d-9c4b-5ad966f8d1f7\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:69;s:6:\\\"action\\\";s:8:\\\"rejected\\\";}\"}}', 'ErrorException: Attempt to read property \"user_id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php:38\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php(38): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingAction->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(26, '71756b5a-36ae-465c-948d-fe1abb8eaa6a', 'database', 'default', '{\"uuid\":\"71756b5a-36ae-465c-948d-fe1abb8eaa6a\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:68;s:6:\\\"action\\\";s:8:\\\"rejected\\\";}\"}}', 'ErrorException: Attempt to read property \"user_id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php:38\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php(38): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingAction->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(27, '04d9b09c-fa43-419e-888f-8918663e5652', 'database', 'default', '{\"uuid\":\"04d9b09c-fa43-419e-888f-8918663e5652\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:70;}\"}}', 'ErrorException: Attempt to read property \"id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php:36\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php(36): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingNotification->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(28, '997777d8-8d57-471e-b686-61ce4b62f684', 'database', 'default', '{\"uuid\":\"997777d8-8d57-471e-b686-61ce4b62f684\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:70;s:6:\\\"action\\\";s:8:\\\"rejected\\\";}\"}}', 'ErrorException: Attempt to read property \"user_id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php:38\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php(38): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingAction->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30');
INSERT INTO `failed_jobs` (`id`, `uuid`, `connection`, `queue`, `payload`, `exception`, `failed_at`) VALUES
(29, '2e23b1f5-0eca-49cf-85e4-474aee8c7076', 'database', 'default', '{\"uuid\":\"2e23b1f5-0eca-49cf-85e4-474aee8c7076\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:71;}\"}}', 'ErrorException: Attempt to read property \"id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php:36\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php(36): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingNotification->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(30, 'b625afa4-1947-4479-9c16-0f66b8ab55bc', 'database', 'default', '{\"uuid\":\"b625afa4-1947-4479-9c16-0f66b8ab55bc\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:72;}\"}}', 'ErrorException: Attempt to read property \"id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php:36\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php(36): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingNotification->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(31, '29d925d2-040a-4893-950d-e11fe87a2945', 'database', 'default', '{\"uuid\":\"29d925d2-040a-4893-950d-e11fe87a2945\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:73;}\"}}', 'ErrorException: Attempt to read property \"id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php:36\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php(36): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingNotification->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(32, '00567b17-0717-4886-967d-50b0dc74448d', 'database', 'default', '{\"uuid\":\"00567b17-0717-4886-967d-50b0dc74448d\",\"displayName\":\"App\\\\Jobs\\\\RefundNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\RefundNotification\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\RefundNotification\\\":1:{s:10:\\\"booking_id\\\";i:73;}\"}}', 'ErrorException: Attempt to read property \"id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/RefundNotification.php:36\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/RefundNotification.php(36): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\RefundNotification->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(33, '0f82d996-bbbb-44d5-af3b-2099b240bba4', 'database', 'default', '{\"uuid\":\"0f82d996-bbbb-44d5-af3b-2099b240bba4\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:74;}\"}}', 'ErrorException: Attempt to read property \"id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php:36\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php(36): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingNotification->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(34, '839f2759-6492-4a40-b687-f477da767002', 'database', 'default', '{\"uuid\":\"839f2759-6492-4a40-b687-f477da767002\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:56;s:6:\\\"action\\\";s:8:\\\"accepted\\\";}\"}}', 'ErrorException: Attempt to read property \"user_id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php:38\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php(38): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingAction->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(35, '617c8ee9-00f8-4f2e-93c5-f79c28d613f7', 'database', 'default', '{\"uuid\":\"617c8ee9-00f8-4f2e-93c5-f79c28d613f7\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:75;}\"}}', 'ErrorException: Attempt to read property \"id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php:36\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingNotification.php(36): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingNotification->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30'),
(36, '72194591-d7dd-4d58-b34c-a5c35789da2e', 'database', 'default', '{\"uuid\":\"72194591-d7dd-4d58-b34c-a5c35789da2e\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:75;s:6:\\\"action\\\";s:8:\\\"accepted\\\";}\"}}', 'ErrorException: Attempt to read property \"user_id\" on null in /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php:38\nStack trace:\n#0 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Bootstrap/HandleExceptions.php(256): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->handleError()\n#1 /home/gewlisca/public_html/gt1/app/Jobs/BookingAction.php(38): Illuminate\\Foundation\\Bootstrap\\HandleExceptions->Illuminate\\Foundation\\Bootstrap\\{closure}()\n#2 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): App\\Jobs\\BookingAction->handle()\n#3 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#4 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#5 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#6 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#7 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(126): Illuminate\\Container\\Container->call()\n#8 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#9 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#10 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then()\n#11 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#12 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#13 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#14 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then()\n#15 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#16 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#17 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#18 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(392): Illuminate\\Queue\\Worker->process()\n#19 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(178): Illuminate\\Queue\\Worker->runJob()\n#20 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon()\n#21 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#22 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#23 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#24 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#25 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#26 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Container/Container.php(754): Illuminate\\Container\\BoundMethod::call()\n#27 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(213): Illuminate\\Container\\Container->call()\n#28 /home/gewlisca/public_html/gt1/vendor/symfony/console/Command/Command.php(279): Illuminate\\Console\\Command->execute()\n#29 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Console/Command.php(182): Symfony\\Component\\Console\\Command\\Command->run()\n#30 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(1094): Illuminate\\Console\\Command->run()\n#31 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand()\n#32 /home/gewlisca/public_html/gt1/vendor/symfony/console/Application.php(193): Symfony\\Component\\Console\\Application->doRun()\n#33 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run()\n#34 /home/gewlisca/public_html/gt1/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle()\n#35 /home/gewlisca/public_html/gt1/artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#36 {main}', '2025-10-07 07:19:30');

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

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(162, 'default', '{\"uuid\":\"cd4704db-c9d0-442d-8de1-dfb75a82fe09\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:80;}\"}}', 0, NULL, 1759910985, 1759910985),
(163, 'default', '{\"uuid\":\"ec8b26b9-39da-4aa1-8cb4-3389691625d0\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:80;s:6:\\\"action\\\";s:8:\\\"rejected\\\";}\"}}', 0, NULL, 1759912342, 1759912342),
(164, 'default', '{\"uuid\":\"37c297c5-06d3-4812-a6dc-ecce4db2816a\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:81;}\"}}', 0, NULL, 1759915311, 1759915311),
(165, 'default', '{\"uuid\":\"e7c25f40-aa44-4ac2-b46a-2d9bcaa7cf24\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:82;}\"}}', 0, NULL, 1759918367, 1759918367),
(166, 'default', '{\"uuid\":\"20db5d83-bdad-4ebd-a518-3c436a101418\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:82;s:6:\\\"action\\\";s:8:\\\"rejected\\\";}\"}}', 0, NULL, 1759918517, 1759918517),
(167, 'default', '{\"uuid\":\"eb0740a1-01fc-4a81-88b6-0208cd769a19\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:83;}\"}}', 0, NULL, 1759926911, 1759926911),
(168, 'default', '{\"uuid\":\"8b1c7c43-752c-4c01-9968-1114a2ef92b6\",\"displayName\":\"App\\\\Jobs\\\\RefundNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\RefundNotification\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\RefundNotification\\\":1:{s:10:\\\"booking_id\\\";i:83;}\"}}', 0, NULL, 1759929548, 1759929548),
(169, 'default', '{\"uuid\":\"0f6d71c3-3ae5-47fc-8bd0-a2f9a2d98c82\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:84;}\"}}', 0, NULL, 1759929658, 1759929658),
(170, 'default', '{\"uuid\":\"5873e5a9-c805-47cd-bd30-e5d99aee9cec\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:85;}\"}}', 0, NULL, 1759929955, 1759929955),
(171, 'default', '{\"uuid\":\"e139eae9-a1f4-4dda-b0a4-b88da6ef14ff\",\"displayName\":\"App\\\\Jobs\\\\RefundNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\RefundNotification\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\RefundNotification\\\":1:{s:10:\\\"booking_id\\\";i:85;}\"}}', 0, NULL, 1759930113, 1759930113),
(172, 'default', '{\"uuid\":\"d16596dc-df66-4c25-aae9-fc8202a8ec40\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:86;}\"}}', 0, NULL, 1759930456, 1759930456),
(173, 'default', '{\"uuid\":\"c3904f6a-9b28-4192-9c4e-1b9015fe92cc\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:87;}\"}}', 0, NULL, 1759931158, 1759931158),
(174, 'default', '{\"uuid\":\"16971e95-6caf-4f21-bce2-bdeb219f43dc\",\"displayName\":\"App\\\\Jobs\\\\RefundNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\RefundNotification\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\RefundNotification\\\":1:{s:10:\\\"booking_id\\\";i:87;}\"}}', 0, NULL, 1759931264, 1759931264),
(175, 'default', '{\"uuid\":\"5ea58978-9522-4432-abc3-5f991958b867\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:88;}\"}}', 0, NULL, 1759931612, 1759931612),
(176, 'default', '{\"uuid\":\"e31b007f-052c-496c-bd77-80e90a3916c6\",\"displayName\":\"App\\\\Jobs\\\\RefundNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\RefundNotification\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\RefundNotification\\\":1:{s:10:\\\"booking_id\\\";i:88;}\"}}', 0, NULL, 1759931636, 1759931636),
(177, 'default', '{\"uuid\":\"2b6d3a78-cbb5-4ba6-a68e-efc55e23016f\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:89;}\"}}', 0, NULL, 1759931919, 1759931919),
(178, 'default', '{\"uuid\":\"2f56f8b7-3147-47c8-ab6e-94d8c799b4fb\",\"displayName\":\"App\\\\Jobs\\\\RefundNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\RefundNotification\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\RefundNotification\\\":1:{s:10:\\\"booking_id\\\";i:89;}\"}}', 0, NULL, 1759931966, 1759931966),
(179, 'default', '{\"uuid\":\"2d342336-7bd2-49d7-9375-9cd6f8cf5697\",\"displayName\":\"App\\\\Jobs\\\\RefundNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\RefundNotification\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\RefundNotification\\\":1:{s:10:\\\"booking_id\\\";i:86;}\"}}', 0, NULL, 1759932115, 1759932115),
(180, 'default', '{\"uuid\":\"d58056bf-29f5-47e0-9111-8cc4c3f95424\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:90;}\"}}', 0, NULL, 1759932380, 1759932380),
(181, 'default', '{\"uuid\":\"edc4678d-4ded-47cd-9de8-feed82a08ccb\",\"displayName\":\"App\\\\Jobs\\\\RefundNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\RefundNotification\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\RefundNotification\\\":1:{s:10:\\\"booking_id\\\";i:90;}\"}}', 0, NULL, 1759932437, 1759932437),
(182, 'default', '{\"uuid\":\"05f52996-a157-40f3-9ea0-c49a5c84cbd3\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:91;}\"}}', 0, NULL, 1759932577, 1759932577),
(183, 'default', '{\"uuid\":\"745942ea-4fe9-4f75-b595-fd36c5fac519\",\"displayName\":\"App\\\\Jobs\\\\RefundNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\RefundNotification\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\RefundNotification\\\":1:{s:10:\\\"booking_id\\\";i:91;}\"}}', 0, NULL, 1759932599, 1759932599),
(184, 'default', '{\"uuid\":\"1c77a22e-114e-4059-832d-c1cfe50b8a3e\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:92;}\"}}', 0, NULL, 1759932866, 1759932866),
(185, 'default', '{\"uuid\":\"fabf9196-d82a-4678-bbf2-87531dd1a109\",\"displayName\":\"App\\\\Jobs\\\\RefundNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\RefundNotification\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\RefundNotification\\\":1:{s:10:\\\"booking_id\\\";i:92;}\"}}', 0, NULL, 1759932888, 1759932888),
(186, 'default', '{\"uuid\":\"1573e00e-b6d2-4906-ba07-fc4ef9dc8ec8\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:93;}\"}}', 0, NULL, 1759933004, 1759933004),
(187, 'default', '{\"uuid\":\"c1338fc3-d243-42df-a9b2-b2b4bfe2e8e1\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:93;s:6:\\\"action\\\";s:8:\\\"rejected\\\";}\"}}', 0, NULL, 1759933042, 1759933042),
(188, 'default', '{\"uuid\":\"c98846f8-d22b-4e8e-ae5e-bd813957e83b\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:94;}\"}}', 0, NULL, 1760352917, 1760352917),
(189, 'default', '{\"uuid\":\"6fe83897-9653-46d1-8368-f2898c9ce9c4\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:95;}\"}}', 0, NULL, 1760422490, 1760422490),
(190, 'default', '{\"uuid\":\"861b2b03-fdfb-4dc2-8763-b45e33eb36ac\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:96;}\"}}', 0, NULL, 1760427164, 1760427164),
(191, 'default', '{\"uuid\":\"e9fbd697-69e4-4b6b-b87a-13fda42a685e\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:96;s:6:\\\"action\\\";s:8:\\\"accepted\\\";}\"}}', 0, NULL, 1760427550, 1760427550),
(192, 'default', '{\"uuid\":\"2f8af172-b854-4f9e-a125-184cac60df53\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:97;}\"}}', 0, NULL, 1760427685, 1760427685),
(193, 'default', '{\"uuid\":\"23af1288-776d-4488-9617-7f824637f9cb\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:97;s:6:\\\"action\\\";s:8:\\\"accepted\\\";}\"}}', 0, NULL, 1760427733, 1760427733),
(194, 'default', '{\"uuid\":\"7feab44e-6b83-4721-8ff4-84a7076addfc\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:98;}\"}}', 0, NULL, 1760428072, 1760428072),
(195, 'default', '{\"uuid\":\"d1956b4f-7337-4ff3-860a-b722602b49f3\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:99;}\"}}', 0, NULL, 1760428167, 1760428167),
(196, 'default', '{\"uuid\":\"932cf834-8769-47c6-8fae-9414f06e1119\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:99;s:6:\\\"action\\\";s:8:\\\"accepted\\\";}\"}}', 0, NULL, 1760428192, 1760428192),
(197, 'default', '{\"uuid\":\"9f45fa56-5441-47ea-a11c-4156f9e9e87b\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:100;}\"}}', 0, NULL, 1760429167, 1760429167),
(198, 'default', '{\"uuid\":\"b0fcb399-88c6-44c0-873c-b485de85d8e7\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:101;}\"}}', 0, NULL, 1760429318, 1760429318),
(199, 'default', '{\"uuid\":\"7a70308b-aa4c-4cc7-8b32-7bacf0e817a9\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:102;}\"}}', 0, NULL, 1760429428, 1760429428),
(200, 'default', '{\"uuid\":\"2d982d67-32cf-4271-ac36-53d43ced7f3a\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:103;}\"}}', 0, NULL, 1760429612, 1760429612),
(201, 'default', '{\"uuid\":\"6aa3e971-323c-42ca-ab82-f2d11c1040c9\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:104;}\"}}', 0, NULL, 1760429665, 1760429665),
(202, 'default', '{\"uuid\":\"fca0f9e5-9c6a-4717-9375-9f87010e7b7d\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:105;}\"}}', 0, NULL, 1760429741, 1760429741),
(203, 'default', '{\"uuid\":\"6fcf0d99-43c4-4039-b217-36ceefb5d14a\",\"displayName\":\"App\\\\Jobs\\\\RefundNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\RefundNotification\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\RefundNotification\\\":1:{s:10:\\\"booking_id\\\";i:105;}\"}}', 0, NULL, 1760430055, 1760430055),
(204, 'default', '{\"uuid\":\"7f985650-c5fe-47c7-9ee6-f9e6ffb6901e\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:106;}\"}}', 0, NULL, 1760430473, 1760430473),
(205, 'default', '{\"uuid\":\"9e9fe18f-83a3-42fe-9cdb-e338ca1f5bc9\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:106;s:6:\\\"action\\\";s:8:\\\"rejected\\\";}\"}}', 0, NULL, 1760430578, 1760430578),
(206, 'default', '{\"uuid\":\"447f74b3-a638-4fb4-ac69-46884a2d00b7\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:107;}\"}}', 0, NULL, 1760430883, 1760430883),
(207, 'default', '{\"uuid\":\"4bd5f615-40f4-4e4d-b11d-d54308a45d65\",\"displayName\":\"App\\\\Jobs\\\\RefundNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\RefundNotification\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\RefundNotification\\\":1:{s:10:\\\"booking_id\\\";i:107;}\"}}', 0, NULL, 1760431122, 1760431122),
(208, 'default', '{\"uuid\":\"5ecdd15c-e606-4641-af80-39a29a3ea304\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:108;}\"}}', 0, NULL, 1760431289, 1760431289),
(209, 'default', '{\"uuid\":\"70077624-cee0-4fa0-89bb-4697394d8b6b\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:108;s:6:\\\"action\\\";s:8:\\\"accepted\\\";}\"}}', 0, NULL, 1760431374, 1760431374),
(210, 'default', '{\"uuid\":\"a3e7dc5c-fac0-439d-a416-d6c73184e93f\",\"displayName\":\"App\\\\Jobs\\\\RefundNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\RefundNotification\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\RefundNotification\\\":1:{s:10:\\\"booking_id\\\";i:108;}\"}}', 0, NULL, 1760431453, 1760431453),
(211, 'default', '{\"uuid\":\"5c540355-f850-47eb-be7c-c9d1d9d8b077\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:109;}\"}}', 0, NULL, 1760727357, 1760727357),
(212, 'default', '{\"uuid\":\"03b3646d-1e9d-4df6-868f-1dc8dec81854\",\"displayName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\QuotesLeadAssigned\\\":1:{s:17:\\\"quotes_request_id\\\";i:17;}\"}}', 0, NULL, 1761825454, 1761825454),
(213, 'default', '{\"uuid\":\"79100def-ec63-4166-9a40-2cb555d5a6b1\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:110;}\"}}', 0, NULL, 1762803412, 1762803412),
(214, 'default', '{\"uuid\":\"b72caa8e-0a9a-4752-ae26-4d3a13883c6c\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:111;}\"}}', 0, NULL, 1762871521, 1762871521),
(215, 'default', '{\"uuid\":\"4b012a48-35ce-4e57-9de0-6b20c24ca65d\",\"displayName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\QuotesLeadAssigned\\\":1:{s:17:\\\"quotes_request_id\\\";i:18;}\"}}', 0, NULL, 1762995966, 1762995966),
(216, 'default', '{\"uuid\":\"3dd9b127-8ddc-4ab4-917b-dc6b948d4059\",\"displayName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\QuotesLeadAssigned\\\":1:{s:17:\\\"quotes_request_id\\\";i:19;}\"}}', 0, NULL, 1763031644, 1763031644),
(217, 'default', '{\"uuid\":\"7e08e0b7-570a-4ae6-a18c-b6ddcf10f63f\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:112;}\"}}', 0, NULL, 1763187255, 1763187255),
(218, 'default', '{\"uuid\":\"d82f45f7-0151-4cbc-a91b-2b13298b06d2\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:113;}\"}}', 0, NULL, 1763455220, 1763455220),
(219, 'default', '{\"uuid\":\"328c522d-753a-4dbb-8451-b581b30000f5\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:114;}\"}}', 0, NULL, 1763455256, 1763455256),
(220, 'default', '{\"uuid\":\"a1ec719b-328e-4cec-839e-8bd5b28a1e55\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:115;}\"}}', 0, NULL, 1763535362, 1763535362),
(221, 'default', '{\"uuid\":\"1b352398-8a3f-4289-a533-b5ed2c518465\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:116;}\"}}', 0, NULL, 1763535460, 1763535460),
(222, 'default', '{\"uuid\":\"db584cee-1164-4577-b56c-aedf0a4c7a9a\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:117;}\"}}', 0, NULL, 1763539323, 1763539323),
(223, 'default', '{\"uuid\":\"9b1ed268-10b0-4796-bbb3-51723a0f5aea\",\"displayName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\QuotesLeadAssigned\\\":1:{s:17:\\\"quotes_request_id\\\";i:20;}\"}}', 0, NULL, 1763648214, 1763648214),
(224, 'default', '{\"uuid\":\"2cdfb8db-1d50-4ef2-a917-a3c13d661e80\",\"displayName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\QuotesLeadAssigned\\\":1:{s:17:\\\"quotes_request_id\\\";i:21;}\"}}', 0, NULL, 1764832936, 1764832936),
(225, 'default', '{\"uuid\":\"9c2171ef-3743-42cf-b316-048d524253de\",\"displayName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\QuotesLeadAssigned\\\":1:{s:17:\\\"quotes_request_id\\\";i:22;}\"}}', 0, NULL, 1765005269, 1765005269),
(226, 'default', '{\"uuid\":\"baad3e56-d322-48d9-9eb6-427f49defe68\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:118;}\"}}', 0, NULL, 1765290158, 1765290158),
(227, 'default', '{\"uuid\":\"438e06b9-b91a-4e19-b044-ecbabfa697a0\",\"displayName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\QuotesLeadAssigned\\\":1:{s:17:\\\"quotes_request_id\\\";i:23;}\"}}', 0, NULL, 1765642374, 1765642374),
(228, 'default', '{\"uuid\":\"56283070-4daa-41cd-918d-bc03e060a5df\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:119;}\"}}', 0, NULL, 1765644554, 1765644554),
(229, 'default', '{\"uuid\":\"88ed9b0d-7c63-4528-8882-48fe9ef56d5e\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:120;}\"}}', 0, NULL, 1765645910, 1765645910),
(230, 'default', '{\"uuid\":\"ede6e665-3b07-48da-88d1-35a38a3fbd73\",\"displayName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\QuotesLeadAssigned\\\":1:{s:17:\\\"quotes_request_id\\\";i:24;}\"}}', 0, NULL, 1765797061, 1765797061),
(231, 'default', '{\"uuid\":\"77001683-85b6-42e9-894e-f86b2c58fcea\",\"displayName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\QuotesLeadAssigned\\\":1:{s:17:\\\"quotes_request_id\\\";i:25;}\"}}', 0, NULL, 1765949215, 1765949215),
(232, 'default', '{\"uuid\":\"509832f9-faaa-411b-b012-38aa602e9662\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:121;}\"}}', 0, NULL, 1766063637, 1766063637),
(233, 'default', '{\"uuid\":\"36e7347c-3f3b-4050-aa28-e91dd0c31255\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:121;s:6:\\\"action\\\";s:8:\\\"accepted\\\";}\"}}', 0, NULL, 1766063683, 1766063683),
(234, 'default', '{\"uuid\":\"bdef9803-7fbe-4115-8b2e-42187465429e\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:122;}\"}}', 0, NULL, 1766074740, 1766074740),
(235, 'default', '{\"uuid\":\"a943a3c5-2487-496d-b385-1e56efa505a6\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:122;s:6:\\\"action\\\";s:8:\\\"accepted\\\";}\"}}', 0, NULL, 1766074951, 1766074951),
(236, 'default', '{\"uuid\":\"342320ec-5b7f-493b-8dce-7ca0ed150559\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:123;}\"}}', 0, NULL, 1766075683, 1766075683),
(237, 'default', '{\"uuid\":\"8a53bfbf-d34a-47aa-9b31-4891c2c02c03\",\"displayName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\QuotesLeadAssigned\\\":1:{s:17:\\\"quotes_request_id\\\";i:26;}\"}}', 0, NULL, 1766075758, 1766075758),
(238, 'default', '{\"uuid\":\"5e16eb48-68ca-4e9c-b057-3e41b7f1d21a\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:124;}\"}}', 0, NULL, 1766075822, 1766075822),
(239, 'default', '{\"uuid\":\"43d3717e-86cd-4ea9-99aa-320ecc754ee0\",\"displayName\":\"App\\\\Jobs\\\\BookingAction\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingAction\",\"command\":\"O:22:\\\"App\\\\Jobs\\\\BookingAction\\\":2:{s:10:\\\"booking_id\\\";i:124;s:6:\\\"action\\\";s:8:\\\"accepted\\\";}\"}}', 0, NULL, 1766075840, 1766075840),
(240, 'default', '{\"uuid\":\"74ea4104-9760-43fb-a373-c3f489e9ce91\",\"displayName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\QuotesLeadAssigned\\\":1:{s:17:\\\"quotes_request_id\\\";i:27;}\"}}', 0, NULL, 1766082889, 1766082889),
(241, 'default', '{\"uuid\":\"7f464a0f-8ca1-45da-8d6a-4b2c29b07c17\",\"displayName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\QuotesLeadAssigned\\\":1:{s:17:\\\"quotes_request_id\\\";i:28;}\"}}', 0, NULL, 1766083006, 1766083006),
(242, 'default', '{\"uuid\":\"3fd35a80-b475-4052-8837-45a6cafee15b\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:125;}\"}}', 0, NULL, 1766136079, 1766136079),
(243, 'default', '{\"uuid\":\"73178de2-804d-400d-81ae-b6eb5d4a071f\",\"displayName\":\"App\\\\Jobs\\\\BookingNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\BookingNotification\",\"command\":\"O:28:\\\"App\\\\Jobs\\\\BookingNotification\\\":1:{s:10:\\\"booking_id\\\";i:126;}\"}}', 0, NULL, 1766136183, 1766136183),
(244, 'default', '{\"uuid\":\"bf8d9b38-29b4-47b1-a45b-80a3359b6130\",\"displayName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\QuotesLeadAssigned\\\":1:{s:17:\\\"quotes_request_id\\\";i:29;}\"}}', 0, NULL, 1766482519, 1766482519),
(245, 'default', '{\"uuid\":\"16b4b568-3493-49fc-8bdc-922e02e42af6\",\"displayName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\QuotesLeadAssigned\\\":1:{s:17:\\\"quotes_request_id\\\";i:30;}\"}}', 0, NULL, 1766841701, 1766841701),
(246, 'default', '{\"uuid\":\"5da2fe65-6f2c-4fe7-8afc-91752f97f573\",\"displayName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\QuotesLeadAssigned\",\"command\":\"O:27:\\\"App\\\\Jobs\\\\QuotesLeadAssigned\\\":1:{s:17:\\\"quotes_request_id\\\";i:31;}\"}}', 0, NULL, 1766989803, 1766989803);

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
-- Table structure for table `locations`
--

CREATE TABLE `locations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` text DEFAULT NULL,
  `backgroud_image` text DEFAULT NULL,
  `country` text DEFAULT NULL,
  `latitude` varchar(255) DEFAULT NULL,
  `longitude` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `locations`
--

INSERT INTO `locations` (`id`, `name`, `image`, `backgroud_image`, `country`, `latitude`, `longitude`, `created_at`, `updated_at`) VALUES
(1, 'Jammu and Kashmir', 'locations/eedwIMo560nZ5gFEhC9rBylMOcjx3DWepzzWvxGc.jpg', 'locations/gCEU9dz2Hi4bcNMdMYMzN8iODhh9MJ2LpLfhpdUy.jpg', 'India', '34.012604', '75.319486', '2025-06-20 05:14:23', '2025-06-26 05:45:47'),
(2, 'Manali', 'locations/vECoOU24Hrs3t3Qwbc9WuyfxaauDQlkBZnQuFBk3.jpg', 'locations/lmD232bG5f5TL642owm8C6rr5OT1rJMm11yoNtQW.jpg', 'India', '32.244842', '77.189695', '2025-06-20 05:16:00', '2025-06-20 05:16:00'),
(3, 'Puri', 'locations/l3dZe3xOMonfnfrMLmqlQiBH0ZmBmbPJKy6QowB9.jpg', 'locations/HDJ5eRxrCic8TjKZ4Gmrk4mqXKbnrawUATSRNiJr.jpg', 'India', '19.797818', '85.827731', '2025-06-20 05:17:42', '2025-06-20 05:17:42'),
(4, 'Switzerland', 'locations/v6xCkFEvoDBVFXFCZ5uu0h8ldq9oK4D5gg46s1pT.jpg', 'locations/tBN7X5LEnGfJnOpphK7Q0dbZTGMkhrtWl24lDoSI.jpg', 'Switzerland', '46.888267', '7.663179', '2025-06-20 05:19:17', '2025-06-20 05:19:17'),
(5, 'Singapore1', 'locations/v8aCaWEhg7hlvnKQI518F1AOIZQIhJo6rC49Bguz.jpg', 'locations/uUJYy4pnim97738wxVkLUKngEICHzMTbxc57X5Lx.jpg', 'Singapore', '1.298192', '103.823547', '2025-06-20 05:20:26', '2025-08-29 02:24:23'),
(6, 'Goa', 'locations/DyOoNWepx9tRmQapRg7LVUUnN0MJy1h2rSs7qC7c.jpg', 'locations/DGzn6ERujVT38g2cpvdY12k09hLqpW2IQmRwQX3w.jpg', 'India', '15.220935', '73.928986', '2025-09-01 00:53:33', '2025-09-01 00:53:33'),
(7, 'Kedarnath', 'locations/O2qMvuqDJdAx1paGgCUyXX2qqGbFqEJprcssxKDR.jpg', 'locations/EZQvYDnaBC4IrScCniRjGmVzrRt8Wt1PvCjmeNIO.png', 'India', '30.734564', '79.066903', '2025-09-01 08:32:26', '2025-09-01 08:32:26'),
(8, 'Bamko', 'locations/hhNfJbVeI2hG0bZmFNtmymHiqHSl3BAJ4lHKrqQY.png', 'locations/66Rlkqr9MvqHJp4ULKv9Y3AYfMW1sf7XXn3A1jUi.jpg', 'Africa', '12.514682', '-8.393555', '2025-09-02 05:43:08', '2025-09-02 05:51:34'),
(9, 'New Mexico', 'locations/GZNFrkgkpyECmjekc1nJIvFjNJ2c4WiqfZj6dGOK.png', 'locations/GqtSv816Qvxr2NgBFo8VUtw357KdpdbxuLs1uO02.jpg', 'USA', '34.281333', '-105.776367', '2025-09-02 07:00:30', '2025-09-02 07:00:30'),
(10, 'Gujarat', 'locations/EZgfDwHYFrMu0FVqCt4sNQRrH731Aq3b7S2GmMxP.jpg', 'locations/AL0K6oSP3ca6SGU6APUAgLRydZxzRaxanL66r0FJ.jpg', 'India', '21.224302', '72.663574', '2025-09-02 08:45:17', '2025-09-02 08:45:46'),
(11, 'Kerala', 'locations/JqMNSlCFriISdgNZVvHlKsvu4tXeMOUSXBnMoU1u.jpg', 'locations/QprNQtkrhBvbPtr0rbSHs4nBmqmm4jf7AY9DgrUy.jpg', NULL, '8°18′ N to 12°48′ N', '74°52′ E to 77°22′ E', '2025-12-17 00:06:08', '2025-12-17 00:06:08');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `agent_id` bigint(20) UNSIGNED NOT NULL,
  `sub_agent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `last_message` text DEFAULT NULL,
  `uuid` varchar(255) DEFAULT NULL,
  `agora_channel_id` varchar(255) DEFAULT NULL,
  `agora_token` longtext DEFAULT NULL,
  `expires_at` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `customer_id`, `agent_id`, `sub_agent_id`, `last_message`, `uuid`, `agora_channel_id`, `agora_token`, `expires_at`, `created_at`, `updated_at`) VALUES
(26, 2, 1, NULL, 'Ggh', 'a88672a5-354b-464f-96e1-66774998de1b', 'channel_1766838523_a88672a5-354b-464f-96e1-66774998de1b', '007eJxTYLjH4DLnMb9/SvQklg9fyx9sc2tZu/7KksA7Xz7nTtZouyKmwGBgaWlpbmRqnGhkZGBimmZkkWaWaG6cZmSUYpZkYmBg8fuCf2b0D//MAm0WJkYGRgYWIAYBJjDJDCZZwKQ5Q3JGYl5eak68obmZmYWxhamRcXyihYWZuVGiqa6xqUmSromZSZqupVmqoa6Zmbm5iaWlRUqqYRIjgwEAE0UtyA==', '1766848603', '2025-07-29 01:14:37', '2025-12-27 06:59:31'),
(27, 1, 1, NULL, 'Ffg', '1385b053-580d-49e8-ae17-6e3bc3d9c66f', 'channel_1766736357_1385b053-580d-49e8-ae17-6e3bc3d9c66f', '007eJxTYNDcHHoifr36dll/tl3nvhzTaJtSN3dZ8D+nWp17DcKXMrUVGAwsLS3NjUyNE42MDExM04ws0swSzY3TjIxSzJJMDAwsnjr6Zbpm+mXqCYYyMjIwMrAAMQgwgUlmMMkCJs0ZkjMS8/JSc+INzc3MzI3NjE3N4w2NLUyTDEyNdU0tDFJ0TSxTLXQTUw3Ndc1SjZOSjVMsk83M0hgZDAB+kCsM', '1766746437', '2025-07-29 02:29:00', '2025-12-26 02:51:44'),
(28, 4, 1, NULL, 'Hi', 'd5b7f1bc-fd60-45f5-9f4b-4faf73bc60e3', 'channel_1754481780_d5b7f1bc-fd60-45f5-9f4b-4faf73bc60e3', '', '1754491860', '2025-08-04 01:34:38', '2025-08-06 06:45:54'),
(29, 3, 4, NULL, 'sample-local-pdf.pdf', 'd42d1035-153a-4118-b994-91a92162ae29', 'channel_1763188520_d42d1035-153a-4118-b994-91a92162ae29', '007eJxTYJBo6y3ZvPKUasIn1xeK6he/Cm/+f/xJWOwbH/WjPy8viSlVYDCwtLQ0NzI1TjQyMjAxTTOySDNLNDdOMzJKMUsyMTCw0JCXyOxwk8h8tcqUiZGBkYEFiEGACUwyg0kWMGnOkJyRmJeXmhNvaG5mbGhhYWpkEJ9iYpRiaGBsqmsItELXxNDQQjfJ0tJE19Iw0dLI0MwoMdXIkpHBAADEhiyI', '1763198600', '2025-08-06 02:10:00', '2025-11-15 01:07:06'),
(30, 3, 1, NULL, 'hi', '02f20b47-77a2-41c4-b565-0d88954ddfb4', 'channel_1765179644_02f20b47-77a2-41c4-b565-0d88954ddfb4', '007eJxTYFhjcilzYc861szunfeXLVVJ+5dgddRm44Fjcj175899bs2mwGBgaWlpbmRqnGhkZGBimmZkkWaWaG6cZmSUYpZkYmBg8afBLDNmhVmm5PMkBkYgZAFiEGACk8xgkgVMmjMkZyTm5aXmxBuam5kamluamZjEGxilGRkkmZjrmpsnGumaGCab6CaZmpnqGqRYWFiamqSkpCWZMDIYAAC/BC1g', '1765189724', '2025-08-06 02:27:15', '2025-12-08 02:11:08'),
(31, 20, 1, NULL, 'Hi', 'ff11a6b4-95aa-456a-8f44-d027e16cf98a', 'channel_1760727387_ff11a6b4-95aa-456a-8f44-d027e16cf98a', '007eJxTYAgN3iYcnb8lNVktRuFgS8hNvvNN00WfXv2W7HLg0Jzv54oUGAwsLS3NjUyNE42MDExM04ws0swSzY3TjIxSzJJMDAwsoid+yti941OG2Jm1jIwMjAwsQAwCTGCSGUyygElzhuSMxLy81Jx4Q3MzA3Mjc2ML8/i0NEPDRKBJupamiYm6JqZmiboWaSYmuikGRuaphmbJaZYWiYwMBgD4ky8B', '1760737467', '2025-08-23 13:21:30', '2025-10-17 14:19:09'),
(32, 1, 4, NULL, '1000102811.jpg', '0d88e148-d03c-447c-9f4c-04ed0fba7e58', 'channel_1756813809_0d88e148-d03c-447c-9f4c-04ed0fba7e58', '007eJxTYOgWiSje8+Dx++kTa7tuhi7LzpZ7rb+If+aBdJEnNksaJ35VYDCwtLQ0NzI1TjQyMjAxTTOySDNLNDdOMzJKMUsyMTCw+HhzW0Yg4/aMrqyzrIwMjAwsQAwCTGCSGUyygElzhuSMxLy81Jx4Q3NTMwtDYwsDy3iDFAuLVEMTC90UA+NkXRMT82RdyzSTZF0Dk9QUg7SkRPNUUwtGBgMAUzEvNg==', '1756823889', '2025-08-25 04:44:54', '2025-09-25 05:32:08'),
(33, 16, 7, NULL, 'Hi', 'b9528ce9-c34c-4d28-9ab3-b27cda5bce65', 'channel_1756294290_b9528ce9-c34c-4d28-9ab3-b27cda5bce65', '007eJxTYIjMa9j16XxIzIwd6w6Ufg0Om3myzeDIne9F+76afqhTaatRYDCwtLQ0NzI1TjQyMjAxTTOySDNLNDdOMzJKMUsyMTCwmPRmXcYn4fUZsxr7mRkZGBlYgBgEmMAkM5hkAZPmDMkZiXl5qTnxhuamZkaWJkaWBvFJlqZGFsmplrrJxibJuiYpRha6lolJxrpJRubJKYmmScmpZqaMDAYAbooxdw==', '1756304370', '2025-08-27 01:56:47', '2025-08-27 06:01:39'),
(34, 20, 4, NULL, 'Hi', '10c014a4-61b8-4f6a-a637-e029af3d074b', 'channel_1756559993_10c014a4-61b8-4f6a-a637-e029af3d074b', '007eJxTYHhrdGztTIlzfncKDhZzmyzROFk4xaWxyimn6P7bFT/MH7MqMBhYWlqaG5kaJxoZGZiYphlZpJklmhunGRmlmCWZGBhYVP7alHFTcXOG3jl9RkYGRgYWIAYBJjDJDCZZwKQ5Q3JGYl5eak68obmpmakp0GDjeEODZANDk0QTXTPDJAtdE6Dhuolmxua6qQZGlolpxikG5iZJjAwGANMbLd4=', '1756570073', '2025-08-30 07:49:53', '2025-09-25 05:20:54'),
(35, 2, 13, NULL, 'Ggjggkj', 'b855f9b6-97c4-426d-85ee-48676ab4aa92', 'channel_1756728778_b855f9b6-97c4-426d-85ee-48676ab4aa92', '007eJxTYHjtZfFiCy+Xn2eelGcC03fLNY631nwNm6uydvalyJsTVFsVGAwsLS3NjUyNE42MDExM04ws0swSzY3TjIxSzJJMDAwsTvVuzdDaujXjyYzLLIwMjAwsQAwCTGCSGUyygElzhuSMxLy81Jx4Q3NTM3MjC3Nzi/gkC1PTNMskM11L82QTXRMjsxRdC9PUVF0TCzNzs8Qkk8RESyNGBgMAPCctfw==', '1756738858', '2025-09-01 06:42:58', '2025-09-01 08:41:32'),
(36, 1, 2, NULL, 'Ggg', '91d3ed74-1cc9-4c1f-8836-19df9ac12e1f', 'channel_1756991524_91d3ed74-1cc9-4c1f-8836-19df9ac12e1f', '007eJxTYJjF9S74n0jkvRpZe7tXilKTtngnnK9be27Gcqn7X9Mrj1goMBhYWlqaG5kaJxoZGZiYphlZpJklmhunGRmlmCWZGBhYqEzYmdGyfWfGgzkLmBgZGBlYgBgEmMAkM5hkAZPmDMkZiXl5qTnxhuamZpaWhqZGJvGWhinGqSnmJrqGycmWuibJhmm6FhbGZrqGlilplonJhkaphmmMDAYAtGouXg==', '1757001604', '2025-09-04 02:16:39', '2025-09-04 08:02:31'),
(37, 23, 13, NULL, NULL, '9c281f5e-4ab7-40b8-b6d7-af4b76a646d7', 'channel_1762754789_9c281f5e-4ab7-40b8-b6d7-af4b76a646d7', '007eJxTYFjbGN/h8sxDR0EzLc7Xw1BWxeWTpFWD2/tisUf35p1OdVJgMLC0tDQ3MjVONDIyMDFNM7JIM0s0N04zMkoxSzIxMLB42iCY6bpCMPPdNn5GRgZGBhYgBgEmMMkMJlnApDlDckZiXl5qTryhuZmRuamJuYVlvGWykYVhmmmqrklikrmuiUGShW6SWYq5bmKaSZK5WaKZCZDDyGAAAI5GKkM=', '1762764869', '2025-10-06 01:33:34', '2025-11-10 00:36:37'),
(39, 23, 1, NULL, 'Vvv', '4249da3c-17ff-4e8b-ab95-1d74c1a949f6', 'channel_1766836685_4249da3c-17ff-4e8b-ab95-1d74c1a949f6', '007eJxTYPh0ftrPZxwdlqtVTocl/jmqJXp/5bnchb5pba03QrRj5eYrMBhYWlqaG5kaJxoZGZiYphlZpJklmhunGRmlmCWZGBhYnD3pn6n70T/z9qttTIwMjAwsQAwCTGCSGUyygElzhuSMxLy81Jx4Q3MzMwtjIDaNNzEysUxJNE7WNTRPS9M1SbVI0k1MsjTVNUwxN0k2TLQ0sUwzY2QwAABrKS9w', '1766846765', '2025-10-07 01:48:12', '2025-12-27 06:28:21'),
(40, 25, 1, NULL, 'Hihih', '76aee388-304f-4d40-8afe-657a1a3f2cd2', 'channel_1765640696_76aee388-304f-4d40-8afe-657a1a3f2cd2', '007eJxTYGD/0zpZcmrW3WWdWqJmPBfU1khU5xpULIgvmS0xy1OQ5Y4Cg4GlpaW5kalxopGRgYlpmpFFmlmiuXGakVGKWZKJgYHFj07bzIiNtplHrJczMTIwMrAAMQgwgUlmMMkCJs0ZkjMS8/JSc+INzc1MzUwMzCzN4s3NElNTjS0sdI0NTNJ0TVJMDHQtEtNSdc1MzRMNE4H2JKcYMTIYAACdzipc', '1765650776', '2025-12-04 01:45:12', '2025-12-13 11:53:31'),
(41, 24, 16, NULL, 'Hello how can i help you', '29306773-5679-4e56-b273-88e8c33982b4', 'channel_1765781609_29306773-5679-4e56-b273-88e8c33982b4', '007eJxTYAgOWh5hfP+GwjzFWz56xodurfJkt7zGFrtW0XWfmYvKvGAFBgNLS0tzI1PjRCMjAxPTNCOLNLNEc+M0I6MUsyQTAwOLzA32mSev22cKheWyMDIwMrAAMQgwgUlmMMkCJs0ZkjMS8/JSc+INzc1MzS0MzQws440sjQ3MzM2NdU3NzC11TVJNzXSTjIBcC4tUi2RjY0sLoyQTRgYDAHloKLg=', '1765791689', '2025-12-15 01:23:29', '2025-12-15 01:25:18'),
(42, 25, 16, NULL, 'Hello', 'f07bfc51-0347-41a1-acc4-b309efedad4b', 'channel_1765823932_f07bfc51-0347-41a1-acc4-b309efedad4b', '007eJxTYPj5tzH5eudC9n0Sq94tLCxwXeT0LjzrYN6vlHcvQ/V2bo9TYDCwtLQ0NzI1TjQyMjAxTTOySDNLNDdOMzJKMUsyMTCw2BPqkClT65B56KU9CyMDIwMLEIMAE5hkBpMsYNKcITkjMS8vNSfe0NzM1MLI2NLYKD7NwDwpLdnUUNfA2MRc18Qw0VA3MTnZRDfJ2MAyNS01JTHFJImRwQAAlGIvmQ==', '1765834012', '2025-12-15 03:51:37', '2025-12-15 13:08:52'),
(43, 3, 3, NULL, 'Hi', '8ce18179-5e48-46d9-8305-32e6b98d1906', 'channel_1766063783_8ce18179-5e48-46d9-8305-32e6b98d1906', '007eJxTYDjIYFua/eWv7c3D7C8lLaSLOGwSeKt0VWaYvmP85/zui5ACg4GlpaW5kalxopGRgYlpmpFFmlmiuXGakVGKWZKJgYHF8n/OmexqLpm2BlUsjAyMDCxADAJMYJIZTLKASXOG5IzEvLzUnHhDczMzAzNjcwvjeIvkVEMLQ3NLXdNUEwtdE7MUS10LYwNTXWOjVLMkS4sUQ0sDM0YGAwCDISjN', '1766073863', '2025-12-18 07:46:23', '2025-12-18 07:49:49'),
(44, 25, 3, NULL, 'Hi', 'bbc541db-7b4f-4d92-985f-ff90b1faaf5c', 'channel_1766134058_bbc541db-7b4f-4d92-985f-ff90b1faaf5c', '007eJxTYPBTlO4OZ7oo7GqxnlEjMcRqSfB+nT8aqe9EZu5f7fyvrUaBwcDS0tLcyNQ40cjIwMQ0zcgizSzR3DjNyCjFLMnEwMBCS9A1s8vCNfP69z8MjEDIAsQgwAQmmcEkC5g0Z0jOSMzLS82JNzQ3MzM0NjEwtYhPSko2NTFMSdI1TzJJ0zVJsTTStbQwTdNNS7M0SDJMS0xMM01mZDAAAHxlKwM=', '1766144138', '2025-12-18 10:49:20', '2025-12-19 03:17:41'),
(45, 30, 3, NULL, 'Which date fix for trip', '3306fb12-f3b7-4cf8-b4f1-ff6480c3d11b', 'channel_1766548144_3306fb12-f3b7-4cf8-b4f1-ff6480c3d11b', '007eJxTYOBazbGnxJwzRHv+qbsHtizLKhJltpyWydVj6RN7WtJp5l0FBgNLS0tzI1PjRCMjAxPTNCOLNLNEc+M0I6MUsyQTAwOLDUnemQJd3pmefAHMjAyMDCxADAJMYJIZTLKASXOG5IzEvLzUnHhDczMzUxMLQxOTeGNjA7O0JEMj3TTjJHNdk+Q0C90kkzRD3bQ0MxMLg2TjFEPDJEYGAwAQPyjW', '1766558224', '2025-12-23 22:19:04', '2025-12-23 22:20:36');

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
(4, '0001_01_01_000003_create_customers_table', 1),
(5, '2025_03_18_071756_create_agents_table', 1),
(6, '2025_03_18_071758_create_user_types_table', 1),
(7, '2025_03_18_071759_create_agents_user_types_table', 1),
(8, '2025_03_18_073219_create_admins_table', 1),
(9, '2025_03_18_083852_create_personal_access_tokens_table', 1),
(10, '2025_03_18_130427_create_locations_table', 1),
(11, '2025_03_19_052854_create_packages_table', 1),
(12, '2025_03_20_060328_create_coupons_table', 1),
(14, '2025_03_20_073555_create_reviews_table', 1),
(15, '2025_03_21_053303_create_wishlists_table', 1),
(18, '2025_03_22_075814_create_recent_views_table', 1),
(19, '2025_03_22_095700_create_co_travellers_table', 1),
(20, '2025_03_25_063004_create_transactions_table', 1),
(21, '2025_03_25_075127_create_user_notifications_table', 1),
(22, '2025_03_25_075452_create_agent_notifications_table', 1),
(23, '2025_04_17_120419_create_search_histories_table', 1),
(24, '2025_04_24_100533_create_settings_table', 1),
(25, '2025_04_25_103607_add_location', 1),
(27, '2025_03_21_085102_create_request_quotes_table', 2),
(29, '2025_03_21_112410_create_quotes_leads_table', 3),
(31, '2025_06_10_070427_create_payment_accounts_table', 4),
(36, '2025_03_20_060329_create_bookings_table', 5),
(37, '2025_05_07_114529_create_messages_table', 6),
(39, '2025_12_27_122912_create_otps_table', 7);

-- --------------------------------------------------------

--
-- Table structure for table `otps`
--

CREATE TABLE `otps` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mobile` varchar(255) NOT NULL,
  `country_code` varchar(255) DEFAULT NULL,
  `otp` varchar(10) NOT NULL,
  `expires_at` timestamp NOT NULL,
  `is_used` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `otps`
--

INSERT INTO `otps` (`id`, `mobile`, `country_code`, `otp`, `expires_at`, `is_used`, `created_at`, `updated_at`) VALUES
(1, '7003473919', '+91', '7198', '2025-12-27 07:24:35', 1, '2025-12-27 07:23:35', '2025-12-27 07:25:57'),
(2, '7003473919', '+91', '8849', '2025-12-27 07:26:57', 1, '2025-12-27 07:25:57', '2025-12-27 07:37:14'),
(3, '7003473919', '+91', '1234', '2025-12-27 07:38:14', 1, '2025-12-27 07:37:14', '2025-12-27 07:39:08'),
(4, '7003473919', '+91', '1234', '2025-12-27 07:40:08', 1, '2025-12-27 07:39:08', '2025-12-29 00:57:45'),
(5, '9050016215', '+91', '8432', '2025-12-28 12:49:36', 1, '2025-12-28 12:48:36', '2025-12-28 12:49:43'),
(6, '9050016215', '+91', '4364', '2025-12-28 12:50:43', 0, '2025-12-28 12:49:43', '2025-12-28 12:49:43'),
(7, '7003473919', '+91', '1234', '2025-12-29 00:58:45', 0, '2025-12-29 00:57:45', '2025-12-29 00:57:45');

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

CREATE TABLE `packages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `agent_id` bigint(20) UNSIGNED NOT NULL,
  `sub_agent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `location` varchar(255) NOT NULL,
  `location_id` bigint(20) UNSIGNED NOT NULL,
  `description` text DEFAULT NULL,
  `cover_photo` varchar(255) DEFAULT NULL,
  `seat_slots` int(11) DEFAULT 0,
  `booked_slots` int(11) DEFAULT 0,
  `price` double NOT NULL DEFAULT 0,
  `discounted_price` double NOT NULL DEFAULT 0,
  `children_price` double NOT NULL DEFAULT 0,
  `date_type` tinyint(1) NOT NULL DEFAULT 0,
  `start_date` date DEFAULT NULL,
  `end_date` date NOT NULL,
  `itinerary` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`itinerary`)),
  `refund` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`refund`)),
  `document` text NOT NULL,
  `package_inclusion` text NOT NULL,
  `package_exclusion` text NOT NULL,
  `status` enum('Active','Inactive') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `packages`
--

INSERT INTO `packages` (`id`, `agent_id`, `sub_agent_id`, `customer_id`, `name`, `location`, `location_id`, `description`, `cover_photo`, `seat_slots`, `booked_slots`, `price`, `discounted_price`, `children_price`, `date_type`, `start_date`, `end_date`, `itinerary`, `refund`, `document`, `package_inclusion`, `package_exclusion`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, NULL, NULL, 'Manali Package', 'Manali', 2, 'Manali Package', 'package/cover_photos/Quzv9jhhnCJEDu6pNW5E8daIEsamJzCH6hliCtk4.png', 10, 10, 40000, 35000, 25000, 0, '2025-08-28', '2025-08-31', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrival and city exploration — check in to your hotel, freshen up, and enjoy a relaxing evening stroll around local attractions.\",\n    \"images\": [\n      \"package/itinerary_images/Quzv9jhhnCJEDu6pNW5E8daIEsamJzCH6hliCtk4.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Full-day sightseeing tour — visit famous landmarks, enjoy local cuisine, and capture stunning views throughout the day.\",\n    \"images\": [\n      \"package/itinerary_images/Quzv9jhhnCJEDu6pNW5E8daIEsamJzCH6hliCtk4.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Adventure and leisure — experience outdoor activities, spend time shopping, or unwind at scenic spots and cafes.\",\n    \"images\": [\n      \"package/itinerary_images/Quzv9jhhnCJEDu6pNW5E8daIEsamJzCH6hliCtk4.png\"\n    ]\n  },\n  {\n    \"day\": \"4\",\n    \"description\": \"Departure — enjoy your morning at leisure, pack up memories, and proceed to the airport or station for your return journey.\",\n    \"images\": [\n      \"package/itinerary_images/Quzv9jhhnCJEDu6pNW5E8daIEsamJzCH6hliCtk4.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"7\",\"refund\":\"80\"}]', '[\"Adhar Card\"]', '[\"Breakfast\"]', '[\"Air ticket\",\"Dinner\",\"Daily transport\"]', 'Inactive', '2025-06-27 05:57:15', '2025-09-01 01:09:52', NULL),
(2, 1, NULL, NULL, 'Puri Package', 'Puri', 3, 'Puri Package custom', 'package/cover_photos/puri.png', NULL, 0, 10000, 9000, 7000, 1, NULL, '2025-09-30', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrival and city orientation — check into your hotel, relax after your journey, and take an evening walk to explore nearby attractions.\",\n    \"images\": [\n      \"package/itinerary_images/puri.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Sightseeing and local exploration — visit major landmarks, experience the local culture, and enjoy traditional cuisine.\",\n    \"images\": [\n      \"package/itinerary_images/puri.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Leisure and departure — spend a relaxed morning shopping or unwinding before heading back with wonderful memories.\",\n    \"images\": [\n      \"package/itinerary_images/puri.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"10\",\"refund\":\"60\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Breakfast\"]', '[\"Air ticket\",\"Dinner\",\"Daily transport\"]', 'Inactive', '2025-06-27 06:00:34', '2025-10-07 06:56:21', NULL),
(3, 4, NULL, NULL, '5-Day Kashmir Delight (Best for First-Time Visitors)', 'Jammu and Kashmir', 1, '5-Day Kashmir Delight (Best for First-Time Visitors)', 'package/cover_photos/kaskmir.png', 100, 32, 5000, 4000, 2500, 0, '2025-07-12', '2025-07-16', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrive in Srinagar and enjoy a serene Shikara ride on the famous Dal Lake, surrounded by the breathtaking Himalayan views. Spend the night in a charming houseboat, soaking in the calm waters and beautiful sunset.\",\n    \"images\": [\n      \"package/itinerary_images/kaskmir.png\",\n      \"package/itinerary_images/kaskmir.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Take a day trip to Gulmarg, a stunning hill station known for its lush meadows and snow-capped peaks. Experience the famous Gondola cable car ride and enjoy thrilling snow activities during the winter season.\",\n    \"images\": [\n      \"package/itinerary_images/kaskmir.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Drive to Pahalgam, the \'Valley of Shepherds\', and visit the scenic Betaab Valley and Aru Valley. Enjoy picturesque landscapes, flowing rivers, and pine forests offering perfect photo opportunities.\",\n    \"images\": [\n      \"package/itinerary_images/kaskmir.png\"\n    ]\n  },\n  {\n    \"day\": \"4\",\n    \"description\": \"Return to Srinagar and explore the splendid Mughal Gardens—Shalimar Bagh, Nishat Bagh, and Chashme Shahi. Later, wander through the old city to discover local crafts and Kashmiri culture.\",\n    \"images\": [\n      \"package/itinerary_images/kaskmir.png\"\n    ]\n  },\n  {\n    \"day\": \"5\",\n    \"description\": \"Bid farewell to Srinagar with unforgettable memories of Kashmir’s natural beauty and warmth. Transfer to the airport for your departure.\",\n    \"images\": [\n      \"package/itinerary_images/kaskmir.png\",\n      \"package/itinerary_images/kaskmir.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"10\",\"refund\":\"100\"},{\"condition\":\"7\",\"refund\":\"50\"},{\"condition\":\"1\",\"refund\":\"10\"}]', '[\"Adhar Card\"]', '[\"Breakfast\",\"Dinner\"]', '[\"Air ticket\",\"Breakfast\",\"Dinner\"]', 'Inactive', '2025-06-30 15:46:33', '2025-08-29 05:52:30', NULL),
(4, 7, NULL, NULL, 'Package Jammu and Kashmir', 'Jammu and Kashmir', 1, 'Package Jammu and Kashmir', 'package/cover_photos/kashmir2.png', 6, 0, 6000, 5500, 2500, 0, '2025-07-18', '2025-07-19', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrive and begin your journey with a relaxing day exploring the local surroundings, taking in scenic views and enjoying the serene atmosphere.\",\n    \"images\": [\n      \"package/itinerary_images/kashmir2.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Spend the day visiting popular attractions and experiencing the region’s culture and cuisine. Capture memorable moments before returning for an overnight stay.\",\n    \"images\": [\n      \"package/itinerary_images/kashmir2.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"5\",\"refund\":\"50\"},{\"condition\":\"9\",\"refund\":\"90\"},{\"condition\":\"1\",\"refund\":\"10\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Dinner\",\"Daily transport\"]', '[\"Air ticket\",\"Breakfast\"]', 'Inactive', '2025-07-04 08:09:28', '2025-08-29 05:52:30', NULL),
(5, 1, 6, NULL, 'Puri package', 'Puri', 3, 'Puri package', 'package/cover_photos/puri2.png', 8, 1, 3000, 2600, 1500, 0, '2025-08-21', '2025-08-23', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrive and settle in with a relaxed exploration of nearby attractions. Enjoy the local sights and unwind after your journey.\",\n    \"images\": [\n      \"package/itinerary_images/puri2.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Spend the day visiting key landmarks and experiencing the local culture. Take in the beautiful surroundings and capture great moments.\",\n    \"images\": [\n      \"package/itinerary_images/puri2.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Enjoy your final day with leisure activities or shopping before departure. Reflect on the memorable experiences of your trip.\",\n    \"images\": [\n      \"package/itinerary_images/puri2.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"10\",\"refund\":\"5\"}]', '[\"Adhar Card\"]', '[\"Dinner\",\"Breakfast\"]', '[\"Air ticket\",\"Daily transport\"]', 'Inactive', '2025-07-22 03:35:52', '2025-08-29 05:52:30', NULL),
(6, 1, NULL, NULL, 'Manali', 'Manali', 2, 'Manali', 'package/cover_photos/manli.png', 5, 4, 5000, 4500, 3000, 0, '2025-08-07', '2025-08-08', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrival and relaxation day. Settle into your accommodation and take some time to explore the nearby area or enjoy a peaceful evening.\",\n    \"images\": [\n      \"package/itinerary_images/manli.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"1\",\"refund\":\"80\"}]', '[\"Adhar Card\"]', '[\"Air ticket\",\"Dinner\",\"Daily transport\"]', '[\"Air ticket\",\"Breakfast\"]', 'Inactive', '2025-08-06 02:47:03', '2025-08-29 05:52:30', NULL),
(7, 1, NULL, 3, 'Manali', 'Manali', 2, 'Manali', 'package/cover_photos/manali2.png', 5, 0, 6000, 5500, 3000, 0, '2025-08-10', '2025-08-12', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrival and city exploration – check in to your hotel, relax, and enjoy a pleasant walk around the local attractions.\",\n    \"images\": [\n      \"package/itinerary_images/ldbNqtDrMjppzSvOQyMaNabgyMtTzjOgWfkEkoCA.jpg\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Full-day sightseeing – visit major landmarks, experience local cuisine, and immerse yourself in the culture.\",\n    \"images\": [\n      \"package/itinerary_images/x1BXSImK0fNmvonAbEgpZMcPVXtAZz4Mb5BGrkA6.jpg\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Departure day – spend your morning shopping for souvenirs or relaxing before heading back home with wonderful memories.\",\n    \"images\": [\n      \"package/itinerary_images/aUE9fGFDZo1Z6Ab1uWNDvs5OKpleSq1PlT9ORWh7.jpg\"\n    ]\n  }\n]\n', '[{\"condition\":\"5\",\"refund\":\"80\"}]', '[\"Adhar Card\"]', '[\"Breakfast\"]', '[\"Air ticket\",\"Dinner\",\"Daily transport\"]', 'Inactive', '2025-08-06 03:08:52', '2025-08-29 05:52:30', NULL),
(8, 1, NULL, NULL, 'Singing Singapore', 'Singapore1', 5, 'Singapore the city of fun.', 'package/cover_photos/singapore.png', 40, 16, 50000, 45000, 38000, 0, '2025-08-24', '2025-08-31', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrival and flight to destination – board your flight and enjoy a comfortable journey to your beach getaway.\",\n    \"images\": [\n      \"package/itinerary_images/singapore.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Check-in at the hotel – relax after your journey, unwind by the pool, and explore nearby cafes or markets.\",\n    \"images\": [\n      \"package/itinerary_images/singapore.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Beach day – spend the day soaking in the sun, swimming, and enjoying water sports at the beautiful beaches.\",\n    \"images\": [\n      \"package/itinerary_images/singapore.png\"\n    ]\n  },\n  {\n    \"day\": \"4\",\n    \"description\": \"Experience the nightlife – enjoy music, food, and fun at the local clubs, beach shacks, and night markets.\",\n    \"images\": [\n      \"package/itinerary_images/singapore.png\"\n    ]\n  },\n  {\n    \"day\": \"5\",\n    \"description\": \"Morning vibes – start your day with yoga by the sea, breakfast with a view, and a relaxing stroll on the beach.\",\n    \"images\": [\n      \"package/itinerary_images/singapore.png\"\n    ]\n  },\n  {\n    \"day\": \"6\",\n    \"description\": \"Departure – enjoy a scenic flight back home with unforgettable memories of your beach vacation.\",\n    \"images\": [\n      \"package/itinerary_images/singapore.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"10\",\"refund\":\"80\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Air ticket\",\"Breakfast\"]', '[\"Air ticket\",\"Breakfast\"]', 'Inactive', '2025-08-07 06:36:11', '2025-09-01 01:09:52', NULL),
(9, 1, NULL, 1, 'Singapore SeaSet', 'Singapore1', 5, 'Singapore SeaSet', 'package/cover_photos/singapore2.png', 5, 0, 50000, 35000, 30000, 0, '2025-09-01', '2025-09-14', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrival and check-in – settle in and enjoy a relaxing start to your trip with scenic views and a calm evening.\",\n    \"images\": [\n      \"package/itinerary_images/singapore2.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"5\",\"refund\":\"50\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Air ticket\",\"Breakfast\"]', '[\"Air ticket\",\"Breakfast\"]', 'Inactive', '2025-08-07 07:48:52', '2025-10-07 06:56:21', NULL),
(10, 1, NULL, 1, 'Singapore dinga', 'Singapore1', 5, 'Singapore dinga', 'package/cover_photos/singapore3.png', NULL, 8, 60000, 50000, 45000, 1, NULL, '2025-10-31', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"✈️ to flight\",\n    \"images\": [\n      \"package/itinerary_images/singapore3.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"5\",\"refund\":\"50\"}]', '[\"Pan Card\",\"Passport\"]', '[\"Breakfast\",\"Dinner\",\"Daily transport\"]', '[\"Breakfast\",\"Dinner\",\"Daily transport\"]', 'Inactive', '2025-08-07 07:54:54', '2025-12-09 02:38:07', NULL),
(11, 1, NULL, 1, 'Singapore dinga changa', 'Singapore1', 5, 'Singapore dinga changa', 'package/cover_photos/singapore4.png', NULL, 0, 60000, 50000, 45000, 1, NULL, '2025-10-31', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"✈️ to flight\",\n    \"images\": [\n      \"package/itinerary_images/singapore4.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"5\",\"refund\":\"50\"}]', '[\"Pan Card\",\"Passport\"]', '[\"Breakfast\",\"Dinner\",\"Daily transport\"]', '[\"Breakfast\",\"Dinner\",\"Daily transport\"]', 'Inactive', '2025-08-07 07:55:49', '2025-12-09 02:38:07', NULL),
(12, 1, NULL, NULL, 'Puri', 'Puri', 3, 'Puri', 'package/cover_photos/puri3.png', 5, 2, 300, 280, 100, 0, '2025-09-25', '2025-09-27', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Welcome to your destination! After arrival and check-in, relax for a while before heading out for a short local tour. Explore nearby attractions, get familiar with the surroundings, and enjoy a delicious dinner in the evening.\",\n    \"images\": [\n      \"package/itinerary_images/puri3.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Begin your day with breakfast and set out for a full-day sightseeing experience. Visit key landmarks, scenic spots, and cultural centers. Capture the best moments and end the day with a leisurely evening at your hotel or a local market visit.\",\n    \"images\": [\n      \"package/itinerary_images/puri3.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Enjoy a relaxed morning with some leisure time. You may explore nearby cafes or take a short walk before check-out. Depart with wonderful memories and experiences from your trip.\",\n    \"images\": [\n      \"package/itinerary_images/puri3.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"5\",\"refund\":\"80\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Dinner\"]', '[\"Breakfast\"]', 'Inactive', '2025-08-28 06:33:54', '2025-10-07 06:56:21', NULL),
(13, 1, NULL, 1, 'Singapore tour', 'Singapore1', 5, 'Singapore tour', 'package/cover_photos/singapore.png', 3, 0, 1000, 900, 500, 0, '2025-10-01', '2025-10-03', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrival and orientation – check into your hotel, relax after your journey, and enjoy an evening exploring nearby attractions or a welcome dinner.\",\n    \"images\": [\n      \"package/itinerary_images/singapore.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Full-day sightseeing – visit popular landmarks, experience local culture, and enjoy guided tours with scenic stops throughout the day.\",\n    \"images\": [\n      \"package/itinerary_images/singapore.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Departure or leisure – spend your final day shopping for souvenirs or relaxing before your return journey.\",\n    \"images\": [\n      \"package/itinerary_images/singapore.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"5\",\"refund\":\"90\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Air ticket\",\"Breakfast\"]', '[\"Breakfast\",\"Daily transport\"]', 'Inactive', '2025-08-28 08:49:14', '2025-10-07 06:56:21', NULL),
(14, 2, NULL, NULL, 'Jungle of Jambu', 'Jammu and Kashmir', 1, 'Jungle of Jambu', 'package/cover_photos/jambu.png', 50, 0, 12000, 9999, 8999, 0, '2025-09-08', '2025-09-15', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrival at destination, airport pickup and hotel check-in. Relax and enjoy your evening at leisure.\",\n    \"images\": [\n      \"package/itinerary_images/jambu.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"City sightseeing tour covering major attractions, local markets, and cultural landmarks.\",\n    \"images\": [\n      \"package/itinerary_images/jambu.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Excursion to nearby beaches and scenic spots. Enjoy water sports and a relaxing sunset view.\",\n    \"images\": [\n      \"package/itinerary_images/jambu.png\"\n    ]\n  },\n  {\n    \"day\": \"4\",\n    \"description\": \"Adventure day – experience local hiking trails, explore natural parks, or enjoy outdoor activities.\",\n    \"images\": [\n      \"package/itinerary_images/jambu.png\"\n    ]\n  },\n  {\n    \"day\": \"5\",\n    \"description\": \"Cultural experience – visit temples, museums, and traditional art centers. Taste local cuisine.\",\n    \"images\": [\n      \"package/itinerary_images/jambu.png\"\n    ]\n  },\n  {\n    \"day\": \"6\",\n    \"description\": \"Leisure day – spend time shopping, relaxing at the spa, or exploring on your own.\",\n    \"images\": [\n      \"package/itinerary_images/jambu.png\"\n    ]\n  },\n  {\n    \"day\": \"7\",\n    \"description\": \"Check out from hotel and transfer to the airport for your flight back home with wonderful memories.\",\n    \"images\": [\n      \"package/itinerary_images/jambu.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"3\",\"refund\":\"40\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Air ticket\",\"Daily transport\"]', '[\"Air ticket\",\"Daily transport\"]', 'Inactive', '2025-08-29 06:44:33', '2025-10-07 06:56:21', NULL),
(15, 1, NULL, NULL, 'Switzerland', 'Switzerland', 4, 'Switzerland', 'package/cover_photos/swizarland.png', NULL, 0, 8000, 8500, 1500, 1, NULL, '2025-11-30', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrival at the destination. Meet our representative, transfer to your hotel, and relax after your journey. In the evening, enjoy a welcome dinner or explore nearby attractions at your own pace.\",\n    \"images\": [\n      \"package/itinerary_images/swizarland.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"After breakfast, head out for a full-day sightseeing tour covering famous landmarks, local markets, and cultural highlights. Enjoy scenic views, photography, and authentic local cuisine before returning to the hotel in the evening.\",\n    \"images\": [\n      \"package/itinerary_images/swizarland.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"5\",\"refund\":\"80\"}]', '[\"Adhar Card\",\"Photos\"]', '[]', '[\"Dinner\",\"Daily transport\"]', 'Inactive', '2025-08-29 07:05:41', '2025-12-09 02:38:07', NULL),
(16, 1, NULL, NULL, 'Package j&k', 'Jammu and Kashmir', 1, 'Package j&k', 'package/cover_photos/kashmir2.png', 5, 5, 6000, 4500, 2000, 0, '2025-10-22', '2025-10-24', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrival and check-in at your hotel. Spend the day relaxing or take a short evening stroll around the local markets to get familiar with the surroundings.\",\n    \"images\": [\n      \"package/itinerary_images/kashmir2.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"After breakfast, set out for a full-day sightseeing tour covering major attractions, historical landmarks, and cultural experiences. Enjoy local cuisine and scenic views throughout the day.\",\n    \"images\": [\n      \"package/itinerary_images/kashmir2.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Enjoy your morning at leisure. Depending on your schedule, you can explore nearby attractions, shop for souvenirs, or relax before your departure.\",\n    \"images\": [\n      \"package/itinerary_images/kashmir2.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"5\",\"refund\":\"90\"}]', '[\"Adhar Card\"]', '[\"Breakfast\"]', '[]', 'Inactive', '2025-08-29 08:23:48', '2025-12-09 02:38:07', NULL),
(17, 1, NULL, NULL, 'Puri yatra', 'Puri', 3, 'Puri yatra', 'package/cover_photos/puri.png', NULL, 0, 6000, 5000, 3000, 1, NULL, '2025-10-31', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrival at your destination. Check into the hotel and spend the day exploring nearby attractions or enjoying local cuisine. In the evening, relax and prepare for the exciting days ahead.\",\n    \"images\": [\n      \"package/itinerary_images/puri.jpg\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Begin your day with a hearty breakfast and set out for sightseeing. Visit key landmarks, enjoy cultural experiences, and take some time to shop for souvenirs before winding down for the evening.\",\n    \"images\": [\n      \"package/itinerary_images/puri.jpg\"\n    ]\n  }\n]\n', '[{\"condition\":\"2\",\"refund\":\"30\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[]', '[]', 'Inactive', '2025-08-29 08:49:48', '2025-12-09 02:38:07', NULL),
(18, 4, NULL, NULL, 'Puri', 'Puri', 3, 'Awesome Puri tour', 'package/cover_photos/puri.png', 10, 1, 2500, 2000, 1500, 0, '2025-09-04', '2025-09-07', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrival in Kochi. Meet your representative and transfer to the hotel. Spend the rest of the day relaxing or exploring the nearby markets and enjoying local delicacies.\",\n    \"images\": [\n      \"package/itinerary_images/puri.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Explore the charming streets of Fort Kochi. Visit the Chinese Fishing Nets, St. Francis Church, and the Dutch Palace. Enjoy a walk along the waterfront and experience the vibrant art and café culture.\",\n    \"images\": [\n      \"package/itinerary_images/puri.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Take a scenic drive to the serene river and backwater area. Enjoy a peaceful boat cruise through the coconut-lined canals, witnessing local life and lush greenery along the banks.\",\n    \"images\": [\n      \"package/itinerary_images/puri.png\"\n    ]\n  },\n  {\n    \"day\": \"4\",\n    \"description\": \"After breakfast, check out from the hotel and proceed for departure. Take back beautiful memories of your Kerala journey.\",\n    \"images\": []\n  }\n]\n', '[{\"condition\":null,\"refund\":null}]', '[\"Adhar Card\"]', '[\"Breakfast\",\"Dinner\",\"Daily transport\"]', '[\"Air ticket\"]', 'Inactive', '2025-08-30 07:31:28', '2025-10-07 06:56:21', NULL),
(19, 1, NULL, NULL, 'Switzerland', 'Switzerland', 4, 'Switzerland', 'package/cover_photos/swizarland.png', 100, 3, 50000, 45000, 40000, 0, '2025-10-01', '2025-10-31', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrival and local sightseeing. Check in to your hotel and spend the day exploring nearby attractions, local markets, and enjoying regional cuisine.\",\n    \"images\": [\n      \"package/itinerary_images/swizarland.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"After breakfast, head out for a full-day excursion. Visit major landmarks, enjoy scenic views, and take part in optional adventure or cultural activities.\",\n    \"images\": [\n      \"package/itinerary_images/swizarland.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Spend your final morning at leisure before check-out. Depending on your departure time, enjoy some last-minute shopping or a relaxed walk before heading back.\",\n    \"images\": [\n      \"package/itinerary_images/swizarland.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"10\",\"refund\":\"50\"},{\"condition\":\"5\",\"refund\":\"70\"},{\"condition\":\"3\",\"refund\":\"90\"}]', '[\"Adhar Card\",\"Pan Card\",\"Passport\",\"Photos\"]', '[\"Air ticket\",\"Breakfast\",\"Dinner\",\"Daily transport\"]', '[\"Air ticket\",\"Breakfast\",\"Dinner\",\"Daily transport\"]', 'Inactive', '2025-09-01 02:54:16', '2025-12-09 02:38:07', NULL),
(20, 1, NULL, NULL, 'Your Switzerland', 'Switzerland', 4, 'Your Switzerland', 'package/cover_photos/swizarland.png', NULL, 0, 70000, 65000, 60000, 1, NULL, '2025-10-31', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrival at destination, airport pickup, and hotel check-in. Relax and explore nearby attractions at your own pace.\",\n    \"images\": [\"package/itinerary_images/swizarland.png\"]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Start your first city tour — visit popular landmarks, local markets, and cultural centers. Enjoy the evening at leisure.\",\n    \"images\": [\"package/itinerary_images/swizarland.png\"]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Take a scenic drive to nearby attractions. Experience the region’s history, nature, and local cuisine.\",\n    \"images\": [\"package/itinerary_images/swizarland.png\"]\n  },\n  {\n    \"day\": \"4\",\n    \"description\": \"Full-day sightseeing — explore museums, temples, and local art galleries. Enjoy a traditional dinner experience.\",\n    \"images\": [\"package/itinerary_images/swizarland.png\"]\n  },\n  {\n    \"day\": \"5\",\n    \"description\": \"Head out for an outdoor adventure such as hiking, boating, or wildlife spotting. Return by evening and relax.\",\n    \"images\": [\"package/itinerary_images/swizarland.png\"]\n  },\n  {\n    \"day\": \"6\",\n    \"description\": \"Travel to the next city or town on your route. Visit attractions en route and enjoy beautiful landscapes.\",\n    \"images\": [\"package/itinerary_images/swizarland.png\"]\n  },\n  {\n    \"day\": \"7\",\n    \"description\": \"Morning visit to heritage sites and local eateries. Spend the afternoon shopping or exploring street food.\",\n    \"images\": [\"package/itinerary_images/swizarland.png\"]\n  },\n  {\n    \"day\": \"8\",\n    \"description\": \"Enjoy a cultural experience — attend a folk performance or local festival if available.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"9\",\n    \"description\": \"Day trip to a nearby hill station or coastal area. Capture scenic photos and unwind in nature.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"10\",\n    \"description\": \"Relaxed morning followed by a city tour — visit markets, gardens, and historical monuments.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"11\",\n    \"description\": \"Travel to your next destination. Stop for sightseeing along the way and experience rural charm.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"12\",\n    \"description\": \"Explore top attractions of the new city — palaces, forts, or museums depending on location.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"13\",\n    \"description\": \"Adventure day — try local sports, a boat ride, or explore hidden gems away from the tourist crowd.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"14\",\n    \"description\": \"A relaxed day at leisure. Enjoy spa, shopping, or local street walks.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"15\",\n    \"description\": \"Check out scenic spots nearby — waterfalls, viewpoints, or gardens. Return by evening.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"16\",\n    \"description\": \"Travel day — move toward the next region of your journey and settle in at your new accommodation.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"17\",\n    \"description\": \"Morning sightseeing and local food tasting. Spend the evening enjoying cultural shows or a sunset view.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"18\",\n    \"description\": \"Excursion to a historical or religious site. Learn about local traditions and craftsmanship.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"19\",\n    \"description\": \"Take a nature trail or village tour to understand local life and customs.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"20\",\n    \"description\": \"Enjoy the local cuisine with a food tour. Try authentic regional dishes and sweets.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"21\",\n    \"description\": \"Optional activities — shopping, relaxation, or exploring remaining attractions.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"22\",\n    \"description\": \"Day trip to a nearby location for scenic photography and leisure exploration.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"23\",\n    \"description\": \"Cultural immersion day — interact with locals, visit craft centers, or enjoy a local festival.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"24\",\n    \"description\": \"Spend the day exploring nature parks or relaxing by the riverside or beach.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"25\",\n    \"description\": \"Visit a local farm, wildlife sanctuary, or traditional village for an authentic experience.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"26\",\n    \"description\": \"Take time to relax and reflect on your journey. Enjoy leisure activities and fine dining.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"27\",\n    \"description\": \"Last full sightseeing day — cover any remaining must-visit attractions.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"28\",\n    \"description\": \"Begin your return journey. Spend time packing and relaxing before departure.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"29\",\n    \"description\": \"Travel day — board your return flight or train back home.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"30\",\n    \"description\": \"Arrive back home safely with cherished memories from your 30-day journey.\",\n    \"images\": []\n  }\n]\n', '[{\"condition\":\"10\",\"refund\":\"50\"},{\"condition\":\"5\",\"refund\":\"30\"},{\"condition\":\"3\",\"refund\":\"10\"}]', '[\"Adhar Card\",\"Pan Card\",\"Passport\",\"Photos\"]', '[\"Air ticket\",\"Breakfast\",\"Dinner\",\"Daily transport\"]', '[\"Air ticket\",\"Breakfast\",\"Dinner\",\"Daily transport\"]', 'Inactive', '2025-09-01 03:04:33', '2025-12-09 02:38:07', NULL),
(21, 13, NULL, NULL, 'Puri ki maza', 'Puri', 3, 'Puri ki maza', 'package/cover_photos/puri2.png', 20, 1, 10000, 9000, 7000, 0, '2025-09-08', '2025-09-22', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrival at your destination. Settle in at the hotel and relax after your journey. Evening at leisure to explore nearby surroundings.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"City sightseeing and introduction tour. Visit iconic landmarks and popular local attractions to get a feel of the destination.\",\n    \"images\": [\n      \"package/itinerary_images/puri2.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Explore cultural heritage sites and museums. Learn about the history and traditions of the region.\",\n    \"images\": [\n      \"package/itinerary_images/puri2.png\"\n    ]\n  },\n  {\n    \"day\": \"4\",\n    \"description\": \"Nature and scenic day. Enjoy parks, gardens, or a local natural attraction with photo opportunities and leisure time.\",\n    \"images\": [\n      \"package/itinerary_images/puri2.png\"\n    ]\n  },\n  {\n    \"day\": \"5\",\n    \"description\": \"Adventure and activity day. Engage in a local experience, outdoor sports, or a guided tour to explore hidden gems.\",\n    \"images\": [\n      \"package/itinerary_images/puri2.png\"\n    ]\n  },\n  {\n    \"day\": \"6\",\n    \"description\": \"Relaxation and shopping. Spend the day visiting local markets, boutiques, or enjoying leisure activities at your own pace.\",\n    \"images\": [\n      \"package/itinerary_images/puri2.png\"\n    ]\n  },\n  {\n    \"day\": \"7\",\n    \"description\": \"Departure day. Check out from the hotel and head to the airport or train station with wonderful memories of your trip.\",\n    \"images\": [\n      \"package/itinerary_images/puri2.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"7\",\"refund\":\"80\"},{\"condition\":\"3\",\"refund\":\"30\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Dinner\",\"Daily transport\"]', '[\"Dinner\",\"Breakfast\"]', 'Inactive', '2025-09-01 06:02:06', '2025-10-07 06:56:21', NULL),
(22, 13, 14, NULL, 'Singapore holiday', 'Singapore1', 5, 'Singapore holiday', 'package/cover_photos/singapore2.png', NULL, 0, 100000, 90000, 20000, 1, NULL, '2025-09-26', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrive at your destination and check into your hotel. Spend some time unwinding after your journey, explore nearby attractions, and enjoy a relaxing evening sampling local cuisine before resting overnight.\",\n    \"images\": [\n      \"package/itinerary_images/singapore2.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Start your day with a hearty breakfast and head out for sightseeing. Discover popular landmarks, take in scenic views, and experience the local culture. Return to your hotel in the evening to relax and prepare for the next day\'s adventures.\",\n    \"images\": [\n      \"package/itinerary_images/singapore2.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"1\",\"refund\":\"50\"},{\"condition\":\"2\",\"refund\":\"70\"}]', '[\"Adhar Card\",\"Pan Card\",\"Passport\",\"Photos\"]', '[\"Air ticket\",\"Breakfast\",\"Dinner\",\"Daily transport\"]', '[]', 'Inactive', '2025-09-01 06:40:15', '2025-10-07 06:56:21', NULL),
(23, 13, 14, 2, 'Special Singapore', 'Singapore1', 5, 'Special Singapore', 'package/cover_photos/singapore3.png', 2, 2, 40000, 35000, 30000, 0, '2025-09-10', '2025-09-30', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Welcome to your destination! Upon arrival, check in to your hotel and take some time to unwind. Later, explore nearby attractions or enjoy a leisurely evening before resting for the night.\",\n    \"images\": [\n      \"package/itinerary_images/singapore3.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"3\",\"refund\":\"80\"},{\"condition\":\"1\",\"refund\":\"10\"}]', '[\"Adhar Card\"]', '[\"Air ticket\"]', '[\"Breakfast\"]', 'Inactive', '2025-09-01 06:47:24', '2025-10-07 06:56:21', NULL),
(24, 13, 14, 2, 'Singapore Special', 'Singapore1', 5, 'Singapore Special', 'package/cover_photos/singapore4.png', 5, 0, 80000, 10000, 9000, 0, '2025-09-23', '2025-09-30', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrive at your destination and complete your hotel check-in. Take some time to rest and freshen up after your journey. In the evening, explore nearby attractions or enjoy a relaxing stroll before unwinding for the night.\",\n    \"images\": [\n      \"package/itinerary_images/singapore4.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"7\",\"refund\":\"10\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[]', '[]', 'Inactive', '2025-09-01 07:34:48', '2025-10-07 06:56:21', NULL),
(25, 13, NULL, 2, 'Singapore special Tour', 'Singapore1', 5, 'Singapore special Tour', 'package/cover_photos/singapore.png', 10, 2, 150000, 145000, 30000, 0, '2025-09-02', '2025-09-29', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrive at your destination and check in to your hotel. Take some time to relax after your journey, then explore nearby attractions or enjoy a leisurely evening. Conclude the day with a delightful dinner and overnight stay.\",\n    \"images\": [\n      \"package/itinerary_images/singapore.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Begin your day with a delicious breakfast before embarking on a sightseeing adventure. Visit prominent landmarks, take in the scenic beauty, and immerse yourself in the local culture. Spend the evening at your own pace, either exploring further or relaxing at your hotel.\",\n    \"images\": [\n      \"package/itinerary_images/singapore.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"2\",\"refund\":\"20\"}]', '[\"Adhar Card\",\"Pan Card\",\"Passport\"]', '[\"Air ticket\",\"Breakfast\",\"Dinner\",\"Daily transport\"]', '[]', 'Inactive', '2025-09-01 07:35:45', '2025-10-07 06:56:21', NULL),
(26, 13, 14, NULL, 'Kedarnath baba dham', 'Kedarnath', 7, 'Kedarnath baba dham', 'package/cover_photos/kedarnath.png', 30, 2, 40000, 20000, 15000, 0, '2025-09-15', '2025-09-30', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Welcome to your destination! Upon arrival, check in to your hotel and take some time to relax. Later, explore nearby attractions or enjoy a peaceful walk in the local area. End the day with a delightful dinner and an overnight stay.\",\n    \"images\": [\n      \"package/itinerary_images/kedarnath.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"5\",\"refund\":\"40\"}]', '[\"Adhar Card\",\"Pan Card\",\"Passport\",\"Photos\"]', '[\"Air ticket\",\"Breakfast\"]', '[\"Daily transport\",\"Dinner\"]', 'Inactive', '2025-09-01 08:34:28', '2025-10-07 06:56:21', NULL),
(27, 1, NULL, NULL, 'Manali', 'Manali', 2, 'Manali', 'package/cover_photos/manali2.png', 5, 0, 3000, 2500, 2000, 0, '2025-09-10', '2025-09-15', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrive at your destination and check in to your hotel. Take some time to relax after your journey, then step out to explore nearby attractions or enjoy a quiet evening at leisure. End the day with a welcome dinner and overnight stay.\",\n    \"images\": [\n      \"package/itinerary_images/manali2.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"After breakfast, begin your sightseeing adventure. Visit popular landmarks and local highlights, capturing memorable moments along the way. In the evening, enjoy a cultural experience or unwind at your accommodation.\",\n    \"images\": [\n      \"package/itinerary_images/manali2.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Start your day with a delicious breakfast and continue exploring scenic viewpoints and historical sites. Spend the afternoon at leisure — shop for souvenirs or relax at a nearby café before returning to your hotel.\",\n    \"images\": [\n      \"package/itinerary_images/manali2.png\"\n    ]\n  },\n  {\n    \"day\": \"4\",\n    \"description\": \"Embark on a day filled with exploration and local experiences. Discover hidden gems, enjoy nature walks or visit a famous attraction. The evening is free to enjoy local delicacies or take a peaceful stroll.\",\n    \"images\": [\n      \"package/itinerary_images/manali2.png\"\n    ]\n  },\n  {\n    \"day\": \"5\",\n    \"description\": \"Today offers a mix of adventure and relaxation. Visit nearby cultural or natural spots, interact with locals, and enjoy authentic cuisine. Spend the evening reflecting on your journey so far or enjoy hotel amenities.\",\n    \"images\": [\n      \"package/itinerary_images/manali2.png\"\n    ]\n  },\n  {\n    \"day\": \"6\",\n    \"description\": \"Enjoy your final morning with a leisurely breakfast. Depending on your departure schedule, explore a few last-minute attractions or simply relax before checking out. Depart with cherished memories of your wonderful trip.\",\n    \"images\": [\n      \"package/itinerary_images/manali2.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"5\",\"refund\":\"90\"},{\"condition\":\"10\",\"refund\":\"100\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Breakfast\"]', '[\"Air ticket\",\"Dinner\",\"Daily transport\"]', 'Inactive', '2025-09-02 00:59:57', '2025-10-07 06:56:21', NULL),
(28, 1, NULL, NULL, 'Puri', 'Puri', 3, 'Puri', 'package/cover_photos/puri3.png', NULL, 0, 5000, 2500, 1000, 1, NULL, '2025-10-31', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Welcome to your destination! After checking in at your hotel, take some time to relax and refresh. Later, head out to explore nearby attractions or enjoy a scenic walk. End the day with a comfortable stay and a delicious dinner.\",\n    \"images\": [\n      \"package/itinerary_images/puri3.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Begin your day with a hearty breakfast and set out for an exciting sightseeing experience. Visit top attractions, immerse yourself in local culture, and capture memorable moments before returning to your hotel for a relaxing evening.\",\n    \"images\": [\n      \"package/itinerary_images/puri3.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"5\",\"refund\":\"80\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Breakfast\"]', '[\"Dinner\",\"Daily transport\",\"Air ticket\"]', 'Inactive', '2025-09-02 01:10:49', '2025-12-09 02:38:07', NULL),
(29, 1, NULL, 2, 'Singapore', 'Singapore1', 5, 'Singapore', 'package/cover_photos/singapore3.png', 5, 0, 6000, 5500, 3500, 0, '2025-09-25', '2025-09-27', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrive at your destination and settle into your hotel. Take some time to relax after your journey, then head out to explore nearby attractions or enjoy a peaceful evening walk. End the day with a delicious local dinner.\",\n    \"images\": [\n      \"package/itinerary_images/singapore3.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Start your day with a hearty breakfast and embark on a sightseeing tour. Visit key attractions, experience the local culture, and take memorable photos. Return to your hotel in the evening to unwind and relax.\",\n    \"images\": [\n      \"package/itinerary_images/singapore3.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Enjoy a leisurely morning with free time to explore on your own or do some shopping. Later, check out and depart with wonderful memories of your trip and experiences.\",\n    \"images\": [\n      \"package/itinerary_images/singapore3.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"5\",\"refund\":\"90\"}]', '[\"Adhar Card\"]', '[\"Air ticket\"]', '[\"Breakfast\"]', 'Inactive', '2025-09-02 01:26:15', '2025-10-07 06:56:21', NULL),
(30, 1, NULL, NULL, 'Jammu and Kashmir', 'Jammu and Kashmir', 1, 'Jammu and Kashmir', 'package/cover_photos/jambu.png', 5, 1, 3000, 2800, 2000, 0, '2025-10-28', '2025-10-30', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrive at your destination and check in to your hotel. Take some time to rest after your journey and explore nearby attractions in the evening. Enjoy a relaxing dinner and prepare for the adventures ahead.\",\n    \"images\": [\n      \"package/itinerary_images/jambu.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Begin your day with breakfast before heading out for a sightseeing tour. Visit major landmarks, enjoy scenic spots, and immerse yourself in local culture. Spend the evening relaxing or exploring on your own.\",\n    \"images\": [\n      \"package/itinerary_images/jambu.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Enjoy a leisurely morning before checking out. You may visit local markets or relax at your accommodation before departure. Leave with cherished memories and beautiful experiences from your trip.\",\n    \"images\": [\n      \"com.android.providers.media.photopicker/media/1000003087\"\n    ]\n  }\n]\n', '[{\"condition\":\"5\",\"refund\":\"80\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Air ticket\"]', '[\"Breakfast\",\"Dinner\",\"Daily transport\"]', 'Inactive', '2025-09-02 04:39:17', '2025-12-09 02:38:07', NULL),
(31, 1, NULL, NULL, 'Goa', 'Goa', 6, 'Goa', 'package/cover_photos/gao.png', 5, 5, 3000, 2800, 2000, 0, '2025-10-15', '2025-10-17', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrive at your destination and check into your hotel. Take some time to relax and settle in before exploring nearby attractions. Enjoy a pleasant evening stroll and a welcome dinner to start your trip on a great note.\",\n    \"images\": [\n      \"package/itinerary_images/gao.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"After breakfast, set out for a full day of sightseeing. Visit famous landmarks, enjoy panoramic views, and experience the culture of the region. In the evening, return to your hotel for some rest and leisure time.\",\n    \"images\": [\n      \"package/itinerary_images/gao.png\"\n    ]\n  },\n  {\n    \"day\": \"3\",\n    \"description\": \"Spend your final day enjoying a relaxed morning. Explore local markets or nearby attractions before checking out. Depart with wonderful memories and experiences from your trip.\",\n    \"images\": [\n      \"package/itinerary_images/gao.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"5\",\"refund\":\"80\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Air ticket\",\"Dinner\"]', '[\"Breakfast\",\"Daily transport\"]', 'Inactive', '2025-09-02 06:45:32', '2025-12-09 02:38:07', NULL),
(32, 2, NULL, NULL, 'Kolkata to  Manali Tour', 'Manali', 2, 'Kolkata to  Manali Tour', 'package/cover_photos/manli.png', 100, 1, 2000, 1500, 1200, 0, '2025-10-09', '2025-10-10', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Welcome to your destination! Begin your journey with a smooth arrival and hotel check-in. Take some time to relax and explore nearby attractions or enjoy a quiet evening soaking in the local ambiance.\",\n    \"images\": []\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Start your day with a delicious breakfast before heading out for sightseeing and exploration. Visit local landmarks, enjoy scenic views, and capture memorable moments before returning to your stay for the night.\",\n    \"images\": []\n  }\n]\n', '[{\"condition\":\"10\",\"refund\":\"10\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Breakfast\",\"Dinner\"]', '[\"Air ticket\",\"Breakfast\"]', 'Inactive', '2025-10-07 07:43:47', '2025-12-09 02:38:07', NULL),
(33, 1, NULL, NULL, 'Puri package', 'Puri', 3, 'Puri package', 'package/cover_photos/puri.png', NULL, 0, 1000, 1000, 500, 1, NULL, '2026-04-08', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Arrive at your destination and complete the hotel check-in process. Spend some time relaxing before heading out to explore nearby attractions. Capture scenic views and enjoy a warm welcome dinner in the evening.\",\n    \"images\": [\n      \"package/itinerary_images/puri.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"After breakfast, embark on a full-day sightseeing tour. Visit popular landmarks, cultural sites, and local markets. Experience the essence of the destination before returning to your hotel for an overnight stay.\",\n    \"images\": [\n      \"package/itinerary_images/puri.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"1\",\"refund\":\"100\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Air ticket\"]', '[\"Breakfast\",\"Daily transport\",\"Dinner\"]', 'Active', '2025-10-08 02:33:08', '2025-10-08 02:33:08', NULL),
(34, 1, NULL, NULL, 'Durga Puja tour', 'Puri', 3, 'Durga Puja tour', 'package/cover_photos/puri3.png', NULL, 0, 500, 400, 200, 1, NULL, '2025-12-31', '[\n  {\n    \"day\": \"1\",\n    \"description\": \"Welcome to your destination! After arrival and hotel check-in, take some time to relax. Later, explore nearby attractions and enjoy the local atmosphere. In the evening, delight in a traditional dinner and unwind for the night.\",\n    \"images\": [\n      \"package/itinerary_images/puri3.png\"\n    ]\n  },\n  {\n    \"day\": \"2\",\n    \"description\": \"Begin your day with a hearty breakfast before heading out for sightseeing. Visit famous landmarks, scenic spots, and cultural sites. Spend the afternoon exploring local markets or enjoying leisure activities before returning for an overnight stay.\",\n    \"images\": [\n      \"package/itinerary_images/puri3.png\"\n    ]\n  }\n]\n', '[{\"condition\":\"3\",\"refund\":\"100\"},{\"condition\":\"2\",\"refund\":\"90\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Air ticket\",\"Breakfast\"]', '[\"Dinner\",\"Daily transport\"]', 'Active', '2025-10-14 02:54:59', '2025-10-14 02:56:35', NULL),
(35, 1, NULL, NULL, 'Luxury Travel', 'Kedarnath', 7, 'This is luxury travel. \nYou can visit this place.', 'package/cover_photos/UWZJVQIA0Je2tRT21QDSugE5b5eT7bv8aGrsA2Mj.jpg', 100, 13, 5000, 1, 1000, 0, '2026-01-01', '2026-01-05', '[{\"day\":\"1\",\"description\":\"Day 1\",\"images\":[\"package\\/itinerary_images\\/YER62dnxpWc0xN0Bazd8aRDyn1Us9DRTrTlbnU4R.jpg\"]},{\"day\":\"2\",\"description\":\"Day2\",\"images\":[\"package\\/itinerary_images\\/UWO3U6QpqPd1NLisXoE1KOxqLiPwFqJa0cQFV1Su.jpg\"]},{\"day\":\"3\",\"description\":\"Day3\",\"images\":[\"package\\/itinerary_images\\/0fiQ3J3PUow1t60ZFI2H4DTawUhUNT4F0ERUIzR4.jpg\"]},{\"day\":\"4\",\"description\":\"Day4\",\"images\":[\"package\\/itinerary_images\\/NICAAoSNBbbqjc1msZo4uE4uuMHuNdcQ1rsoFZSA.jpg\"]},{\"day\":\"5\",\"description\":\"Day5\",\"images\":[\"package\\/itinerary_images\\/Nl2dVWPrUnAsUfsmnzt1KQv8wDeNGGUI8nXTHbBK.jpg\"]}]', '[{\"condition\":\"7\",\"refund\":\"80\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Air ticket\",\"Breakfast\"]', '[\"Dinner\",\"Daily transport\"]', 'Active', '2025-11-19 01:24:11', '2025-12-13 11:41:50', NULL),
(36, 16, NULL, NULL, 'Expolre the Beauty Of Munnar', 'Goa', 6, 'Munnar package typically covers misty tea gardens, viewpoints (Top Station, Echo Point), waterfalls (Attukal), dams (Mattupetty) and gap road', 'package/cover_photos/05iyr3htkcVsdsg4o35iQztjqqGVDqriu3wMOLNx.jpg', NULL, 0, 15000, 13500, 10000, 1, NULL, '2025-12-21', '[{\"day\":\"1\",\"description\":\"Top station sight seeing\",\"images\":[\"package\\/itinerary_images\\/XhMwtnt24cRFNvL0TdqfFnoFNT1ZjLKo5hWiyPD1.webp\"]},{\"day\":\"2\",\"description\":\"Mattupetti dam\",\"images\":[\"package\\/itinerary_images\\/SF6qXYQhQw9yASf3zdHTBC6tdmoBNqRQQpEh56ye.webp\"]},{\"day\":\"3\",\"description\":\"Gap road sight seeing\",\"images\":[\"package\\/itinerary_images\\/DG2aFz0rPQf7iJ42OB7bx6cRKJZagGi4AKZJhpi6.jpg\"]}]', '[{\"condition\":\"5\",\"refund\":\"10\"}]', '[\"Adhar Card\",\"Passport\"]', '[\"Breakfast\",\"Dinner\",\"Daily transport\"]', '[\"Air ticket\"]', 'Active', '2025-12-15 01:15:58', '2025-12-15 01:41:20', NULL);
INSERT INTO `packages` (`id`, `agent_id`, `sub_agent_id`, `customer_id`, `name`, `location`, `location_id`, `description`, `cover_photo`, `seat_slots`, `booked_slots`, `price`, `discounted_price`, `children_price`, `date_type`, `start_date`, `end_date`, `itinerary`, `refund`, `document`, `package_inclusion`, `package_exclusion`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(37, 16, NULL, NULL, 'Kannur diaries fixed date', 'Jammu and Kashmir', 1, 'Kannnur Trips', 'package/cover_photos/6RwsPcch0sf3Nc27csu7BcD6jQDaUVk1xWTUu97H.jpg', 567, 0, 29999, 1, 1, 0, '2025-12-16', '2025-12-24', '[{\"day\":\"1\",\"description\":\"Day 1 for searching cabs\",\"images\":[\"package\\/itinerary_images\\/UTa2W08W2C38dv2Tjj8bAX5sWShUxnObjQK3oRnQ.jpg\",\"package\\/itinerary_images\\/0XXyCLmNB4NFA6aTueygamBeEFGFnBVWeSGSRhG6.jpg\",\"package\\/itinerary_images\\/3MbmfkBhzQ9AWEng40QYfi6gXKvXIng9SeTpH5CN.jpg\"]},{\"day\":\"2\",\"description\":\"Sightseeing\",\"images\":[\"package\\/itinerary_images\\/ZifEbXOJHLOy4NA9gsCt5FmgfnbBYxaS9Mc1rk16.jpg\"]},{\"day\":\"3\",\"description\":\"Return\",\"images\":[\"package\\/itinerary_images\\/Mf1iV3RmS5oHmBW9F7f0vjfNAr73oJhYJFHCxCsS.jpg\"]}]', '[{\"condition\":\"8\",\"refund\":\"100\"}]', '[\"Adhar Card\",\"Pan Card\",\"Passport\",\"Photos\"]', '[\"Daily transport\",\"Breakfast\",\"Dinner\"]', '[\"Air ticket\"]', 'Active', '2025-12-15 02:00:44', '2025-12-15 02:07:04', NULL),
(38, 16, NULL, NULL, 'Kanur custom', 'Jammu and Kashmir', 1, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic\n typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum', 'package/cover_photos/AbbbNafQREvW6GjD1XCD0TH6pJeandJveq2uJUju.jpg', NULL, 0, 1, 1, 1, 1, NULL, '2025-12-31', '[{\"day\":\"1\",\"description\":\"Test\",\"images\":[\"package\\/itinerary_images\\/d5RaWe90HeHiHQaJ2hyZXLmA0tl68yaV1Zemg85Z.jpg\"]}]', '[{\"condition\":\"null\",\"refund\":\"null\"}]', '[\"Adhar Card\"]', '[\"Dinner\"]', '[\"Air ticket\"]', 'Active', '2025-12-15 06:08:05', '2025-12-15 06:55:37', NULL),
(39, 16, NULL, NULL, 'Test', 'Switzerland', 4, 'Test', 'package/cover_photos/uR7gsFyErGoxts1k54XGLEkePsTdp8hZ1Vif4zog.jpg', 200, 0, 10000, 1, 1000, 0, '2025-12-15', '2025-12-16', '[{\"day\":\"1\",\"description\":\"Test\",\"images\":[\"package\\/itinerary_images\\/hSbAJ9o9y35K8iSolxtZkPilj5WpzAnC17Rj5f0k.jpg\"]}]', '[{\"condition\":\"null\",\"refund\":\"null\"}]', '[]', '[\"Dinner\"]', '[\"Air ticket\"]', 'Active', '2025-12-15 09:30:18', '2025-12-15 12:25:50', NULL),
(40, 24, NULL, NULL, 'Test Kannur fixed dates', 'Kerala', 11, 'Test description', 'package/cover_photos/qJuDHcawcE7mKMg0EFtIfmUDpnvwM4JljUZY7VTL.jpg', 2, 0, 1, 1, 1, 0, '2025-12-18', '2025-12-31', '[{\"day\":\"1\",\"description\":\"Test\",\"images\":[\"package\\/itinerary_images\\/nhC14Xyl8N8ZZf45HdfOR4OgrxQhmGPeiKFNvAT3.jpg\"]}]', '[{\"condition\":null,\"refund\":null}]', '[\"Adhar Card\"]', '[\"Breakfast\"]', '[\"Air ticket\"]', 'Active', '2025-12-17 05:30:53', '2025-12-17 05:30:53', NULL),
(41, 24, NULL, NULL, 'Test manali Custom', 'Manali', 2, 'Test de', 'package/cover_photos/Ys8LKUGMCtU0GU2RWKUWN27TPdkF1xVSXXFXiD7B.jpg', NULL, 0, 1, 1, 1, 1, NULL, '2025-12-22', '[{\"day\":\"1\",\"description\":\"Test\",\"images\":[\"package\\/itinerary_images\\/TSlsRhqlLkqsHnbYANYULq6Klbk9V0FzLPz8ROiY.jpg\"]}]', '[{\"condition\":null,\"refund\":null}]', '[\"Adhar Card\"]', '[\"Air ticket\"]', '[\"Breakfast\"]', 'Active', '2025-12-17 05:39:20', '2025-12-17 05:39:20', NULL),
(42, 1, NULL, NULL, 'Package for all56', 'Gujarat', 10, 'This is the package you can send me', 'package/cover_photos/NmBUm8D8yOf40hgwIyOS9vwI8AlcrsMsRSyajKAf.jpg', 100, 0, 5, 2, 1, 0, '2026-01-01', '2026-01-03', '[{\"day\":\"1\",\"description\":\"Day 1\",\"images\":[\"package\\/itinerary_images\\/Ff3QRqEiz20v5NbBWVQ7XVhUznPMw2q862MWkdyZ.jpg\"]},{\"day\":\"2\",\"description\":\"Day 2\",\"images\":[\"package\\/itinerary_images\\/izrfllspRqyDqwBaq0eXanS5tMvIQzNQh1Ml22lt.jpg\"]},{\"day\":\"3\",\"description\":\"Day 3\",\"images\":[\"package\\/itinerary_images\\/SZmx81bHWqWuNVKy7mOmiInr10wd1vSqOmnBfqo1.jpg\"]}]', '[{\"condition\":\"5\",\"refund\":\"90\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Breakfast\"]', '[\"Air ticket\",\"Dinner\",\"Daily transport\"]', 'Active', '2025-12-18 07:16:33', '2025-12-26 01:07:59', NULL),
(43, 3, NULL, NULL, '2-day trip to Kashmir', 'Jammu and Kashmir', 1, 'A 2-day trip to Kashmir is best spent exploring the highlights of Srinagar with a day trip to either Gulmarg or Pahalgam. The itinerary below focuses on a mix of natural beauty, cultural sites, and local experiences.', 'package/cover_photos/tsO2yKfFeUmSstO1GbWjDGlHIRDZ4t3q4Ghby5BD.jpg', 10, 1, 2, 1, 1, 0, '2026-01-01', '2026-01-02', '[{\"day\":\"1\",\"description\":\"Day 1: Srinagar\'s Lakes and Gardens\\nMorning: Arrival and Dal Lake\\nArrive at Srinagar Airport (SXR). Prepaid taxis are available to the city center or Dal Lake area (approx. \\u20b9400-\\u20b9600). Check into your accommodation, preferably a traditional houseboat on Dal Lake or Nigeen Lake for a unique experience.\\nTake a relaxing Shikara ride on the serene Dal Lake, exploring its intricate waterways, floating gardens, and the famous Char Chinar island.\\nAfternoon: Mughal Gardens and Temple\\nAfter lunch, visit the iconic Mughal Gardens located along the lake\'s eastern bank:\\nChashme Shahi (Royal Spring): Known for its natural spring water and peaceful ambiance.\\nNishat Bagh (Garden of Joy): A beautiful 12-terraced garden with the Zabarwan Mountains as its backdrop.\\nShalimar Bagh (Garden of Love): The largest of the Mughal gardens, built by Emperor Jahangir for his wife Nur Jahan.\\nThen, head to the Shankaracharya Temple, perched on a hilltop, offering panoramic views of Srinagar city and Dal Lake.\\nEvening: Local Market and Dinner\\nExplore the bustling Lal Chowk Market for local shopping, including Kashmiri handicrafts, pashmina shawls, and saffron. Conclude your day with a traditional Kashmiri Wazwan dinner, a multi-course feast featuring dishes like Rogan Josh and Gushtaba.\",\"images\":[\"package\\/itinerary_images\\/9zUrXaK8SVBhoc7mkCjv7sjlsrinDAuGfhfQ5414.jpg\"]},{\"day\":\"2\",\"description\":\"Day 2: Day Trip to Gulmarg or Pahalgam \\nChoose one of these two destinations for your second day, as fitting both in one day is rushed:\\nOption A: Gulmarg (Meadow of Flowers)\\nDrive to Gulmarg (approx. 1.5-2 hours from Srinagar). Once there, take the famous Gondola ride, one of the highest cable cars in the world, to Kongdoori and Apharwat Peak for breathtaking views of the Himalayas. In winter, you can enjoy skiing or snowboarding, while in summer, you can explore the high-altitude golf course or take a nature walk. Return to Srinagar by evening for your departure or overnight stay.\\nOption B: Pahalgam (Valley of Shepherds)\\nDrive to Pahalgam (approx. 2.5-3 hours from Srinagar), a scenic town known for the Lidder River and lush greenery. Explore the beautiful Betaab Valley and Aru Valley (reachable by a local union taxi). You can also enjoy pony rides or simply relax by the river, soaking in the pristine natural beauty. Return to Srinagar by evening for your departure or overnight stay.\",\"images\":[\"package\\/itinerary_images\\/GF2eGkY3AasR7CdD4e4tvhDHiwgHjuX00yulkvDV.jpg\"]}]', '[{\"condition\":null,\"refund\":null}]', '[\"Adhar Card\"]', '[\"Dinner\",\"Daily transport\",\"Breakfast\"]', '[\"Air ticket\"]', 'Active', '2025-12-18 07:42:06', '2025-12-18 07:43:57', NULL),
(44, 3, NULL, NULL, 'Kochi Custom', 'Kerala', 11, 'Sample', 'package/cover_photos/8zIxlqfLYKoWiixmcsrd57DILF2xMgg08OVg0WGt.jpg', NULL, 17, 1, 1, 1, 1, NULL, '2025-12-31', '[{\"day\":\"1\",\"description\":\"Test\",\"images\":[\"package\\/itinerary_images\\/Y8UVr0QndSOjAZQArcr9JvabSoe6Fh7xwwPUU7Oe.jpg\"]}]', '[{\"condition\":null,\"refund\":null}]', '[]', '[]', '[]', 'Active', '2025-12-18 10:47:32', '2025-12-19 03:51:19', NULL),
(45, 3, NULL, NULL, 'Check refund Test', 'Jammu and Kashmir', 1, 'Test', 'package/cover_photos/XFfOBOieLdrw1LkE5iyO7dX5qV2CTsff5CEJf16e.jpg', 1, 1, 1, 1, 1, 0, '2025-12-18', '2025-12-19', '[{\"day\":\"1\",\"description\":\"Test\",\"images\":[\"package\\/itinerary_images\\/JKrlwByjxdeLC0y4vacl30b9bZ0DpZbWdFDdhg38.jpg\"]}]', '[{\"condition\":null,\"refund\":null}]', '[\"Adhar Card\"]', '[\"Dinner\"]', '[\"Air ticket\"]', 'Active', '2025-12-18 10:58:18', '2025-12-18 11:04:43', NULL),
(46, 3, NULL, NULL, 'Test package with refund policy custom user side cancel', 'Jammu and Kashmir', 1, 'Test', 'package/cover_photos/Zj1kbFUvKaw2aw60KdQFb6iTlV4CFZEXDFuaPQPU.jpg', NULL, 1, 21, 1, 1, 1, NULL, '2025-12-19', '[{\"day\":\"1\",\"description\":\"Test\",\"images\":[\"package\\/itinerary_images\\/d6bkQ1mZdmYKIbzHjwRKdnU0W7vyvkthTFFxwpLH.jpg\"]}]', '[{\"condition\":\"1\",\"refund\":\"100\"}]', '[\"Adhar Card\"]', '[\"Air ticket\"]', '[\"Breakfast\"]', 'Active', '2025-12-18 11:04:25', '2025-12-19 03:53:03', NULL),
(47, 3, NULL, NULL, 'Test package to test Quotes', 'Jammu and Kashmir', 1, 'Test', 'package/cover_photos/n4Aaeeqm8BrNvem0QmIJVihR6kByOibWdly1gJ0g.jpg', 1000, 0, 1, 1, 1, 0, '2025-12-18', '2025-12-24', '[{\"day\":\"8\",\"description\":\"Test\",\"images\":[\"package\\/itinerary_images\\/AF1ikAwhpb0J4vUMbuqYkwJbRU4ruuwrd6HWDtXz.jpg\"]}]', '[{\"condition\":\"1\",\"refund\":\"100\"}]', '[\"Adhar Card\"]', '[\"Air ticket\"]', '[\"Breakfast\",\"Dinner\"]', 'Active', '2025-12-18 13:03:27', '2025-12-18 13:03:27', NULL),
(48, 1, NULL, NULL, 'Kashmir', 'Jammu and Kashmir', 1, 'Kashmir Kashmir Kashmir Kashmir Kashmir Kashmir', 'package/cover_photos/2xlyWiD4PNfmhSal1vq0v1BhL7FqJnoWWnNLnpqe.jpg', NULL, 0, 1, 1, 1, 1, NULL, '2026-01-31', '[{\"day\":\"1\",\"description\":\"Day 1\",\"images\":[\"package\\/itinerary_images\\/95RJ6iaQfoAmwB3rp5vtBq9Ui47yJlwGI03S9GRE.jpg\"]}]', '[{\"condition\":\"5\",\"refund\":\"90\"}]', '[\"Adhar Card\",\"Pan Card\"]', '[\"Dinner\"]', '[\"Air ticket\",\"Breakfast\",\"Daily transport\"]', 'Active', '2025-12-27 08:27:06', '2025-12-27 08:27:06', NULL);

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
-- Table structure for table `payment_accounts`
--

CREATE TABLE `payment_accounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `agent_id` bigint(20) UNSIGNED NOT NULL,
  `agent_name` varchar(255) DEFAULT NULL,
  `bank_account_no` varchar(255) DEFAULT NULL,
  `ifsc_code` varchar(255) DEFAULT NULL,
  `bank_name` varchar(255) DEFAULT NULL,
  `branch_name` varchar(255) DEFAULT NULL,
  `account_holder_name` varchar(255) DEFAULT NULL,
  `account_type` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone_no` varchar(255) DEFAULT NULL,
  `street` varchar(255) DEFAULT NULL,
  `street2` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `pincode` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `business_type` varchar(50) DEFAULT NULL,
  `pan` varchar(255) DEFAULT NULL,
  `gst` varchar(255) DEFAULT NULL,
  `aadhar` varchar(30) DEFAULT NULL,
  `contactId` varchar(255) DEFAULT NULL,
  `fundAccountId` varchar(255) DEFAULT NULL,
  `razorpayStkHldAccountId` varchar(100) DEFAULT NULL,
  `razorpayProductRouteId` varchar(100) DEFAULT NULL,
  `razorpayAccountId` varchar(255) DEFAULT NULL,
  `kyc_verified` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_accounts`
--

INSERT INTO `payment_accounts` (`id`, `agent_id`, `agent_name`, `bank_account_no`, `ifsc_code`, `bank_name`, `branch_name`, `account_holder_name`, `account_type`, `email`, `phone_no`, `street`, `street2`, `state`, `city`, `pincode`, `country`, `business_type`, `pan`, `gst`, `aadhar`, `contactId`, `fundAccountId`, `razorpayStkHldAccountId`, `razorpayProductRouteId`, `razorpayAccountId`, `kyc_verified`, `created_at`, `updated_at`) VALUES
(1, 4, 'Travel agency', '12345678912345', 'UTIB0000159', NULL, NULL, NULL, NULL, 'test@test.com', '8086832232', 'Kannur', 'Second street', 'Kerala', 'Kannur', '670631', 'IN', NULL, 'BCPPJ7308J', '32AABCP3805G1ZZ', NULL, 'cont_QnYC105qENmrXg', 'fa_QnYDJPKd0KKckm', NULL, NULL, 'acc_QnYDKB3u74eGpd', 1, '2025-06-30 15:40:08', '2025-10-07 09:08:39'),
(4, 8, 'Tour fvue', '1238565851235967845', 'UTIB0000081', NULL, NULL, NULL, NULL, 'Jdevpp@gmail.com', '8086832235', 'Kochi', 'Second', 'Kerala', 'Kannur', '670632', 'IO', NULL, 'BCPPJ7307K', '32AACCO2432K1ZQ', NULL, 'cont_RAiho7vrxcY2VI', 'fa_RAj3XHbisj2fYy', NULL, NULL, 'acc_RAj3XtZR0yDZkx', 1, '2025-08-28 05:13:33', '2025-10-07 09:08:40'),
(5, 2, 'Subhabrata Paul', '112233445566', 'UTIB0000159', NULL, NULL, NULL, NULL, 'email@gmail.com', '3366998855', 'Saltlake', 'Bengal', 'West Bengal', 'Kolkata', '998877', 'IO', NULL, 'BCPPK8987J', '32AABCP3805H1ZZ', NULL, 'cont_RB94B8zuj91HBP', 'fa_RB94Bq7mMDx253', NULL, NULL, 'acc_RB94aqXXnqDzlQ', 1, '2025-08-29 06:40:34', '2025-10-07 09:08:41'),
(6, 13, 'Coders Mind', '78653285613', 'SBIN0000212', NULL, NULL, NULL, NULL, 'ayan.mukherjee@thecodersmind.com', '8420215642', 'Saltlake, sector V', '1234', 'West Bengal', 'Kolkata', '700036', 'IO', NULL, 'BCPPK8986J', '32AABCP8016H1ZZ', NULL, 'cont_RCJkT2T7XSMHwA', 'fa_RCJmBHQZZfzhLs', NULL, NULL, 'acc_RCJmBohsacF4ZB', 1, '2025-09-01 05:47:47', '2025-10-07 09:08:41'),
(14, 16, 'Occudiz', '915020065070036', 'UTIB0000159', NULL, NULL, NULL, NULL, 'vaishak.parambil@occudiz.in', '9656677886', 'CW/35/3773/Arat road', 'Ground floor,Zuhara arcade', 'Kerala', 'Kannur', '670001', 'IN', 'other', 'DCMPP7376B', NULL, NULL, 'cont_RoEKuPKgMAMJF2', 'fa_RoEMTLCNoKG0QF', 'sth_Rrn1tyUBWpROYp', 'acc_prd_Rrn1vqvwMjma5w', 'acc_Rrn1Sr6kheXUQK', 0, '2025-12-15 01:03:53', '2025-12-15 01:03:53'),
(15, 24, 'Group IN', '915020065070036', 'UTIB0000159', NULL, NULL, NULL, NULL, 'vaishakkrishna243@gmail.com', '8590218523', 'CW/32/3773/A, ground floor', 'Zuhara arcade, arat road', 'Kerala', 'Kannur', '670001', 'IN', 'individual', 'DCMPP7376B', '32AACCO2432K1ZQ', NULL, 'cont_RseKtM2HSv50wo', 'fa_RseKu3hj6ktLSV', 'sth_RseKy5ExBPRAUY', 'acc_prd_RseKzxIe9H0BkJ', 'acc_RseKuk1V7tTpnE', 0, '2025-12-17 05:12:41', '2025-12-27 03:34:33'),
(17, 3, 'Occudiz Tech Private Limited', '915020065070036', 'UTIB0000159', NULL, NULL, NULL, NULL, 'info@occudiz.in', '8086832232', 'Malappattam', 'Puthiyapurayil', 'Kerala', 'Kannur', '670631', 'IN', 'private_limited', 'BCPPJ7308J', '32AACCO2432K1ZQ', NULL, 'cont_Rt33gq8pyZifcX', 'fa_Rt33hTzWc4MumJ', 'sth_Rt33liI3bq3MBI', 'acc_prd_Rt33nIPtqttiOR', 'acc_Rt33i8ZonVLghf', 1, '2025-12-18 05:23:44', '2025-12-27 03:34:33'),
(19, 1, 'Occudiz Tech Private Limited', '915020065070036', 'UTIB0000159', NULL, NULL, NULL, NULL, 'vaishak.parambilhalder5@occudiz.in', '9656677886', 'CW-35-3773/A, Ground floor', 'Zuhara arcade, Arat road', 'Kerala', 'Kannur', '670001', 'IN', 'private_limited', 'ANJPH6480P', NULL, NULL, 'cont_RwDBRKliZLDzLW', 'fa_RwDBS0ZYiW1jLX', 'sth_RwDBWIUF9sNsyl', 'acc_prd_RwDBXuLRERBinl', 'acc_RwDBSdBbCHPgdG', 1, '2025-12-26 05:15:01', '2025-12-27 03:22:53');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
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
(1, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '8a007c9b4807f560e366e574fc08914fd2ecbc86cc02a9cb15542c7856f56155', '[\"*\"]', '2025-06-27 07:29:50', NULL, '2025-06-27 05:53:17', '2025-06-27 07:29:50'),
(2, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '5b4d6f4428cb918791422725178874ebf632307764e7b4e2b38eef8b61fadf9d', '[\"*\"]', '2025-07-02 05:24:06', NULL, '2025-06-27 06:00:55', '2025-07-02 05:24:06'),
(3, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'c97c4f7f8f41fcf6e113f755eca587f60fd6669c680ebcd976e0c9c604799b97', '[\"*\"]', '2025-07-04 05:59:22', NULL, '2025-06-27 06:08:02', '2025-07-04 05:59:22'),
(4, 'App\\Models\\Agent', 2, 'Gt-Agent9123096629', '16cff4f7ce9ac325cb4802fc6e005c0a630c8ec000451b4771ff2117621e2823', '[\"*\"]', NULL, NULL, '2025-06-27 07:26:28', '2025-06-27 07:26:28'),
(5, 'App\\Models\\Customer', 2, 'Gt-Customer9123096629', 'efba132b71b933c670f7569fe20dd7144879006a197b41537583fa47982a0233', '[\"*\"]', '2025-06-27 07:29:48', NULL, '2025-06-27 07:27:42', '2025-06-27 07:29:48'),
(6, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '6a9cc3624fcf895319f00ea1e655672fee5dd41fff3e004dcb82cc08e0ef9d79', '[\"*\"]', '2025-07-02 06:46:51', NULL, '2025-06-27 07:39:33', '2025-07-02 06:46:51'),
(7, 'App\\Models\\Customer', 2, 'Gt-Customer9123096629', 'f39654be8773ae2f1703d1aca787731e61d10fd6d8bb1ce44736f60b35327a47', '[\"*\"]', '2025-07-18 06:08:21', NULL, '2025-06-27 07:41:36', '2025-07-18 06:08:21'),
(8, 'App\\Models\\Agent', 3, 'Gt-Agent8086832232', 'd8f5d7e3cf8bf8a2214094aeba6acf89ed14ea7a8800f37e799ab613cc102bb0', '[\"*\"]', NULL, NULL, '2025-06-30 13:49:43', '2025-06-30 13:49:43'),
(9, 'App\\Models\\Customer', 3, 'Gt-Customer8086832232', '773ecb7db2ea1ce0babeb8dec58c8ca346b6784ce97185e92d68bff97de19806', '[\"*\"]', '2025-07-02 16:39:59', NULL, '2025-06-30 15:30:08', '2025-07-02 16:39:59'),
(10, 'App\\Models\\Agent', 4, 'Gt-Agent9400416079', 'f20dee20b05106fca2bfa466f2572643680241465fba5b72b51e1e394505f8e0', '[\"*\"]', '2025-07-02 06:48:16', NULL, '2025-06-30 15:33:49', '2025-07-02 06:48:16'),
(11, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '9affdc705fdfc4833e3edd03a81dde54c53b0fa5bd33e39fb6c14a3fa1d4d290', '[\"*\"]', '2025-07-04 00:42:17', NULL, '2025-07-03 23:47:47', '2025-07-04 00:42:17'),
(12, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '8b43655f1602a7f8c38db978c9d06a7cc05f10013bc41798959e227754082f5c', '[\"*\"]', '2025-07-04 08:04:24', NULL, '2025-07-04 00:44:48', '2025-07-04 08:04:24'),
(13, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '957a53a81ced189b02d7c7ebabb1c03df16337d6d2459d617d745eccf2345ca2', '[\"*\"]', '2025-07-04 07:54:57', NULL, '2025-07-04 06:29:39', '2025-07-04 07:54:57'),
(14, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '70e0fb10d4ae892d13f7d933b225773d59591d321f22392bbacfce4f4db58559', '[\"*\"]', '2025-07-04 08:04:18', NULL, '2025-07-04 07:11:33', '2025-07-04 08:04:18'),
(15, 'App\\Models\\Agent', 7, 'Gt-Agent9999999991', 'ce8dc77eb326737670c492dc8d7662e0b67586fe1e1402a4e50aac64c1d69d87', '[\"*\"]', '2025-07-07 01:24:02', NULL, '2025-07-04 08:05:11', '2025-07-07 01:24:02'),
(16, 'App\\Models\\Customer', 4, 'Gt-Customer5555555551', '4bd2b3cf259016cd10a111f3b6432f7583ca2552e25094fca5111c17c60578e8', '[\"*\"]', '2025-07-07 02:19:51', NULL, '2025-07-04 08:10:05', '2025-07-07 02:19:51'),
(17, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '0a276c92b9f5ffcbebf17b3b6c7f6b9d73f37cc8134f73cc8919ace065808ce1', '[\"*\"]', '2025-07-19 15:46:13', NULL, '2025-07-07 01:24:31', '2025-07-19 15:46:13'),
(18, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '72a90a3c10e09ee945946db4d97f4b0100795f5cf7b464d2dcd5272ef1895f48', '[\"*\"]', '2025-07-09 07:12:29', NULL, '2025-07-07 02:37:06', '2025-07-09 07:12:29'),
(19, 'App\\Models\\Agent', 7, 'Gt-Agent9999999991', '7c482b40591afee9707c302ea2e485a3a76f2b533c25cc17e0b23a2ffb1ca414', '[\"*\"]', '2025-07-07 06:15:53', NULL, '2025-07-07 03:29:58', '2025-07-07 06:15:53'),
(20, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '93a9fb51c53b64b49b9cb0e111c259b3ae49f7490aba38eb27ed8c33504df09d', '[\"*\"]', '2025-07-11 08:01:52', NULL, '2025-07-11 07:48:04', '2025-07-11 08:01:52'),
(21, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '44e5601426448a868e4e2d1044f1538eec5fa5c0dfba4fc4b76aaede0b96a512', '[\"*\"]', '2025-07-11 08:10:15', NULL, '2025-07-11 08:03:47', '2025-07-11 08:10:15'),
(22, 'App\\Models\\Customer', 5, 'Gt-Customer1235285236', '298f86e577f4a3b05a1da74448b4b3abf30ee1af7c0f5e7817b0b5084f884d78', '[\"*\"]', NULL, NULL, '2025-07-14 00:05:06', '2025-07-14 00:05:06'),
(23, 'App\\Models\\Customer', 6, 'Gt-Customer1236528523', '28606330a778cc9a0f804326659de8614d1ab45c6297943a201d06c5e48f84cb', '[\"*\"]', NULL, NULL, '2025-07-14 00:17:17', '2025-07-14 00:17:17'),
(24, 'App\\Models\\Customer', 7, 'Gt-Customer5852365212', '83cd23a788a30769dc04632e2fc116f1eadfe2b7ba04015c999c41aceefb4f9f', '[\"*\"]', NULL, NULL, '2025-07-14 00:34:25', '2025-07-14 00:34:25'),
(25, 'App\\Models\\Customer', 8, 'Gt-Customer8985698523', 'adf64bd2d8f3bc71847bda14fbcbf37a8f55ab8984af01ba15855fc63910bf7c', '[\"*\"]', NULL, NULL, '2025-07-14 00:35:41', '2025-07-14 00:35:41'),
(26, 'App\\Models\\Customer', 9, 'Gt-Customer8523658999', '3376a79829afbdb3be1f0bf79c9cac47dbf766d7d67541a6796662581a3f8d37', '[\"*\"]', NULL, NULL, '2025-07-14 00:38:55', '2025-07-14 00:38:55'),
(27, 'App\\Models\\Customer', 10, 'Gt-Customer8569852369', '368930e5b1ea4521b7896ab2a2de288366a4761fa8e46293ec6e3a901a16d735', '[\"*\"]', NULL, NULL, '2025-07-14 00:54:46', '2025-07-14 00:54:46'),
(28, 'App\\Models\\Customer', 11, 'Gt-Customer5556985236', '48c17317e6438f61407f52c304afc7386a7f69550e5900ff51e9468fcda1dfa3', '[\"*\"]', NULL, NULL, '2025-07-14 01:00:53', '2025-07-14 01:00:53'),
(29, 'App\\Models\\Customer', 12, 'Gt-Customer8965236589', '0fdc45ba5251f481fa5c6011090475ca2ab5d23c81c2819cb487654ae9480711', '[\"*\"]', '2025-07-14 01:16:16', NULL, '2025-07-14 01:09:34', '2025-07-14 01:16:16'),
(30, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '22852774dc9a1a6448c3ae8bf9dfa2ce2e886f877cb74e903db6c49e87e7a272', '[\"*\"]', '2025-07-24 01:32:07', NULL, '2025-07-14 01:56:59', '2025-07-24 01:32:07'),
(31, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '03ecea471e45bc45aff2330914b19181808258661052e45430f29eecd1afe9e0', '[\"*\"]', '2025-08-06 03:37:10', NULL, '2025-07-16 01:55:54', '2025-08-06 03:37:10'),
(32, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '31f370574dfa8713e4859b8f1ce71e9ad8b1c599c7dc6d77fc34116221f16629', '[\"*\"]', '2025-07-18 06:13:06', NULL, '2025-07-18 06:05:30', '2025-07-18 06:13:06'),
(33, 'App\\Models\\Agent', 7, 'Gt-Agent9999999991', '3d9c8638d9f8e813626a56b055ec0564a406d5e02eb928d95cc1e08aab5380a1', '[\"*\"]', '2025-07-18 06:11:54', NULL, '2025-07-18 06:11:41', '2025-07-18 06:11:54'),
(34, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'f9c7d0b9eec9248792f77b930b5b6c4d9206e3d1044974beccf00867641f6951', '[\"*\"]', '2025-07-21 05:29:25', NULL, '2025-07-21 05:09:19', '2025-07-21 05:29:25'),
(35, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '4a44489eb72b5ccd94e9ccec8db62506cee6aa81743cf02215a5bf25b0e216a3', '[\"*\"]', '2025-07-21 05:59:57', NULL, '2025-07-21 05:40:36', '2025-07-21 05:59:57'),
(36, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'fb07bc822e416535cc65fe47e4c054af3e0fc33e64cb9ed3d07a132c4e94bbb3', '[\"*\"]', '2025-07-21 23:57:40', NULL, '2025-07-21 06:02:48', '2025-07-21 23:57:40'),
(37, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', 'e502b002221f5c61deceabdb0087cc679ef64d857ab44f165e2d661a08cdea23', '[\"*\"]', NULL, NULL, '2025-07-21 23:58:25', '2025-07-21 23:58:25'),
(38, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'a0830f7b5e462c1fed6fe9f7d7337fc4ce6581ef7acacf84c71be2940962d55f', '[\"*\"]', '2025-07-22 00:46:56', NULL, '2025-07-22 00:43:40', '2025-07-22 00:46:56'),
(39, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'b54f699fdba2ff445baf1b59d79c02cb7fd41278d2c3792e991940133748d2a3', '[\"*\"]', '2025-07-22 01:51:16', NULL, '2025-07-22 00:48:29', '2025-07-22 01:51:16'),
(40, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'db8cbb09a0ff27abbb4346fd58e1d25c87f7b4789a900a8294af8a4537a020a6', '[\"*\"]', '2025-11-19 07:46:19', NULL, '2025-07-22 01:20:44', '2025-11-19 07:46:19'),
(41, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', '91aa7e7054f5e8161694d0c5bec72e8ca6a81768b5ead2abb44942ac583452f8', '[\"*\"]', NULL, NULL, '2025-07-22 01:28:26', '2025-07-22 01:28:26'),
(42, 'App\\Models\\Agent', 1, 'Gt-Agent3698523652', '6e72cdb1f9652a86c942852f77c645eafb486290cb8a49fa9e8cf2fe075bd66d', '[\"*\"]', NULL, NULL, '2025-07-22 01:42:06', '2025-07-22 01:42:06'),
(43, 'App\\Models\\Agent', 1, 'Gt-Agent3698523652', '4a56ab5859ee572dd19f62faf766cffec40a0d4beb7c4b3b4014fdeaf0d4dd49', '[\"*\"]', NULL, NULL, '2025-07-22 01:45:06', '2025-07-22 01:45:06'),
(44, 'App\\Models\\Agent', 1, 'Gt-Agent3698523652', '66eab98c08a43012fd6de2a6f5332272f8c3a4e66f746962dfa147da3cfa7e1e', '[\"*\"]', NULL, NULL, '2025-07-22 01:45:19', '2025-07-22 01:45:19'),
(45, 'App\\Models\\Agent', 1, 'Gt-Agent3698523652', 'fc32be4f5868d0aa8543d532fe174e534955e058cc158208377d77d763935512', '[\"*\"]', NULL, NULL, '2025-07-22 01:45:34', '2025-07-22 01:45:34'),
(46, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'b30de655439df5b30f23b70852b819ce6b211d37e8d01f3059143536962bb045', '[\"*\"]', NULL, NULL, '2025-07-22 01:45:54', '2025-07-22 01:45:54'),
(47, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'b6ed8f8bba2534cf4722f63ad804216e978df8bd147b81ef4a402d648203d78e', '[\"*\"]', '2025-07-22 01:51:49', NULL, '2025-07-22 01:51:36', '2025-07-22 01:51:49'),
(48, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', 'e5949fb2595619927ba1abc2bc5781131e3e14e27a9307cad59fb3cf1f113e06', '[\"*\"]', NULL, NULL, '2025-07-22 01:52:38', '2025-07-22 01:52:38'),
(49, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'bc713998c2e1fd55d2413ea9169455407c19d7b2e78303d8443c9322550acd75', '[\"*\"]', NULL, NULL, '2025-07-22 01:53:19', '2025-07-22 01:53:19'),
(50, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'cd2570121e93c17b739e1b97fe1303dc4b4ef9967147caf99e2ecf8edf4d99ee', '[\"*\"]', NULL, NULL, '2025-07-22 01:54:45', '2025-07-22 01:54:45'),
(51, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'b697c401a619cfa758ef333009e3dca4e269535f2d50d411e28c465795b84b0b', '[\"*\"]', NULL, NULL, '2025-07-22 01:55:45', '2025-07-22 01:55:45'),
(52, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', '07d306f183c8cd129d61e0d884e63debab18748434f710809373bf1ae8ee13e6', '[\"*\"]', NULL, NULL, '2025-07-22 01:56:20', '2025-07-22 01:56:20'),
(53, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', '346b229f70f6553b4e7315dadcbc45fe19c4844fc58a5ad24b12018cac782d53', '[\"*\"]', NULL, NULL, '2025-07-22 01:57:31', '2025-07-22 01:57:31'),
(54, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', 'b0179d120bac79d3125c3cdff8c9fb93a608c9b6bb114678ffe8516ce7f8d864', '[\"*\"]', NULL, NULL, '2025-07-22 01:57:33', '2025-07-22 01:57:33'),
(55, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', 'f47418177c7f4b248315870e01c17d8ea3765ac1381b68c0f684b32728d9559d', '[\"*\"]', NULL, NULL, '2025-07-22 02:04:15', '2025-07-22 02:04:15'),
(56, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', 'bc22542e69f05a9abb2bf01fb7317faa845425c4e1cd465f3ee06d0f33a16f42', '[\"*\"]', NULL, NULL, '2025-07-22 02:08:51', '2025-07-22 02:08:51'),
(57, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'e3c52132b280630f9dbb14c9857cf1ac3b5541ed029c8ffa4a1b5de05e26f7b8', '[\"*\"]', NULL, NULL, '2025-07-22 02:10:30', '2025-07-22 02:10:30'),
(58, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', '2116344c3111b8586a2231ebcb0eb21ca30e8e08d079dd53eab1f5c4bf123e3b', '[\"*\"]', '2025-07-22 02:39:58', NULL, '2025-07-22 02:11:20', '2025-07-22 02:39:58'),
(59, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', 'b022ecd47fa935c996b220ba3ce526758630f739ba235c67cf47554b2560240a', '[\"*\"]', '2025-07-22 02:43:56', NULL, '2025-07-22 02:33:33', '2025-07-22 02:43:56'),
(60, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', '96d225d1d4c842e9711e16b716db16c5bf5559bb1716410ee363db1028356625', '[\"*\"]', '2025-07-22 05:18:40', NULL, '2025-07-22 02:44:24', '2025-07-22 05:18:40'),
(61, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', '7a23bb7b17dd9477ac503583e7d8893c7a8fc8499924cd1384bb08cf6d8b2938', '[\"*\"]', '2025-07-22 03:10:13', NULL, '2025-07-22 02:48:38', '2025-07-22 03:10:13'),
(62, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', 'f55c130585eb6d738e24b3b94f5dfebb5a0550fa5b8b7f30bcded26572c48c86', '[\"*\"]', '2025-07-22 03:25:36', NULL, '2025-07-22 03:10:44', '2025-07-22 03:25:36'),
(63, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '61b96ecb3c1aa9fc4ea1e728e55cbfec0fa9f163c9c5cfddb56b20e060a435ed', '[\"*\"]', '2025-07-22 03:30:32', NULL, '2025-07-22 03:26:05', '2025-07-22 03:30:32'),
(64, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', '08756acec2f05bb0f10279e97c126bd3432e458bb74cc667b572b2870f6826de', '[\"*\"]', '2025-07-22 04:59:54', NULL, '2025-07-22 03:31:06', '2025-07-22 04:59:54'),
(65, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'bc6aec92969ca11f2eaa4105c6be74bdeb3025fac3814c4f042a269aa2d6f61b', '[\"*\"]', '2025-07-22 05:22:36', NULL, '2025-07-22 05:00:28', '2025-07-22 05:22:36'),
(66, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', '3b8783590919cbc105a76d10a936ee865f40e9bfce3ac61211432735f6d3ba11', '[\"*\"]', '2025-07-22 05:24:54', NULL, '2025-07-22 05:23:24', '2025-07-22 05:24:54'),
(67, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '2f8ca58bf70531ab517e906edc9b843fa1bc44e74b3b8852e02776a7bea8951f', '[\"*\"]', '2025-07-22 05:30:56', NULL, '2025-07-22 05:25:14', '2025-07-22 05:30:56'),
(68, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'af3e0505de0f98e1196d08acd6dd102d8007a658ec7a85128dc5cc827094c2bc', '[\"*\"]', '2025-07-22 07:53:24', NULL, '2025-07-22 05:42:03', '2025-07-22 07:53:24'),
(69, 'App\\Models\\Agent', 3, 'Gt-Agent8086832232', '159d7354ad04603ae1962dd30a893d3603785980719362bd431b3272357ca76d', '[\"*\"]', '2025-07-26 05:27:22', NULL, '2025-07-26 05:22:26', '2025-07-26 05:27:22'),
(70, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'aaffa9544b34d1adda89cae1c2c7fb966d3040c8fbf0e7a1d3b0f40725f27ead', '[\"*\"]', '2025-07-28 08:29:53', NULL, '2025-07-26 07:44:14', '2025-07-28 08:29:53'),
(71, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '81548c9cae7122392009af818bb66875bcabda69a9104e24ed055477f692a841', '[\"*\"]', '2025-07-28 09:05:32', NULL, '2025-07-28 08:30:28', '2025-07-28 09:05:32'),
(72, 'App\\Models\\Customer', 2, 'Gt-Customer9123096629', 'ccc9dcf3ec8fcf54dcce551081670e0a95205015013bfd23d6e1716e6f3fc302', '[\"*\"]', '2025-08-08 03:24:04', NULL, '2025-07-28 09:10:11', '2025-08-08 03:24:04'),
(73, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '73917c85c5763a41357ca3309b2356e0428f748d19ac09f8edceda3c11b23573', '[\"*\"]', '2025-07-30 01:51:54', NULL, '2025-07-29 02:28:45', '2025-07-30 01:51:54'),
(74, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '2cb76c8288ee5db896a62c06b3aa7f6500e64dd2b687b7f0a9de209827444e8a', '[\"*\"]', '2025-07-29 05:33:45', NULL, '2025-07-29 02:51:55', '2025-07-29 05:33:45'),
(75, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'fea03458d55ef0e4c43088449ece1720573f72e7980cd39e13f56a6a01ac9c31', '[\"*\"]', '2025-07-29 08:13:45', NULL, '2025-07-29 08:07:37', '2025-07-29 08:13:45'),
(76, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'a805b80698d390ce17664c5a7469bbdfad6bf184df794c3912e71656c6891604', '[\"*\"]', '2025-07-29 08:14:51', NULL, '2025-07-29 08:14:28', '2025-07-29 08:14:51'),
(77, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '3579dd5766fe86e7bae6cc921784a5e335255266e62b5a8633a6adae67b89cec', '[\"*\"]', '2025-07-29 08:17:45', NULL, '2025-07-29 08:16:10', '2025-07-29 08:17:45'),
(78, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '26f874107a6e8cd3394894974e5721011188b841911db97c52173b496a441fc3', '[\"*\"]', '2025-08-06 06:19:57', NULL, '2025-07-30 02:32:20', '2025-08-06 06:19:57'),
(79, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '1f422d4b8b453f41793685648e6a4d2c610a4c94ece73db03166815424dfb7a7', '[\"*\"]', '2025-07-31 04:53:35', NULL, '2025-07-30 06:28:46', '2025-07-31 04:53:35'),
(80, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '4ed5690386eded69927c17a9c1c3e2750994fae455a37d61b4fc8c84d85a24ba', '[\"*\"]', '2025-07-31 05:05:18', NULL, '2025-07-31 05:05:15', '2025-07-31 05:05:18'),
(81, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '804d96a721ec9ff789cfb7c827f1f067cccf1348bf023b8f8e71c75e9fbe83b2', '[\"*\"]', '2025-08-04 01:41:10', NULL, '2025-08-04 01:06:50', '2025-08-04 01:41:10'),
(82, 'App\\Models\\Customer', 4, 'Gt-Customer5555555551', '0349da4f8d4c7b0f33d813125120ff6bae2d303a9a7fa882857428280092fd5f', '[\"*\"]', '2025-08-07 06:01:05', NULL, '2025-08-04 01:30:47', '2025-08-07 06:01:05'),
(83, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'e1247d20d3bdd726ffa5a84f0b0a545a1629b7d50bed757308b848a851fe84af', '[\"*\"]', '2025-08-06 06:33:25', NULL, '2025-08-06 00:30:22', '2025-08-06 06:33:25'),
(84, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', '3001e529e2c70b1134ee8720e4e8cb958c6850c6994fb367e82e938bfe9eb6ec', '[\"*\"]', '2025-08-07 06:22:36', NULL, '2025-08-06 00:32:28', '2025-08-07 06:22:36'),
(85, 'App\\Models\\Customer', 3, 'Gt-Customer8086832232', '6a1e1f07afaaf3672c73b0c252aab3826d8c97b3dc4faf37bd3ae520c4d04626', '[\"*\"]', '2025-08-06 03:50:55', NULL, '2025-08-06 01:18:44', '2025-08-06 03:50:55'),
(86, 'App\\Models\\Agent', 3, 'Gt-Agent8086832232', '8ddc7a4d067a0b2342f4ef6a740f098acecf3531a41044a50bcbd58d5e5045af', '[\"*\"]', '2025-08-19 03:36:17', NULL, '2025-08-06 05:13:39', '2025-08-19 03:36:17'),
(87, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '4a1bea2550d7ad73678bb9a2da0c787edb03c83c532d47bc012abd2a37c67d5e', '[\"*\"]', '2025-08-06 06:22:31', NULL, '2025-08-06 06:22:20', '2025-08-06 06:22:31'),
(88, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '800567c61241c07265e099be4f8bc5e38c1e3e846f0ec42c3a8249a3db15c533', '[\"*\"]', '2025-08-06 12:43:46', NULL, '2025-08-06 06:35:53', '2025-08-06 12:43:46'),
(89, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '489951a6375e7b4d55df1301dc88008d97e6ea219833fd8a9ad49e46026c61cc', '[\"*\"]', '2025-08-07 08:08:57', NULL, '2025-08-06 06:48:00', '2025-08-07 08:08:57'),
(90, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'e5d86a6ebe2ae21eba1ad96151f453b4a136a0a3166e15be5ed605373268b153', '[\"*\"]', '2025-08-23 03:14:55', NULL, '2025-08-06 08:37:38', '2025-08-23 03:14:55'),
(91, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '20ee948c239219e527b29526ced7f77c2ff2f116d2a2d116976b5ea2435953e6', '[\"*\"]', '2025-08-07 07:39:50', NULL, '2025-08-07 06:25:17', '2025-08-07 07:39:50'),
(92, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'ecdbc9d970d6d58f600e016ba5e73f66f1d314dee49e4b27d9b68b15d8a5d439', '[\"*\"]', '2025-08-07 09:10:07', NULL, '2025-08-07 07:44:18', '2025-08-07 09:10:07'),
(93, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '9c10a5b8f8a7279642e66d51652025a22d991d39efc2044bc6b58bba1e219016', '[\"*\"]', '2025-08-12 05:45:06', NULL, '2025-08-07 08:11:35', '2025-08-12 05:45:06'),
(94, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '979567bc4d130a864c79ca652463849c54ac2d88c0d2a5e948af93302e4ca1f0', '[\"*\"]', '2025-08-07 09:11:58', NULL, '2025-08-07 09:10:29', '2025-08-07 09:11:58'),
(95, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '5766e7ed093faaed7eb88f00bdb63db03b0992a0c06286b54b42770ba8eab2e2', '[\"*\"]', '2025-08-14 14:34:46', NULL, '2025-08-08 00:25:42', '2025-08-14 14:34:46'),
(96, 'App\\Models\\Customer', 2, 'Gt-Customer9123096629', '86284e59cf75f3149c51d2a4eca3992a2a4b9d7d5df7df9d6ecbaf233ce1cc70', '[\"*\"]', '2025-12-09 02:40:48', NULL, '2025-08-14 07:00:53', '2025-12-09 02:40:48'),
(97, 'App\\Models\\Customer', 2, 'Gt-Customer9123096629', 'b703202ee98ef0c2b0e16aa0f9f9bc9f3e481bbb1da8bef4be5339ead3bc7bed', '[\"*\"]', '2025-08-14 08:29:10', NULL, '2025-08-14 08:18:37', '2025-08-14 08:29:10'),
(98, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '05fdb13e30c861fa0ac0e953fd8b7443481b50ab4ce3da5b1cbab1a20071da39', '[\"*\"]', '2025-08-19 08:06:31', NULL, '2025-08-19 08:04:54', '2025-08-19 08:06:31'),
(99, 'App\\Models\\Customer', 14, 'Gt-Customer8888888888', '4edbae335246ba831ea94173add3bacf4c89cee3f774687d515128346a7012ca', '[\"*\"]', NULL, NULL, '2025-08-20 00:31:48', '2025-08-20 00:31:48'),
(100, 'App\\Models\\Customer', 14, 'Gt-Customer8888888888', 'd30f64cec1474a11990cc99347841ec3f5c41163e5c2ad5894d6e4cfbce19ab3', '[\"*\"]', NULL, NULL, '2025-08-21 00:25:55', '2025-08-21 00:25:55'),
(101, 'App\\Models\\Customer', 15, 'Gt-Customer9999999999', 'b4bba86b433532c995ced775d5ae49b09c515fbdae2b5e9fbf0f7988c632f53f', '[\"*\"]', NULL, NULL, '2025-08-21 00:26:12', '2025-08-21 00:26:12'),
(102, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '83f5494d05c41a3820d3ebd7d74788d34e3d889cd5e4520f2be0fdb84826913d', '[\"*\"]', '2025-08-25 02:03:28', NULL, '2025-08-21 00:26:49', '2025-08-25 02:03:28'),
(103, 'App\\Models\\Customer', 16, 'Gt-Customer8420215642', 'a8cb7d1fb40857abef3863b947409a749f5fb544ccffe03e2bd437570865cf1e', '[\"*\"]', '2025-08-21 01:05:31', NULL, '2025-08-21 01:02:48', '2025-08-21 01:05:31'),
(104, 'App\\Models\\Customer', 17, 'Gt-Customer9064904443', '559744fb9ef5d20f0be3e72616cb0a4b56a594f6f2ae1b820edde539f4832df7', '[\"*\"]', '2025-10-27 00:01:53', NULL, '2025-08-21 01:14:28', '2025-10-27 00:01:53'),
(105, 'App\\Models\\Customer', 18, 'Gt-Customer7003024559', '60c7063dfbb636658e96735b7935c7559f8f2a5ff699e07becd3f761caeeec35', '[\"*\"]', '2025-08-21 01:47:01', NULL, '2025-08-21 01:43:30', '2025-08-21 01:47:01'),
(106, 'App\\Models\\Customer', 19, 'Gt-Customer8086832235', 'b7b9549f3db88d36977567914570f5904754ca63a49081e6a9bbfd6ab26084ee', '[\"*\"]', '2025-08-21 13:30:28', NULL, '2025-08-21 02:00:00', '2025-08-21 13:30:28'),
(107, 'App\\Models\\Agent', 3, 'Gt-Agent8086832232', '8929e37860c74465c642ad0e8b18bb0879b1939557951d420c4e70cb9faa479e', '[\"*\"]', '2025-08-23 13:24:43', NULL, '2025-08-21 03:51:26', '2025-08-23 13:24:43'),
(108, 'App\\Models\\Customer', 3, 'Gt-Customer8086832232', '2d743f4f8767c59709eb71d9581f6dd4dd7b1eed9f60bea8bbb4746d3c8a4e49', '[\"*\"]', '2025-08-21 13:36:11', NULL, '2025-08-21 13:35:52', '2025-08-21 13:36:11'),
(109, 'App\\Models\\Customer', 20, 'Gt-Customer9400416079', '6a7b782f0e0fd68d6af0eab6e3afa4af4ed5a90ce6d24aa1a63694e9f75b9c6c', '[\"*\"]', '2025-08-25 13:35:37', NULL, '2025-08-21 13:36:29', '2025-08-25 13:35:37'),
(110, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'b8630f9c8a8e4a9c1f83b170b530160e2247a8fad938f0baf72967b43c86b3c4', '[\"*\"]', '2025-08-25 06:11:29', NULL, '2025-08-22 04:09:23', '2025-08-25 06:11:29'),
(111, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '0fbe4554baaf898e44a43cc6d6c31ec6bbda7e6a111366e9a19c0f4649276ea8', '[\"*\"]', '2025-08-23 02:43:01', NULL, '2025-08-23 00:36:14', '2025-08-23 02:43:01'),
(112, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '0afbeb80ae4914ec91d2d9ab37eba4f0f017f90a6460aff6377210f637e9fd2a', '[\"*\"]', '2025-08-23 05:22:30', NULL, '2025-08-23 03:17:10', '2025-08-23 05:22:30'),
(113, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '8162cbc4a8057bab557cedda3120509340af5e9ce745af434ac30ed66e550250', '[\"*\"]', '2025-08-25 05:45:18', NULL, '2025-08-25 02:17:32', '2025-08-25 05:45:18'),
(114, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'c08c03e3e002f317810832c1849e6429592f757fa4f51c0fff6423b2a8a948f5', '[\"*\"]', '2025-08-25 06:21:15', NULL, '2025-08-25 06:14:52', '2025-08-25 06:21:15'),
(115, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'fd72cad24a73d499f384fa6541a194dbd0e13ff2ae80c4ea559165f501661687', '[\"*\"]', '2025-08-26 01:14:19', NULL, '2025-08-25 06:27:03', '2025-08-26 01:14:19'),
(116, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '6467744fdacdace56b3267e06c66531f11ae70795eb00889e4eb66ec6583600d', '[\"*\"]', '2025-08-25 06:32:48', NULL, '2025-08-25 06:31:48', '2025-08-25 06:32:48'),
(117, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '972740aab25c1cd8ee443d4dd076b86c43afbf958abf77508c0c29f2f791043f', '[\"*\"]', '2025-08-25 06:36:43', NULL, '2025-08-25 06:36:40', '2025-08-25 06:36:43'),
(118, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'bed76fbcc126c1227b5aebc1474529f02fe057f4fcd804865614fbf902507be9', '[\"*\"]', '2025-08-26 02:05:37', NULL, '2025-08-25 06:43:32', '2025-08-26 02:05:37'),
(119, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '50ba8c5e134b03b29ebe211d509744c48c6f864bc5a8d7722e28b7cd02caa729', '[\"*\"]', '2025-08-26 02:00:22', NULL, '2025-08-26 01:58:34', '2025-08-26 02:00:22'),
(120, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '217cff87539a30ed6b98c186524473483878bca268c56a844294a1ea773c623c', '[\"*\"]', '2025-08-26 02:11:33', NULL, '2025-08-26 02:11:25', '2025-08-26 02:11:33'),
(121, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'be8f011e21b78fdfea02b5551598cacec7ad61ede02ae70fac449ede36f3bec9', '[\"*\"]', '2025-08-26 11:20:12', NULL, '2025-08-26 11:01:02', '2025-08-26 11:20:12'),
(122, 'App\\Models\\Customer', 3, 'Gt-Customer8086832232', '569e5373217f00f5cebf9a11d89589215de04010887722b15c83f26fda459906', '[\"*\"]', '2025-08-26 12:00:25', NULL, '2025-08-26 11:09:04', '2025-08-26 12:00:25'),
(123, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '61ef7f4f9010161a0d77f3a2722ceb014ad4d0f6ee93df683e388bfd72ff7310', '[\"*\"]', '2025-08-27 00:22:22', NULL, '2025-08-27 00:22:12', '2025-08-27 00:22:22'),
(124, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '5d75682ecd7c7c3cc6dbd00c2586d9a9725317062729938bdfe05e0ce781d4eb', '[\"*\"]', '2025-08-27 05:31:38', NULL, '2025-08-27 00:25:52', '2025-08-27 05:31:38'),
(125, 'App\\Models\\Customer', 16, 'Gt-Customer8420215642', 'f7f10ff2fbcc3e6434a3fa6b465a412493fd1a4bc6a108e287555db347974b7c', '[\"*\"]', '2025-08-27 06:04:09', NULL, '2025-08-27 01:54:27', '2025-08-27 06:04:09'),
(126, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'c73b72de74a27b50a5e6545922cacaa48b30b732ecbcea0662634a9fc5a6388b', '[\"*\"]', '2025-08-29 00:29:08', NULL, '2025-08-27 05:46:54', '2025-08-29 00:29:08'),
(127, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'aa6d7b69c8c557fa5ed1170fb27cc268ddaf5d47ccde4e0cbf46849d3be87a97', '[\"*\"]', '2025-08-27 12:25:02', NULL, '2025-08-27 05:47:22', '2025-08-27 12:25:02'),
(128, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '7ec86be13ee5dfebd18cfbdede4d2bb28de5ae4db1dad8365bfc3684b75916b3', '[\"*\"]', '2025-08-27 06:39:49', NULL, '2025-08-27 06:23:04', '2025-08-27 06:39:49'),
(129, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '7188d03eb7a2a30215fbe89aea4fbb91f4031953fbce9f3a99189c40be85f614', '[\"*\"]', '2025-08-27 07:00:22', NULL, '2025-08-27 06:50:49', '2025-08-27 07:00:22'),
(130, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '5d96fa047bd28bdd2d5476ef13fdcbf52443bd1f4729b6619cc66eaf4bf2dd1e', '[\"*\"]', '2025-08-27 07:38:23', NULL, '2025-08-27 07:37:35', '2025-08-27 07:38:23'),
(131, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'fee8c82d32826baf06c263580c6328ac233928d2298998e8a235d2204be32329', '[\"*\"]', '2025-08-27 08:26:10', NULL, '2025-08-27 08:20:57', '2025-08-27 08:26:10'),
(132, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'c935adb3b52facfef408a79b204b99b64d6e1f553ae60fabf6b2bd7612163573', '[\"*\"]', '2025-09-02 06:20:27', NULL, '2025-08-27 12:29:17', '2025-09-02 06:20:27'),
(133, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '84a05a9e526ca6b4348c48bbac41cbbe6370c0746987fa4ebaa606c99e222340', '[\"*\"]', '2025-08-28 00:25:08', NULL, '2025-08-28 00:25:01', '2025-08-28 00:25:08'),
(134, 'App\\Models\\Agent', 8, 'Gt-Agent9400416078', '0e22a95df2e022f7984af6f8e3a7d49c5fcdac20a323e5119f23ff1baa4aa9f8', '[\"*\"]', '2025-08-28 09:20:14', NULL, '2025-08-28 04:23:29', '2025-08-28 09:20:14'),
(135, 'App\\Models\\Customer', 21, 'Gt-Customer7808683223', '39a98af2203d4dfbe6461196d7acb811e7e34857e0cabe638a1d9e7bc0863840', '[\"*\"]', '2025-08-30 07:39:59', NULL, '2025-08-28 04:26:19', '2025-08-30 07:39:59'),
(136, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '3d86bd8742c1e080e067cb094c2ab2168664d5a69291b093785b894030d89119', '[\"*\"]', '2025-08-29 01:07:49', NULL, '2025-08-28 06:31:01', '2025-08-29 01:07:49'),
(137, 'App\\Models\\Agent', 4, 'Gt-Agent9400416079', '18613b7a56c71475e5248dbbf69e86ae420d97852497da2990bf7f797a8188b5', '[\"*\"]', '2025-08-28 09:30:12', NULL, '2025-08-28 09:20:34', '2025-08-28 09:30:12'),
(138, 'App\\Models\\Customer', 3, 'Gt-Customer8086832232', '3fdcf66a14e3659093d74891c26ff0d7ca96e2f6b43e43e6153d1f932f66d83c', '[\"*\"]', '2025-08-28 09:30:30', NULL, '2025-08-28 09:21:12', '2025-08-28 09:30:30'),
(139, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'e159c1eb462c1d7d5d36b3e041305fd673071e779f51206436466682888083ac', '[\"*\"]', '2025-08-29 00:32:26', NULL, '2025-08-29 00:31:18', '2025-08-29 00:32:26'),
(140, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '0971764641e9a6399304252e65c69a5decd8d7f37ab8685da1b79465cbcf8ac8', '[\"*\"]', '2025-09-02 09:24:37', NULL, '2025-08-29 00:37:02', '2025-09-02 09:24:37'),
(141, 'App\\Models\\Agent', 2, 'Gt-Agent9123096629', '1ad90c49d25c73c8dd664a897e67bb8b9d53b47fa51b0629cb086358f3d106c5', '[\"*\"]', '2025-08-29 01:07:06', NULL, '2025-08-29 01:03:30', '2025-08-29 01:07:06'),
(142, 'App\\Models\\Agent', 2, 'Gt-Agent9123096629', '270cddcf61d6a4eac29cf7b18923daf6f9c11bcdaf053388cef12ffa7774c26b', '[\"*\"]', '2025-08-29 01:08:41', NULL, '2025-08-29 01:07:39', '2025-08-29 01:08:41'),
(143, 'App\\Models\\Agent', 9, 'Gt-Agent8989523658', '453dc851ed5b936525afbe0fbfaf0d8f058c53360c8c12659fe645930e4bc21c', '[\"*\"]', NULL, NULL, '2025-08-29 01:08:08', '2025-08-29 01:08:08'),
(144, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '7613652b80f53224319f9c2b1a53bafad8b8633f7a6fb6467665fce1f2132012', '[\"*\"]', '2025-08-29 01:16:40', NULL, '2025-08-29 01:08:33', '2025-08-29 01:16:40'),
(145, 'App\\Models\\Agent', 6, 'Gt-Agent3698523652', '96b2300a13a131b36533bd51427328649a3bebbb83f77bf2440974a7cefde4b5', '[\"*\"]', '2025-08-29 01:12:48', NULL, '2025-08-29 01:09:06', '2025-08-29 01:12:48'),
(146, 'App\\Models\\Agent', 2, 'Gt-Agent9123096629', '7da0933ae3fa58a88869bb1c7d88a6e1c8d872e4df65d0cc9ee1c1881536359f', '[\"*\"]', '2025-10-07 07:43:48', NULL, '2025-08-29 01:13:21', '2025-10-07 07:43:48'),
(147, 'App\\Models\\Agent', 10, 'Gt-Agent9123096628', '0d637dac08e7d504f777cfccbb909131651a1ef1da8b2c4082e83e479bb12556', '[\"*\"]', '2025-08-29 01:17:19', NULL, '2025-08-29 01:17:09', '2025-08-29 01:17:19'),
(148, 'App\\Models\\Customer', 2, 'Gt-Customer9123096629', 'a7980f833d01c30bfea44708935e78e4c36f5478c36ad006f95736cba4d23636', '[\"*\"]', '2025-08-29 01:49:10', NULL, '2025-08-29 01:32:52', '2025-08-29 01:49:10'),
(149, 'App\\Models\\Customer', 2, 'Gt-Customer9123096629', '31244be57e15eb8fb53900707f95786181228a76effc3ce27dec8991d3d5424e', '[\"*\"]', '2025-08-29 01:50:17', NULL, '2025-08-29 01:49:53', '2025-08-29 01:50:17'),
(150, 'App\\Models\\Customer', 22, 'Gt-Customer9123096620', '4e1b8c92b35838c9ea2802711bb9afa593f6167057f1354ddf0a036404bc688d', '[\"*\"]', '2025-08-29 08:27:30', NULL, '2025-08-29 01:50:41', '2025-08-29 08:27:30'),
(151, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'e22cd9d7b5193670ba1e822eeba276b8cc72a1456b2d101696c934127961eea9', '[\"*\"]', '2025-08-29 05:59:14', NULL, '2025-08-29 05:28:11', '2025-08-29 05:59:14'),
(152, 'App\\Models\\Agent', 11, 'Gt-Agent0780780874', 'e56ce5a233ddd52c95790f50349ea386465f677641937e048a16931e3fc7b930', '[\"*\"]', NULL, NULL, '2025-08-29 05:59:46', '2025-08-29 05:59:46'),
(153, 'App\\Models\\Agent', 12, 'Gt-Agent0875421585', '3035586a9e5c1a3dd6bec759780fa7003137a901fc5439c5e6bf6df372616a7a', '[\"*\"]', NULL, NULL, '2025-08-29 06:08:22', '2025-08-29 06:08:22'),
(154, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '0110d34f7762d23fc7eeb598c1c4b98e7d442f5b843c06bf5f3d87198065bfdf', '[\"*\"]', '2025-08-29 08:47:19', NULL, '2025-08-29 06:08:38', '2025-08-29 08:47:19'),
(155, 'App\\Models\\Customer', 2, 'Gt-Customer9123096629', '4f5d5959985ff05b2bbbbe47f0d3f9a931358098c89d4759b10ecdddaed6b49f', '[\"*\"]', '2025-09-01 01:21:24', NULL, '2025-08-29 08:29:44', '2025-09-01 01:21:24'),
(156, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'dbfb8dfcc650c4de6a7acd3f3667621673690991eb67548a3e51faf64ca354a1', '[\"*\"]', '2025-09-03 00:32:52', NULL, '2025-08-29 08:34:01', '2025-09-03 00:32:52'),
(157, 'App\\Models\\Agent', 3, 'Gt-Agent8086832232', '271397d451cbf53652f454dbf45173dbc6898584f34afe865efd8dac27bbfd2f', '[\"*\"]', '2025-08-29 10:07:19', NULL, '2025-08-29 10:07:06', '2025-08-29 10:07:19'),
(158, 'App\\Models\\Agent', 3, 'Gt-Agent8086832232', '340ffbf0467f4ca703cd0c9939e00a165d6f7bf320b2ec91da079b516dfda970', '[\"*\"]', '2025-08-29 10:07:48', NULL, '2025-08-29 10:07:39', '2025-08-29 10:07:48'),
(159, 'App\\Models\\Agent', 4, 'Gt-Agent9400416079', 'e50ead743758b2e81b18ea861a93f8d02deec808c8d85892ad4453762c24cc15', '[\"*\"]', '2025-09-12 09:44:01', NULL, '2025-08-29 10:09:06', '2025-09-12 09:44:01'),
(160, 'App\\Models\\Customer', 20, 'Gt-Customer9400416079', 'e5c0de47becfb0a2826aee8f01adcd634f25b7ead5aca6a47d5f3e9323ba230f', '[\"*\"]', '2025-09-02 06:28:17', NULL, '2025-08-30 07:49:26', '2025-09-02 06:28:17'),
(161, 'App\\Models\\Customer', 2, 'Gt-Customer9123096629', '14f04dfaf206376a5d956de3483dee96176276d6af14f36f9ee546784b4169bd', '[\"*\"]', '2025-09-01 08:49:15', NULL, '2025-09-01 01:22:55', '2025-09-01 08:49:15'),
(162, 'App\\Models\\Agent', 13, 'Gt-Agent8420215642', 'abf4eac8966ef5be7ca3f38955bdc94a46f5780a75e64b168316fcca8a68b4c1', '[\"*\"]', '2025-09-01 08:41:38', NULL, '2025-09-01 05:35:53', '2025-09-01 08:41:38'),
(163, 'App\\Models\\Customer', 16, 'Gt-Customer8420215642', '839d26498f14032b16715ca5a9beb4525ecb0919c42e5f35e48a802058693ad6', '[\"*\"]', '2025-09-01 06:27:42', NULL, '2025-09-01 06:21:39', '2025-09-01 06:27:42'),
(164, 'App\\Models\\Agent', 14, 'Gt-Agent7003024559', '2c3cf5f5dcd6fde8d134dc49b3e5cb2586b6d9c4ff419df6a65ddf1c83ae1095', '[\"*\"]', '2025-09-01 08:36:34', NULL, '2025-09-01 06:34:47', '2025-09-01 08:36:34'),
(165, 'App\\Models\\Agent', 4, 'Gt-Agent9400416079', '4e4e1daf3e74eb764f3c3990a1d9cc955169aadbe43352bdc33a0e441d1df07a', '[\"*\"]', '2025-09-02 06:38:17', NULL, '2025-09-02 06:16:55', '2025-09-02 06:38:17'),
(166, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '270a5ebba06532ac7fc01c886afadee29667990a411eea01e2101be7f566a29a', '[\"*\"]', '2025-09-02 06:23:07', NULL, '2025-09-02 06:20:50', '2025-09-02 06:23:07'),
(167, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'a669f8b1afe2fa8fcff3aa9e5e25a916abb9873bfed485d6383da0745ce750ae', '[\"*\"]', '2025-09-03 02:12:49', NULL, '2025-09-03 00:30:41', '2025-09-03 02:12:49'),
(168, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'c27f52ffd497d58b86bde6ea42c05ca4743f328bb7a2833e7c84f71a7217ab79', '[\"*\"]', '2025-09-03 03:33:07', NULL, '2025-09-03 00:33:24', '2025-09-03 03:33:07'),
(169, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'f28926d6e0aebbc3370b360d02874b2ec120ea7fc1e5b7043ea7e957095f9e06', '[\"*\"]', '2025-09-04 07:50:13', NULL, '2025-09-04 00:02:47', '2025-09-04 07:50:13'),
(170, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '09af6aa904692d51c99aee55faabedecf8f73e291210c4f41db6b28648a6b00c', '[\"*\"]', '2025-09-04 00:10:42', NULL, '2025-09-04 00:05:42', '2025-09-04 00:10:42'),
(171, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '1b0c5b423f763c66c5038063f6f7432654944bcde50fc18f801e25ff6605c93f', '[\"*\"]', '2025-09-04 07:31:11', NULL, '2025-09-04 00:11:41', '2025-09-04 07:31:11'),
(172, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '313c73765f58529cd2327b8dc73182670ef7fbb12fbdf895e4cc780ef31c0194', '[\"*\"]', '2025-09-08 00:21:37', NULL, '2025-09-04 06:12:23', '2025-09-08 00:21:37'),
(173, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'ea8e6991fad25f5a0200cc0f02f4d5e6f4d774a5116aafde2baec7cbe6eb93fa', '[\"*\"]', '2025-09-04 08:52:22', NULL, '2025-09-04 07:32:00', '2025-09-04 08:52:22'),
(174, 'App\\Models\\Agent', 2, 'Gt-Agent9123096629', 'e365b1d841998a4bd65f7fcdadde1cbbb2356470b8f6268bc737369636933abc', '[\"*\"]', '2025-09-04 08:01:45', NULL, '2025-09-04 07:50:35', '2025-09-04 08:01:45'),
(175, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'e0186290a6fd48668828c88002e2f1e7d262924a40fc45463e168ec79bf16b25', '[\"*\"]', '2025-09-04 23:57:22', NULL, '2025-09-04 08:02:14', '2025-09-04 23:57:22'),
(176, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'af2ea8b326fadcd0f621b06d9b7d10b809e37b3135d731660a26004b074a7ccc', '[\"*\"]', '2025-09-05 00:16:45', NULL, '2025-09-04 23:57:45', '2025-09-05 00:16:45'),
(177, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', '0f24320425a5fb81983c4209ec56b2d1049e72def8840894dff9408df3716f75', '[\"*\"]', '2025-09-05 00:54:00', NULL, '2025-09-05 00:01:39', '2025-09-05 00:54:00'),
(178, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '58f060e63528f6d3b66d431ffdcdbaec99f3550dc95234bad052f925a76c919c', '[\"*\"]', '2025-09-05 00:44:53', NULL, '2025-09-05 00:34:28', '2025-09-05 00:44:53'),
(179, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', 'cf3029fc34ad46ed08290aa4d5b2a11fec1bd6b50118f52dc07585e16f598a14', '[\"*\"]', '2025-09-05 00:53:35', NULL, '2025-09-05 00:51:08', '2025-09-05 00:53:35'),
(180, 'App\\Models\\Agent', 1, 'Gt-Agent9999999999', '693ac294c604f33197940f8ffc830cf5010d7e3d3c5d586ca76f2cab1ab64dc5', '[\"*\"]', '2025-09-05 01:11:23', NULL, '2025-09-05 01:01:22', '2025-09-05 01:11:23'),
(181, 'App\\Models\\Customer', 1, 'Gt-Customer5555555555', 'cd8f963c73ba72f6edfe5f39f04ce6e536532b9754cedb13be3f8b5d4fba7219', '[\"*\"]', '2025-09-10 01:28:01', NULL, '2025-09-08 06:11:19', '2025-09-10 01:28:01'),
(182, 'App\\Models\\Agent', 15, 'Gt-Agent7003473919', '840fcfb179d9b7a9172918098876ecfe792aaff81797a594808a304fd307a639', '[\"*\"]', NULL, NULL, '2025-09-11 02:58:42', '2025-09-11 02:58:42'),
(183, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', 'c64611d80064206090ddf4599204d6462c18c5ab46406ffb1dd8618d96783802', '[\"*\"]', '2025-10-06 00:54:26', NULL, '2025-09-11 03:03:33', '2025-10-06 00:54:26'),
(184, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', 'f23bdd97bc331a97d7de874f364578c6a8a975918b3309aebb08c19a8ebd86fb', '[\"*\"]', '2025-09-11 05:36:37', NULL, '2025-09-11 03:15:06', '2025-09-11 05:36:37'),
(185, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '772899138ffc8117d172d33af03a5578029b5a0692206c8d32f8cabadecddf1e', '[\"*\"]', '2025-10-14 03:14:29', NULL, '2025-09-11 05:34:27', '2025-10-14 03:14:29'),
(186, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '3863865691aa159bd13ffee77ad00c35c0bb08d59b57beea2b75699b98cb8672', '[\"*\"]', '2025-10-07 07:52:04', NULL, '2025-09-11 05:48:00', '2025-10-07 07:52:04'),
(187, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', 'a2a9104ee9432e8b95998bd3dc7c22a6ccc3d4fcc4bbe3d5ddcdd72726b9ee44', '[\"*\"]', '2025-09-11 06:16:20', NULL, '2025-09-11 05:57:37', '2025-09-11 06:16:20'),
(188, 'App\\Models\\Customer', 2, 'Gt-Customer9123096629', '6661f4f6a598339f3568f326fc7b480fb572919d189d89e19b72778332db329c', '[\"*\"]', '2025-09-15 09:56:53', NULL, '2025-09-15 09:56:09', '2025-09-15 09:56:53'),
(189, 'App\\Models\\Customer', 3, 'Gt-Customer8086832232', 'ca847d5e2ea8ca7611c85f486687e322145e9c4aa43114bc5afb3a0ae8a224c7', '[\"*\"]', '2025-09-26 11:42:25', NULL, '2025-09-16 07:12:58', '2025-09-26 11:42:25'),
(190, 'App\\Models\\Agent', 4, 'Gt-Agent9400416079', '402850505907b905e2793b31318401a810c96b54e58f6a0d6a681bbdde123602', '[\"*\"]', '2025-09-25 05:23:37', NULL, '2025-09-16 07:14:39', '2025-09-25 05:23:37'),
(191, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '78afc9f506387de4add9e998c6410b960dc10019578396b070a0a2022cd987a8', '[\"*\"]', '2025-09-27 02:25:57', NULL, '2025-09-25 05:00:31', '2025-09-27 02:25:57'),
(192, 'App\\Models\\Agent', 4, 'Gt-Agent9400416079', '9ba06c0bfe8684867fdfed569c37b8c5c251e7d7408c733c3ee4a9c75bc967ef', '[\"*\"]', '2025-09-26 11:42:38', NULL, '2025-09-25 05:31:06', '2025-09-26 11:42:38'),
(193, 'App\\Models\\Customer', 24, 'Gt-Customer9656677886', '93629a27f5d0929aa0ea1ee2460890e60ac717d7ae782bd756fe7a927de58caa', '[\"*\"]', '2025-10-19 04:32:18', NULL, '2025-10-04 05:04:29', '2025-10-19 04:32:18'),
(194, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '8d92b11f25dcf1eaf641cbf55dcfdde6f6a602985b303227be03d2683b63a603', '[\"*\"]', '2025-10-14 03:36:21', NULL, '2025-10-06 00:59:08', '2025-10-14 03:36:21'),
(195, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '54c1c67c3b8cc5adadea877a2c9cea73f1f29f03cb0ac8a42aa37c2d7538fe3c', '[\"*\"]', '2025-10-08 01:18:08', NULL, '2025-10-08 01:17:59', '2025-10-08 01:18:08'),
(196, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '2b0b287b62113fd005647923e5ef1d9ee223f1cd2ee59f072c653b4c3fb85246', '[\"*\"]', '2025-10-08 01:51:28', NULL, '2025-10-08 01:18:40', '2025-10-08 01:51:28'),
(197, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', 'ec0aca3adb2841e5d5b30dbb554bb71ea0c23c009767680f5aaf34283faf06c8', '[\"*\"]', '2025-10-30 06:30:59', NULL, '2025-10-08 02:29:30', '2025-10-30 06:30:59'),
(198, 'App\\Models\\Customer', 20, 'Gt-Customer9400416079', 'c52c76588a0a4c67f5de185b8896617e4192c388131027ad65124e5c14571de1', '[\"*\"]', '2025-10-17 14:19:14', NULL, '2025-10-17 13:24:01', '2025-10-17 14:19:14'),
(199, 'App\\Models\\Agent', 3, 'Gt-Agent8086832232', '0f008948013ab030747b86d69f7e4fb1f27fb4b2ef965cbc5bb80a1007d59ae4', '[\"*\"]', '2025-10-17 14:20:39', NULL, '2025-10-17 14:08:30', '2025-10-17 14:20:39'),
(200, 'App\\Models\\Agent', 16, 'Gt-Agent9656677886', '22ba7ab901ff29d8beccd70ba4092b478689869a9dc33744f75d73647e6d03fe', '[\"*\"]', NULL, NULL, '2025-10-17 22:53:04', '2025-10-17 22:53:04'),
(201, 'App\\Models\\Agent', 16, 'Gt-Agent9656677886', '3a3f73f97c0cca10cf89fb8df84231e3e4450b3dbb0dfed39263c33faacedbb9', '[\"*\"]', '2025-10-21 11:36:40', NULL, '2025-10-18 06:10:51', '2025-10-21 11:36:40'),
(202, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', 'a0ff9eb8e43b691b9d716475ef198b8a3dbf9d692cddaea3c24a76f91ffdc357', '[\"*\"]', '2025-11-03 07:37:15', NULL, '2025-10-30 06:13:16', '2025-11-03 07:37:15'),
(203, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', 'aadb02144f92d25b5fa21cd5e58704c6704ff1c468ac9cf7c873dce6987692b7', '[\"*\"]', '2025-11-10 06:30:05', NULL, '2025-11-03 07:38:16', '2025-11-10 06:30:05'),
(204, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', 'fc57e0e6b55d3760302963d281723deba472c2b5934e60fd7e0c7afd4ad5a992', '[\"*\"]', '2025-11-04 06:36:33', NULL, '2025-11-04 01:27:54', '2025-11-04 06:36:33'),
(205, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '4b2da5847a68e248245fe90784f86e43e6001fdd8ce22c43e60776826fd4791a', '[\"*\"]', '2025-11-04 07:12:05', NULL, '2025-11-04 03:06:33', '2025-11-04 07:12:05'),
(206, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', 'd98882b91cfd908807c14a279d93eeea61eb60c9bf46e00f4e81d108c7ad8ca9', '[\"*\"]', '2025-11-04 06:28:47', NULL, '2025-11-04 05:01:35', '2025-11-04 06:28:47'),
(207, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '43f17d983ec32000b7e354b3e0871c9cbfb5381efc687b02feb8417af141e29d', '[\"*\"]', '2025-11-04 07:40:12', NULL, '2025-11-04 05:32:29', '2025-11-04 07:40:12'),
(208, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '30b4ee88830e252ae2cdfe0d0b2888be4d9b701df662465f78985e84f1c324ea', '[\"*\"]', '2025-11-06 01:36:46', NULL, '2025-11-04 06:29:09', '2025-11-06 01:36:46'),
(209, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '6348b6e6f1fb561e21b5b889a1b19e472e9cc30ad69c81fcf17a570a0b221f10', '[\"*\"]', '2025-11-06 00:39:01', NULL, '2025-11-04 06:36:56', '2025-11-06 00:39:01'),
(210, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '96367d437e7632b3d9cfb93970e714f80dbd6bca633c9c7963afabf5a74db2ae', '[\"*\"]', '2025-11-04 07:15:02', NULL, '2025-11-04 07:12:44', '2025-11-04 07:15:02'),
(211, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '741177d18bcf67f1edabe8ffaae7cd299bcecc41b6b12b4c469684da23916531', '[\"*\"]', '2025-11-04 07:53:42', NULL, '2025-11-04 07:16:33', '2025-11-04 07:53:42'),
(212, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '862ad58df2c44042150a2d9e4b787d10043faab07812014543bc7264bf73dae5', '[\"*\"]', '2025-11-04 07:43:15', NULL, '2025-11-04 07:41:21', '2025-11-04 07:43:15'),
(213, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '2cc3a7c9350368e628982e2c64bc92e4bb0364b67e3fd982768599ce358d883c', '[\"*\"]', '2025-11-10 03:32:24', NULL, '2025-11-04 07:54:46', '2025-11-10 03:32:24'),
(214, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '37a099be6f2c6ba7388b135235e5ebc49780bb931ff5bfbdc191e442af877415', '[\"*\"]', '2025-11-11 07:51:39', NULL, '2025-11-05 02:01:31', '2025-11-11 07:51:39'),
(215, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '7884d014ae16b24fe02ee0142069b0d9bd45ac1f490e7d3a9fa59a44746eab89', '[\"*\"]', '2025-11-09 03:43:06', NULL, '2025-11-09 03:40:22', '2025-11-09 03:43:06'),
(216, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '98b8204930ec2163ffaeb058523e532acbaf1d5bd28ca9c557acab259f53b372', '[\"*\"]', '2025-11-09 22:16:41', NULL, '2025-11-09 22:11:17', '2025-11-09 22:16:41'),
(217, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', 'd10871f35be6cfb99ab71cf7bbcb138b473cc721890226e3e755dfb9213e8155', '[\"*\"]', '2025-11-09 22:21:10', NULL, '2025-11-09 22:17:19', '2025-11-09 22:21:10'),
(218, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '484bcd7c4de103c2581057d251460fd92240962fb160cfc0fc23caf896c86c09', '[\"*\"]', '2025-11-10 00:37:58', NULL, '2025-11-10 00:36:20', '2025-11-10 00:37:58'),
(219, 'App\\Models\\Agent', 16, 'Gt-Agent9656677886', '37c47c1b02ea4148861b41eede93c815bf40b99a88d4d7dae1c6721e44ef9a08', '[\"*\"]', '2025-12-01 04:08:26', NULL, '2025-11-10 04:00:20', '2025-12-01 04:08:26'),
(220, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '3df38e4f1ccfa108db7e3fd5208faabf78fe73e768f60cdad37aaa0908ef3cd6', '[\"*\"]', '2025-11-14 05:42:23', NULL, '2025-11-10 04:54:37', '2025-11-14 05:42:23'),
(221, 'App\\Models\\Agent', 4, 'Gt-Agent9400416079', '52d7115ed0f3fdf0cd0a39c1f1f44f0ba8cb5e32fb58d0626dee4cdb52358e60', '[\"*\"]', '2025-11-10 06:59:50', NULL, '2025-11-10 06:58:37', '2025-11-10 06:59:50'),
(222, 'App\\Models\\Customer', 3, 'Gt-Customer8086832232', '4223f5d58dda0108d7b4d1d455b5efd366598363295336bf720e1d92a7adf308', '[\"*\"]', '2025-11-11 09:02:44', NULL, '2025-11-10 14:04:26', '2025-11-11 09:02:44'),
(223, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '3b88febf85d9b2d90b13cdeb3fe7079398393320011f6e787288e57afbc83ce2', '[\"*\"]', '2025-11-10 21:34:01', NULL, '2025-11-10 21:33:57', '2025-11-10 21:34:01'),
(224, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '5eb586b8928bae24f2faab4f2abfe289a944a388ecbb53e7f0995e7403ad2db9', '[\"*\"]', '2025-11-10 21:34:26', NULL, '2025-11-10 21:34:22', '2025-11-10 21:34:26'),
(225, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '1921368aa5cc8dc1c59d70172804bd8a951359bd6abadc4aef35c3f14ce625fb', '[\"*\"]', '2025-11-10 21:34:49', NULL, '2025-11-10 21:34:45', '2025-11-10 21:34:49'),
(226, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '8da138aa0fb6825971fbe4e61e542b101ac7e58e41166f2a6901331e39bcb504', '[\"*\"]', '2025-11-10 21:35:52', NULL, '2025-11-10 21:35:04', '2025-11-10 21:35:52'),
(227, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', 'efd6a4add1cc56b91890b2e2262ad2858dba6198abd930aebba30507f74a6e25', '[\"*\"]', '2025-11-11 04:41:40', NULL, '2025-11-11 04:41:32', '2025-11-11 04:41:40'),
(228, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '3f509a41b4930c0c29799a06844e6b57c9a6a271bbfec6592658d78a031cdd18', '[\"*\"]', '2025-11-11 04:51:10', NULL, '2025-11-11 04:49:10', '2025-11-11 04:51:10'),
(229, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '44e448e086b54af02cc964eb35c4e6d56d52e67cfb85b94df75b09000e1d41c7', '[\"*\"]', '2025-11-12 19:36:24', NULL, '2025-11-12 19:34:07', '2025-11-12 19:36:24'),
(230, 'App\\Models\\Customer', 24, 'Gt-Customer9656677886', '40295bf24233689d7ba81a0df6b4f9986d77c0c17bcbff18b37ca8b97cdbddba', '[\"*\"]', '2025-12-01 05:23:42', NULL, '2025-11-13 05:09:59', '2025-12-01 05:23:42'),
(231, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '041eac8cf04b334ab276760910b759debc3780a3a3a870c1cb52915790ca977b', '[\"*\"]', '2025-11-19 01:24:57', NULL, '2025-11-14 03:05:58', '2025-11-19 01:24:57'),
(232, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', 'bdcf2f6744617acc851c2e818505614f6bc2748056f02ac35f18410f63eaac8e', '[\"*\"]', '2025-11-24 01:40:24', NULL, '2025-11-14 03:08:37', '2025-11-24 01:40:24'),
(233, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '104761481a55936437794eaf3210d894f09c05a7f545765f6b09e8096ec539bf', '[\"*\"]', '2025-11-14 03:26:52', NULL, '2025-11-14 03:23:40', '2025-11-14 03:26:52'),
(234, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '4f6e127a9ad6d7dff4b73de5a5753d3602d4d18ce4cd2cdcd9d62a6367fca2c8', '[\"*\"]', '2025-11-14 03:27:21', NULL, '2025-11-14 03:25:09', '2025-11-14 03:27:21'),
(235, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '5d4b6249301e16a54baf19275944b9755852e2f9c39c351db971ca429549c056', '[\"*\"]', '2025-11-14 07:08:30', NULL, '2025-11-14 05:02:11', '2025-11-14 07:08:30'),
(236, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', 'bac7ddbef3a71398312b9a286fb5327e189da24fcd7c4ea36aecef1740ef65e7', '[\"*\"]', '2025-11-14 05:27:12', NULL, '2025-11-14 05:14:06', '2025-11-14 05:27:12'),
(237, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', 'ea0599606a8abeb1a937d2fb2ad95c3f542b07c1c798e28cf90ec1f3a259ca56', '[\"*\"]', '2025-11-14 07:46:05', NULL, '2025-11-14 05:56:48', '2025-11-14 07:46:05'),
(238, 'App\\Models\\Customer', 3, 'Gt-Customer8086832232', '1740e67822336a3f9a7827740f645bcfb12bf1ccdb0b87c8bb30b1c1bd6047ef', '[\"*\"]', '2025-11-20 05:10:01', NULL, '2025-11-15 00:27:33', '2025-11-20 05:10:01'),
(239, 'App\\Models\\Agent', 4, 'Gt-Agent9400416079', 'd10845a6db8360904d765871afb78468a56d83a4880bfd3fc5ee8e38b13cfb30', '[\"*\"]', '2025-12-18 05:11:20', NULL, '2025-11-15 00:51:41', '2025-12-18 05:11:20'),
(240, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '0aecb6eef7048fc685b5cf580c9d9d509ce0c8e44e8ef1fe0269e42dbed875ef', '[\"*\"]', '2025-11-18 06:03:12', NULL, '2025-11-18 00:51:49', '2025-11-18 06:03:12'),
(241, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', 'b68b9cebe1a941fb9f3c08199a34177063751cfd135436f52ccd44d66fd89ca8', '[\"*\"]', '2025-11-21 01:56:24', NULL, '2025-11-18 00:52:13', '2025-11-21 01:56:24');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(242, 'App\\Models\\Customer', 2, 'Gt-Customer9123096629', '0263b39ecf3fa05218d1188f7a797599b06b077be7f15bf206c0385be7242e4b', '[\"*\"]', '2025-12-17 08:48:49', NULL, '2025-11-18 05:25:23', '2025-12-17 08:48:49'),
(243, 'App\\Models\\Agent', 2, 'Gt-Agent9123096629', 'f9ee1232f496bd88a521a010551a6e9dc42e62b1679c06c61088ee36be96130b', '[\"*\"]', '2025-11-19 03:30:09', NULL, '2025-11-18 05:27:00', '2025-11-19 03:30:09'),
(244, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '6eaa60b789e74cc0aadae801f6e27e9a80bc11d15a120b9da0b38fc7a4ac7930', '[\"*\"]', '2025-12-11 03:06:34', NULL, '2025-11-18 07:21:10', '2025-12-11 03:06:34'),
(245, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '96230e3dc0e8e6bc78eaa638e177f67a1dc2b01e8ae415dc35529811d797934f', '[\"*\"]', '2025-11-19 01:54:32', NULL, '2025-11-18 07:21:44', '2025-11-19 01:54:32'),
(246, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '253dcdf04c688667541c2788ec59523765ce95d1859e5a179d3136b32c821f15', '[\"*\"]', '2025-11-19 01:27:52', NULL, '2025-11-19 01:25:13', '2025-11-19 01:27:52'),
(247, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '0f49281ec93cc5213fdf4a9fe7a4fad8a9256b2c307d23a00729f2d2284a64af', '[\"*\"]', '2025-12-26 05:31:35', NULL, '2025-11-19 02:28:16', '2025-12-26 05:31:35'),
(248, 'App\\Models\\Customer', 3, 'Gt-Customer8086832232', '8ec9b21510e2e468402ed32806f93abf8772dbec2db530831209397d0edfde80', '[\"*\"]', '2025-11-20 05:15:56', NULL, '2025-11-20 05:10:31', '2025-11-20 05:15:56'),
(249, 'App\\Models\\Customer', 3, 'Gt-Customer8086832232', 'dcf40ee038e059309972e1f015b4afc16632b761df4cb91a81bc6a875388f612', '[\"*\"]', '2025-11-22 09:11:59', NULL, '2025-11-20 08:43:04', '2025-11-22 09:11:59'),
(250, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '647b879a31b9d73d8c02da6b5be745d751dc8c414c36f47f0fe143a249df6f84', '[\"*\"]', '2025-11-21 04:59:51', NULL, '2025-11-21 01:31:15', '2025-11-21 04:59:51'),
(251, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', 'bddd4ada88c222317e3ef6b39b7a55f7028b149044c727c285339b6d0992aaec', '[\"*\"]', '2025-12-11 01:10:52', NULL, '2025-11-21 02:02:39', '2025-12-11 01:10:52'),
(252, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', 'fc2c7e2b6c80a8644c1d75df5f8e54918500cdba6d133e485e14940f3b48502c', '[\"*\"]', '2025-11-21 05:33:25', NULL, '2025-11-21 05:00:19', '2025-11-21 05:33:25'),
(253, 'App\\Models\\Customer', 3, 'Gt-Customer8086832232', '7a8ed6afe4e78ea6c487552e0ac868dd475d6ea0cb8d8cedc0f925525527e2e5', '[\"*\"]', '2025-12-27 01:39:55', NULL, '2025-11-22 09:12:22', '2025-12-27 01:39:55'),
(254, 'App\\Models\\Agent', 18, 'Gt-Agent9340443937', '177511cf4b50af414f43746f49c16a29da795ce99c6bd86c518d90490b92b734', '[\"*\"]', NULL, NULL, '2025-12-02 09:16:40', '2025-12-02 09:16:40'),
(255, 'App\\Models\\Customer', 24, 'Gt-Customer9656677886', '744c101a8d09e2bb9be8ff08af50c0f7f03d6eed3c83dca2e068c6899a8d80f5', '[\"*\"]', '2025-12-15 03:02:16', NULL, '2025-12-03 11:27:28', '2025-12-15 03:02:16'),
(256, 'App\\Models\\Agent', 16, 'Gt-Agent9656677886', '32b44c3b6597d4157c1b7b151dbb90a4777eac7ec09294cbfc09cfa88b15a095', '[\"*\"]', '2025-12-03 11:30:23', NULL, '2025-12-03 11:29:49', '2025-12-03 11:30:23'),
(257, 'App\\Models\\Agent', 16, 'Gt-Agent9656677886', '90fad7909e362e15bade9458d6f33ce293b8ba5c58c1b665d287a697c353cd84', '[\"*\"]', '2025-12-17 04:57:54', NULL, '2025-12-03 11:30:52', '2025-12-17 04:57:54'),
(258, 'App\\Models\\Customer', 25, 'Gt-Customer7012649326', '49ef93a5c9356690550b0e1ec552cb70fa9dafb6bbd83d3dc1c1473e59b82b89', '[\"*\"]', '2025-12-17 04:35:08', NULL, '2025-12-04 01:37:33', '2025-12-17 04:35:08'),
(259, 'App\\Models\\Agent', 19, 'Gt-Agent7878970509', '4a594c5dc623d7b211b3b0ba616371810bd2bbc3d0fbc1635eda4e6c9927af2e', '[\"*\"]', NULL, NULL, '2025-12-07 13:56:15', '2025-12-07 13:56:15'),
(260, 'App\\Models\\Customer', 25, 'Gt-Customer7012649326', 'c484baf37845e0b59cc04d3550feabe777c838878f708f8f526cff5f70afe511', '[\"*\"]', '2025-12-08 01:33:12', NULL, '2025-12-08 00:47:04', '2025-12-08 01:33:12'),
(261, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', 'a5b8254c78313261d9822398f59b6268302bdf8cda32dae87c46f67413fb153b', '[\"*\"]', '2025-12-27 08:30:28', NULL, '2025-12-08 01:58:03', '2025-12-27 08:30:28'),
(262, 'App\\Models\\Customer', 25, 'Gt-Customer7012649326', '5f24bd7fcf7ff3204c0905fe639f97c7f8bd942a30f6c2d0a2b13e551754926a', '[\"*\"]', '2025-12-17 04:33:34', NULL, '2025-12-08 04:22:16', '2025-12-17 04:33:34'),
(263, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '0765d2c541b0d496b526ed8fe6fe8f44de8c6913705bee897ec954d0dec22d32', '[\"*\"]', '2025-12-11 04:43:38', NULL, '2025-12-08 04:37:03', '2025-12-11 04:43:38'),
(264, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '2d9ed025ae6b562575eba2d541a3bc49fe6afe64611d43c13966e3fd6d388b7d', '[\"*\"]', '2025-12-09 08:48:56', NULL, '2025-12-09 02:43:09', '2025-12-09 08:48:56'),
(265, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '708d792acbdd27ef0d20b5e3beaff546f6831be7be156cc552f2384786aac8b4', '[\"*\"]', NULL, NULL, '2025-12-09 03:24:39', '2025-12-09 03:24:39'),
(266, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '7273bed24889c2029c08b822af39a31277cd52cf7eb7934379cc44719fd25b06', '[\"*\"]', '2025-12-16 09:28:24', NULL, '2025-12-11 01:12:23', '2025-12-16 09:28:24'),
(267, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '9a6928c15e73b950da4160ef60b46a8733bfbdcbca3a7412f30138fb4e3dc3e7', '[\"*\"]', '2025-12-11 01:22:58', NULL, '2025-12-11 01:21:24', '2025-12-11 01:22:58'),
(268, 'App\\Models\\Agent', 2, 'Gt-Agent9123096629', '81681e99b8d227adb07986fa7cd078870b5d3e3529d39345c56bdd98e9a6b839', '[\"*\"]', '2025-12-18 03:12:51', NULL, '2025-12-11 04:44:54', '2025-12-18 03:12:51'),
(269, 'App\\Models\\Customer', 2, 'Gt-Customer9123096629', 'dd38c2bc0770f6623ec50b89db9dac24323d33e4e8b3ef05f1090bd96f030516', '[\"*\"]', '2025-12-27 07:38:53', NULL, '2025-12-11 04:45:27', '2025-12-27 07:38:53'),
(270, 'App\\Models\\Agent', 21, 'Gt-Agent7012649326', '2e36f00110378a385cb381c4ed56083da0d539bb787b11dddc52bdc1bc0bc158', '[\"*\"]', '2025-12-15 01:42:32', NULL, '2025-12-14 23:32:34', '2025-12-15 01:42:32'),
(271, 'App\\Models\\Agent', 16, 'Gt-Agent9656677886', '8a79ae68716b543c472a984eabe91dab249f26f13b077f47b9796811cf9f4387', '[\"*\"]', '2025-12-17 05:22:54', NULL, '2025-12-15 01:43:09', '2025-12-17 05:22:54'),
(272, 'App\\Models\\Customer', 25, 'Gt-Customer7012649326', '7f11aa006529295d10b7df98f23c1e3a4ccdb54b839705c2d8e684398964d1c4', '[\"*\"]', '2025-12-15 09:36:05', NULL, '2025-12-15 09:12:02', '2025-12-15 09:36:05'),
(273, 'App\\Models\\Agent', 21, 'Gt-Agent7012649326', 'b12ce4978f030acab23fe16e15bf52e5ca6f7173aa7dea9ad2ec14b5dd1b8ab2', '[\"*\"]', '2025-12-17 05:23:07', NULL, '2025-12-15 13:13:57', '2025-12-17 05:23:07'),
(274, 'App\\Models\\Customer', 25, 'Gt-Customer7012649326', '27eab0f7c64e929306a57feb7db0098ff996bc945fe4cc0b87324cc134f8a557', '[\"*\"]', '2025-12-18 23:59:47', NULL, '2025-12-17 04:47:03', '2025-12-18 23:59:47'),
(275, 'App\\Models\\Agent', 24, 'Gt-Agent8590218523', '90cd3153ea3f4932e254684cd7abfdf0200c5a77e1d2ae59521fc302e708e409', '[\"*\"]', '2025-12-17 05:30:33', NULL, '2025-12-17 04:59:31', '2025-12-17 05:30:33'),
(276, 'App\\Models\\Agent', 24, 'Gt-Agent8590218523', '9eb5fb9361be43e522ad8d2e1dbfced675e195a0e89aa9ffede7bbd5af5f14fe', '[\"*\"]', '2025-12-18 10:45:19', NULL, '2025-12-17 05:28:24', '2025-12-18 10:45:19'),
(277, 'App\\Models\\Agent', 24, 'Gt-Agent8590218523', 'bbabcfdf5c543e644c932fed27d99a94670f76697a8cf87eb96200405e5383ba', '[\"*\"]', '2025-12-17 07:08:20', NULL, '2025-12-17 05:29:56', '2025-12-17 07:08:20'),
(278, 'App\\Models\\Agent', 24, 'Gt-Agent8590218523', '82e1b7c44f94fb2bb70c7b9378f617105aba0b5144bb5203bf65dfcaf2ddffda', '[\"*\"]', '2025-12-17 08:27:38', NULL, '2025-12-17 07:10:03', '2025-12-17 08:27:38'),
(279, 'App\\Models\\Agent', 16, 'Gt-Agent9656677886', '59b2f460c2f966291235a5196156ff1016fe7b5403203d270abb01dcdba98c0f', '[\"*\"]', '2025-12-18 10:15:46', NULL, '2025-12-17 08:28:17', '2025-12-18 10:15:46'),
(280, 'App\\Models\\Customer', 26, 'Gt-Customer7501063623', '6f1ddc0923717e356faf900ccfb21873eb3917b550092566070ad01c3edb6f61', '[\"*\"]', '2025-12-17 22:58:34', NULL, '2025-12-17 21:31:10', '2025-12-17 22:58:34'),
(281, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '7911d6c25ef3540c1f15a2887b35bf3923dbdf7b7fdeec8ae0eb3a42dc3c9f1c', '[\"*\"]', '2025-12-18 03:26:27', NULL, '2025-12-18 03:21:06', '2025-12-18 03:26:27'),
(282, 'App\\Models\\Agent', 3, 'Gt-Agent8086832232', '43644d2936988c329ae83d20afe5de0a6a22f1b694e37bbb9c81762cc4ea103b', '[\"*\"]', '2025-12-24 10:07:38', NULL, '2025-12-18 05:14:47', '2025-12-24 10:07:38'),
(283, 'App\\Models\\Agent', 3, 'Gt-Agent8086832232', '2ba7c89f9ff9857360af2492bc24a990306b08f958d8c4200ad9a4dda8f17dbd', '[\"*\"]', '2025-12-18 13:10:04', NULL, '2025-12-18 10:45:25', '2025-12-18 13:10:04'),
(284, 'App\\Models\\Agent', 3, 'Gt-Agent8086832232', '13a6f0a013a293492d02e52f83e1d5ec1e9d4d42836c1c31fe1a64bcbd5a91f8', '[\"*\"]', '2025-12-19 03:54:10', NULL, '2025-12-18 10:46:18', '2025-12-19 03:54:10'),
(285, 'App\\Models\\Customer', 25, 'Gt-Customer7012649326', '69de40a3380cb35e3091b3416f962d5cca43415fcf6393f3c30219abfb452c38', '[\"*\"]', '2025-12-19 04:07:58', NULL, '2025-12-19 04:00:56', '2025-12-19 04:07:58'),
(286, 'App\\Models\\Customer', 29, 'Gt-Customer7021314737', '2b11de29ef9f0b318056214ca666bbc15d8d93d63c71f1828376b77e5d44a694', '[\"*\"]', '2025-12-20 06:22:22', NULL, '2025-12-20 06:21:39', '2025-12-20 06:22:22'),
(287, 'App\\Models\\Customer', 30, 'Gt-Customer9730251455', 'cbf1e68564a67b48da5b7be0e539405d855070a447e16fa7b278998509efb653', '[\"*\"]', '2025-12-23 22:20:43', NULL, '2025-12-22 08:28:35', '2025-12-23 22:20:43'),
(288, 'App\\Models\\Customer', 31, 'Gt-Customer9001706386', '04f2586c6ee587dbfd7aef361e4370fd8dbcacb1ffe424262f6c96337a21def5', '[\"*\"]', '2025-12-23 04:07:48', NULL, '2025-12-23 04:03:59', '2025-12-23 04:07:48'),
(289, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', 'a9bc54373f4e219d15dbca3922a42efa8d60b24ea79a78939f4b896a3a0f200c', '[\"*\"]', '2025-12-24 05:27:11', NULL, '2025-12-24 05:22:18', '2025-12-24 05:27:11'),
(290, 'App\\Models\\Agent', 25, 'Gt-Agent1234565555', '26b37f187b12aec8599b2cef9f5c1c35528ce337a789bb9988fc6e86c5a88810', '[\"*\"]', NULL, NULL, '2025-12-24 05:27:54', '2025-12-24 05:27:54'),
(291, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', 'd707159d0637225a3a455c0815c6729a689e36f485907825193972b43da54c52', '[\"*\"]', '2025-12-26 00:25:01', NULL, '2025-12-24 06:08:46', '2025-12-26 00:25:01'),
(292, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '2f8cd77660e347b69e1317fca900560c8e8d971209c0de0b9505c640fa700502', '[\"*\"]', '2025-12-26 01:45:07', NULL, '2025-12-26 00:30:25', '2025-12-26 01:45:07'),
(293, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '87e727cb5e36112b411a09738f63777bfab506428713e19b024c0d801c941e76', '[\"*\"]', '2025-12-26 01:47:11', NULL, '2025-12-26 00:30:59', '2025-12-26 01:47:11'),
(294, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '69008bf318ee0a68ee1a3799a3ab02ba6681bfd2a25887f26fd0e1633cdc171e', '[\"*\"]', '2025-12-27 06:18:57', NULL, '2025-12-26 02:03:53', '2025-12-27 06:18:57'),
(295, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '659992583523edad10eae1a1a9bbc504a3ee598f1cdbd80ee6b097aa97d25cfc', '[\"*\"]', '2025-12-27 05:55:51', NULL, '2025-12-26 02:32:29', '2025-12-27 05:55:51'),
(296, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', 'ff857a16d211c2ba43b0639ee217a5cace9ac636e3859c1e6986d72a1944e4dd', '[\"*\"]', '2025-12-26 05:48:49', NULL, '2025-12-26 05:43:37', '2025-12-26 05:48:49'),
(297, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '1b8d9a992bbe911bb377455f71528aeeda423715f1b0819a5928a1e7441b26ae', '[\"*\"]', '2025-12-26 06:14:15', NULL, '2025-12-26 05:52:09', '2025-12-26 06:14:15'),
(298, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', 'bc3b8e209f6055bd27d844c077a038dfa970c9701246a15ee1e9b8607e4a9a73', '[\"*\"]', '2025-12-27 01:48:23', NULL, '2025-12-26 05:53:14', '2025-12-27 01:48:23'),
(299, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', 'cd44fb1387291ed5f15a10b15410772b1c57c6a23f42e2fd50dce16f84f8f9c1', '[\"*\"]', '2025-12-27 01:41:28', NULL, '2025-12-26 06:31:07', '2025-12-27 01:41:28'),
(300, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '1d34febc746bdf134bf16fa0a246c58cf40e6f7bf331c38b8bce796ca1d753fa', '[\"*\"]', '2025-12-27 01:58:50', NULL, '2025-12-27 01:53:52', '2025-12-27 01:58:50'),
(301, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '890f1afc777f113dc1a35d4605f5f418ab3b0298344b872eb6687b0c35e4da62', '[\"*\"]', '2025-12-27 04:58:21', NULL, '2025-12-27 01:55:24', '2025-12-27 04:58:21'),
(302, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '5c3530619b98321d333e9c359ceacd22a80206ee30cee4654eefa330a8f9cf75', '[\"*\"]', '2025-12-27 02:21:19', NULL, '2025-12-27 02:16:03', '2025-12-27 02:21:19'),
(303, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '2d3392c2193e038c34c9ec03bdc9a0e7e6f49c7b2855a36f53db1e240efc1711', '[\"*\"]', '2025-12-27 04:55:47', NULL, '2025-12-27 02:24:38', '2025-12-27 04:55:47'),
(304, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', 'a0c3bef34922bc536b918039392f1c94a1f2420a7877186021d1d56afe61442b', '[\"*\"]', '2025-12-27 08:46:18', NULL, '2025-12-27 05:06:40', '2025-12-27 08:46:18'),
(305, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '023de9e63d6c933e878135510e21f1ace472c0d539878b7a8890fe0790aeb322', '[\"*\"]', '2025-12-27 06:23:41', NULL, '2025-12-27 06:23:34', '2025-12-27 06:23:41'),
(306, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '380d0c6c19bac5055af236eb4cc61789df14e7eb6fc37234b70a785c2026e147', '[\"*\"]', '2025-12-27 06:29:33', NULL, '2025-12-27 06:26:10', '2025-12-27 06:29:33'),
(307, 'App\\Models\\Agent', 2, 'Gt-Agent9123096629', '360537d6e6a0fbbbc256c4e2e24f3b17b28eb529fa4ba1e5fb73700a8575f604', '[\"*\"]', '2025-12-27 06:31:09', NULL, '2025-12-27 06:31:04', '2025-12-27 06:31:09'),
(308, 'App\\Models\\Agent', 2, 'Gt-Agent9123096629', '7ea8f1af8582251d1415f7e44933bf2903085373c2fc34e16ddca790199beaeb', '[\"*\"]', '2025-12-27 06:55:57', NULL, '2025-12-27 06:52:43', '2025-12-27 06:55:57'),
(309, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', '0915ec409fda0931e58a436c448d7a01a615cf1c1cd2d52d6786319fa6a08e82', '[\"*\"]', '2025-12-27 07:03:46', NULL, '2025-12-27 06:57:42', '2025-12-27 07:03:46'),
(310, 'App\\Models\\Agent', 1, 'Gt-Agent7003473919', 'c7e10d91db1528b6a85b7d285b56ec6cbf9c673ecaacec52bb53f2ae7d3f2eaa', '[\"*\"]', '2025-12-29 01:00:58', NULL, '2025-12-27 07:37:19', '2025-12-29 01:00:58'),
(311, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', 'f93125b4a9b2076903259dce0fb2b289f0bd0d40f2ff49b05ba62393e398899c', '[\"*\"]', '2025-12-27 07:39:18', NULL, '2025-12-27 07:39:11', '2025-12-27 07:39:18'),
(312, 'App\\Models\\Customer', 23, 'Gt-Customer7003473919', '9730923417f246f24d07b7d3fed80e89032e2213f7aa7a316405d10dd5240dae', '[\"*\"]', '2025-12-29 01:00:37', NULL, '2025-12-29 00:57:49', '2025-12-29 01:00:37');

-- --------------------------------------------------------

--
-- Table structure for table `quotes_leads`
--

CREATE TABLE `quotes_leads` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `request_quotes_id` bigint(20) UNSIGNED NOT NULL,
  `agent_id` bigint(20) UNSIGNED NOT NULL,
  `sub_agent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `package_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quotes_leads`
--

INSERT INTO `quotes_leads` (`id`, `request_quotes_id`, `agent_id`, `sub_agent_id`, `package_id`, `created_at`, `updated_at`) VALUES
(1, 1, 4, NULL, 3, '2025-07-02 06:25:35', '2025-07-02 06:25:35'),
(2, 5, 1, NULL, 6, '2025-08-06 02:47:42', '2025-08-06 02:47:42'),
(3, 5, 1, NULL, 1, '2025-08-06 02:48:09', '2025-08-06 02:48:09'),
(4, 3, 1, NULL, 2, '2025-08-06 04:56:37', '2025-08-06 04:56:37'),
(5, 7, 1, NULL, 7, '2025-08-06 08:55:22', '2025-08-06 08:55:22'),
(6, 7, 1, NULL, 6, '2025-08-06 08:55:28', '2025-08-06 08:55:28'),
(7, 7, 1, NULL, 1, '2025-08-06 08:55:44', '2025-08-06 08:55:44'),
(8, 8, 1, NULL, 8, '2025-08-07 07:46:27', '2025-08-07 07:46:27'),
(9, 8, 1, NULL, 11, '2025-08-07 08:08:28', '2025-08-07 08:08:28'),
(10, 12, 1, NULL, 12, '2025-08-29 08:50:58', '2025-08-29 08:50:58'),
(11, 13, 13, 14, 22, '2025-09-01 06:45:21', '2025-09-01 06:45:21'),
(12, 13, 13, NULL, 25, '2025-09-01 07:39:39', '2025-09-01 07:39:39'),
(13, 13, 13, NULL, 24, '2025-09-01 07:39:43', '2025-09-01 07:39:43'),
(14, 13, 13, 14, 23, '2025-09-01 07:39:51', '2025-09-01 07:39:51');

-- --------------------------------------------------------

--
-- Table structure for table `recent_views`
--

CREATE TABLE `recent_views` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `package_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recent_views`
--

INSERT INTO `recent_views` (`id`, `customer_id`, `package_id`, `created_at`, `updated_at`) VALUES
(1, 1, 2, '2025-06-27 06:02:17', '2025-06-27 06:02:17'),
(2, 1, 2, '2025-06-27 06:31:35', '2025-06-27 06:31:35'),
(3, 2, 1, '2025-06-27 07:28:16', '2025-06-27 07:28:16'),
(6, 1, 3, '2025-07-02 04:26:40', '2025-07-02 04:26:40'),
(7, 1, 3, '2025-07-02 04:58:51', '2025-07-02 04:58:51'),
(19, 1, 3, '2025-07-04 03:14:40', '2025-07-04 03:14:40'),
(20, 1, 3, '2025-07-04 03:19:21', '2025-07-04 03:19:21'),
(21, 1, 3, '2025-07-04 03:19:40', '2025-07-04 03:19:40'),
(22, 1, 1, '2025-07-04 03:20:53', '2025-07-04 03:20:53'),
(23, 1, 3, '2025-07-04 03:22:58', '2025-07-04 03:22:58'),
(24, 1, 3, '2025-07-04 03:25:05', '2025-07-04 03:25:05'),
(25, 1, 3, '2025-07-04 03:26:25', '2025-07-04 03:26:25'),
(26, 1, 3, '2025-07-04 03:26:56', '2025-07-04 03:26:56'),
(27, 1, 3, '2025-07-04 03:27:05', '2025-07-04 03:27:05'),
(28, 1, 3, '2025-07-04 03:27:10', '2025-07-04 03:27:10'),
(29, 1, 3, '2025-07-04 03:27:22', '2025-07-04 03:27:22'),
(30, 1, 2, '2025-07-04 04:33:25', '2025-07-04 04:33:25'),
(31, 1, 2, '2025-07-04 04:34:04', '2025-07-04 04:34:04'),
(32, 1, 2, '2025-07-04 04:34:16', '2025-07-04 04:34:16'),
(33, 1, 2, '2025-07-04 04:34:32', '2025-07-04 04:34:32'),
(34, 1, 2, '2025-07-04 04:35:01', '2025-07-04 04:35:01'),
(35, 1, 2, '2025-07-04 04:35:13', '2025-07-04 04:35:13'),
(36, 1, 2, '2025-07-04 04:35:22', '2025-07-04 04:35:22'),
(37, 1, 2, '2025-07-04 04:35:46', '2025-07-04 04:35:46'),
(38, 1, 2, '2025-07-04 04:36:08', '2025-07-04 04:36:08'),
(39, 1, 2, '2025-07-04 04:36:15', '2025-07-04 04:36:15'),
(40, 1, 2, '2025-07-04 04:36:46', '2025-07-04 04:36:46'),
(41, 1, 2, '2025-07-04 04:36:54', '2025-07-04 04:36:54'),
(42, 1, 2, '2025-07-04 04:37:12', '2025-07-04 04:37:12'),
(43, 1, 2, '2025-07-04 04:37:29', '2025-07-04 04:37:29'),
(44, 1, 2, '2025-07-04 04:37:37', '2025-07-04 04:37:37'),
(45, 1, 2, '2025-07-04 04:37:41', '2025-07-04 04:37:41'),
(46, 1, 2, '2025-07-04 04:37:55', '2025-07-04 04:37:55'),
(47, 1, 2, '2025-07-04 04:38:05', '2025-07-04 04:38:05'),
(48, 1, 2, '2025-07-04 04:39:23', '2025-07-04 04:39:23'),
(49, 1, 2, '2025-07-04 04:40:17', '2025-07-04 04:40:17'),
(50, 1, 3, '2025-07-04 04:47:19', '2025-07-04 04:47:19'),
(51, 1, 1, '2025-07-04 05:29:35', '2025-07-04 05:29:35'),
(52, 1, 3, '2025-07-04 05:29:59', '2025-07-04 05:29:59'),
(53, 1, 3, '2025-07-04 05:52:20', '2025-07-04 05:52:20'),
(54, 1, 3, '2025-07-04 06:10:21', '2025-07-04 06:10:21'),
(55, 1, 1, '2025-07-04 06:14:46', '2025-07-04 06:14:46'),
(56, 1, 3, '2025-07-04 06:15:08', '2025-07-04 06:15:08'),
(57, 1, 3, '2025-07-04 06:20:31', '2025-07-04 06:20:31'),
(58, 1, 3, '2025-07-04 06:22:30', '2025-07-04 06:22:30'),
(59, 1, 3, '2025-07-04 06:23:12', '2025-07-04 06:23:12'),
(60, 1, 2, '2025-07-04 07:14:49', '2025-07-04 07:14:49'),
(61, 4, 4, '2025-07-04 08:11:04', '2025-07-04 08:11:04'),
(62, 4, 4, '2025-07-04 08:21:59', '2025-07-04 08:21:59'),
(63, 4, 4, '2025-07-07 00:38:50', '2025-07-07 00:38:50'),
(64, 4, 4, '2025-07-07 01:02:36', '2025-07-07 01:02:36'),
(65, 4, 4, '2025-07-07 01:22:25', '2025-07-07 01:22:25'),
(66, 4, 1, '2025-07-07 01:24:57', '2025-07-07 01:24:57'),
(67, 4, 3, '2025-07-07 02:04:08', '2025-07-07 02:04:08'),
(68, 1, 4, '2025-07-07 02:48:07', '2025-07-07 02:48:07'),
(69, 1, 2, '2025-07-07 02:53:06', '2025-07-07 02:53:06'),
(70, 1, 2, '2025-07-11 07:51:56', '2025-07-11 07:51:56'),
(71, 12, 1, '2025-07-14 01:15:09', '2025-07-14 01:15:09'),
(72, 1, 2, '2025-07-14 03:06:21', '2025-07-14 03:06:21'),
(73, 1, 2, '2025-07-14 03:16:17', '2025-07-14 03:16:17'),
(74, 1, 2, '2025-07-18 06:06:05', '2025-07-18 06:06:05'),
(75, 1, 4, '2025-07-18 06:07:06', '2025-07-18 06:07:06'),
(76, 1, 2, '2025-07-24 01:05:44', '2025-07-24 01:05:44'),
(77, 1, 4, '2025-07-26 08:31:35', '2025-07-26 08:31:35'),
(78, 1, 4, '2025-07-28 00:30:51', '2025-07-28 00:30:51'),
(79, 1, 2, '2025-07-28 00:34:05', '2025-07-28 00:34:05'),
(80, 1, 1, '2025-07-28 01:02:39', '2025-07-28 01:02:39'),
(81, 1, 4, '2025-07-28 01:43:06', '2025-07-28 01:43:06'),
(82, 1, 2, '2025-07-28 01:43:12', '2025-07-28 01:43:12'),
(83, 1, 2, '2025-07-28 08:57:19', '2025-07-28 08:57:19'),
(84, 1, 2, '2025-07-28 09:00:17', '2025-07-28 09:00:17'),
(85, 1, 2, '2025-07-28 09:01:53', '2025-07-28 09:01:53'),
(86, 1, 2, '2025-07-29 02:28:55', '2025-07-29 02:28:55'),
(87, 1, 2, '2025-07-29 04:36:38', '2025-07-29 04:36:38'),
(88, 1, 2, '2025-07-30 00:22:19', '2025-07-30 00:22:19'),
(89, 1, 2, '2025-07-30 00:26:58', '2025-07-30 00:26:58'),
(90, 1, 2, '2025-07-30 00:29:10', '2025-07-30 00:29:10'),
(91, 1, 2, '2025-07-30 00:30:07', '2025-07-30 00:30:07'),
(92, 1, 2, '2025-07-30 00:37:04', '2025-07-30 00:37:04'),
(93, 1, 2, '2025-07-30 01:41:35', '2025-07-30 01:41:35'),
(94, 1, 2, '2025-07-30 02:33:15', '2025-07-30 02:33:15'),
(95, 1, 2, '2025-07-30 02:40:52', '2025-07-30 02:40:52'),
(96, 1, 1, '2025-07-30 04:50:07', '2025-07-30 04:50:07'),
(97, 1, 1, '2025-07-30 04:58:36', '2025-07-30 04:58:36'),
(98, 1, 2, '2025-07-30 04:59:27', '2025-07-30 04:59:27'),
(99, 1, 2, '2025-07-30 05:16:38', '2025-07-30 05:16:38'),
(100, 1, 2, '2025-07-30 05:34:59', '2025-07-30 05:34:59'),
(101, 1, 2, '2025-07-30 05:36:49', '2025-07-30 05:36:49'),
(102, 1, 2, '2025-07-30 05:46:45', '2025-07-30 05:46:45'),
(103, 4, 3, '2025-08-04 01:34:12', '2025-08-04 01:34:12'),
(104, 4, 1, '2025-08-04 01:34:33', '2025-08-04 01:34:33'),
(107, 1, 1, '2025-08-06 01:32:37', '2025-08-06 01:32:37'),
(108, 1, 4, '2025-08-06 01:46:44', '2025-08-06 01:46:44'),
(109, 1, 3, '2025-08-06 01:46:54', '2025-08-06 01:46:54'),
(120, 3, 3, '2025-08-06 02:11:58', '2025-08-06 02:11:58'),
(121, 4, 4, '2025-08-06 02:12:02', '2025-08-06 02:12:02'),
(122, 3, 2, '2025-08-06 02:13:25', '2025-08-06 02:13:25'),
(123, 3, 2, '2025-08-06 02:14:29', '2025-08-06 02:14:29'),
(124, 3, 2, '2025-08-06 02:14:46', '2025-08-06 02:14:46'),
(125, 3, 5, '2025-08-06 02:15:01', '2025-08-06 02:15:01'),
(126, 3, 5, '2025-08-06 02:15:18', '2025-08-06 02:15:18'),
(127, 3, 2, '2025-08-06 02:15:28', '2025-08-06 02:15:28'),
(128, 3, 2, '2025-08-06 02:17:59', '2025-08-06 02:17:59'),
(129, 3, 3, '2025-08-06 02:19:16', '2025-08-06 02:19:16'),
(130, 3, 3, '2025-08-06 02:25:42', '2025-08-06 02:25:42'),
(131, 3, 2, '2025-08-06 02:27:11', '2025-08-06 02:27:11'),
(132, 3, 2, '2025-08-06 02:31:28', '2025-08-06 02:31:28'),
(133, 3, 2, '2025-08-06 03:24:57', '2025-08-06 03:24:57'),
(134, 1, 3, '2025-08-06 03:46:06', '2025-08-06 03:46:06'),
(135, 1, 2, '2025-08-06 05:01:43', '2025-08-06 05:01:43'),
(136, 1, 3, '2025-08-06 05:04:08', '2025-08-06 05:04:08'),
(137, 1, 3, '2025-08-06 05:06:35', '2025-08-06 05:06:35'),
(138, 1, 3, '2025-08-06 05:07:49', '2025-08-06 05:07:49'),
(139, 1, 3, '2025-08-06 05:18:48', '2025-08-06 05:18:48'),
(140, 1, 4, '2025-08-06 05:19:49', '2025-08-06 05:19:49'),
(141, 1, 4, '2025-08-06 05:20:26', '2025-08-06 05:20:26'),
(142, 1, 4, '2025-08-06 05:20:46', '2025-08-06 05:20:46'),
(143, 1, 4, '2025-08-06 05:22:55', '2025-08-06 05:22:55'),
(144, 1, 4, '2025-08-06 05:23:43', '2025-08-06 05:23:43'),
(145, 1, 4, '2025-08-06 05:26:02', '2025-08-06 05:26:02'),
(146, 1, 4, '2025-08-06 05:26:21', '2025-08-06 05:26:21'),
(147, 1, 4, '2025-08-06 05:30:27', '2025-08-06 05:30:27'),
(148, 1, 4, '2025-08-06 05:31:01', '2025-08-06 05:31:01'),
(149, 1, 3, '2025-08-06 05:31:15', '2025-08-06 05:31:15'),
(150, 1, 1, '2025-08-06 05:31:51', '2025-08-06 05:31:51'),
(151, 1, 1, '2025-08-06 05:36:12', '2025-08-06 05:36:12'),
(152, 1, 1, '2025-08-06 05:36:56', '2025-08-06 05:36:56'),
(153, 1, 1, '2025-08-06 05:37:04', '2025-08-06 05:37:04'),
(154, 1, 1, '2025-08-06 05:37:20', '2025-08-06 05:37:20'),
(155, 4, 2, '2025-08-06 06:32:56', '2025-08-06 06:32:56'),
(156, 1, 1, '2025-08-06 07:20:51', '2025-08-06 07:20:51'),
(157, 1, 1, '2025-08-06 07:47:44', '2025-08-06 07:47:44'),
(158, 1, 1, '2025-08-06 07:52:06', '2025-08-06 07:52:06'),
(159, 1, 8, '2025-08-07 06:36:40', '2025-08-07 06:36:40'),
(160, 1, 8, '2025-08-07 06:37:02', '2025-08-07 06:37:02'),
(161, 1, 8, '2025-08-07 06:37:09', '2025-08-07 06:37:09'),
(162, 1, 1, '2025-08-07 06:57:16', '2025-08-07 06:57:16'),
(163, 1, 3, '2025-08-07 07:17:04', '2025-08-07 07:17:04'),
(164, 1, 4, '2025-08-07 07:28:07', '2025-08-07 07:28:07'),
(165, 1, 8, '2025-08-07 07:46:52', '2025-08-07 07:46:52'),
(166, 1, 8, '2025-08-07 07:49:31', '2025-08-07 07:49:31'),
(167, 1, 8, '2025-08-07 08:36:16', '2025-08-07 08:36:16'),
(168, 1, 2, '2025-08-08 00:54:54', '2025-08-08 00:54:54'),
(169, 1, 6, '2025-08-08 00:59:49', '2025-08-08 00:59:49'),
(170, 1, 8, '2025-08-08 02:09:21', '2025-08-08 02:09:21'),
(171, 1, 4, '2025-08-08 02:17:43', '2025-08-08 02:17:43'),
(172, 1, 1, '2025-08-08 02:17:51', '2025-08-08 02:17:51'),
(173, 1, 1, '2025-08-08 07:29:19', '2025-08-08 07:29:19'),
(174, 1, 5, '2025-08-08 07:30:22', '2025-08-08 07:30:22'),
(175, 1, 5, '2025-08-08 08:22:10', '2025-08-08 08:22:10'),
(176, 1, 8, '2025-08-12 05:13:52', '2025-08-12 05:13:52'),
(177, 1, 8, '2025-08-12 05:24:55', '2025-08-12 05:24:55'),
(178, 1, 2, '2025-08-12 05:43:38', '2025-08-12 05:43:38'),
(179, 1, 8, '2025-08-12 05:45:06', '2025-08-12 05:45:06'),
(180, 2, 2, '2025-08-14 08:19:11', '2025-08-14 08:19:11'),
(181, 16, 8, '2025-08-21 01:03:56', '2025-08-21 01:03:56'),
(182, 16, 8, '2025-08-21 01:04:33', '2025-08-21 01:04:33'),
(183, 17, 4, '2025-08-21 01:16:21', '2025-08-21 01:16:21'),
(184, 19, 3, '2025-08-21 02:00:46', '2025-08-21 02:00:46'),
(185, 20, 3, '2025-08-22 01:10:43', '2025-08-22 01:10:43'),
(186, 20, 8, '2025-08-22 01:11:20', '2025-08-22 01:11:20'),
(187, 20, 8, '2025-08-22 01:11:36', '2025-08-22 01:11:36'),
(188, 20, 3, '2025-08-22 01:11:59', '2025-08-22 01:11:59'),
(189, 1, 2, '2025-08-23 03:01:41', '2025-08-23 03:01:41'),
(190, 1, 8, '2025-08-23 03:02:14', '2025-08-23 03:02:14'),
(191, 20, 8, '2025-08-23 13:21:18', '2025-08-23 13:21:18'),
(192, 20, 8, '2025-08-23 13:22:24', '2025-08-23 13:22:24'),
(193, 1, 8, '2025-08-25 02:55:41', '2025-08-25 02:55:41'),
(194, 1, 8, '2025-08-25 02:56:04', '2025-08-25 02:56:04'),
(195, 1, 8, '2025-08-25 03:14:13', '2025-08-25 03:14:13'),
(196, 1, 8, '2025-08-25 03:16:59', '2025-08-25 03:16:59'),
(197, 1, 8, '2025-08-25 03:20:26', '2025-08-25 03:20:26'),
(198, 1, 8, '2025-08-25 03:21:04', '2025-08-25 03:21:04'),
(199, 1, 8, '2025-08-25 03:23:07', '2025-08-25 03:23:07'),
(200, 1, 3, '2025-08-25 03:23:28', '2025-08-25 03:23:28'),
(201, 1, 3, '2025-08-25 03:27:45', '2025-08-25 03:27:45'),
(202, 1, 3, '2025-08-25 03:29:03', '2025-08-25 03:29:03'),
(203, 1, 3, '2025-08-25 03:29:58', '2025-08-25 03:29:58'),
(204, 1, 3, '2025-08-25 03:31:52', '2025-08-25 03:31:52'),
(205, 1, 3, '2025-08-25 03:32:05', '2025-08-25 03:32:05'),
(206, 1, 3, '2025-08-25 03:34:08', '2025-08-25 03:34:08'),
(207, 1, 3, '2025-08-25 03:34:23', '2025-08-25 03:34:23'),
(208, 1, 3, '2025-08-25 03:34:56', '2025-08-25 03:34:56'),
(209, 1, 3, '2025-08-25 03:35:22', '2025-08-25 03:35:22'),
(210, 1, 3, '2025-08-25 03:36:04', '2025-08-25 03:36:04'),
(211, 1, 3, '2025-08-25 03:36:24', '2025-08-25 03:36:24'),
(212, 1, 3, '2025-08-25 03:36:38', '2025-08-25 03:36:38'),
(213, 1, 3, '2025-08-25 03:36:55', '2025-08-25 03:36:55'),
(214, 1, 3, '2025-08-25 03:37:06', '2025-08-25 03:37:06'),
(215, 1, 3, '2025-08-25 03:37:13', '2025-08-25 03:37:13'),
(216, 1, 3, '2025-08-25 03:37:24', '2025-08-25 03:37:24'),
(217, 1, 3, '2025-08-25 03:37:40', '2025-08-25 03:37:40'),
(218, 1, 3, '2025-08-25 03:38:00', '2025-08-25 03:38:00'),
(219, 1, 5, '2025-08-25 03:38:09', '2025-08-25 03:38:09'),
(220, 1, 3, '2025-08-25 04:41:13', '2025-08-25 04:41:13'),
(221, 1, 2, '2025-08-25 04:45:19', '2025-08-25 04:45:19'),
(222, 1, 8, '2025-08-25 04:47:03', '2025-08-25 04:47:03'),
(223, 1, 8, '2025-08-25 04:47:41', '2025-08-25 04:47:41'),
(224, 1, 8, '2025-08-25 04:47:45', '2025-08-25 04:47:45'),
(225, 1, 8, '2025-08-25 04:48:05', '2025-08-25 04:48:05'),
(226, 1, 4, '2025-08-25 04:51:51', '2025-08-25 04:51:51'),
(227, 1, 8, '2025-08-25 05:00:57', '2025-08-25 05:00:57'),
(228, 1, 3, '2025-08-25 05:01:28', '2025-08-25 05:01:28'),
(229, 1, 3, '2025-08-25 05:04:11', '2025-08-25 05:04:11'),
(230, 1, 3, '2025-08-25 05:09:38', '2025-08-25 05:09:38'),
(231, 1, 3, '2025-08-25 05:09:56', '2025-08-25 05:09:56'),
(232, 1, 3, '2025-08-25 05:11:46', '2025-08-25 05:11:46'),
(233, 1, 3, '2025-08-25 06:32:37', '2025-08-25 06:32:37'),
(234, 1, 3, '2025-08-25 06:32:41', '2025-08-25 06:32:41'),
(235, 1, 3, '2025-08-25 06:32:48', '2025-08-25 06:32:48'),
(236, 1, 8, '2025-08-26 11:04:31', '2025-08-26 11:04:31'),
(237, 1, 3, '2025-08-26 11:04:42', '2025-08-26 11:04:42'),
(238, 3, 3, '2025-08-26 11:09:33', '2025-08-26 11:09:33'),
(239, 3, 4, '2025-08-26 11:09:43', '2025-08-26 11:09:43'),
(240, 3, 3, '2025-08-26 11:09:49', '2025-08-26 11:09:49'),
(241, 3, 6, '2025-08-26 11:54:34', '2025-08-26 11:54:34'),
(242, 3, 4, '2025-08-26 11:55:13', '2025-08-26 11:55:13'),
(243, 3, 3, '2025-08-26 11:57:21', '2025-08-26 11:57:21'),
(244, 3, 3, '2025-08-26 11:57:29', '2025-08-26 11:57:29'),
(245, 1, 5, '2025-08-27 00:30:24', '2025-08-27 00:30:24'),
(246, 1, 4, '2025-08-27 00:30:38', '2025-08-27 00:30:38'),
(247, 1, 4, '2025-08-27 00:32:13', '2025-08-27 00:32:13'),
(248, 16, 4, '2025-08-27 01:56:19', '2025-08-27 01:56:19'),
(249, 16, 4, '2025-08-27 02:20:37', '2025-08-27 02:20:37'),
(250, 16, 6, '2025-08-27 02:21:48', '2025-08-27 02:21:48'),
(251, 16, 6, '2025-08-27 02:21:51', '2025-08-27 02:21:51'),
(252, 16, 8, '2025-08-27 02:22:03', '2025-08-27 02:22:03'),
(253, 16, 4, '2025-08-27 02:23:06', '2025-08-27 02:23:06'),
(254, 16, 4, '2025-08-27 06:03:49', '2025-08-27 06:03:49'),
(255, 16, 8, '2025-08-27 06:04:09', '2025-08-27 06:04:09'),
(256, 1, 3, '2025-08-27 06:59:21', '2025-08-27 06:59:21'),
(257, 1, 1, '2025-08-27 12:31:13', '2025-08-27 12:31:13'),
(258, 1, 12, '2025-08-28 07:59:20', '2025-08-28 07:59:20'),
(259, 3, 3, '2025-08-28 09:21:15', '2025-08-28 09:21:15'),
(260, 3, 3, '2025-08-28 09:27:13', '2025-08-28 09:27:13'),
(261, 3, 3, '2025-08-28 09:27:31', '2025-08-28 09:27:31'),
(262, 2, 5, '2025-08-29 01:35:22', '2025-08-29 01:35:22'),
(263, 2, 5, '2025-08-29 01:36:44', '2025-08-29 01:36:44'),
(264, 2, 3, '2025-08-29 01:37:24', '2025-08-29 01:37:24'),
(265, 2, 2, '2025-08-29 01:37:47', '2025-08-29 01:37:47'),
(266, 2, 1, '2025-08-29 01:37:51', '2025-08-29 01:37:51'),
(267, 2, 12, '2025-08-29 01:38:08', '2025-08-29 01:38:08'),
(268, 2, 8, '2025-08-29 01:38:12', '2025-08-29 01:38:12'),
(269, 2, 12, '2025-08-29 01:38:16', '2025-08-29 01:38:16'),
(270, 1, 3, '2025-08-29 01:43:16', '2025-08-29 01:43:16'),
(271, 22, 2, '2025-08-29 01:51:45', '2025-08-29 01:51:45'),
(272, 22, 3, '2025-08-29 01:51:58', '2025-08-29 01:51:58'),
(273, 22, 4, '2025-08-29 01:52:22', '2025-08-29 01:52:22'),
(274, 22, 4, '2025-08-29 03:23:37', '2025-08-29 03:23:37'),
(275, 22, 4, '2025-08-29 03:23:44', '2025-08-29 03:23:44'),
(276, 22, 8, '2025-08-29 04:46:04', '2025-08-29 04:46:04'),
(277, 22, 7, '2025-08-29 04:46:07', '2025-08-29 04:46:07'),
(278, 22, 12, '2025-08-29 04:46:09', '2025-08-29 04:46:09'),
(279, 22, 9, '2025-08-29 04:46:13', '2025-08-29 04:46:13'),
(280, 22, 12, '2025-08-29 04:46:15', '2025-08-29 04:46:15'),
(281, 1, 13, '2025-08-29 05:14:46', '2025-08-29 05:14:46'),
(282, 1, 2, '2025-08-29 05:26:46', '2025-08-29 05:26:46'),
(283, 22, 7, '2025-08-29 05:40:12', '2025-08-29 05:40:12'),
(284, 22, 6, '2025-08-29 05:40:50', '2025-08-29 05:40:50'),
(285, 22, 7, '2025-08-29 05:40:56', '2025-08-29 05:40:56'),
(286, 22, 7, '2025-08-29 05:56:02', '2025-08-29 05:56:02'),
(287, 22, 7, '2025-08-29 05:57:03', '2025-08-29 05:57:03'),
(288, 22, 8, '2025-08-29 05:58:09', '2025-08-29 05:58:09'),
(289, 22, 12, '2025-08-29 05:58:53', '2025-08-29 05:58:53'),
(290, 22, 2, '2025-08-29 05:59:03', '2025-08-29 05:59:03'),
(291, 22, 1, '2025-08-29 05:59:15', '2025-08-29 05:59:15'),
(292, 22, 1, '2025-08-29 06:05:37', '2025-08-29 06:05:37'),
(293, 22, 8, '2025-08-29 06:05:44', '2025-08-29 06:05:44'),
(294, 22, 3, '2025-08-29 06:10:11', '2025-08-29 06:10:11'),
(295, 22, 12, '2025-08-29 06:48:02', '2025-08-29 06:48:02'),
(296, 22, 2, '2025-08-29 07:03:44', '2025-08-29 07:03:44'),
(297, 22, 1, '2025-08-29 07:03:54', '2025-08-29 07:03:54'),
(298, 1, 1, '2025-08-29 07:08:35', '2025-08-29 07:08:35'),
(299, 22, 12, '2025-08-29 07:10:36', '2025-08-29 07:10:36'),
(300, 1, 1, '2025-08-29 07:20:19', '2025-08-29 07:20:19'),
(301, 1, 1, '2025-08-29 07:20:33', '2025-08-29 07:20:33'),
(302, 1, 1, '2025-08-29 07:20:49', '2025-08-29 07:20:49'),
(303, 1, 1, '2025-08-29 07:21:00', '2025-08-29 07:21:00'),
(304, 1, 1, '2025-08-29 07:21:32', '2025-08-29 07:21:32'),
(305, 1, 1, '2025-08-29 07:21:58', '2025-08-29 07:21:58'),
(306, 1, 1, '2025-08-29 07:22:18', '2025-08-29 07:22:18'),
(307, 1, 2, '2025-08-29 07:22:32', '2025-08-29 07:22:32'),
(308, 1, 2, '2025-08-29 07:23:29', '2025-08-29 07:23:29'),
(309, 1, 1, '2025-08-29 07:25:49', '2025-08-29 07:25:49'),
(310, 1, 12, '2025-08-29 07:26:02', '2025-08-29 07:26:02'),
(311, 22, 12, '2025-08-29 08:21:27', '2025-08-29 08:21:27'),
(312, 22, 16, '2025-08-29 08:26:04', '2025-08-29 08:26:04'),
(313, 22, 16, '2025-08-29 08:26:18', '2025-08-29 08:26:18'),
(314, 22, 1, '2025-08-29 08:27:30', '2025-08-29 08:27:30'),
(315, 2, 1, '2025-08-29 08:36:44', '2025-08-29 08:36:44'),
(316, 2, 2, '2025-08-29 08:36:52', '2025-08-29 08:36:52'),
(317, 2, 3, '2025-08-29 08:36:58', '2025-08-29 08:36:58'),
(318, 2, 16, '2025-08-29 08:45:18', '2025-08-29 08:45:18'),
(319, 2, 16, '2025-08-29 08:46:23', '2025-08-29 08:46:23'),
(320, 2, 12, '2025-08-29 08:51:17', '2025-08-29 08:51:17'),
(321, 21, 14, '2025-08-30 07:26:27', '2025-08-30 07:26:27'),
(322, 21, 18, '2025-08-30 07:39:04', '2025-08-30 07:39:04'),
(323, 20, 18, '2025-08-30 07:49:40', '2025-08-30 07:49:40'),
(324, 2, 18, '2025-09-01 01:08:52', '2025-09-01 01:08:52'),
(325, 2, 18, '2025-09-01 01:14:10', '2025-09-01 01:14:10'),
(326, 2, 18, '2025-09-01 01:31:02', '2025-09-01 01:31:02'),
(327, 2, 18, '2025-09-01 01:36:39', '2025-09-01 01:36:39'),
(328, 2, 18, '2025-09-01 01:40:27', '2025-09-01 01:40:27'),
(329, 2, 19, '2025-09-01 03:04:53', '2025-09-01 03:04:53'),
(330, 2, 19, '2025-09-01 03:05:39', '2025-09-01 03:05:39'),
(331, 2, 15, '2025-09-01 03:18:30', '2025-09-01 03:18:30'),
(332, 2, 20, '2025-09-01 03:18:43', '2025-09-01 03:18:43'),
(333, 2, 2, '2025-09-01 03:23:14', '2025-09-01 03:23:14'),
(334, 2, 20, '2025-09-01 03:23:52', '2025-09-01 03:23:52'),
(335, 2, 19, '2025-09-01 03:31:33', '2025-09-01 03:31:33'),
(336, 2, 20, '2025-09-01 05:13:43', '2025-09-01 05:13:43'),
(337, 2, 19, '2025-09-01 05:13:46', '2025-09-01 05:13:46'),
(338, 2, 19, '2025-09-01 05:27:07', '2025-09-01 05:27:07'),
(339, 2, 21, '2025-09-01 06:04:43', '2025-09-01 06:04:43'),
(340, 16, 2, '2025-09-01 06:24:23', '2025-09-01 06:24:23'),
(341, 16, 21, '2025-09-01 06:24:38', '2025-09-01 06:24:38'),
(342, 16, 2, '2025-09-01 06:26:12', '2025-09-01 06:26:12'),
(343, 16, 17, '2025-09-01 06:26:21', '2025-09-01 06:26:21'),
(344, 16, 20, '2025-09-01 06:27:10', '2025-09-01 06:27:10'),
(345, 16, 19, '2025-09-01 06:27:24', '2025-09-01 06:27:24'),
(346, 2, 21, '2025-09-01 06:29:15', '2025-09-01 06:29:15'),
(347, 2, 22, '2025-09-01 06:42:20', '2025-09-01 06:42:20'),
(348, 2, 22, '2025-09-01 07:26:59', '2025-09-01 07:26:59'),
(349, 2, 23, '2025-09-01 07:40:52', '2025-09-01 07:40:52'),
(350, 2, 23, '2025-09-01 07:57:38', '2025-09-01 07:57:38'),
(351, 2, 24, '2025-09-01 08:08:07', '2025-09-01 08:08:07'),
(352, 2, 23, '2025-09-01 08:08:14', '2025-09-01 08:08:14'),
(353, 2, 23, '2025-09-01 08:08:51', '2025-09-01 08:08:51'),
(354, 2, 24, '2025-09-01 08:08:57', '2025-09-01 08:08:57'),
(355, 2, 22, '2025-09-01 08:15:00', '2025-09-01 08:15:00'),
(356, 2, 25, '2025-09-01 08:15:13', '2025-09-01 08:15:13'),
(357, 2, 22, '2025-09-01 08:18:47', '2025-09-01 08:18:47'),
(358, 2, 22, '2025-09-01 08:18:50', '2025-09-01 08:18:50'),
(359, 2, 21, '2025-09-01 08:19:04', '2025-09-01 08:19:04'),
(360, 2, 21, '2025-09-01 08:19:06', '2025-09-01 08:19:06'),
(361, 2, 22, '2025-09-01 08:26:41', '2025-09-01 08:26:41'),
(362, 2, 26, '2025-09-01 08:35:15', '2025-09-01 08:35:15'),
(363, 1, 18, '2025-09-02 06:20:06', '2025-09-02 06:20:06'),
(364, 20, 18, '2025-09-02 06:25:35', '2025-09-02 06:25:35'),
(365, 20, 18, '2025-09-02 06:26:13', '2025-09-02 06:26:13'),
(366, 1, 18, '2025-09-02 08:43:23', '2025-09-02 08:43:23'),
(367, 1, 18, '2025-09-02 08:46:54', '2025-09-02 08:46:54'),
(368, 1, 18, '2025-09-02 08:47:11', '2025-09-02 08:47:11'),
(369, 1, 12, '2025-09-02 08:47:52', '2025-09-02 08:47:52'),
(370, 1, 28, '2025-09-02 08:48:16', '2025-09-02 08:48:16'),
(371, 1, 22, '2025-09-02 08:51:28', '2025-09-02 08:51:28'),
(372, 1, 21, '2025-09-02 08:52:33', '2025-09-02 08:52:33'),
(373, 1, 21, '2025-09-02 08:54:33', '2025-09-02 08:54:33'),
(374, 1, 21, '2025-09-02 08:56:19', '2025-09-02 08:56:19'),
(375, 1, 31, '2025-09-02 08:56:56', '2025-09-02 08:56:56'),
(376, 1, 31, '2025-09-02 09:03:31', '2025-09-02 09:03:31'),
(377, 1, 26, '2025-09-04 06:12:42', '2025-09-04 06:12:42'),
(378, 1, 15, '2025-09-05 14:31:04', '2025-09-05 14:31:04'),
(379, 1, 2, '2025-09-05 14:36:06', '2025-09-05 14:36:06'),
(380, 1, 2, '2025-09-08 06:14:31', '2025-09-08 06:14:31'),
(381, 1, 2, '2025-09-09 05:54:06', '2025-09-09 05:54:06'),
(382, 1, 2, '2025-09-09 05:54:31', '2025-09-09 05:54:31'),
(383, 1, 2, '2025-09-09 05:54:50', '2025-09-09 05:54:50'),
(384, 1, 2, '2025-09-10 01:28:01', '2025-09-10 01:28:01'),
(385, 23, 20, '2025-09-11 03:21:22', '2025-09-11 03:21:22'),
(386, 23, 26, '2025-09-11 03:22:57', '2025-09-11 03:22:57'),
(387, 23, 16, '2025-09-11 04:50:18', '2025-09-11 04:50:18'),
(388, 23, 26, '2025-09-11 05:09:30', '2025-09-11 05:09:30'),
(389, 23, 17, '2025-09-11 05:09:49', '2025-09-11 05:09:49'),
(390, 23, 30, '2025-09-11 05:11:01', '2025-09-11 05:11:01'),
(391, 23, 22, '2025-09-11 05:15:26', '2025-09-11 05:15:26'),
(392, 23, 15, '2025-09-11 05:15:34', '2025-09-11 05:15:34'),
(393, 23, 22, '2025-09-11 05:35:30', '2025-09-11 05:35:30'),
(394, 23, 26, '2025-09-11 05:49:20', '2025-09-11 05:49:20'),
(395, 23, 12, '2025-09-11 05:50:53', '2025-09-11 05:50:53'),
(396, 2, 22, '2025-09-15 09:56:53', '2025-09-15 09:56:53'),
(397, 3, 22, '2025-09-16 07:13:28', '2025-09-16 07:13:28'),
(398, 3, 22, '2025-09-16 07:13:34', '2025-09-16 07:13:34'),
(399, 3, 22, '2025-09-18 14:01:01', '2025-09-18 14:01:01'),
(400, 3, 30, '2025-09-24 00:13:32', '2025-09-24 00:13:32'),
(401, 3, 22, '2025-09-24 11:06:51', '2025-09-24 11:06:51'),
(402, 3, 22, '2025-09-25 04:45:32', '2025-09-25 04:45:32'),
(403, 3, 22, '2025-09-25 04:56:54', '2025-09-25 04:56:54'),
(404, 3, 30, '2025-09-25 04:57:13', '2025-09-25 04:57:13'),
(405, 3, 30, '2025-09-25 04:57:53', '2025-09-25 04:57:53'),
(406, 3, 16, '2025-09-25 04:57:55', '2025-09-25 04:57:55'),
(407, 3, 16, '2025-09-25 05:36:54', '2025-09-25 05:36:54'),
(408, 3, 30, '2025-09-25 05:38:10', '2025-09-25 05:38:10'),
(409, 3, 30, '2025-09-25 05:38:16', '2025-09-25 05:38:16'),
(410, 3, 12, '2025-09-25 05:39:12', '2025-09-25 05:39:12'),
(411, 3, 3, '2025-09-25 05:39:59', '2025-09-25 05:39:59'),
(412, 3, 3, '2025-09-25 05:40:05', '2025-09-25 05:40:05'),
(413, 3, 3, '2025-09-25 05:40:25', '2025-09-25 05:40:25'),
(414, 3, 3, '2025-09-25 05:40:38', '2025-09-25 05:40:38'),
(415, 3, 3, '2025-09-25 05:40:49', '2025-09-25 05:40:49'),
(416, 3, 3, '2025-09-25 05:40:55', '2025-09-25 05:40:55'),
(417, 3, 3, '2025-09-25 05:41:00', '2025-09-25 05:41:00'),
(418, 3, 6, '2025-09-25 05:41:28', '2025-09-25 05:41:28'),
(419, 3, 22, '2025-09-25 05:42:30', '2025-09-25 05:42:30'),
(420, 3, 22, '2025-09-25 05:43:39', '2025-09-25 05:43:39'),
(421, 23, 31, '2025-10-06 01:00:53', '2025-10-06 01:00:53'),
(422, 23, 22, '2025-10-06 01:33:25', '2025-10-06 01:33:25'),
(423, 23, 22, '2025-10-06 01:33:30', '2025-10-06 01:33:30'),
(424, 23, 31, '2025-10-06 02:04:56', '2025-10-06 02:04:56'),
(425, 23, 31, '2025-10-06 02:08:30', '2025-10-06 02:08:30'),
(426, 23, 31, '2025-10-06 02:08:38', '2025-10-06 02:08:38'),
(427, 23, 31, '2025-10-06 02:08:51', '2025-10-06 02:08:51'),
(428, 23, 16, '2025-10-07 07:13:50', '2025-10-07 07:13:50'),
(429, 23, 16, '2025-10-07 07:18:17', '2025-10-07 07:18:17'),
(430, 23, 16, '2025-10-07 07:21:50', '2025-10-07 07:21:50'),
(431, 23, 16, '2025-10-07 07:22:05', '2025-10-07 07:22:05'),
(432, 23, 31, '2025-10-07 07:23:12', '2025-10-07 07:23:12'),
(433, 23, 16, '2025-10-07 07:38:15', '2025-10-07 07:38:15'),
(434, 23, 31, '2025-10-07 07:38:25', '2025-10-07 07:38:25'),
(435, 23, 15, '2025-10-07 07:38:43', '2025-10-07 07:38:43'),
(436, 23, 32, '2025-10-07 07:47:09', '2025-10-07 07:47:09'),
(437, 23, 32, '2025-10-07 07:48:05', '2025-10-07 07:48:05'),
(438, 23, 32, '2025-10-07 07:49:49', '2025-10-07 07:49:49'),
(439, 23, 32, '2025-10-08 01:45:47', '2025-10-08 01:45:47'),
(440, 23, 15, '2025-10-08 01:48:26', '2025-10-08 01:48:26'),
(441, 23, 33, '2025-10-08 02:33:50', '2025-10-08 02:33:50'),
(442, 23, 33, '2025-10-08 03:51:08', '2025-10-08 03:51:08'),
(443, 23, 33, '2025-10-08 03:57:08', '2025-10-08 03:57:08'),
(444, 23, 32, '2025-10-08 07:03:13', '2025-10-08 07:03:13'),
(445, 23, 32, '2025-10-08 07:03:29', '2025-10-08 07:03:29'),
(446, 23, 33, '2025-10-08 07:04:19', '2025-10-08 07:04:19'),
(447, 23, 33, '2025-10-08 07:07:21', '2025-10-08 07:07:21'),
(448, 23, 33, '2025-10-08 07:50:30', '2025-10-08 07:50:30'),
(449, 23, 33, '2025-10-08 07:55:11', '2025-10-08 07:55:11'),
(450, 23, 33, '2025-10-08 08:03:16', '2025-10-08 08:03:16'),
(451, 23, 33, '2025-10-08 08:03:50', '2025-10-08 08:03:50'),
(452, 23, 33, '2025-10-08 08:15:30', '2025-10-08 08:15:30'),
(453, 23, 33, '2025-10-08 08:23:04', '2025-10-08 08:23:04'),
(454, 23, 33, '2025-10-08 08:27:58', '2025-10-08 08:27:58'),
(455, 23, 33, '2025-10-08 08:35:46', '2025-10-08 08:35:46'),
(456, 23, 33, '2025-10-08 08:39:10', '2025-10-08 08:39:10'),
(457, 23, 33, '2025-10-08 08:43:59', '2025-10-08 08:43:59'),
(458, 23, 33, '2025-10-08 08:46:18', '2025-10-08 08:46:18'),
(459, 23, 33, '2025-10-13 05:03:46', '2025-10-13 05:03:46'),
(460, 23, 33, '2025-10-13 05:21:04', '2025-10-13 05:21:04'),
(461, 23, 33, '2025-10-13 05:24:34', '2025-10-13 05:24:34'),
(462, 23, 33, '2025-10-14 00:43:43', '2025-10-14 00:43:43'),
(463, 23, 33, '2025-10-14 01:50:20', '2025-10-14 01:50:20'),
(464, 23, 33, '2025-10-14 02:17:26', '2025-10-14 02:17:26'),
(465, 23, 33, '2025-10-14 02:18:54', '2025-10-14 02:18:54'),
(466, 23, 33, '2025-10-14 02:38:04', '2025-10-14 02:38:04'),
(467, 23, 33, '2025-10-14 02:42:56', '2025-10-14 02:42:56'),
(468, 23, 33, '2025-10-14 02:45:13', '2025-10-14 02:45:13'),
(469, 23, 32, '2025-10-14 02:51:38', '2025-10-14 02:51:38'),
(470, 23, 34, '2025-10-14 02:55:41', '2025-10-14 02:55:41'),
(471, 23, 34, '2025-10-14 02:57:02', '2025-10-14 02:57:02'),
(472, 23, 34, '2025-10-14 03:04:07', '2025-10-14 03:04:07'),
(473, 23, 34, '2025-10-14 03:10:57', '2025-10-14 03:10:57'),
(474, 20, 18, '2025-10-17 13:24:17', '2025-10-17 13:24:17'),
(475, 20, 33, '2025-10-17 13:24:30', '2025-10-17 13:24:30'),
(476, 20, 33, '2025-10-17 14:17:15', '2025-10-17 14:17:15'),
(477, 20, 18, '2025-10-17 14:17:28', '2025-10-17 14:17:28'),
(478, 20, 30, '2025-10-17 14:19:14', '2025-10-17 14:19:14'),
(479, 24, 15, '2025-10-18 06:09:35', '2025-10-18 06:09:35'),
(480, 24, 33, '2025-10-18 06:09:47', '2025-10-18 06:09:47'),
(481, 17, 15, '2025-10-27 00:01:53', '2025-10-27 00:01:53'),
(482, 23, 32, '2025-10-31 07:31:54', '2025-10-31 07:31:54'),
(483, 23, 34, '2025-10-31 07:32:26', '2025-10-31 07:32:26'),
(484, 23, 34, '2025-11-10 00:36:49', '2025-11-10 00:36:49'),
(485, 23, 32, '2025-11-10 00:37:31', '2025-11-10 00:37:31'),
(486, 23, 34, '2025-11-10 00:37:47', '2025-11-10 00:37:47'),
(487, 23, 33, '2025-11-10 00:37:58', '2025-11-10 00:37:58'),
(488, 23, 33, '2025-11-10 03:25:06', '2025-11-10 03:25:06'),
(489, 23, 34, '2025-11-10 03:32:24', '2025-11-10 03:32:24'),
(490, 23, 34, '2025-11-10 04:54:59', '2025-11-10 04:54:59'),
(491, 23, 33, '2025-11-10 04:55:05', '2025-11-10 04:55:05'),
(492, 23, 34, '2025-11-10 05:01:55', '2025-11-10 05:01:55'),
(493, 23, 34, '2025-11-10 06:10:17', '2025-11-10 06:10:17'),
(494, 23, 34, '2025-11-10 06:13:22', '2025-11-10 06:13:22'),
(495, 23, 33, '2025-11-10 06:13:31', '2025-11-10 06:13:31'),
(496, 23, 20, '2025-11-10 06:13:37', '2025-11-10 06:13:37'),
(497, 23, 15, '2025-11-10 06:13:49', '2025-11-10 06:13:49'),
(498, 23, 15, '2025-11-10 06:22:34', '2025-11-10 06:22:34'),
(499, 23, 15, '2025-11-10 06:23:46', '2025-11-10 06:23:46'),
(500, 23, 20, '2025-11-10 06:23:51', '2025-11-10 06:23:51'),
(501, 23, 20, '2025-11-10 06:24:18', '2025-11-10 06:24:18'),
(502, 23, 34, '2025-11-10 06:24:42', '2025-11-10 06:24:42'),
(503, 23, 20, '2025-11-10 06:24:48', '2025-11-10 06:24:48'),
(504, 23, 20, '2025-11-10 06:54:06', '2025-11-10 06:54:06'),
(505, 23, 28, '2025-11-10 06:55:42', '2025-11-10 06:55:42'),
(506, 23, 20, '2025-11-10 06:55:48', '2025-11-10 06:55:48'),
(507, 3, 15, '2025-11-10 14:05:01', '2025-11-10 14:05:01'),
(508, 3, 15, '2025-11-10 14:07:11', '2025-11-10 14:07:11'),
(509, 3, 22, '2025-11-10 14:12:26', '2025-11-10 14:12:26'),
(510, 3, 15, '2025-11-11 03:29:26', '2025-11-11 03:29:26'),
(511, 3, 20, '2025-11-11 03:29:53', '2025-11-11 03:29:53'),
(512, 3, 15, '2025-11-11 03:30:44', '2025-11-11 03:30:44'),
(513, 3, 17, '2025-11-11 03:30:55', '2025-11-11 03:30:55'),
(514, 3, 15, '2025-11-11 03:31:35', '2025-11-11 03:31:35'),
(515, 23, 34, '2025-11-11 07:51:24', '2025-11-11 07:51:24'),
(516, 3, 34, '2025-11-11 09:00:49', '2025-11-11 09:00:49'),
(517, 23, 34, '2025-11-12 19:34:17', '2025-11-12 19:34:17'),
(518, 23, 34, '2025-11-12 19:34:52', '2025-11-12 19:34:52'),
(519, 23, 13, '2025-11-12 19:35:29', '2025-11-12 19:35:29'),
(520, 24, 15, '2025-11-13 23:33:49', '2025-11-13 23:33:49'),
(521, 3, 34, '2025-11-15 00:28:00', '2025-11-15 00:28:00'),
(522, 3, 34, '2025-11-15 00:30:58', '2025-11-15 00:30:58'),
(523, 3, 33, '2025-11-15 00:31:01', '2025-11-15 00:31:01'),
(524, 3, 17, '2025-11-15 00:31:05', '2025-11-15 00:31:05'),
(525, 3, 17, '2025-11-15 00:31:16', '2025-11-15 00:31:16'),
(526, 3, 28, '2025-11-15 00:31:19', '2025-11-15 00:31:19'),
(527, 3, 34, '2025-11-15 00:34:43', '2025-11-15 00:34:43'),
(528, 3, 17, '2025-11-15 00:40:11', '2025-11-15 00:40:11'),
(529, 3, 17, '2025-11-15 00:42:23', '2025-11-15 00:42:23'),
(530, 3, 34, '2025-11-15 00:42:28', '2025-11-15 00:42:28'),
(531, 3, 34, '2025-11-15 00:46:10', '2025-11-15 00:46:10'),
(532, 3, 15, '2025-11-15 00:51:04', '2025-11-15 00:51:04'),
(533, 23, 34, '2025-11-18 00:55:22', '2025-11-18 00:55:22'),
(534, 23, 34, '2025-11-18 00:56:07', '2025-11-18 00:56:07'),
(535, 23, 34, '2025-11-18 00:56:17', '2025-11-18 00:56:17'),
(536, 23, 34, '2025-11-18 00:56:35', '2025-11-18 00:56:35'),
(537, 23, 34, '2025-11-18 00:56:36', '2025-11-18 00:56:36'),
(538, 23, 34, '2025-11-18 00:58:44', '2025-11-18 00:58:44'),
(539, 23, 34, '2025-11-18 00:58:44', '2025-11-18 00:58:44'),
(540, 23, 34, '2025-11-18 00:59:03', '2025-11-18 00:59:03'),
(541, 23, 34, '2025-11-18 00:59:03', '2025-11-18 00:59:03'),
(542, 23, 34, '2025-11-18 01:03:25', '2025-11-18 01:03:25'),
(543, 23, 34, '2025-11-18 01:03:25', '2025-11-18 01:03:25'),
(544, 23, 34, '2025-11-18 01:03:33', '2025-11-18 01:03:33'),
(545, 23, 34, '2025-11-18 01:03:33', '2025-11-18 01:03:33'),
(546, 23, 34, '2025-11-18 01:05:54', '2025-11-18 01:05:54'),
(547, 23, 34, '2025-11-18 01:05:54', '2025-11-18 01:05:54'),
(548, 23, 34, '2025-11-18 01:05:56', '2025-11-18 01:05:56'),
(549, 23, 34, '2025-11-18 01:05:56', '2025-11-18 01:05:56'),
(550, 23, 34, '2025-11-18 01:05:57', '2025-11-18 01:05:57'),
(551, 23, 34, '2025-11-18 01:05:57', '2025-11-18 01:05:57'),
(552, 23, 34, '2025-11-18 01:06:00', '2025-11-18 01:06:00'),
(553, 23, 34, '2025-11-18 01:06:00', '2025-11-18 01:06:00'),
(554, 23, 34, '2025-11-18 01:06:16', '2025-11-18 01:06:16'),
(555, 23, 34, '2025-11-18 01:06:16', '2025-11-18 01:06:16'),
(556, 23, 34, '2025-11-18 01:07:26', '2025-11-18 01:07:26'),
(557, 23, 34, '2025-11-18 01:07:26', '2025-11-18 01:07:26'),
(558, 23, 34, '2025-11-18 02:37:58', '2025-11-18 02:37:58'),
(559, 23, 34, '2025-11-18 02:38:19', '2025-11-18 02:38:19'),
(560, 23, 34, '2025-11-18 02:43:56', '2025-11-18 02:43:56'),
(561, 23, 34, '2025-11-18 02:43:56', '2025-11-18 02:43:56'),
(562, 23, 34, '2025-11-18 02:44:17', '2025-11-18 02:44:17'),
(563, 23, 34, '2025-11-18 02:44:17', '2025-11-18 02:44:17'),
(564, 23, 34, '2025-11-18 02:44:23', '2025-11-18 02:44:23'),
(565, 23, 34, '2025-11-18 02:44:23', '2025-11-18 02:44:23'),
(566, 23, 34, '2025-11-18 02:44:38', '2025-11-18 02:44:38'),
(567, 23, 34, '2025-11-18 02:44:38', '2025-11-18 02:44:38'),
(568, 23, 34, '2025-11-18 02:45:12', '2025-11-18 02:45:12'),
(569, 23, 34, '2025-11-18 02:45:12', '2025-11-18 02:45:12'),
(570, 23, 34, '2025-11-18 02:45:22', '2025-11-18 02:45:22'),
(571, 23, 34, '2025-11-18 02:45:22', '2025-11-18 02:45:22'),
(572, 23, 34, '2025-11-18 02:45:28', '2025-11-18 02:45:28'),
(573, 23, 34, '2025-11-18 02:45:28', '2025-11-18 02:45:28'),
(574, 23, 34, '2025-11-18 02:47:24', '2025-11-18 02:47:24'),
(575, 23, 34, '2025-11-18 02:47:24', '2025-11-18 02:47:24'),
(576, 23, 34, '2025-11-18 02:47:32', '2025-11-18 02:47:32'),
(577, 23, 34, '2025-11-18 02:47:32', '2025-11-18 02:47:32'),
(578, 23, 34, '2025-11-18 02:48:07', '2025-11-18 02:48:07'),
(579, 23, 34, '2025-11-18 02:48:08', '2025-11-18 02:48:08'),
(580, 23, 34, '2025-11-18 02:48:27', '2025-11-18 02:48:27'),
(581, 23, 34, '2025-11-18 02:48:27', '2025-11-18 02:48:27'),
(582, 23, 34, '2025-11-18 02:48:41', '2025-11-18 02:48:41'),
(583, 23, 34, '2025-11-18 02:48:41', '2025-11-18 02:48:41'),
(584, 23, 34, '2025-11-18 02:50:15', '2025-11-18 02:50:15'),
(585, 23, 34, '2025-11-18 02:50:16', '2025-11-18 02:50:16'),
(586, 23, 20, '2025-11-18 02:51:36', '2025-11-18 02:51:36'),
(587, 23, 34, '2025-11-18 02:53:07', '2025-11-18 02:53:07'),
(588, 23, 34, '2025-11-18 02:53:13', '2025-11-18 02:53:13'),
(589, 23, 34, '2025-11-18 02:53:25', '2025-11-18 02:53:25'),
(590, 23, 34, '2025-11-18 02:53:26', '2025-11-18 02:53:26'),
(591, 23, 34, '2025-11-18 02:53:45', '2025-11-18 02:53:45'),
(592, 23, 34, '2025-11-18 02:53:45', '2025-11-18 02:53:45'),
(593, 23, 34, '2025-11-18 02:56:27', '2025-11-18 02:56:27'),
(594, 23, 20, '2025-11-18 02:57:36', '2025-11-18 02:57:36'),
(595, 23, 34, '2025-11-18 02:57:49', '2025-11-18 02:57:49'),
(596, 23, 34, '2025-11-18 02:57:57', '2025-11-18 02:57:57'),
(597, 23, 34, '2025-11-18 03:02:07', '2025-11-18 03:02:07'),
(598, 23, 34, '2025-11-18 03:03:05', '2025-11-18 03:03:05'),
(599, 23, 34, '2025-11-18 03:03:36', '2025-11-18 03:03:36'),
(600, 23, 34, '2025-11-18 03:09:38', '2025-11-18 03:09:38'),
(601, 23, 34, '2025-11-18 05:45:16', '2025-11-18 05:45:16'),
(602, 23, 34, '2025-11-18 05:45:39', '2025-11-18 05:45:39'),
(603, 23, 34, '2025-11-18 05:46:35', '2025-11-18 05:46:35'),
(604, 23, 35, '2025-11-19 01:25:29', '2025-11-19 01:25:29'),
(605, 23, 35, '2025-11-19 01:27:16', '2025-11-19 01:27:16'),
(606, 23, 35, '2025-11-19 02:31:22', '2025-11-19 02:31:22'),
(607, 3, 35, '2025-11-20 05:11:00', '2025-11-20 05:11:00'),
(608, 3, 35, '2025-11-20 05:14:09', '2025-11-20 05:14:09'),
(609, 3, 17, '2025-11-20 05:14:23', '2025-11-20 05:14:23'),
(610, 3, 34, '2025-11-20 05:14:29', '2025-11-20 05:14:29'),
(611, 3, 34, '2025-11-20 05:14:35', '2025-11-20 05:14:35'),
(612, 3, 17, '2025-11-20 05:14:38', '2025-11-20 05:14:38'),
(613, 3, 35, '2025-11-20 05:14:45', '2025-11-20 05:14:45'),
(614, 3, 34, '2025-11-20 05:14:48', '2025-11-20 05:14:48'),
(615, 3, 33, '2025-11-20 05:14:50', '2025-11-20 05:14:50'),
(616, 3, 33, '2025-11-20 08:43:10', '2025-11-20 08:43:10'),
(617, 3, 33, '2025-11-20 08:43:21', '2025-11-20 08:43:21'),
(618, 3, 15, '2025-11-20 08:46:08', '2025-11-20 08:46:08'),
(619, 3, 33, '2025-11-20 08:46:13', '2025-11-20 08:46:13'),
(620, 3, 34, '2025-11-20 08:48:11', '2025-11-20 08:48:11'),
(621, 3, 15, '2025-11-20 08:48:25', '2025-11-20 08:48:25'),
(622, 3, 35, '2025-11-20 12:30:20', '2025-11-20 12:30:20'),
(623, 3, 28, '2025-11-20 12:30:30', '2025-11-20 12:30:30'),
(624, 3, 33, '2025-11-20 12:30:33', '2025-11-20 12:30:33'),
(625, 23, 35, '2025-11-21 02:15:01', '2025-11-21 02:15:01'),
(626, 23, 20, '2025-11-21 02:15:17', '2025-11-21 02:15:17'),
(627, 23, 35, '2025-11-21 03:03:53', '2025-11-21 03:03:53'),
(628, 23, 35, '2025-11-21 03:19:56', '2025-11-21 03:19:56'),
(629, 23, 35, '2025-11-21 03:20:33', '2025-11-21 03:20:33'),
(630, 23, 35, '2025-11-21 03:21:00', '2025-11-21 03:21:00'),
(631, 23, 35, '2025-11-21 03:27:39', '2025-11-21 03:27:39'),
(632, 23, 35, '2025-11-21 03:28:23', '2025-11-21 03:28:23'),
(633, 23, 35, '2025-11-21 03:29:42', '2025-11-21 03:29:42'),
(634, 23, 35, '2025-11-21 03:37:58', '2025-11-21 03:37:58'),
(635, 23, 35, '2025-11-22 00:12:27', '2025-11-22 00:12:27'),
(636, 23, 35, '2025-11-22 00:24:49', '2025-11-22 00:24:49'),
(637, 23, 35, '2025-11-22 00:37:25', '2025-11-22 00:37:25'),
(638, 23, 35, '2025-11-24 00:53:40', '2025-11-24 00:53:40'),
(639, 23, 35, '2025-11-24 01:19:30', '2025-11-24 01:19:30'),
(640, 23, 35, '2025-11-24 01:50:08', '2025-11-24 01:50:08'),
(641, 25, 34, '2025-12-04 01:39:26', '2025-12-04 01:39:26'),
(642, 25, 34, '2025-12-04 01:39:29', '2025-12-04 01:39:29'),
(643, 25, 34, '2025-12-04 01:39:34', '2025-12-04 01:39:34'),
(644, 25, 15, '2025-12-04 01:52:46', '2025-12-04 01:52:46'),
(645, 23, 35, '2025-12-08 04:37:29', '2025-12-08 04:37:29'),
(646, 23, 13, '2025-12-08 04:47:27', '2025-12-08 04:47:27'),
(647, 23, 15, '2025-12-08 04:47:44', '2025-12-08 04:47:44'),
(648, 25, 35, '2025-12-08 05:41:31', '2025-12-08 05:41:31'),
(649, 25, 17, '2025-12-08 05:51:22', '2025-12-08 05:51:22'),
(650, 25, 17, '2025-12-08 05:51:39', '2025-12-08 05:51:39'),
(651, 25, 34, '2025-12-08 05:51:44', '2025-12-08 05:51:44'),
(652, 25, 35, '2025-12-08 05:52:28', '2025-12-08 05:52:28'),
(653, 25, 35, '2025-12-08 05:59:55', '2025-12-08 05:59:55'),
(654, 25, 35, '2025-12-08 06:00:29', '2025-12-08 06:00:29'),
(655, 25, 35, '2025-12-08 06:00:31', '2025-12-08 06:00:31'),
(656, 25, 35, '2025-12-08 06:00:31', '2025-12-08 06:00:31'),
(657, 25, 35, '2025-12-08 06:00:32', '2025-12-08 06:00:32'),
(658, 25, 35, '2025-12-08 06:00:35', '2025-12-08 06:00:35'),
(659, 25, 35, '2025-12-08 06:00:37', '2025-12-08 06:00:37'),
(660, 25, 35, '2025-12-08 06:00:38', '2025-12-08 06:00:38'),
(661, 25, 35, '2025-12-08 06:00:40', '2025-12-08 06:00:40'),
(662, 25, 35, '2025-12-08 06:00:41', '2025-12-08 06:00:41'),
(663, 23, 33, '2025-12-08 12:24:04', '2025-12-08 12:24:04'),
(664, 23, 28, '2025-12-08 12:24:22', '2025-12-08 12:24:22'),
(665, 23, 28, '2025-12-08 12:24:27', '2025-12-08 12:24:27'),
(666, 23, 34, '2025-12-08 12:24:29', '2025-12-08 12:24:29'),
(667, 23, 35, '2025-12-09 02:04:35', '2025-12-09 02:04:35'),
(668, 23, 35, '2025-12-09 02:13:00', '2025-12-09 02:13:00'),
(669, 23, 35, '2025-12-09 02:15:20', '2025-12-09 02:15:20'),
(670, 23, 35, '2025-12-09 02:18:57', '2025-12-09 02:18:57'),
(671, 23, 35, '2025-12-09 02:40:39', '2025-12-09 02:40:39'),
(672, 23, 35, '2025-12-09 08:49:15', '2025-12-09 08:49:15'),
(673, 23, 35, '2025-12-09 08:51:30', '2025-12-09 08:51:30'),
(674, 23, 35, '2025-12-11 01:39:14', '2025-12-11 01:39:14'),
(675, 3, 33, '2025-12-12 13:24:39', '2025-12-12 13:24:39'),
(676, 25, 33, '2025-12-13 10:11:04', '2025-12-13 10:11:04'),
(677, 25, 35, '2025-12-13 10:13:10', '2025-12-13 10:13:10'),
(678, 25, 35, '2025-12-13 10:58:12', '2025-12-13 10:58:12'),
(679, 25, 35, '2025-12-13 10:58:31', '2025-12-13 10:58:31'),
(680, 25, 35, '2025-12-13 10:58:33', '2025-12-13 10:58:33'),
(681, 25, 35, '2025-12-13 11:19:42', '2025-12-13 11:19:42'),
(682, 25, 35, '2025-12-13 11:22:25', '2025-12-13 11:22:25'),
(683, 25, 35, '2025-12-13 11:34:06', '2025-12-13 11:34:06'),
(684, 24, 36, '2025-12-15 01:18:42', '2025-12-15 01:18:42'),
(685, 24, 36, '2025-12-15 01:19:18', '2025-12-15 01:19:18'),
(686, 24, 35, '2025-12-15 01:19:34', '2025-12-15 01:19:34'),
(687, 24, 33, '2025-12-15 01:19:59', '2025-12-15 01:19:59'),
(688, 24, 36, '2025-12-15 01:20:02', '2025-12-15 01:20:02'),
(689, 24, 36, '2025-12-15 01:23:06', '2025-12-15 01:23:06'),
(690, 24, 36, '2025-12-15 01:25:24', '2025-12-15 01:25:24'),
(691, 24, 36, '2025-12-15 01:26:43', '2025-12-15 01:26:43'),
(692, 24, 36, '2025-12-15 01:39:08', '2025-12-15 01:39:08'),
(693, 24, 36, '2025-12-15 03:02:16', '2025-12-15 03:02:16'),
(694, 25, 37, '2025-12-15 03:50:14', '2025-12-15 03:50:14'),
(695, 25, 37, '2025-12-15 03:50:22', '2025-12-15 03:50:22'),
(696, 25, 37, '2025-12-15 03:50:45', '2025-12-15 03:50:45'),
(697, 25, 37, '2025-12-15 04:07:17', '2025-12-15 04:07:17'),
(698, 25, 37, '2025-12-15 04:25:18', '2025-12-15 04:25:18'),
(699, 25, 37, '2025-12-15 06:00:56', '2025-12-15 06:00:56'),
(700, 25, 37, '2025-12-15 06:01:19', '2025-12-15 06:01:19'),
(701, 25, 36, '2025-12-15 06:01:27', '2025-12-15 06:01:27'),
(702, 25, 38, '2025-12-15 06:18:11', '2025-12-15 06:18:11'),
(703, 25, 38, '2025-12-15 06:41:31', '2025-12-15 06:41:31'),
(704, 25, 38, '2025-12-15 07:14:07', '2025-12-15 07:14:07'),
(705, 25, 37, '2025-12-15 07:14:12', '2025-12-15 07:14:12'),
(706, 25, 38, '2025-12-15 07:45:27', '2025-12-15 07:45:27'),
(707, 25, 38, '2025-12-15 07:46:02', '2025-12-15 07:46:02'),
(708, 25, 38, '2025-12-15 09:32:23', '2025-12-15 09:32:23'),
(709, 25, 38, '2025-12-15 09:32:27', '2025-12-15 09:32:27'),
(710, 25, 37, '2025-12-15 09:34:38', '2025-12-15 09:34:38'),
(711, 25, 15, '2025-12-15 09:42:44', '2025-12-15 09:42:44'),
(712, 25, 23, '2025-12-15 09:48:21', '2025-12-15 09:48:21'),
(713, 25, 22, '2025-12-15 09:49:14', '2025-12-15 09:49:14'),
(714, 25, 22, '2025-12-15 09:49:18', '2025-12-15 09:49:18'),
(715, 25, 22, '2025-12-15 09:49:33', '2025-12-15 09:49:33'),
(716, 25, 22, '2025-12-15 09:49:59', '2025-12-15 09:49:59'),
(717, 25, 22, '2025-12-15 09:55:48', '2025-12-15 09:55:48'),
(718, 25, 22, '2025-12-15 09:55:56', '2025-12-15 09:55:56'),
(719, 25, 23, '2025-12-15 09:56:03', '2025-12-15 09:56:03'),
(720, 25, 34, '2025-12-15 11:32:53', '2025-12-15 11:32:53'),
(721, 25, 35, '2025-12-15 11:33:11', '2025-12-15 11:33:11'),
(722, 25, 36, '2025-12-15 11:33:19', '2025-12-15 11:33:19'),
(723, 25, 37, '2025-12-15 11:33:42', '2025-12-15 11:33:42'),
(724, 25, 33, '2025-12-15 11:35:51', '2025-12-15 11:35:51'),
(725, 25, 33, '2025-12-15 11:36:24', '2025-12-15 11:36:24'),
(726, 25, 33, '2025-12-15 11:38:02', '2025-12-15 11:38:02'),
(727, 25, 35, '2025-12-15 11:38:50', '2025-12-15 11:38:50'),
(728, 25, 35, '2025-12-15 11:40:11', '2025-12-15 11:40:11'),
(729, 25, 33, '2025-12-15 12:19:03', '2025-12-15 12:19:03'),
(730, 25, 38, '2025-12-15 12:21:31', '2025-12-15 12:21:31'),
(731, 25, 38, '2025-12-15 12:25:09', '2025-12-15 12:25:09'),
(732, 25, 39, '2025-12-15 12:27:46', '2025-12-15 12:27:46'),
(733, 25, 33, '2025-12-15 12:35:26', '2025-12-15 12:35:26'),
(734, 25, 38, '2025-12-17 03:22:01', '2025-12-17 03:22:01'),
(735, 25, 36, '2025-12-17 04:08:18', '2025-12-17 04:08:18'),
(736, 25, 38, '2025-12-17 04:08:22', '2025-12-17 04:08:22'),
(737, 25, 41, '2025-12-17 05:39:42', '2025-12-17 05:39:42'),
(738, 25, 41, '2025-12-17 05:39:45', '2025-12-17 05:39:45'),
(739, 25, 41, '2025-12-17 05:39:52', '2025-12-17 05:39:52'),
(740, 25, 41, '2025-12-17 07:10:26', '2025-12-17 07:10:26'),
(741, 25, 38, '2025-12-17 08:28:43', '2025-12-17 08:28:43'),
(742, 2, 35, '2025-12-17 08:47:21', '2025-12-17 08:47:21'),
(743, 2, 38, '2025-12-17 08:48:14', '2025-12-17 08:48:14'),
(744, 2, 35, '2025-12-17 08:48:49', '2025-12-17 08:48:49'),
(745, 26, 35, '2025-12-17 21:32:25', '2025-12-17 21:32:25'),
(746, 26, 34, '2025-12-17 21:32:42', '2025-12-17 21:32:42'),
(747, 26, 33, '2025-12-17 21:32:44', '2025-12-17 21:32:44'),
(748, 2, 38, '2025-12-18 06:57:55', '2025-12-18 06:57:55'),
(749, 2, 40, '2025-12-18 06:58:33', '2025-12-18 06:58:33'),
(750, 3, 43, '2025-12-18 07:42:26', '2025-12-18 07:42:26'),
(751, 25, 44, '2025-12-18 10:47:52', '2025-12-18 10:47:52'),
(752, 25, 44, '2025-12-18 10:56:14', '2025-12-18 10:56:14'),
(753, 25, 45, '2025-12-18 10:58:43', '2025-12-18 10:58:43'),
(754, 25, 46, '2025-12-18 11:06:15', '2025-12-18 11:06:15'),
(755, 3, 44, '2025-12-18 11:24:49', '2025-12-18 11:24:49'),
(756, 3, 43, '2025-12-18 11:24:55', '2025-12-18 11:24:55'),
(757, 25, 46, '2025-12-18 13:04:01', '2025-12-18 13:04:01'),
(758, 30, 43, '2025-12-22 08:29:19', '2025-12-22 08:29:19'),
(759, 30, 33, '2025-12-22 08:29:34', '2025-12-22 08:29:34'),
(760, 30, 35, '2025-12-22 08:30:29', '2025-12-22 08:30:29'),
(761, 31, 38, '2025-12-23 04:06:09', '2025-12-23 04:06:09'),
(762, 31, 33, '2025-12-23 04:06:16', '2025-12-23 04:06:16'),
(763, 31, 33, '2025-12-23 04:07:46', '2025-12-23 04:07:46'),
(764, 30, 43, '2025-12-23 22:18:31', '2025-12-23 22:18:31'),
(765, 30, 35, '2025-12-23 22:20:09', '2025-12-23 22:20:09'),
(766, 23, 46, '2025-12-26 07:05:20', '2025-12-26 07:05:20'),
(767, 23, 44, '2025-12-26 07:05:26', '2025-12-26 07:05:26'),
(768, 23, 44, '2025-12-26 07:08:20', '2025-12-26 07:08:20'),
(769, 23, 43, '2025-12-26 07:11:58', '2025-12-26 07:11:58'),
(770, 23, 42, '2025-12-26 07:12:24', '2025-12-26 07:12:24'),
(771, 23, 44, '2025-12-26 07:50:00', '2025-12-26 07:50:00'),
(772, 23, 44, '2025-12-26 07:51:01', '2025-12-26 07:51:01'),
(773, 23, 44, '2025-12-26 07:51:01', '2025-12-26 07:51:01'),
(774, 23, 44, '2025-12-26 07:55:26', '2025-12-26 07:55:26'),
(775, 23, 44, '2025-12-26 07:55:26', '2025-12-26 07:55:26'),
(776, 23, 44, '2025-12-26 07:55:47', '2025-12-26 07:55:47'),
(777, 23, 44, '2025-12-26 07:55:47', '2025-12-26 07:55:47'),
(778, 23, 44, '2025-12-26 07:55:53', '2025-12-26 07:55:53'),
(779, 23, 44, '2025-12-26 07:55:53', '2025-12-26 07:55:53'),
(780, 23, 44, '2025-12-26 08:12:31', '2025-12-26 08:12:31'),
(781, 23, 42, '2025-12-26 08:13:05', '2025-12-26 08:13:05'),
(782, 23, 43, '2025-12-26 08:13:24', '2025-12-26 08:13:24'),
(783, 23, 38, '2025-12-26 08:13:39', '2025-12-26 08:13:39'),
(784, 23, 38, '2025-12-26 08:40:27', '2025-12-26 08:40:27'),
(785, 23, 38, '2025-12-26 08:40:34', '2025-12-26 08:40:34'),
(786, 23, 30, '2025-12-26 08:40:44', '2025-12-26 08:40:44'),
(787, 23, 35, '2025-12-26 08:41:52', '2025-12-26 08:41:52'),
(788, 23, 35, '2025-12-26 08:41:56', '2025-12-26 08:41:56'),
(789, 23, 31, '2025-12-26 08:43:16', '2025-12-26 08:43:16'),
(790, 23, 31, '2025-12-26 08:43:21', '2025-12-26 08:43:21'),
(791, 23, 31, '2025-12-26 08:43:28', '2025-12-26 08:43:28'),
(792, 23, 30, '2025-12-26 08:43:37', '2025-12-26 08:43:37'),
(793, 23, 13, '2025-12-26 08:50:16', '2025-12-26 08:50:16'),
(794, 23, 30, '2025-12-26 08:50:26', '2025-12-26 08:50:26'),
(795, 23, 13, '2025-12-26 08:54:33', '2025-12-26 08:54:33'),
(796, 23, 35, '2025-12-27 00:39:32', '2025-12-27 00:39:32'),
(797, 23, 30, '2025-12-27 00:39:41', '2025-12-27 00:39:41'),
(798, 23, 35, '2025-12-27 00:45:27', '2025-12-27 00:45:27'),
(799, 23, 38, '2025-12-27 00:48:53', '2025-12-27 00:48:53'),
(800, 23, 46, '2025-12-27 01:10:57', '2025-12-27 01:10:57'),
(801, 23, 46, '2025-12-27 01:11:00', '2025-12-27 01:11:00'),
(802, 23, 46, '2025-12-27 01:11:24', '2025-12-27 01:11:24'),
(803, 23, 46, '2025-12-27 01:12:59', '2025-12-27 01:12:59'),
(804, 23, 46, '2025-12-27 01:13:02', '2025-12-27 01:13:02'),
(805, 23, 46, '2025-12-27 02:40:05', '2025-12-27 02:40:05'),
(806, 23, 46, '2025-12-27 02:40:09', '2025-12-27 02:40:09'),
(807, 23, 46, '2025-12-27 02:42:02', '2025-12-27 02:42:02'),
(808, 23, 46, '2025-12-27 02:42:10', '2025-12-27 02:42:10'),
(809, 23, 46, '2025-12-27 02:42:14', '2025-12-27 02:42:14'),
(810, 23, 46, '2025-12-27 02:42:26', '2025-12-27 02:42:26'),
(811, 23, 43, '2025-12-27 03:01:28', '2025-12-27 03:01:28'),
(812, 23, 41, '2025-12-27 05:09:52', '2025-12-27 05:09:52'),
(813, 23, 42, '2025-12-27 05:13:26', '2025-12-27 05:13:26'),
(814, 23, 42, '2025-12-27 05:14:08', '2025-12-27 05:14:08'),
(815, 23, 34, '2025-12-29 00:58:18', '2025-12-29 00:58:18');

-- --------------------------------------------------------

--
-- Table structure for table `request_quotes`
--

CREATE TABLE `request_quotes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `location_id` bigint(20) UNSIGNED NOT NULL,
  `location` varchar(255) NOT NULL,
  `sdate` date NOT NULL,
  `edate` date NOT NULL,
  `edults` int(11) NOT NULL,
  `kids` int(11) NOT NULL,
  `agent_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`agent_ids`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `request_quotes`
--

INSERT INTO `request_quotes` (`id`, `customer_id`, `location_id`, `location`, `sdate`, `edate`, `edults`, `kids`, `agent_ids`, `created_at`, `updated_at`) VALUES
(1, 3, 1, 'Jammu and Kashmir', '2025-08-01', '2025-08-02', 2, 0, '[\"4\"]', '2025-07-02 06:23:29', '2025-07-02 06:24:43'),
(2, 1, 2, 'Manali', '2025-07-25', '2025-07-28', 5, 0, '[\"1\"]', '2025-07-04 07:29:14', '2025-07-04 07:30:39'),
(3, 1, 3, 'Puri', '2025-07-30', '2025-07-31', 2, 0, '[\"1\"]', '2025-07-04 07:33:58', '2025-07-04 07:41:08'),
(4, 3, 1, 'Jammu and Kashmir', '2025-08-06', '2025-08-31', 3, 0, '[\"4\",\"7\"]', '2025-08-06 02:32:56', '2025-08-06 02:36:27'),
(5, 3, 2, 'Manali', '2025-08-07', '2025-08-08', 2, 0, '[\"1\"]', '2025-08-06 02:34:03', '2025-08-06 02:36:27'),
(6, 4, 2, 'Manali', '2025-08-07', '2025-08-09', 3, 0, '[\"1\"]', '2025-08-06 08:47:37', '2025-08-06 08:47:38'),
(7, 4, 2, 'Manali', '2025-08-09', '2025-08-17', 4, 0, '[\"1\"]', '2025-08-06 08:53:52', '2025-08-06 08:53:54'),
(8, 1, 5, 'Singapore1', '2025-09-25', '2025-09-28', 5, 0, '[\"1\"]', '2025-08-07 07:46:08', '2025-08-07 07:46:09'),
(9, 20, 4, 'Switzerland', '2025-08-23', '2025-08-24', 2, 0, '[]', '2025-08-22 01:14:06', '2025-08-29 05:48:22'),
(10, 1, 1, 'Jammu and Kashmir', '2025-09-17', '2025-09-19', 5, 1, '[\"4\",\"7\"]', '2025-08-22 04:18:38', '2025-08-29 05:48:22'),
(11, 1, 1, 'Jammu and Kashmir', '2025-10-28', '2025-10-31', 2, 0, '[\"4\",\"7\"]', '2025-08-25 06:04:06', '2025-08-29 05:48:24'),
(12, 2, 3, 'Puri', '2025-09-13', '2025-09-20', 3, 0, '[\"1\"]', '2025-08-29 08:32:48', '2025-08-29 08:32:49'),
(13, 2, 5, 'Singapore1', '2025-09-01', '2025-09-30', 2, 0, '[\"1\",\"13\"]', '2025-09-01 06:44:49', '2025-09-01 06:44:50'),
(14, 2, 7, 'Kedarnath', '2025-09-09', '2025-09-29', 6, 0, '[\"13\"]', '2025-09-01 08:35:56', '2025-09-01 08:35:58'),
(15, 3, 3, 'Puri', '2025-09-28', '2025-09-30', 2, 2, '[\"1\",\"4\",\"13\"]', '2025-09-25 05:00:55', '2025-10-07 07:19:30'),
(16, 24, 3, 'Puri', '2025-10-14', '2025-10-16', 2, 1, '[\"1\",\"4\",\"13\"]', '2025-10-04 05:05:59', '2025-10-07 07:19:30'),
(17, 23, 4, 'Switzerland', '2025-10-31', '2025-11-03', 2, 0, NULL, '2025-10-30 06:27:34', '2025-10-30 06:27:34'),
(18, 23, 4, 'Switzerland', '2025-11-29', '2025-12-03', 3, 0, NULL, '2025-11-12 19:36:06', '2025-11-12 19:36:06'),
(19, 24, 2, 'Manali', '2025-11-27', '2025-11-30', 2, 1, NULL, '2025-11-13 05:30:44', '2025-11-13 05:30:44'),
(20, 3, 1, 'Jammu and Kashmir', '2026-11-24', '2028-01-26', 2, 2, NULL, '2025-11-20 08:46:54', '2025-11-20 08:46:54'),
(21, 25, 2, 'Manali', '2092-12-04', '2092-12-13', 2222, 55555555, NULL, '2025-12-04 01:52:16', '2025-12-04 01:52:16'),
(22, 24, 2, 'Manali', '2025-12-06', '2025-12-15', 12, 11, NULL, '2025-12-06 01:44:29', '2025-12-06 01:44:29'),
(23, 25, 1, 'Jammu and Kashmir', '2025-12-13', '2025-12-17', 1000, 100, NULL, '2025-12-13 10:42:54', '2025-12-13 10:42:54'),
(24, 25, 1, 'Jammu and Kashmir', '2025-12-15', '2033-12-15', 20, 20, NULL, '2025-12-15 05:41:00', '2025-12-15 05:41:00'),
(25, 25, 1, 'Jammu and Kashmir', '2025-12-17', '2025-12-26', 20, 20, NULL, '2025-12-16 23:56:54', '2025-12-16 23:56:54'),
(26, 25, 11, 'Kerala', '2025-12-18', '2030-12-23', 1, 0, NULL, '2025-12-18 11:05:58', '2025-12-18 11:05:58'),
(27, 25, 1, 'Jammu and Kashmir', '2025-12-19', '2025-12-22', 10, 0, NULL, '2025-12-18 13:04:49', '2025-12-18 13:04:49'),
(28, 25, 11, 'Kerala', '2025-12-20', '2025-12-26', 1, 0, NULL, '2025-12-18 13:06:46', '2025-12-18 13:06:46'),
(29, 31, 6, 'Goa', '2026-02-28', '2026-03-03', 2, 2, NULL, '2025-12-23 04:05:19', '2025-12-23 04:05:19'),
(30, 23, 1, 'Jammu and Kashmir', '2025-12-28', '2025-12-31', 5, 5, NULL, '2025-12-27 07:51:41', '2025-12-27 07:51:41'),
(31, 23, 3, 'Puri', '2026-01-23', '2026-01-26', 5, 2, NULL, '2025-12-29 01:00:03', '2025-12-29 01:00:03');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `agent_id` bigint(20) UNSIGNED NOT NULL,
  `package_id` bigint(20) UNSIGNED NOT NULL,
  `star` varchar(255) NOT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `customer_id`, `agent_id`, `package_id`, `star`, `message`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 2, '5', 'Ghh', '2025-08-06 07:15:40', '2025-08-06 07:15:40', NULL),
(2, 1, 4, 3, '4', 'Good rourney', '2025-08-07 07:13:55', '2025-08-07 07:13:55', NULL),
(3, 1, 1, 6, '3.5', 'good', '2025-08-12 05:41:19', '2025-08-12 05:41:19', NULL),
(4, 1, 1, 5, '5', 'Dd', '2025-08-23 02:39:18', '2025-08-23 02:39:18', NULL),
(5, 3, 1, 15, '5', 'test', '2025-11-22 09:12:42', '2025-11-22 09:12:42', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `search_histories`
--

CREATE TABLE `search_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `string` varchar(255) DEFAULT NULL,
  `location` bigint(20) UNSIGNED NOT NULL,
  `location_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `search_histories`
--

INSERT INTO `search_histories` (`id`, `customer_id`, `string`, `location`, `location_name`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 2, 'Manali', '2025-08-07 04:43:20', '2025-08-07 04:43:20'),
(2, 1, NULL, 2, 'Manali', '2025-08-07 04:43:46', '2025-08-07 04:43:46'),
(3, 2, 'k', 1, 'Jammu & Kashmir', '2025-08-07 04:46:01', '2025-08-07 04:46:01'),
(4, 1, NULL, 3, 'Puri', '2025-08-07 04:54:15', '2025-08-07 04:54:15'),
(5, 1, NULL, 3, 'Puri', '2025-08-07 04:57:47', '2025-08-07 04:57:47'),
(6, 1, NULL, 3, 'Puri', '2025-08-07 05:23:08', '2025-08-07 05:23:08'),
(7, 1, NULL, 1, 'Jammu and Kashmir', '2025-08-07 05:27:10', '2025-08-07 05:27:10'),
(8, 1, NULL, 3, 'Puri', '2025-08-07 05:29:11', '2025-08-07 05:29:11'),
(9, 20, NULL, 1, 'Jammu and Kashmir', '2025-08-22 01:20:21', '2025-08-22 01:20:21'),
(10, 1, NULL, 4, 'Switzerland', '2025-08-26 11:17:36', '2025-08-26 11:17:36'),
(11, 16, NULL, 3, 'Puri', '2025-09-01 06:25:45', '2025-09-01 06:25:45'),
(12, 16, NULL, 4, 'Switzerland', '2025-09-01 06:27:00', '2025-09-01 06:27:00'),
(13, 3, NULL, 3, 'Puri', '2025-11-15 00:40:06', '2025-11-15 00:40:06'),
(14, 25, NULL, 1, 'Jammu and Kashmir', '2025-12-04 01:38:43', '2025-12-04 01:38:43'),
(15, 24, NULL, 4, 'Switzerland', '2025-12-06 01:47:17', '2025-12-06 01:47:17'),
(16, 25, NULL, 1, 'Jammu and Kashmir', '2025-12-13 10:03:26', '2025-12-13 10:03:26');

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

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('8odmhA9dyJbCeC4ekOF0k68q3SuMz1nq8lLca1e6', NULL, '74.125.216.171', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSlVFUG9uY2o3VTdZRHBpZ1FoaXVLYktrYkZoSnhTTzZWejlKOGlzWCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMDMuMTkxLjIwOC41MC9+Z2V3bGlzY2EvZ3QxL2RlbGV0ZS1hY2NvdW50Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1766909336),
('av0bt1qpdDuXMvk9NgnA87oFccvoxO1M2YBFtCPM', NULL, '223.235.163.233', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicDRBWHJ1TlVCRWZwVFZSakRhdXQ5dldOYUdNd21wQW5OSlBkT2JTaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMDMuMTkxLjIwOC41MC9+Z2V3bGlzY2EvZ3QxL2FkbWluL2ludm9pY2UvMTE4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1766840962),
('CDrrtzlPgcLO93HCDlHPDkg781CtCFGw0pB1jJXN', NULL, '223.235.163.233', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiaVhOZjFsOUE5YmM2MTRnMGFoamNUQ0I2dTJNSUp3REtjbHBqUVo5SSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTE6Imh0dHA6Ly8xMDMuMTkxLjIwOC41MC9+Z2V3bGlzY2EvZ3QxL2FkbWluL2Rhc2hib2FyZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTI6ImxvZ2luX2FkbWluXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1766834442),
('dzdX3ms9vDt4jnN8tJxUl2XEVbeKEhTfn2Q6nIIg', NULL, '223.235.163.233', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlZJajlHRGR3MjNKQ0JFa3F1ZUtyd0o2emJoOG9Wejhra2N4SjUyWSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MjoibG9naW5fYWRtaW5fNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1766843909),
('jvZ6apv0fRHV3i5QfT7OzxNZMiOQh9XLrgNJuCIo', NULL, '74.125.216.171', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSDlxRzBzVk9XeUw4aGNoS1dLOHJnS2VhNTY5NjZuUGwzV095ZWh0RSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMDMuMTkxLjIwOC41MC9+Z2V3bGlzY2EvZ3QxL2RlbGV0ZS1hY2NvdW50Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1766826543),
('oQh0p6JzGZXoEzFMLzKpmQfSBNaD6z8KoH8KXWig', NULL, '74.125.216.171', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoialhpZDF3S0liZE56bDQ3MVpXOVllWDZ0MmtLbEtxT1kxUkl3OTdwSiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMDMuMTkxLjIwOC41MC9+Z2V3bGlzY2EvZ3QxL2RlbGV0ZS1hY2NvdW50Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1766909337),
('ubVyQFGvgJwww4XoBpI0jZekswqR3QaX468v8eZG', NULL, '74.125.216.169', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNTNWQWVuTnNTVW1UMGZ2bEhkSk9ucUpwbXhRNE12c1NIQ0ZSUU11eSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMDMuMTkxLjIwOC41MC9+Z2V3bGlzY2EvZ3QxL2RlbGV0ZS1hY2NvdW50Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1766913667),
('xJFqMQ4Y5Hm6UKDyr2juerc1CLznrxCYwl9Lc7gJ', NULL, '74.125.216.170', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiam5EZUxyOHl3OFdTcTFUM3pKaExKdTdLbWxGMExUUDExOTZIcVBwYSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMDMuMTkxLjIwOC41MC9+Z2V3bGlzY2EvZ3QxL2RlbGV0ZS1hY2NvdW50Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1766826542),
('ZFfrxuJfNiNDK3ZHDJZtBketO84271xgtfgSNFLP', NULL, '74.125.216.169', 'PlayStore-Google', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQVlTRk4za0tXZjNXWHh1WG95azhPZjhWZU5EdTc0elRSU3E1emlRMyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMDMuMTkxLjIwOC41MC9+Z2V3bGlzY2EvZ3QxL2RlbGV0ZS1hY2NvdW50Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1766827978);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `app_name` varchar(255) DEFAULT NULL,
  `app_logo` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `sub_title` varchar(255) DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_data` varchar(255) DEFAULT NULL,
  `meta_keyword` varchar(255) DEFAULT NULL,
  `tax` int(11) NOT NULL DEFAULT 0,
  `booking_fees` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `app_name`, `app_logo`, `title`, `sub_title`, `meta_title`, `meta_data`, `meta_keyword`, `tax`, `booking_fees`, `created_at`, `updated_at`) VALUES
(1, 'Group Tour', '', 'Group Tour', NULL, NULL, NULL, NULL, 18, 10, NULL, '2025-10-08 03:56:40');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `agent_id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` bigint(20) UNSIGNED DEFAULT NULL,
  `purpose` varchar(255) NOT NULL,
  `type` enum('credit','debit') NOT NULL DEFAULT 'credit',
  `amount` double NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `customer_id`, `agent_id`, `booking_id`, `purpose`, `type`, `amount`, `created_at`, `updated_at`) VALUES
(104, 23, 1, 76, 'Booking Successfully', 'credit', 5310, '2025-10-07 07:14:18', '2025-10-07 07:14:18'),
(105, 23, 1, 76, 'Agency namaste-Agent-ID Reject The Booking.', 'debit', 5310, '2025-10-07 07:15:22', '2025-10-07 07:15:22'),
(106, 23, 1, 77, 'Booking Successfully', 'credit', 5310, '2025-10-07 07:18:38', '2025-10-07 07:18:38'),
(107, 23, 1, 77, 'Agency namaste-Agent-ID Reject The Booking.', 'debit', 5310, '2025-10-07 07:18:56', '2025-10-07 07:18:56'),
(108, 23, 1, 78, 'Booking Successfully', 'credit', 3304, '2025-10-07 07:23:41', '2025-10-07 07:23:41'),
(109, 23, 1, 78, 'Agency namaste-Agent-ID Reject The Booking.', 'debit', 3304, '2025-10-07 07:24:02', '2025-10-07 07:24:02'),
(110, 23, 2, 79, 'Booking Successfully', 'credit', 1770, '2025-10-07 07:48:49', '2025-10-07 07:48:49'),
(111, 23, 2, 79, 'Agent Subhabrata-Agent-ID Reject The Booking.', 'debit', 1770, '2025-10-07 09:06:35', '2025-10-07 09:06:35'),
(112, 23, 1, 80, 'Booking Successfully', 'credit', 1180, '2025-10-08 02:39:45', '2025-10-08 02:39:45'),
(113, 23, 1, 80, 'Agency namaste-Agent-ID Reject The Booking.', 'debit', 1180, '2025-10-08 03:02:21', '2025-10-08 03:02:21'),
(114, 23, 1, 81, 'Booking Successfully', 'credit', 1180, '2025-10-08 03:51:51', '2025-10-08 03:51:51'),
(115, 23, 1, 82, 'Booking Successfully', 'credit', 10620, '2025-10-08 04:42:47', '2025-10-08 04:42:47'),
(116, 23, 1, 82, 'Agency namaste-Agent-ID Reject The Booking.', 'debit', 10620, '2025-10-08 04:45:16', '2025-10-08 04:45:16'),
(117, 23, 1, 83, 'Booking Successfully', 'credit', 1180, '2025-10-08 07:05:11', '2025-10-08 07:05:11'),
(118, 23, 1, 83, ' create the refund cause : ', 'debit', 1034.152, '2025-10-08 07:49:07', '2025-10-08 07:49:07'),
(119, 23, 1, 84, 'Booking Successfully', 'credit', 1180, '2025-10-08 07:50:58', '2025-10-08 07:50:58'),
(120, 23, 1, 85, 'Booking Successfully', 'credit', 1180, '2025-10-08 07:55:55', '2025-10-08 07:55:55'),
(121, 23, 1, 85, ' create the refund cause : ', 'debit', 1034.152, '2025-10-08 07:58:31', '2025-10-08 07:58:31'),
(122, 23, 1, 86, 'Booking Successfully', 'credit', 1180, '2025-10-08 08:04:16', '2025-10-08 08:04:16'),
(123, 23, 1, 87, 'Booking Successfully', 'credit', 1180, '2025-10-08 08:15:58', '2025-10-08 08:15:58'),
(124, 23, 1, 87, ' create the refund cause : ', 'debit', 1152.152, '2025-10-08 08:17:44', '2025-10-08 08:17:44'),
(125, 23, 1, 88, 'Booking Successfully', 'credit', 1180, '2025-10-08 08:23:32', '2025-10-08 08:23:32'),
(126, 23, 1, 88, ' create the refund cause : ', 'debit', 1152.152, '2025-10-08 08:23:55', '2025-10-08 08:23:55'),
(127, 23, 1, 89, 'Booking Successfully', 'credit', 1180, '2025-10-08 08:28:39', '2025-10-08 08:28:39'),
(128, 23, 1, 89, ' create the refund cause : ', 'debit', 1152.152, '2025-10-08 08:29:25', '2025-10-08 08:29:25'),
(129, 23, 1, 86, ' create the refund cause : ', 'debit', 1152.152, '2025-10-08 08:31:54', '2025-10-08 08:31:54'),
(130, 23, 1, 90, 'Booking Successfully', 'credit', 1180, '2025-10-08 08:36:20', '2025-10-08 08:36:20'),
(131, 23, 1, 90, ' create the refund cause : ', 'debit', 1152.152, '2025-10-08 08:37:16', '2025-10-08 08:37:16'),
(132, 23, 1, 91, 'Booking Successfully', 'credit', 1180, '2025-10-08 08:39:37', '2025-10-08 08:39:37'),
(133, 23, 1, 91, ' create the refund cause : ', 'debit', 1152.152, '2025-10-08 08:39:58', '2025-10-08 08:39:58'),
(134, 23, 1, 92, 'Booking Successfully', 'credit', 1180, '2025-10-08 08:44:26', '2025-10-08 08:44:26'),
(135, 23, 1, 92, ' create the refund cause : ', 'debit', 1152.152, '2025-10-08 08:44:47', '2025-10-08 08:44:47'),
(136, 23, 1, 93, 'Booking Successfully', 'credit', 1180, '2025-10-08 08:46:44', '2025-10-08 08:46:44'),
(137, 23, 1, 93, 'Agency namaste-Agent-ID Reject The Booking.', 'debit', 1180, '2025-10-08 08:47:21', '2025-10-08 08:47:21'),
(138, 23, 1, 94, 'Booking Successfully', 'credit', 1180, '2025-10-13 05:25:17', '2025-10-13 05:25:17'),
(139, 23, 1, 95, 'Booking Successfully', 'credit', 2360, '2025-10-14 00:44:50', '2025-10-14 00:44:50'),
(140, 23, 1, 96, 'Booking Successfully', 'credit', 3540, '2025-10-14 02:02:44', '2025-10-14 02:02:44'),
(141, 23, 1, 97, 'Booking Successfully', 'credit', 3540, '2025-10-14 02:11:25', '2025-10-14 02:11:25'),
(142, 23, 1, 98, 'Booking Successfully', 'credit', 1180, '2025-10-14 02:17:52', '2025-10-14 02:17:52'),
(143, 23, 1, 99, 'Booking Successfully', 'credit', 1180, '2025-10-14 02:19:27', '2025-10-14 02:19:27'),
(144, 23, 1, 100, 'Booking Successfully', 'credit', 1180, '2025-10-14 02:36:07', '2025-10-14 02:36:07'),
(145, 23, 1, 101, 'Booking Successfully', 'credit', 2360, '2025-10-14 02:38:38', '2025-10-14 02:38:38'),
(146, 23, 1, 102, 'Booking Successfully', 'credit', 3540, '2025-10-14 02:40:28', '2025-10-14 02:40:28'),
(147, 23, 1, 103, 'Booking Successfully', 'credit', 4720, '2025-10-14 02:43:32', '2025-10-14 02:43:32'),
(148, 23, 1, 104, 'Booking Successfully', 'credit', 5900, '2025-10-14 02:44:25', '2025-10-14 02:44:25'),
(149, 23, 1, 105, 'Booking Successfully', 'credit', 1180, '2025-10-14 02:45:41', '2025-10-14 02:45:41'),
(150, 23, 1, 105, ' create the refund cause : ', 'debit', 0, '2025-10-14 02:50:55', '2025-10-14 02:50:55'),
(151, 23, 1, 106, 'Booking Successfully', 'credit', 472, '2025-10-14 02:57:53', '2025-10-14 02:57:53'),
(152, 23, 1, 106, 'Agency namaste-Agent-ID Reject The Booking.', 'debit', 472, '2025-10-14 02:59:38', '2025-10-14 02:59:38'),
(153, 23, 1, 107, 'Booking Successfully', 'credit', 944, '2025-10-14 03:04:43', '2025-10-14 03:04:43'),
(154, 23, 1, 107, ' create the refund cause : ', 'debit', 921.7216, '2025-10-14 03:08:41', '2025-10-14 03:08:41'),
(155, 23, 1, 108, 'Booking Successfully', 'credit', 472, '2025-10-14 03:11:29', '2025-10-14 03:11:29'),
(156, 23, 1, 108, ' create the refund cause : ', 'debit', 460.8608, '2025-10-14 03:14:13', '2025-10-14 03:14:13'),
(157, 20, 1, 109, 'Booking Successfully', 'credit', 1180, '2025-10-17 13:25:57', '2025-10-17 13:25:57'),
(158, 3, 1, 110, 'Booking Successfully', 'credit', 11800, '2025-11-10 14:06:52', '2025-11-10 14:06:52'),
(159, 3, 1, 111, 'Booking Successfully', 'credit', 944, '2025-11-11 09:02:01', '2025-11-11 09:02:01'),
(160, 3, 1, 112, 'Booking Successfully', 'credit', 472, '2025-11-15 00:44:15', '2025-11-15 00:44:15'),
(161, 23, 1, 113, 'Booking Successfully', 'credit', 472, '2025-11-18 03:10:20', '2025-11-18 03:10:20'),
(162, 23, 1, 114, 'Booking Successfully', 'credit', 472, '2025-11-18 03:10:56', '2025-11-18 03:10:56'),
(163, 23, 1, 115, 'Booking Successfully', 'credit', 4720, '2025-11-19 01:26:02', '2025-11-19 01:26:02'),
(164, 23, 1, 116, 'Booking Successfully', 'credit', 28320, '2025-11-19 01:27:40', '2025-11-19 01:27:40'),
(165, 23, 1, 117, 'Booking Successfully', 'credit', 9440, '2025-11-19 02:32:03', '2025-11-19 02:32:03'),
(166, 23, 1, 118, 'Booking Successfully', 'credit', 1.18, '2025-12-09 08:52:38', '2025-12-09 08:52:38'),
(167, 25, 1, 119, 'Booking Successfully', 'credit', 1.18, '2025-12-13 11:19:14', '2025-12-13 11:19:14'),
(168, 25, 1, 120, 'Booking Successfully', 'credit', 2.36, '2025-12-13 11:41:50', '2025-12-13 11:41:50'),
(169, 3, 3, 121, 'Booking Successfully', 'credit', 1.18, '2025-12-18 07:43:57', '2025-12-18 07:43:57'),
(170, 25, 3, 122, 'Booking Successfully', 'credit', 1.18, '2025-12-18 10:49:00', '2025-12-18 10:49:00'),
(171, 25, 3, 123, 'Booking Successfully', 'credit', 1.18, '2025-12-18 11:04:43', '2025-12-18 11:04:43'),
(172, 25, 3, 124, 'Booking Successfully', 'credit', 1.18, '2025-12-18 11:07:02', '2025-12-18 11:07:02'),
(173, 27, 3, 125, 'Booking Successfully', 'credit', 2000, '2025-12-19 03:51:19', '2025-12-19 03:51:19'),
(174, 28, 3, 126, 'Booking Successfully', 'credit', 120, '2025-12-19 03:53:03', '2025-12-19 03:53:03');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `country_code` varchar(255) NOT NULL,
  `mobile` varchar(255) NOT NULL,
  `user_type` enum('customer','agent','both') NOT NULL DEFAULT 'customer',
  `last_login_as` enum('customer','agent') NOT NULL DEFAULT 'customer',
  `password` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `country_code`, `mobile`, `user_type`, `last_login_as`, `password`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, '+91', '7003473919', 'both', 'customer', NULL, NULL, '2025-06-27 05:53:17', '2025-12-27 07:39:11', NULL),
(2, '+91', '5555555555', 'customer', 'customer', NULL, NULL, '2025-06-27 06:00:55', '2025-06-27 06:00:55', NULL),
(3, '+91', '9123096629', 'both', 'agent', NULL, NULL, '2025-06-27 07:26:28', '2025-12-27 06:31:04', NULL),
(4, '+91', '8086832232', 'both', 'agent', NULL, NULL, '2025-06-30 13:49:43', '2025-12-18 05:14:47', NULL),
(5, '+91', '9400416079', 'both', 'agent', NULL, NULL, '2025-06-30 15:33:49', '2025-11-10 06:58:37', NULL),
(6, '+91', '8086832231', 'agent', 'agent', NULL, NULL, '2025-07-02 06:04:57', '2025-07-02 06:04:57', NULL),
(7, '+91', '3698523652', 'agent', 'agent', NULL, NULL, '2025-07-04 06:36:42', '2025-07-04 06:36:42', NULL),
(8, '+91', '9999999991', 'agent', 'agent', NULL, NULL, '2025-07-04 08:05:11', '2025-07-04 08:05:11', NULL),
(9, '+91', '5555555551', 'customer', 'customer', NULL, NULL, '2025-07-04 08:10:05', '2025-07-04 08:10:05', NULL),
(10, '+91', '1235285236', 'customer', 'customer', NULL, NULL, '2025-07-14 00:05:06', '2025-07-14 00:05:06', NULL),
(11, '+91', '1236528523', 'customer', 'customer', NULL, NULL, '2025-07-14 00:17:17', '2025-07-14 00:17:17', NULL),
(12, '+91', '5852365212', 'customer', 'customer', NULL, NULL, '2025-07-14 00:34:25', '2025-07-14 00:34:25', NULL),
(13, '+91', '8985698523', 'customer', 'customer', NULL, NULL, '2025-07-14 00:35:41', '2025-07-14 00:35:41', NULL),
(14, '+91', '8523658999', 'customer', 'customer', NULL, NULL, '2025-07-14 00:38:55', '2025-07-14 00:38:55', NULL),
(15, '+91', '8569852369', 'customer', 'customer', NULL, NULL, '2025-07-14 00:54:46', '2025-07-14 00:54:46', NULL),
(16, '+91', '5556985236', 'customer', 'customer', NULL, NULL, '2025-07-14 01:00:53', '2025-07-14 01:00:53', NULL),
(17, '+91', '8965236589', 'customer', 'customer', NULL, NULL, '2025-07-14 01:09:34', '2025-07-14 01:09:34', NULL),
(18, '+91', '9966335522', 'customer', 'customer', NULL, NULL, '2025-08-07 07:24:07', '2025-08-07 07:24:07', NULL),
(19, '+91', '8888888888', 'customer', 'customer', NULL, NULL, '2025-08-20 00:31:48', '2025-08-20 00:31:48', NULL),
(20, '+91', '8420215642', 'both', 'customer', NULL, NULL, '2025-08-21 01:02:48', '2025-09-01 06:21:39', NULL),
(21, '+91', '9064904443', 'customer', 'customer', NULL, NULL, '2025-08-21 01:14:28', '2025-08-21 01:14:28', NULL),
(22, '+91', '7003024559', 'agent', 'agent', NULL, NULL, '2025-08-21 01:43:30', '2025-09-01 06:33:44', NULL),
(23, '+91', '8086832235', 'customer', 'customer', NULL, NULL, '2025-08-21 02:00:00', '2025-08-21 02:00:00', NULL),
(24, '+91', '9400416078', 'agent', 'agent', NULL, NULL, '2025-08-28 04:23:29', '2025-08-28 04:23:29', NULL),
(25, '+91', '7808683223', 'customer', 'customer', NULL, NULL, '2025-08-28 04:26:19', '2025-08-28 04:26:19', NULL),
(26, '+91', '8989523658', 'agent', 'agent', NULL, NULL, '2025-08-29 01:08:08', '2025-08-29 01:08:08', NULL),
(27, '+91', '9123096628', 'agent', 'agent', NULL, NULL, '2025-08-29 01:16:30', '2025-08-29 01:16:30', NULL),
(28, '+91', '9123096620', 'customer', 'customer', NULL, NULL, '2025-08-29 01:50:41', '2025-08-29 01:50:41', NULL),
(29, '+91', '0780780874', 'agent', 'agent', NULL, NULL, '2025-08-29 05:59:46', '2025-08-29 05:59:46', NULL),
(30, '+91', '0875421585', 'agent', 'agent', NULL, NULL, '2025-08-29 06:08:22', '2025-08-29 06:08:22', NULL),
(32, '+91', '9656677886', 'both', 'agent', NULL, NULL, '2025-10-04 05:04:29', '2025-12-03 11:29:49', NULL),
(33, '+91', '1234567891', 'agent', 'agent', NULL, NULL, '2025-11-18 00:35:47', '2025-11-18 00:35:47', NULL),
(34, '+91', '9340443937', 'agent', 'agent', NULL, NULL, '2025-12-02 09:16:40', '2025-12-02 09:16:40', NULL),
(35, '+91', '7012649326', 'both', 'customer', NULL, NULL, '2025-12-04 01:37:33', '2025-12-17 04:47:03', NULL),
(36, '+91', '7878970509', 'agent', 'agent', NULL, NULL, '2025-12-07 13:56:15', '2025-12-07 13:56:15', NULL),
(37, '+91', '7058888555', 'agent', 'agent', NULL, NULL, '2025-12-17 00:37:34', '2025-12-17 00:37:34', NULL),
(38, '+91', '7012649329', 'agent', 'agent', NULL, NULL, '2025-12-17 00:39:55', '2025-12-17 00:39:55', NULL),
(39, '+91', '8590218523', 'agent', 'agent', NULL, NULL, '2025-12-17 04:59:31', '2025-12-17 04:59:31', NULL),
(40, '+91', '7501063623', 'customer', 'customer', NULL, NULL, '2025-12-17 21:31:10', '2025-12-17 21:31:10', NULL),
(41, '+91', '5894949949', 'customer', 'customer', NULL, NULL, '2025-12-19 03:51:19', '2025-12-19 03:51:19', NULL),
(42, '+91', '1896695555', 'customer', 'customer', NULL, NULL, '2025-12-19 03:53:03', '2025-12-19 03:53:03', NULL),
(43, '+91', '7021314737', 'customer', 'customer', NULL, NULL, '2025-12-20 06:21:39', '2025-12-20 06:21:39', NULL),
(44, '+91', '9730251455', 'customer', 'customer', NULL, NULL, '2025-12-22 08:28:35', '2025-12-22 08:28:35', NULL),
(45, '+91', '9001706386', 'customer', 'customer', NULL, NULL, '2025-12-23 04:03:59', '2025-12-23 04:03:59', NULL),
(46, '+91', '1234565555', 'agent', 'agent', NULL, NULL, '2025-12-24 05:27:54', '2025-12-24 05:27:54', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_notifications`
--

CREATE TABLE `user_notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_notifications`
--

INSERT INTO `user_notifications` (`id`, `customer_id`, `title`, `description`, `created_at`, `updated_at`) VALUES
(1, 3, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-02 06:24:40', '2025-07-02 06:24:40'),
(2, 3, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-02 06:24:41', '2025-07-02 06:24:41'),
(3, 3, 'Refund Confirmed', 'Hey! Refund Confirmed with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-02 06:24:42', '2025-07-02 06:24:42'),
(4, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:26', '2025-07-04 07:30:26'),
(5, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:27', '2025-07-04 07:30:27'),
(6, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:28', '2025-07-04 07:30:28'),
(7, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:28', '2025-07-04 07:30:28'),
(8, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:29', '2025-07-04 07:30:29'),
(9, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:30', '2025-07-04 07:30:30'),
(10, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:31', '2025-07-04 07:30:31'),
(11, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:31', '2025-07-04 07:30:31'),
(12, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:32', '2025-07-04 07:30:32'),
(13, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:34', '2025-07-04 07:30:34'),
(14, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:35', '2025-07-04 07:30:35'),
(15, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-07-04 07:30:35', '2025-07-04 07:30:35'),
(16, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-25 with Agency namaste for Package custom at Puri', '2025-07-04 07:30:36', '2025-07-04 07:30:36'),
(17, 1, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Agency namaste for Package custom at Puri', '2025-07-04 07:30:38', '2025-07-04 07:30:38'),
(18, 1, 'Booking Accepted', 'Hey! Booking is Confirmed by Agency namaste for Package custom at Puri', '2025-07-04 07:30:39', '2025-07-04 07:30:39'),
(19, 4, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-28 with Agency namaste for Package fixed at Manali', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(20, 4, 'Refund Confirmed', 'Hey! Refund Confirmed with Agency namaste for Package fixed at Manali', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(21, 4, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(22, 4, 'Refund Confirmed', 'Hey! Refund Confirmed with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(23, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-06 with Agency namaste for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(24, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-28 with Agency namaste for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(25, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-28 with Agency namaste for Package fixed at Manali', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(26, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-28 with Agency namaste for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(27, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-30 with Agency namaste for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(28, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-30 with Agency namaste for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(29, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-09-10 with Agency namaste for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(30, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-28 with Agency namaste for Package fixed at Manali', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(31, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-27 with Agency namaste for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(32, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-29 with Agency namaste for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(33, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-30 with Agency namaste for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(34, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-30 with Agency namaste for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(35, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-30 with Agency namaste for Package custom at Puri', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(36, 3, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-08-06 02:36:27', '2025-08-06 02:36:27'),
(37, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-28 with Agency namaste for Package fixed at Manali', '2025-08-06 07:29:16', '2025-08-06 07:29:16'),
(38, 13, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-24 with Agency namaste for Singing Singapore at Singapore1', '2025-08-07 07:24:10', '2025-08-07 07:24:10'),
(39, 1, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Agency namaste for Package custom at Puri', '2025-08-07 07:33:17', '2025-08-07 07:33:17'),
(40, 1, 'Booking Accepted', 'Hey! Booking is Confirmed by Agency namaste for Package fixed at Manali', '2025-08-07 07:34:51', '2025-08-07 07:34:51'),
(41, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-24 with Agency namaste for Singing Singapore at Singapore1', '2025-08-07 08:43:53', '2025-08-07 08:43:53'),
(42, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-24 with Agency namaste for Singing Singapore at Singapore1', '2025-08-07 08:46:15', '2025-08-07 08:46:15'),
(43, 1, 'Booking Accepted', 'Hey! Booking is Confirmed by Agency namaste for Singing Singapore at Singapore1', '2025-08-07 09:10:40', '2025-08-07 09:10:40'),
(44, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-28 with Agency namaste for Package fixed at Manali', '2025-08-08 00:35:35', '2025-08-08 00:35:35'),
(45, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-28 with Agency namaste for Package fixed at Manali', '2025-08-08 00:39:47', '2025-08-08 00:39:47'),
(46, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-28 with Agency namaste for Package fixed at Manali', '2025-08-08 00:42:53', '2025-08-08 00:42:53'),
(47, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-28 with Agency namaste for Package fixed at Manali', '2025-08-08 00:43:36', '2025-08-08 00:43:36'),
(48, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-28 with Agency namaste for Package fixed at Manali', '2025-08-08 00:45:49', '2025-08-08 00:45:49'),
(49, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-28 with Agency namaste for Package fixed at Manali', '2025-08-08 00:50:58', '2025-08-08 00:50:58'),
(50, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-08 with Agency namaste for Package custom at Puri', '2025-08-08 00:55:45', '2025-08-08 00:55:45'),
(51, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-08 with Agency namaste for Package custom at Puri', '2025-08-08 00:57:50', '2025-08-08 00:57:50'),
(52, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-07 with Agency namaste for Manali at Manali', '2025-08-08 01:00:21', '2025-08-08 01:00:21'),
(53, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-07 with Agency namaste for Manali at Manali', '2025-08-08 01:01:25', '2025-08-08 01:01:25'),
(54, 1, 'Refund Confirmed', 'Hey! Refund Confirmed with Agency namaste for Singing Singapore at Singapore1', '2025-08-08 01:15:01', '2025-08-08 01:15:01'),
(55, 1, 'Refund Confirmed', 'Hey! Refund Confirmed with Agency namaste for Package custom at Puri', '2025-08-08 03:33:39', '2025-08-08 03:33:39'),
(56, 1, 'Refund Confirmed', 'Hey! Refund Confirmed with Agency namaste for Package custom at Puri', '2025-08-08 04:38:33', '2025-08-08 04:38:33'),
(57, 1, 'Refund Confirmed', 'Hey! Refund Confirmed with Agency namaste for Package custom at Puri', '2025-08-08 04:40:36', '2025-08-08 04:40:36'),
(58, 1, 'Booking Accepted', 'Hey! Booking is Confirmed by Agency namaste for Manali at Manali', '2025-08-08 04:51:28', '2025-08-08 04:51:28'),
(59, 1, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Agency namaste for Manali at Manali', '2025-08-08 04:54:46', '2025-08-08 04:54:46'),
(60, 3, 'Booking Accepted', 'Hey! Booking is Confirmed by Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-08-08 05:22:54', '2025-08-08 05:22:54'),
(61, 1, 'Booking Accepted', 'Hey! Booking is Confirmed by Agency namaste for Manali at Manali', '2025-08-08 06:59:17', '2025-08-08 06:59:17'),
(62, 2, 'Booking Accepted', 'Hey! Booking is Confirmed by Agency namaste for Package fixed at Manali', '2025-08-08 07:00:41', '2025-08-08 07:00:41'),
(63, 1, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Agency namaste for Manali at Manali', '2025-08-08 07:00:59', '2025-08-08 07:00:59'),
(64, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-21 with Agency namaste for Sub package at Puri', '2025-08-08 07:31:11', '2025-08-08 07:31:11'),
(65, 1, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Agency namaste for Sub package at Puri', '2025-08-08 07:31:59', '2025-08-08 07:31:59'),
(66, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-30 with Agency namaste for Singapore dinga at Singapore1', '2025-08-08 08:29:48', '2025-08-08 08:29:48'),
(67, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-09-04 with Agency namaste for Singapore dinga at Singapore1', '2025-08-08 08:31:25', '2025-08-08 08:31:25'),
(68, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-09-25 with Agency namaste for Singapore dinga at Singapore1', '2025-08-08 08:56:45', '2025-08-08 08:56:45'),
(69, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-24 with Agency namaste for Singing Singapore at Singapore1', '2025-08-12 05:21:38', '2025-08-12 05:21:38'),
(70, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-09-08 with Agency namaste for Package custom at Puri', '2025-08-29 05:48:17', '2025-08-29 05:48:17'),
(71, 2, 'Refund Confirmed', 'Hey! Refund Confirmed with Agency namaste for Package custom at Puri', '2025-08-29 05:48:19', '2025-08-29 05:48:19'),
(72, 20, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-08-24 with Agency namaste for Singing Singapore at Singapore1', '2025-08-29 05:48:22', '2025-08-29 05:48:22'),
(73, 3, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-07-12 with Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-08-29 05:48:24', '2025-08-29 05:48:24'),
(74, 3, 'Booking Accepted', 'Hey! Booking is Confirmed by Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-08-29 05:48:26', '2025-08-29 05:48:26'),
(75, 3, 'Booking Accepted', 'Hey! Booking is Confirmed by Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-08-29 05:48:28', '2025-08-29 05:48:28'),
(76, 1, 'Booking Reminder', 'Hey! Just a reminder — your booking for Singapore dinga at Singapore1 starts on 2025-08-30.', '2025-08-29 05:48:30', '2025-08-29 05:48:30'),
(77, 1, 'Booking Reminder', 'Hey! Just a reminder — your booking for Singapore dinga at Singapore1 starts on 2025-08-30.', '2025-08-29 05:52:42', '2025-08-29 05:52:42'),
(78, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-10-22 with Agency namaste for Package j&k at Jammu and Kashmir', '2025-08-29 08:45:58', '2025-08-29 08:45:58'),
(79, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-09-25 with Agency namaste for Fbh at Puri', '2025-08-29 08:51:43', '2025-08-29 08:51:43'),
(80, 2, 'Booking Accepted', 'Hey! Booking is Confirmed by Agency namaste for Fbh at Puri', '2025-08-29 08:52:03', '2025-08-29 08:52:03'),
(81, 20, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-09-04 with Travel agency for Kerala tour at Puri', '2025-08-30 07:56:28', '2025-08-30 07:56:28'),
(82, 1, 'Booking Reminder', 'Hey! Just a reminder — your booking for Singapore dinga at Singapore1 starts on 2025-09-04.', '2025-09-01 01:09:53', '2025-09-01 01:09:53'),
(83, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-10-01 with Agency namaste for Switzerland at Switzerland', '2025-09-01 03:32:05', '2025-09-01 03:32:05'),
(84, 2, 'Booking Accepted', 'Hey! Booking is Confirmed by Agency namaste for Switzerland at Switzerland', '2025-09-01 04:51:13', '2025-09-01 04:51:13'),
(85, 2, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Agency namaste for Switzerland at Switzerland', '2025-09-01 05:11:50', '2025-09-01 05:11:50'),
(86, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-10-01 with Agency namaste for Switzerland at Switzerland', '2025-09-01 05:16:03', '2025-09-01 05:16:03'),
(87, 2, 'Booking Accepted', 'Hey! Booking is Confirmed by Agency namaste for Switzerland at Switzerland', '2025-09-01 05:16:49', '2025-09-01 05:16:49'),
(88, 2, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Agency namaste for Switzerland at Switzerland', '2025-09-01 05:19:21', '2025-09-01 05:19:21'),
(89, 2, 'Booking Accepted', 'Hey! Booking is Confirmed by Agency namaste for Switzerland at Switzerland', '2025-09-01 05:20:01', '2025-09-01 05:20:01'),
(90, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-10-01 with Agency namaste for Switzerland at Switzerland', '2025-09-01 05:33:42', '2025-09-01 05:33:42'),
(91, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-09-08 with Coders Mind for Puri ki maza at Puri', '2025-09-01 06:29:51', '2025-09-01 06:29:51'),
(92, 1, 'Booking Reminder', 'Hey! Just a reminder — your booking for Singapore dinga at Singapore1 starts on 2025-09-04.', '2025-09-01 07:26:22', '2025-09-01 07:26:22'),
(93, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-09-10 with Coders Mind for Special at Singapore1', '2025-09-01 07:46:30', '2025-09-01 07:46:30'),
(94, 2, 'Booking Accepted', 'Hey! Booking is Confirmed by Coders Mind for Special at Singapore1', '2025-09-01 07:47:24', '2025-09-01 07:47:24'),
(95, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-09-10 with Coders Mind for Special at Singapore1', '2025-09-01 08:01:53', '2025-09-01 08:01:53'),
(96, 2, 'Booking Accepted', 'Hey! Booking is Confirmed by Coders Mind for Special at Singapore1', '2025-09-01 08:14:39', '2025-09-01 08:14:39'),
(97, 2, 'Booking Accepted', 'Hey! Booking is Confirmed by Coders Mind for Puri ki maza at Puri', '2025-09-01 08:14:48', '2025-09-01 08:14:48'),
(98, 2, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-09-02 with Coders Mind for Singapore special at Singapore1', '2025-09-01 08:15:40', '2025-09-01 08:15:40'),
(99, 2, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Coders Mind for Special at Singapore1', '2025-09-01 08:20:47', '2025-09-01 08:20:47'),
(100, 2, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Agency namaste for Package j&k at Jammu and Kashmir', '2025-09-02 00:19:00', '2025-09-02 00:19:00'),
(101, 2, 'Booking Accepted', 'Hey! Booking is Confirmed by Agency namaste for Switzerland at Switzerland', '2025-09-02 00:26:30', '2025-09-02 00:26:30'),
(102, 20, 'Booking Accepted', 'Hey! Booking is Confirmed by Agency namaste for Singing Singapore at Singapore1', '2025-09-02 00:32:28', '2025-09-02 00:32:28'),
(103, 3, 'Booking Accepted', 'Hey! Booking is Confirmed by Travel agency for 5-Day Kashmir Delight (Best for First-Time Visitors) at Jammu and Kashmir', '2025-09-02 06:18:33', '2025-09-02 06:18:33'),
(104, 2, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Agency namaste for Switzerland at Switzerland', '2025-09-02 06:47:29', '2025-09-02 06:47:29'),
(105, 1, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-10-15 with Agency namaste for Pasdf at Goa', '2025-09-02 09:11:25', '2025-09-02 09:11:25'),
(106, 23, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-10-22 with Agency namaste for Package j&k at Jammu and Kashmir', '2025-10-07 07:19:30', '2025-10-07 07:19:30'),
(107, 23, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-10-22 with Agency namaste for Package j&k at Jammu and Kashmir', '2025-10-07 07:19:31', '2025-10-07 07:19:31'),
(108, 23, 'Booking Reminder', 'Hey! Just a reminder — your booking for Package j&k at Jammu and Kashmir starts on 2025-10-22.', '2025-10-07 07:19:32', '2025-10-07 07:19:32'),
(109, 23, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-10-15 with Agency namaste for Pasdf at Goa', '2025-10-07 07:23:42', '2025-10-07 07:23:42'),
(110, 23, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Agency namaste for Pasdf at Goa', '2025-10-07 07:24:09', '2025-10-07 07:24:09'),
(111, 23, 'Booking Confirmed', 'Hey! Successfully Booking on 2025-10-09 with Agent Subhabrata for Kolkata Tour at Manali', '2025-10-07 07:48:50', '2025-10-07 07:48:50'),
(112, 23, 'Rejected & Refund Booking', 'Hey! Refund Confirmed with Agent Subhabrata for Kolkata Tour at Manali', '2025-10-07 09:06:36', '2025-10-07 09:06:36');

-- --------------------------------------------------------

--
-- Table structure for table `user_types`
--

CREATE TABLE `user_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `agent_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `permission` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`permission`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_types`
--

INSERT INTO `user_types` (`id`, `agent_id`, `name`, `permission`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 4, 'Booking manger', '[\"Booking\",\"Messages\",\"Packages\"]', '2025-07-02 06:03:26', '2025-07-02 06:03:26', NULL),
(2, 1, 'New user type', '[\"Booking\",\"Messages\",\"Accounts\",\"Packages\"]', '2025-07-04 06:35:51', '2025-07-22 03:30:28', NULL),
(3, 2, 'Sub agent Subhabrata', '[\"Messages\",\"Booking\",\"Packages\"]', '2025-08-29 01:15:05', '2025-08-29 01:15:05', NULL),
(4, 13, 'Accountant', '[\"Booking\",\"Messages\",\"Accounts\",\"Team\",\"Packages\",\"Bank\"]', '2025-09-01 06:32:15', '2025-09-01 06:35:26', NULL),
(5, 4, 'Test', '[\"Booking\"]', '2025-11-15 01:08:02', '2025-11-15 01:08:02', NULL),
(6, 16, 'Manager', '[\"Messages\"]', '2025-11-18 00:32:27', '2025-12-17 00:07:38', NULL),
(7, 16, 'Admin', '[\"Booking\",\"Messages\",\"Accounts\",\"Team\",\"Bank\",\"Packages\"]', '2025-12-17 00:07:22', '2025-12-17 00:07:22', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `package_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wishlists`
--

INSERT INTO `wishlists` (`id`, `customer_id`, `package_id`, `created_at`, `updated_at`) VALUES
(1, 3, 3, '2025-08-06 01:26:07', '2025-08-06 01:26:07'),
(3, 1, 8, '2025-08-07 06:37:01', '2025-08-07 06:37:01'),
(4, 1, 1, '2025-08-07 06:57:11', '2025-08-07 06:57:11'),
(5, 1, 3, '2025-08-25 05:04:10', '2025-08-25 05:04:10'),
(6, 16, 4, '2025-08-27 02:20:37', '2025-08-27 02:20:37'),
(7, 16, 6, '2025-08-27 02:21:51', '2025-08-27 02:21:51'),
(8, 22, 16, '2025-08-29 08:26:17', '2025-08-29 08:26:17'),
(9, 22, 14, '2025-08-29 08:26:48', '2025-08-29 08:26:48'),
(10, 2, 22, '2025-09-01 08:18:49', '2025-09-01 08:18:49'),
(11, 2, 21, '2025-09-01 08:19:06', '2025-09-01 08:19:06'),
(12, 3, 22, '2025-09-16 07:13:33', '2025-09-16 07:13:33'),
(14, 3, 33, '2025-11-20 08:43:21', '2025-11-20 08:43:21'),
(15, 25, 34, '2025-12-04 01:39:34', '2025-12-04 01:39:34'),
(21, 25, 35, '2025-12-13 10:58:32', '2025-12-13 10:58:32'),
(22, 25, 37, '2025-12-15 03:50:45', '2025-12-15 03:50:45'),
(23, 25, 38, '2025-12-15 09:32:27', '2025-12-15 09:32:27'),
(27, 25, 23, '2025-12-15 09:50:05', '2025-12-15 09:50:05'),
(28, 25, 26, '2025-12-15 09:50:06', '2025-12-15 09:50:06'),
(29, 25, 41, '2025-12-17 05:39:51', '2025-12-17 05:39:51'),
(35, 23, 32, '2025-12-27 00:48:33', '2025-12-27 00:48:33'),
(36, 23, 34, '2025-12-27 00:48:35', '2025-12-27 00:48:35'),
(48, 23, 46, '2025-12-27 02:42:26', '2025-12-27 02:42:26');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_email_unique` (`email`);

--
-- Indexes for table `agents`
--
ALTER TABLE `agents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `agents_mobile_unique` (`mobile`),
  ADD KEY `agents_user_id_foreign` (`user_id`),
  ADD KEY `agents_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `agents_user_types`
--
ALTER TABLE `agents_user_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `agents_user_types_agent_id_foreign` (`agent_id`),
  ADD KEY `agents_user_types_user_type_id_foreign` (`user_type_id`);

--
-- Indexes for table `agent_notifications`
--
ALTER TABLE `agent_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `agent_notifications_agent_id_foreign` (`agent_id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bookings_customer_id_foreign` (`customer_id`),
  ADD KEY `bookings_agent_id_foreign` (`agent_id`),
  ADD KEY `bookings_sub_agent_id_foreign` (`sub_agent_id`),
  ADD KEY `bookings_package_id_foreign` (`package_id`),
  ADD KEY `bookings_coupon_code_foreign` (`coupon_code`);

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
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `co_travellers`
--
ALTER TABLE `co_travellers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `co_travellers_customer_id_foreign` (`customer_id`),
  ADD KEY `co_travellers_booking_id_foreign` (`booking_id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `customers_mobile_unique` (`mobile`),
  ADD KEY `customers_user_id_foreign` (`user_id`);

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
-- Indexes for table `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `messages_customer_id_foreign` (`customer_id`),
  ADD KEY `messages_agent_id_foreign` (`agent_id`),
  ADD KEY `messages_sub_agent_id_foreign` (`sub_agent_id`);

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
  ADD KEY `otps_mobile_is_used_expires_at_index` (`mobile`,`is_used`,`expires_at`),
  ADD KEY `otps_mobile_index` (`mobile`);

--
-- Indexes for table `packages`
--
ALTER TABLE `packages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `packages_agent_id_foreign` (`agent_id`),
  ADD KEY `packages_sub_agent_id_foreign` (`sub_agent_id`),
  ADD KEY `packages_location_index` (`location`),
  ADD KEY `packages_customer_id_foreign` (`customer_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payment_accounts`
--
ALTER TABLE `payment_accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payment_accounts_agent_id_foreign` (`agent_id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `quotes_leads`
--
ALTER TABLE `quotes_leads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quotes_leads_request_quotes_id_foreign` (`request_quotes_id`),
  ADD KEY `quotes_leads_agent_id_foreign` (`agent_id`),
  ADD KEY `quotes_leads_sub_agent_id_foreign` (`sub_agent_id`),
  ADD KEY `quotes_leads_package_id_foreign` (`package_id`);

--
-- Indexes for table `recent_views`
--
ALTER TABLE `recent_views`
  ADD PRIMARY KEY (`id`),
  ADD KEY `recent_views_customer_id_foreign` (`customer_id`),
  ADD KEY `recent_views_package_id_foreign` (`package_id`);

--
-- Indexes for table `request_quotes`
--
ALTER TABLE `request_quotes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `request_quotes_customer_id_foreign` (`customer_id`),
  ADD KEY `request_quotes_location_id_foreign` (`location_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_customer_id_foreign` (`customer_id`),
  ADD KEY `reviews_agent_id_foreign` (`agent_id`);

--
-- Indexes for table `search_histories`
--
ALTER TABLE `search_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `search_histories_customer_id_foreign` (`customer_id`),
  ADD KEY `search_histories_location_foreign` (`location`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_customer_id_foreign` (`customer_id`),
  ADD KEY `transactions_agent_id_foreign` (`agent_id`),
  ADD KEY `transactions_booking_id_foreign` (`booking_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_mobile_unique` (`mobile`);

--
-- Indexes for table `user_notifications`
--
ALTER TABLE `user_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_notifications_customer_id_foreign` (`customer_id`);

--
-- Indexes for table `user_types`
--
ALTER TABLE `user_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_types_agent_id_foreign` (`agent_id`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wishlists_customer_id_foreign` (`customer_id`),
  ADD KEY `wishlists_package_id_foreign` (`package_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `agents`
--
ALTER TABLE `agents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `agents_user_types`
--
ALTER TABLE `agents_user_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `agent_notifications`
--
ALTER TABLE `agent_notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=108;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=127;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `co_travellers`
--
ALTER TABLE `co_travellers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=247;

--
-- AUTO_INCREMENT for table `locations`
--
ALTER TABLE `locations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `otps`
--
ALTER TABLE `otps`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `packages`
--
ALTER TABLE `packages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `payment_accounts`
--
ALTER TABLE `payment_accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=313;

--
-- AUTO_INCREMENT for table `quotes_leads`
--
ALTER TABLE `quotes_leads`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `recent_views`
--
ALTER TABLE `recent_views`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=816;

--
-- AUTO_INCREMENT for table `request_quotes`
--
ALTER TABLE `request_quotes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `search_histories`
--
ALTER TABLE `search_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=175;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `user_notifications`
--
ALTER TABLE `user_notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=113;

--
-- AUTO_INCREMENT for table `user_types`
--
ALTER TABLE `user_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `agents`
--
ALTER TABLE `agents`
  ADD CONSTRAINT `agents_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `agents_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `agents_user_types`
--
ALTER TABLE `agents_user_types`
  ADD CONSTRAINT `agents_user_types_agent_id_foreign` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `agents_user_types_user_type_id_foreign` FOREIGN KEY (`user_type_id`) REFERENCES `user_types` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `agent_notifications`
--
ALTER TABLE `agent_notifications`
  ADD CONSTRAINT `agent_notifications_agent_id_foreign` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_agent_id_foreign` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_coupon_code_foreign` FOREIGN KEY (`coupon_code`) REFERENCES `coupons` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_package_id_foreign` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_sub_agent_id_foreign` FOREIGN KEY (`sub_agent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `co_travellers`
--
ALTER TABLE `co_travellers`
  ADD CONSTRAINT `co_travellers_booking_id_foreign` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `co_travellers_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `customers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_agent_id_foreign` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_sub_agent_id_foreign` FOREIGN KEY (`sub_agent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `packages`
--
ALTER TABLE `packages`
  ADD CONSTRAINT `packages_agent_id_foreign` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `packages_sub_agent_id_foreign` FOREIGN KEY (`sub_agent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payment_accounts`
--
ALTER TABLE `payment_accounts`
  ADD CONSTRAINT `payment_accounts_agent_id_foreign` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quotes_leads`
--
ALTER TABLE `quotes_leads`
  ADD CONSTRAINT `quotes_leads_agent_id_foreign` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `quotes_leads_package_id_foreign` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `quotes_leads_request_quotes_id_foreign` FOREIGN KEY (`request_quotes_id`) REFERENCES `request_quotes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `quotes_leads_sub_agent_id_foreign` FOREIGN KEY (`sub_agent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `recent_views`
--
ALTER TABLE `recent_views`
  ADD CONSTRAINT `recent_views_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `recent_views_package_id_foreign` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `request_quotes`
--
ALTER TABLE `request_quotes`
  ADD CONSTRAINT `request_quotes_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `request_quotes_location_id_foreign` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_agent_id_foreign` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `search_histories`
--
ALTER TABLE `search_histories`
  ADD CONSTRAINT `search_histories_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `search_histories_location_foreign` FOREIGN KEY (`location`) REFERENCES `locations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_agent_id_foreign` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_booking_id_foreign` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_notifications`
--
ALTER TABLE `user_notifications`
  ADD CONSTRAINT `user_notifications_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_types`
--
ALTER TABLE `user_types`
  ADD CONSTRAINT `user_types_agent_id_foreign` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `wishlists_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlists_package_id_foreign` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
