-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 27, 2026 at 02:50 AM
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
-- Database: `gracestandardschool`
--

-- --------------------------------------------------------

--
-- Table structure for table `academic_assignments`
--

CREATE TABLE `academic_assignments` (
  `id` int(10) UNSIGNED NOT NULL,
  `class_id` int(10) UNSIGNED NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(180) NOT NULL,
  `instructions` text DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `created_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `academic_year` varchar(100) NOT NULL,
  `term_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `academic_calendar`
--

CREATE TABLE `academic_calendar` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(180) NOT NULL,
  `event_type` varchar(60) NOT NULL,
  `starts_on` date NOT NULL,
  `ends_on` date DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `academic_grading_scale`
--

CREATE TABLE `academic_grading_scale` (
  `id` int(10) UNSIGNED NOT NULL,
  `grade` int(10) UNSIGNED NOT NULL,
  `minimum_score` decimal(5,2) NOT NULL,
  `remark` varchar(120) NOT NULL,
  `updated_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `academic_grading_scale`
--

INSERT INTO `academic_grading_scale` (`id`, `grade`, `minimum_score`, `remark`, `updated_by_user_id`, `updated_at`) VALUES
(1, 1, 80.00, 'Highest', NULL, '2026-08-28 10:29:20'),
(2, 2, 70.00, 'Higher', NULL, '2026-08-28 10:29:20'),
(3, 3, 60.00, 'High', NULL, '2026-08-28 10:29:20'),
(4, 4, 55.00, 'Above average', NULL, '2026-08-28 10:29:20'),
(5, 5, 50.00, 'Average', NULL, '2026-08-28 10:29:20'),
(6, 6, 45.00, 'Below average', NULL, '2026-08-28 10:29:20'),
(7, 7, 40.00, 'Low', NULL, '2026-08-28 10:29:20'),
(8, 8, 35.00, 'Lower', NULL, '2026-08-28 10:29:20'),
(9, 9, 0.00, 'Lowest', NULL, '2026-08-28 10:29:20');

-- --------------------------------------------------------

--
-- Table structure for table `academic_report_card_folders`
--

CREATE TABLE `academic_report_card_folders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `class_id` int(10) UNSIGNED NOT NULL,
  `class_name` varchar(180) NOT NULL,
  `title` varchar(180) NOT NULL,
  `report_html` longtext NOT NULL,
  `report_text` longtext NOT NULL,
  `sent_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `academic_year` varchar(100) NOT NULL,
  `term_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `academic_years`
--

CREATE TABLE `academic_years` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(30) NOT NULL,
  `starts_on` date NOT NULL,
  `ends_on` date NOT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` int(10) UNSIGNED NOT NULL,
  `subject` varchar(180) NOT NULL,
  `message` text NOT NULL,
  `media` text DEFAULT NULL,
  `class_names` text NOT NULL,
  `parent_recipient_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `subject`, `message`, `media`, `class_names`, `parent_recipient_count`, `created_by_user_id`, `created_at`) VALUES
(13, 'PTA', 'tomorrow is pta meeting', '[]', 'Basic 6', 6, 1, '2026-12-22 18:15:51'),
(14, 'PTA MEETING', 'TOMORROW IS PTA MEETING', '[]', 'Basic 6', 6, 1, '2026-12-22 18:28:10');

-- --------------------------------------------------------

--
-- Table structure for table `classes`
--

CREATE TABLE `classes` (
  `id` int(11) NOT NULL,
  `class_name` varchar(100) NOT NULL,
  `teacher_id` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `classes`
--

INSERT INTO `classes` (`id`, `class_name`, `teacher_id`, `created_at`) VALUES
(3, 'Nursery 1', NULL, NULL),
(4, 'Nursery 2', NULL, NULL),
(5, 'KG 1', NULL, NULL),
(6, 'KG 2', NULL, NULL),
(7, 'Basic 1', NULL, NULL),
(8, 'Basic 2', NULL, NULL),
(9, 'Basic 3', NULL, NULL),
(10, 'Basic 4', NULL, NULL),
(11, 'Basic 5', NULL, NULL),
(12, 'Basic 6', NULL, NULL),
(13, 'Basic 7', NULL, NULL),
(14, 'Basic 8', 61, NULL),
(15, 'Basic 9', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `class_subjects`
--

CREATE TABLE `class_subjects` (
  `id` int(10) UNSIGNED NOT NULL,
  `class_id` int(10) UNSIGNED NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL,
  `teacher_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `class_subjects`
--

INSERT INTO `class_subjects` (`id`, `class_id`, `subject_id`, `teacher_id`, `created_at`, `updated_at`) VALUES
(144, 13, 6, 44, '2026-09-03 06:41:48', '2026-12-06 11:21:46'),
(145, 13, 5, 28, '2026-09-03 06:41:48', '2026-09-03 06:41:48'),
(146, 13, 7, NULL, '2026-09-03 06:41:48', '2026-09-03 06:41:48'),
(147, 13, 1, 52, '2026-09-03 06:41:48', '2026-12-06 11:21:46'),
(148, 13, 9, 52, '2026-09-03 06:41:48', '2026-12-06 11:21:46'),
(149, 13, 2, 46, '2026-09-03 06:41:48', '2026-12-06 11:21:46'),
(150, 13, 8, 42, '2026-09-03 06:41:48', '2026-12-06 11:21:46'),
(151, 13, 3, NULL, '2026-09-03 06:41:48', '2026-09-03 06:41:48'),
(152, 13, 4, 42, '2026-09-03 06:41:48', '2026-12-06 11:21:46'),
(153, 14, 5, 28, '2026-09-03 06:41:55', '2026-09-03 06:41:55'),
(154, 15, 5, 28, '2026-09-03 06:41:59', '2026-09-03 06:41:59'),
(155, 10, 6, 35, '2026-09-03 16:09:17', '2026-11-29 01:06:38'),
(156, 10, 5, 35, '2026-09-03 16:09:22', '2026-11-29 01:06:49'),
(157, 10, 7, NULL, '2026-09-03 16:09:22', '2026-09-03 16:09:22'),
(158, 10, 1, NULL, '2026-09-03 16:09:22', '2026-12-24 00:39:52'),
(159, 10, 9, NULL, '2026-09-03 16:09:22', '2026-12-24 00:39:52'),
(160, 10, 2, NULL, '2026-09-03 16:09:22', '2026-12-24 00:39:52'),
(161, 10, 8, NULL, '2026-09-03 16:09:22', '2026-12-24 00:39:52'),
(162, 10, 3, NULL, '2026-09-03 16:09:22', '2026-12-24 00:39:52'),
(163, 10, 4, NULL, '2026-09-03 16:09:22', '2026-09-03 16:09:22'),
(164, 11, 6, 28, '2026-09-03 16:09:29', '2026-09-03 16:09:29'),
(165, 12, 6, 28, '2026-09-03 16:09:45', '2026-09-03 16:09:45'),
(166, 7, 1, NULL, '2026-09-09 03:05:42', '2026-12-22 18:04:46'),
(167, 7, 374, NULL, '2026-09-09 03:05:42', '2026-12-22 18:04:46'),
(168, 7, 366, NULL, '2026-09-09 03:05:42', '2026-12-22 18:04:46'),
(169, 6, 1, 39, '2026-09-09 03:07:52', '2026-12-13 12:26:29'),
(170, 6, 361, 39, '2026-09-09 03:07:52', '2026-12-13 12:26:29'),
(171, 6, 362, 39, '2026-09-09 03:07:52', '2026-12-13 12:26:29'),
(174, 6, 367, NULL, '2026-11-29 10:21:50', '2026-12-21 18:06:53'),
(175, 7, 367, NULL, '2026-11-29 10:21:50', '2026-12-22 18:04:46'),
(176, 10, 365, NULL, '2026-11-29 10:21:50', '2026-12-24 00:39:52'),
(177, 10, 366, NULL, '2026-11-29 10:21:50', '2026-12-24 00:39:52'),
(178, 13, 361, 46, '2026-11-29 10:21:50', '2026-12-06 11:21:46'),
(179, 13, 365, 35, '2026-11-29 10:21:50', '2026-12-06 11:21:46'),
(180, 14, 365, 62, '2026-11-29 10:21:50', '2026-12-24 02:34:20'),
(181, 15, 365, 35, '2026-11-29 10:21:50', '2026-12-06 11:22:41'),
(182, 13, 392, 44, '2026-11-29 10:21:50', '2026-12-06 11:21:46'),
(200, 3, 366, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(201, 3, 367, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(202, 3, 379, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(203, 3, 381, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(207, 4, 366, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(208, 4, 367, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(209, 4, 379, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(210, 4, 381, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(214, 5, 366, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(215, 5, 367, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(216, 5, 379, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(217, 5, 381, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(221, 6, 366, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(222, 6, 379, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(223, 6, 381, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(224, 7, 362, NULL, '2026-11-29 11:36:18', '2026-12-22 18:04:46'),
(225, 7, 379, NULL, '2026-11-29 11:36:18', '2026-12-22 18:04:46'),
(226, 7, 381, NULL, '2026-11-29 11:36:18', '2026-12-22 18:04:46'),
(227, 7, 8, NULL, '2026-11-29 11:36:18', '2026-12-22 18:04:46'),
(228, 7, 3, NULL, '2026-11-29 11:36:18', '2026-12-22 18:04:46'),
(231, 8, 366, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(232, 8, 1, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(233, 8, 362, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(234, 8, 379, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(235, 8, 381, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(236, 8, 8, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(237, 8, 3, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(238, 9, 366, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(239, 9, 1, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(240, 9, 362, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(241, 9, 379, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(242, 9, 381, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(243, 9, 8, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(244, 9, 3, NULL, '2026-11-29 11:36:18', '2026-12-21 18:06:53'),
(305, 14, 6, 61, '2026-11-29 14:49:48', '2026-12-24 02:12:30'),
(492, 10, 362, NULL, '2026-12-06 11:20:09', '2026-12-24 00:39:52'),
(520, 11, 365, NULL, '2026-12-06 11:20:40', '2026-12-24 00:39:52'),
(521, 11, 366, NULL, '2026-12-06 11:20:40', '2026-12-24 00:39:52'),
(522, 11, 1, NULL, '2026-12-06 11:20:40', '2026-12-24 00:39:52'),
(523, 11, 9, NULL, '2026-12-06 11:20:40', '2026-12-24 00:39:52'),
(524, 11, 362, NULL, '2026-12-06 11:20:40', '2026-12-24 00:39:52'),
(525, 11, 2, NULL, '2026-12-06 11:20:40', '2026-12-24 00:39:52'),
(526, 11, 8, NULL, '2026-12-06 11:20:40', '2026-12-24 00:39:52'),
(527, 11, 3, NULL, '2026-12-06 11:20:40', '2026-12-24 00:39:52'),
(552, 12, 365, 60, '2026-12-06 11:21:11', '2026-12-24 00:13:18'),
(553, 12, 366, 59, '2026-12-06 11:21:11', '2026-12-22 18:48:38'),
(554, 12, 1, 59, '2026-12-06 11:21:11', '2026-12-22 18:49:58'),
(555, 12, 9, 59, '2026-12-06 11:21:11', '2026-12-22 18:49:58'),
(556, 12, 362, 59, '2026-12-06 11:21:11', '2026-12-22 18:49:58'),
(557, 12, 2, 59, '2026-12-06 11:21:11', '2026-12-22 18:51:19'),
(558, 12, 8, 59, '2026-12-06 11:21:11', '2026-12-22 18:49:58'),
(559, 12, 3, 59, '2026-12-06 11:21:11', '2026-12-22 18:49:58'),
(619, 14, 392, 62, '2026-12-06 11:22:08', '2026-12-24 02:37:12'),
(620, 14, 1, 62, '2026-12-06 11:22:08', '2026-12-24 02:37:12'),
(621, 14, 9, 62, '2026-12-06 11:22:08', '2026-12-24 02:37:12'),
(622, 14, 361, 62, '2026-12-06 11:22:08', '2026-12-24 02:37:12'),
(623, 14, 2, 62, '2026-12-06 11:22:08', '2026-12-24 02:37:12'),
(624, 14, 8, 62, '2026-12-06 11:22:08', '2026-12-24 02:37:12'),
(625, 14, 4, 62, '2026-12-06 11:22:08', '2026-12-24 02:37:12'),
(650, 15, 6, 39, '2026-12-06 11:22:41', '2026-12-06 11:22:41'),
(652, 15, 392, 41, '2026-12-06 11:22:41', '2026-12-06 11:22:41'),
(653, 15, 1, 46, '2026-12-06 11:22:41', '2026-12-06 11:22:41'),
(654, 15, 9, 46, '2026-12-06 11:22:41', '2026-12-06 11:22:41'),
(655, 15, 361, 52, '2026-12-06 11:22:41', '2026-12-06 11:22:41'),
(656, 15, 2, 52, '2026-12-06 11:22:41', '2026-12-06 11:22:41'),
(657, 15, 8, 44, '2026-12-06 11:22:41', '2026-12-06 11:22:41'),
(658, 15, 4, 44, '2026-12-06 11:22:41', '2026-12-06 11:22:41');

-- --------------------------------------------------------

--
-- Table structure for table `continuous_assessment_records`
--

CREATE TABLE `continuous_assessment_records` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `class_id` int(10) UNSIGNED NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL,
  `ex1` decimal(5,2) DEFAULT NULL,
  `ex2` decimal(5,2) DEFAULT NULL,
  `project` decimal(5,2) DEFAULT NULL,
  `group_work` decimal(5,2) DEFAULT NULL,
  `assignment` decimal(5,2) DEFAULT NULL,
  `class_total` decimal(5,2) DEFAULT NULL,
  `class_weight` decimal(5,2) DEFAULT NULL,
  `exam_score` decimal(5,2) DEFAULT NULL,
  `exam_weight` decimal(5,2) DEFAULT NULL,
  `final_total` decimal(5,2) DEFAULT NULL,
  `recorded_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `academic_year` varchar(100) NOT NULL,
  `term_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `continuous_assessment_records`
--

INSERT INTO `continuous_assessment_records` (`id`, `student_id`, `class_id`, `subject_id`, `ex1`, `ex2`, `project`, `group_work`, `assignment`, `class_total`, `class_weight`, `exam_score`, `exam_weight`, `final_total`, `recorded_by_user_id`, `created_at`, `updated_at`, `academic_year`, `term_name`) VALUES
(5264, 2313, 11, 365, 12.00, 21.00, 10.00, 10.00, 20.00, 73.00, 36.50, 65.00, 32.50, 69.00, 58, '2026-12-21 20:17:05', '2026-12-21 20:17:12', '2025-2026', 'First Term'),
(5274, 2313, 11, 366, 30.00, 30.00, 3.00, 10.00, 20.00, 93.00, 46.50, 12.00, 6.00, 52.50, 58, '2026-12-21 20:17:13', '2026-12-21 20:17:18', '2025-2026', 'First Term'),
(5282, 2313, 11, 1, 30.00, 11.00, 10.00, 10.00, 20.00, 81.00, 40.50, 99.00, 49.50, 90.00, 58, '2026-12-21 20:17:20', '2026-12-21 20:17:26', '2025-2026', 'First Term'),
(5290, 2313, 11, 9, 30.00, 30.00, 10.00, 10.00, 9.00, 89.00, 44.50, 99.00, 49.50, 94.00, 58, '2026-12-21 20:17:27', '2026-12-21 20:17:31', '2025-2026', 'First Term'),
(5301, 2313, 11, 362, 30.00, 30.00, 10.00, 10.00, 20.00, 100.00, 50.00, 100.00, 50.00, 100.00, 58, '2026-12-21 20:17:31', '2026-12-21 20:17:35', '2025-2026', 'First Term'),
(5313, 2313, 11, 2, 30.00, 30.00, 10.00, 10.00, 20.00, 100.00, 50.00, 99.00, 49.50, 99.50, 58, '2026-12-21 20:17:36', '2026-12-21 20:17:39', '2025-2026', 'First Term'),
(5321, 2313, 11, 8, 30.00, 30.00, 10.00, 10.00, 20.00, 100.00, 50.00, 99.00, 49.50, 99.50, 58, '2026-12-21 20:17:40', '2026-12-21 20:17:44', '2025-2026', 'First Term'),
(5331, 2313, 11, 3, 30.00, 30.00, 10.00, 10.00, 20.00, 100.00, 50.00, 100.00, 50.00, 100.00, 58, '2026-12-21 20:17:45', '2026-12-21 20:17:58', '2025-2026', 'First Term'),
(5347, 2315, 12, 365, 30.00, 22.00, 10.00, 10.00, 20.00, 92.00, 46.00, 10.00, 5.00, 51.00, 60, '2026-12-22 18:49:11', '2026-12-24 00:26:51', '2025-2026', 'First Term'),
(5357, 2314, 12, 365, 30.00, 22.00, 10.00, 10.00, 20.00, 92.00, 46.00, 100.00, 50.00, 96.00, 60, '2026-12-22 18:49:17', '2026-12-24 00:26:51', '2025-2026', 'First Term'),
(5387, 2315, 12, 366, 22.00, 22.00, 10.00, 10.00, 2.00, 66.00, 33.00, 100.00, 50.00, 83.00, 59, '2026-12-22 18:49:19', '2026-12-22 18:49:31', '2025-2026', 'First Term'),
(5399, 2314, 12, 366, 22.00, 30.00, 10.00, 10.00, 20.00, 92.00, 46.00, 100.00, 50.00, 96.00, 59, '2026-12-22 18:49:21', '2026-12-22 18:49:31', '2025-2026', 'First Term'),
(5429, 2315, 12, 1, 30.00, 30.00, 10.00, 10.00, 3.00, 83.00, 41.50, 3.00, 1.50, 43.00, 59, '2026-12-22 18:50:24', '2026-12-22 18:50:31', '2025-2026', 'First Term'),
(5444, 2314, 12, 1, 3.00, 30.00, 10.00, 10.00, 20.00, 73.00, 36.50, 100.00, 50.00, 86.50, 59, '2026-12-22 18:50:26', '2026-12-22 18:50:31', '2025-2026', 'First Term'),
(5474, 2315, 12, 9, 30.00, 30.00, 10.00, 10.00, 20.00, 100.00, 50.00, 100.00, 50.00, 100.00, 59, '2026-12-22 18:50:32', '2026-12-22 18:50:37', '2025-2026', 'First Term'),
(5489, 2314, 12, 9, 30.00, 30.00, 3.00, 10.00, 20.00, 93.00, 46.50, 32.00, 16.00, 62.50, 59, '2026-12-22 18:50:35', '2026-12-22 18:50:37', '2025-2026', 'First Term'),
(5519, 2315, 12, 362, 30.00, 30.00, 10.00, 10.00, 20.00, 100.00, 50.00, 100.00, 50.00, 100.00, 59, '2026-12-22 18:50:37', '2026-12-22 18:50:44', '2025-2026', 'First Term'),
(5532, 2314, 12, 362, 30.00, 30.00, 8.00, 10.00, 8.00, 86.00, 43.00, 8.00, 4.00, 47.00, 59, '2026-12-22 18:50:42', '2026-12-22 18:50:44', '2025-2026', 'First Term'),
(5562, 2315, 12, 8, 30.00, 30.00, 9.00, 10.00, 9.00, 88.00, 44.00, 9.00, 4.50, 48.50, 59, '2026-12-22 18:50:44', '2026-12-22 18:50:48', '2025-2026', 'First Term'),
(5574, 2314, 12, 8, 30.00, 9.00, 9.00, 9.00, 20.00, 77.00, 38.50, 100.00, 50.00, 88.50, 59, '2026-12-22 18:50:46', '2026-12-22 18:50:48', '2025-2026', 'First Term'),
(5606, 2315, 12, 3, 30.00, 9.00, 10.00, 10.00, 9.00, 68.00, 34.00, 99.00, 49.50, 83.50, 59, '2026-12-22 18:50:49', '2026-12-22 18:51:00', '2025-2026', 'First Term'),
(5620, 2314, 12, 3, 30.00, 30.00, 10.00, 10.00, 20.00, 100.00, 50.00, 100.00, 50.00, 100.00, 59, '2026-12-22 18:50:51', '2026-12-22 18:51:00', '2025-2026', 'First Term'),
(5660, 2315, 12, 2, 30.00, 3.00, 10.00, 10.00, 20.00, 73.00, 36.50, 100.00, 50.00, 86.50, 59, '2026-12-22 18:51:31', '2026-12-22 18:51:51', '2025-2026', 'First Term'),
(5672, 2314, 12, 2, 30.00, 30.00, 10.00, 10.00, 20.00, 100.00, 50.00, 100.00, 50.00, 100.00, 59, '2026-12-22 18:51:35', '2026-12-22 18:51:51', '2025-2026', 'First Term'),
(5732, 2316, 14, 6, 30.00, 22.00, 10.00, 10.00, 20.00, 92.00, 46.00, 100.00, 50.00, 96.00, 61, '2026-12-24 02:17:58', '2026-12-24 02:18:05', '2025-2026', 'First Term'),
(5743, 2316, 14, 365, 30.00, 30.00, 10.00, 10.00, 11.00, 91.00, 45.50, 99.99, 50.00, 95.50, 62, '2026-12-24 02:35:10', '2026-12-24 02:35:24', '2025-2026', 'First Term'),
(5757, 2316, 14, 392, 12.00, 2.00, 10.00, 10.00, 20.00, 54.00, 27.00, 100.00, 50.00, 77.00, 62, '2026-12-24 02:37:45', '2026-12-24 02:37:47', '2025-2026', 'First Term'),
(5763, 2316, 14, 1, 30.00, 30.00, 10.00, 10.00, 20.00, 100.00, 50.00, 100.00, 50.00, 100.00, 62, '2026-12-24 02:37:48', '2026-12-24 02:37:51', '2025-2026', 'First Term'),
(5777, 2316, 14, 9, 30.00, 30.00, 10.00, 10.00, 20.00, 100.00, 50.00, 100.00, 50.00, 100.00, 62, '2026-12-24 02:37:51', '2026-12-24 02:37:54', '2025-2026', 'First Term'),
(5802, 2316, 14, 361, 30.00, 3.00, 10.00, 4.00, 3.00, 50.00, 25.00, 43.00, 21.50, 46.50, 62, '2026-12-24 02:37:54', '2026-12-24 02:37:55', '2025-2026', 'First Term'),
(5812, 2316, 14, 2, 30.00, 4.00, 10.00, 3.00, 20.00, 67.00, 33.50, 4.00, 2.00, 35.50, 62, '2026-12-24 02:37:55', '2026-12-24 02:37:56', '2025-2026', 'First Term'),
(5821, 2316, 14, 8, 3.00, 30.00, 10.00, 4.00, 20.00, 67.00, 33.50, 34.00, 17.00, 50.50, 62, '2026-12-24 02:37:57', '2026-12-24 02:37:58', '2025-2026', 'First Term'),
(5831, 2316, 14, 4, 3.00, 30.00, 4.00, 3.00, 4.00, 44.00, 22.00, 100.00, 50.00, 72.00, 62, '2026-12-24 02:37:58', '2026-12-24 02:38:04', '2025-2026', 'First Term');

-- --------------------------------------------------------

--
-- Table structure for table `continuous_assessment_scores`
--

CREATE TABLE `continuous_assessment_scores` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `class_id` int(10) UNSIGNED NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL,
  `score` decimal(5,2) DEFAULT NULL,
  `recorded_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `continuous_assessment_submissions`
--

CREATE TABLE `continuous_assessment_submissions` (
  `class_id` int(10) UNSIGNED NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL,
  `submitted_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `academic_year` varchar(100) NOT NULL,
  `term_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `continuous_assessment_submissions`
--

INSERT INTO `continuous_assessment_submissions` (`class_id`, `subject_id`, `submitted_by_user_id`, `submitted_at`, `academic_year`, `term_name`) VALUES
(11, 1, 58, '2026-12-21 20:18:09', '2025-2026', 'First Term'),
(11, 2, 58, '2026-12-21 20:18:09', '2025-2026', 'First Term'),
(11, 3, 58, '2026-12-21 20:18:09', '2025-2026', 'First Term'),
(11, 8, 58, '2026-12-21 20:18:09', '2025-2026', 'First Term'),
(11, 9, 58, '2026-12-21 20:18:09', '2025-2026', 'First Term'),
(11, 362, 58, '2026-12-21 20:18:09', '2025-2026', 'First Term'),
(11, 365, 58, '2026-12-21 20:18:09', '2025-2026', 'First Term'),
(11, 366, 58, '2026-12-21 20:18:09', '2025-2026', 'First Term'),
(14, 1, 61, '2026-12-24 02:38:21', '2025-2026', 'First Term'),
(14, 2, 61, '2026-12-24 02:38:21', '2025-2026', 'First Term'),
(14, 4, 61, '2026-12-24 02:38:21', '2025-2026', 'First Term'),
(14, 6, 61, '2026-12-24 02:38:21', '2025-2026', 'First Term'),
(14, 8, 61, '2026-12-24 02:38:21', '2025-2026', 'First Term'),
(14, 9, 61, '2026-12-24 02:38:21', '2025-2026', 'First Term'),
(14, 361, 61, '2026-12-24 02:38:21', '2025-2026', 'First Term'),
(14, 365, 61, '2026-12-24 02:38:21', '2025-2026', 'First Term'),
(14, 392, 61, '2026-12-24 02:38:21', '2025-2026', 'First Term');

-- --------------------------------------------------------

--
-- Table structure for table `continuous_assessment_submission_events`
--

CREATE TABLE `continuous_assessment_submission_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `class_id` int(10) UNSIGNED NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL,
  `submitted_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `email_status` enum('pending','sent','failed') NOT NULL DEFAULT 'pending',
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `academic_year` varchar(100) NOT NULL,
  `term_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `continuous_assessment_submission_events`
--

INSERT INTO `continuous_assessment_submission_events` (`id`, `class_id`, `subject_id`, `submitted_by_user_id`, `email_status`, `submitted_at`, `academic_year`, `term_name`) VALUES
(59, 11, 0, 58, 'sent', '2026-12-21 20:18:09', '2025-2026', 'First Term'),
(60, 12, 0, 59, 'sent', '2026-12-22 18:52:04', '2025-2026', 'First Term'),
(61, 12, 0, 59, 'failed', '2026-12-22 19:02:44', '2025-2026', 'First Term'),
(62, 12, 0, 59, 'failed', '2026-12-22 19:03:04', '2025-2026', 'First Term'),
(63, 12, 0, 59, 'failed', '2026-12-22 19:05:29', '2025-2026', 'First Term'),
(64, 12, 0, 59, 'failed', '2026-12-22 19:06:03', '2025-2026', 'First Term'),
(65, 12, 0, 59, 'sent', '2026-12-22 19:17:05', '2025-2026', 'First Term'),
(66, 12, 0, 59, 'sent', '2026-12-22 19:21:26', '2025-2026', 'First Term'),
(67, 14, 0, 61, 'sent', '2026-12-24 02:38:07', '2025-2026', 'First Term'),
(68, 14, 0, 61, 'sent', '2026-12-24 02:38:21', '2025-2026', 'First Term');

-- --------------------------------------------------------

--
-- Table structure for table `dashboard_dismissed_activities`
--

CREATE TABLE `dashboard_dismissed_activities` (
  `activity_key` varchar(191) NOT NULL,
  `dismissed_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `dismissed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dashboard_dismissed_activities`
--

INSERT INTO `dashboard_dismissed_activities` (`activity_key`, `dismissed_by_user_id`, `dismissed_at`) VALUES
('event:129', 1, '2026-12-21 18:06:18'),
('event:130', 1, '2026-12-21 18:06:18'),
('event:131', 1, '2026-12-22 17:45:25'),
('event:132', 1, '2026-12-22 17:45:25'),
('event:133', 1, '2026-12-22 17:45:25'),
('event:134', 1, '2026-12-22 17:45:25'),
('event:135', 1, '2026-12-22 17:45:25'),
('event:136', 1, '2026-12-22 17:45:25'),
('event:137', 1, '2026-12-22 17:45:25'),
('event:138', 1, '2026-12-22 17:45:25'),
('event:139', 1, '2026-12-22 17:45:25'),
('event:140', 1, '2026-12-22 17:45:25'),
('event:141', 1, '2026-12-22 17:45:25'),
('event:142', 1, '2026-12-22 17:45:25'),
('event:143', 1, '2026-12-22 17:45:25'),
('event:144', 1, '2026-12-22 17:45:25'),
('event:145', 1, '2026-12-22 17:45:25'),
('report:63', 1, '2026-12-22 17:45:25'),
('subject:10:1', 1, '2026-12-21 18:06:18'),
('subject:10:2', 1, '2026-12-21 18:06:18'),
('subject:10:3', 1, '2026-12-21 18:06:18'),
('subject:10:362', 1, '2026-12-21 18:06:18'),
('subject:10:365', 1, '2026-12-21 18:06:18'),
('subject:10:366', 1, '2026-12-21 18:06:18'),
('subject:10:4', 1, '2026-12-21 18:06:18'),
('subject:10:5', 1, '2026-12-21 18:06:18'),
('subject:10:6', 1, '2026-12-21 18:06:18'),
('subject:10:7', 1, '2026-12-21 18:06:18'),
('subject:10:8', 1, '2026-12-21 18:06:18'),
('subject:10:9', 1, '2026-12-21 18:06:18'),
('subject:11:1', 1, '2026-12-21 18:06:18'),
('subject:11:2', 1, '2026-12-21 18:06:18'),
('subject:11:3', 1, '2026-12-21 18:06:18'),
('subject:11:362', 1, '2026-12-21 18:06:18'),
('subject:11:365', 1, '2026-12-21 18:06:18'),
('subject:11:366', 1, '2026-12-21 18:06:18'),
('subject:11:6', 1, '2026-12-21 18:06:18'),
('subject:11:8', 1, '2026-12-21 18:06:18'),
('subject:11:9', 1, '2026-12-21 18:06:18'),
('subject:12:1', 1, '2026-12-21 18:06:18'),
('subject:12:2', 1, '2026-12-21 18:06:18'),
('subject:12:3', 1, '2026-12-21 18:06:18'),
('subject:12:362', 1, '2026-12-21 18:06:18'),
('subject:12:365', 1, '2026-12-21 18:06:18'),
('subject:12:366', 1, '2026-12-21 18:06:18'),
('subject:12:6', 1, '2026-12-21 18:06:18'),
('subject:12:8', 1, '2026-12-21 18:06:18'),
('subject:12:9', 1, '2026-12-21 18:06:18'),
('subject:13:1', 1, '2026-12-21 18:06:18'),
('subject:13:2', 1, '2026-12-21 18:06:18'),
('subject:13:3', 1, '2026-12-21 18:06:18'),
('subject:13:361', 1, '2026-12-21 18:06:18'),
('subject:13:365', 1, '2026-12-21 18:06:18'),
('subject:13:392', 1, '2026-12-21 18:06:18'),
('subject:13:4', 1, '2026-12-21 18:06:18'),
('subject:13:5', 1, '2026-12-21 18:06:18'),
('subject:13:6', 1, '2026-12-21 18:06:18'),
('subject:13:7', 1, '2026-12-21 18:06:18'),
('subject:13:8', 1, '2026-12-21 18:06:18'),
('subject:13:9', 1, '2026-12-21 18:06:18'),
('subject:14:1', 1, '2026-12-21 18:06:18'),
('subject:14:2', 1, '2026-12-21 18:06:18'),
('subject:14:361', 1, '2026-12-21 18:06:18'),
('subject:14:365', 1, '2026-12-21 18:06:18'),
('subject:14:392', 1, '2026-12-21 18:06:18'),
('subject:14:4', 1, '2026-12-21 18:06:18'),
('subject:14:5', 1, '2026-12-21 18:06:18'),
('subject:14:6', 1, '2026-12-21 18:06:18'),
('subject:14:8', 1, '2026-12-21 18:06:18'),
('subject:14:9', 1, '2026-12-21 18:06:18'),
('subject:15:1', 1, '2026-12-21 18:06:18'),
('subject:15:2', 1, '2026-12-21 18:06:18'),
('subject:15:361', 1, '2026-12-21 18:06:18'),
('subject:15:365', 1, '2026-12-21 18:06:18'),
('subject:15:392', 1, '2026-12-21 18:06:18'),
('subject:15:4', 1, '2026-12-21 18:06:18'),
('subject:15:5', 1, '2026-12-21 18:06:18'),
('subject:15:6', 1, '2026-12-21 18:06:18'),
('subject:15:8', 1, '2026-12-21 18:06:18'),
('subject:15:9', 1, '2026-12-21 18:06:18'),
('subject:3:366', 1, '2026-12-21 18:06:18'),
('subject:3:367', 1, '2026-12-21 18:06:18'),
('subject:3:379', 1, '2026-12-21 18:06:18'),
('subject:3:381', 1, '2026-12-21 18:06:18'),
('subject:4:366', 1, '2026-12-21 18:06:18'),
('subject:4:367', 1, '2026-12-21 18:06:18'),
('subject:4:379', 1, '2026-12-21 18:06:18'),
('subject:4:381', 1, '2026-12-21 18:06:18'),
('subject:5:366', 1, '2026-12-21 18:06:18'),
('subject:5:367', 1, '2026-12-21 18:06:18'),
('subject:5:379', 1, '2026-12-21 18:06:18'),
('subject:5:381', 1, '2026-12-21 18:06:18'),
('subject:6:1', 1, '2026-12-21 18:06:18'),
('subject:6:361', 1, '2026-12-21 18:06:18'),
('subject:6:362', 1, '2026-12-21 18:06:18'),
('subject:6:366', 1, '2026-12-21 18:06:18'),
('subject:6:367', 1, '2026-12-21 18:06:18'),
('subject:6:379', 1, '2026-12-21 18:06:18'),
('subject:6:381', 1, '2026-12-21 18:06:18'),
('subject:7:1', 1, '2026-12-21 18:06:18'),
('subject:7:3', 1, '2026-12-21 18:06:18'),
('subject:7:362', 1, '2026-12-21 18:06:18'),
('subject:7:366', 1, '2026-12-21 18:06:18'),
('subject:7:367', 1, '2026-12-21 18:06:18'),
('subject:7:374', 1, '2026-12-21 18:06:18'),
('subject:7:379', 1, '2026-12-21 18:06:18'),
('subject:7:381', 1, '2026-12-21 18:06:18'),
('subject:7:8', 1, '2026-12-21 18:06:18'),
('subject:8:1', 1, '2026-12-21 18:06:18'),
('subject:8:3', 1, '2026-12-21 18:06:18'),
('subject:8:362', 1, '2026-12-21 18:06:18'),
('subject:8:366', 1, '2026-12-21 18:06:18'),
('subject:8:379', 1, '2026-12-21 18:06:18'),
('subject:8:381', 1, '2026-12-21 18:06:18'),
('subject:8:8', 1, '2026-12-21 18:06:18'),
('subject:9:1', 1, '2026-12-21 18:06:18'),
('subject:9:3', 1, '2026-12-21 18:06:18'),
('subject:9:362', 1, '2026-12-21 18:06:18'),
('subject:9:366', 1, '2026-12-21 18:06:18'),
('subject:9:379', 1, '2026-12-21 18:06:18'),
('subject:9:381', 1, '2026-12-21 18:06:18'),
('subject:9:8', 1, '2026-12-21 18:06:18');

-- --------------------------------------------------------

--
-- Table structure for table `email_messages`
--

CREATE TABLE `email_messages` (
  `id` int(10) UNSIGNED NOT NULL,
  `announcement_id` int(10) UNSIGNED DEFAULT NULL,
  `parent_email` varchar(190) NOT NULL,
  `parent_name` varchar(190) DEFAULT NULL,
  `subject` varchar(180) NOT NULL,
  `message` text NOT NULL,
  `message_type` enum('announcement','reply') NOT NULL DEFAULT 'announcement',
  `created_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `email_messages`
--

INSERT INTO `email_messages` (`id`, `announcement_id`, `parent_email`, `parent_name`, `subject`, `message`, `message_type`, `created_by_user_id`, `created_at`) VALUES
(103, 13, '4gsteelenterprise@gmail.com', 'Quansah Enoch Abbew', 'PTA', 'tomorrow is pta meeting', 'announcement', 1, '2026-12-22 18:15:51'),
(104, 13, 'phriendzyss@gmail.com', 'Josephine Quansah', 'PTA', 'tomorrow is pta meeting', 'announcement', 1, '2026-12-22 18:15:51'),
(105, 13, '4gsteelenterprise@gmail.com', 'Quansah Enoch Abbew', 'PTA', 'tomorrow is pta meeting', 'announcement', 1, '2026-12-22 18:15:51'),
(106, 13, 'charlesbaahhouse@gmail.com', 'Josephine Quansah', 'PTA', 'tomorrow is pta meeting', 'announcement', 1, '2026-12-22 18:15:51'),
(107, 14, '4gsteelenterprise@gmail.com', 'Quansah Enoch Abbew', 'PTA MEETING', 'TOMORROW IS PTA MEETING', 'announcement', 1, '2026-12-22 18:28:10'),
(108, 14, 'phriendzyss@gmail.com', 'Josephine Quansah', 'PTA MEETING', 'TOMORROW IS PTA MEETING', 'announcement', 1, '2026-12-22 18:28:10'),
(109, 14, '4gsteelenterprise@gmail.com', 'Quansah Enoch Abbew', 'PTA MEETING', 'TOMORROW IS PTA MEETING', 'announcement', 1, '2026-12-22 18:28:10'),
(110, 14, 'charlesbaahhouse@gmail.com', 'Josephine Quansah', 'PTA MEETING', 'TOMORROW IS PTA MEETING', 'announcement', 1, '2026-12-22 18:28:10');

-- --------------------------------------------------------

--
-- Table structure for table `grades`
--

CREATE TABLE `grades` (
  `id` int(10) UNSIGNED NOT NULL,
  `minimum_percentage` decimal(5,2) NOT NULL,
  `maximum_percentage` decimal(5,2) NOT NULL,
  `grade` varchar(10) NOT NULL,
  `description` varchar(120) DEFAULT NULL,
  `grade_point` decimal(4,2) NOT NULL DEFAULT 0.00,
  `remark` varchar(120) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `headmaster_report_submissions`
--

CREATE TABLE `headmaster_report_submissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `class_id` int(10) UNSIGNED NOT NULL,
  `class_name` varchar(180) NOT NULL,
  `title` varchar(180) NOT NULL,
  `report_html` longtext NOT NULL,
  `report_text` longtext NOT NULL,
  `sent_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `academic_year` varchar(100) NOT NULL,
  `term_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `headmaster_report_submissions`
--

INSERT INTO `headmaster_report_submissions` (`id`, `class_id`, `class_name`, `title`, `report_html`, `report_text`, `sent_by_user_id`, `created_at`, `academic_year`, `term_name`) VALUES
(63, 11, 'Basic 5', 'First Term 2025-2026', '<div class=\"report-card\" style=\"max-width:1000px;margin:0 auto 24px;background:#fff;border:1px solid #e6ded2;border-radius:10px;overflow:hidden;font-family:Arial,sans-serif;color:#292522;line-height:1.55;page-break-after:always\"><div class=\"report-header\" style=\"background:#3b2418;border-bottom:4px solid #c49a50;color:#fff;padding:14px 18px\"><table role=\"presentation\" style=\"border-collapse:collapse;width:100%;table-layout:fixed\"><tr><td style=\"vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px\"></td><td style=\"text-align:center;vertical-align:middle\"><div style=\"color:#f5f0e8;font-size:18px;font-weight:900;letter-spacing:1px;text-transform:uppercase\">NKUM A.W.M.A \'B\' Basic School</div><h1 style=\"color:#fff;font-size:22px;line-height:1.2;margin:6px 0 0\">Academic Report</h1><p style=\"color:#f5f0e8;font-size:12px;margin:3px 0 0\">2025-2026 · First Term</p></td><td style=\"text-align:right;vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px;margin-left:auto\"></td></tr></table></div><div class=\"student-info\" style=\"align-items:flex-start;border-bottom:1px solid #e6ded2;display:flex;gap:28px;justify-content:space-between;padding:30px\"><div class=\"student-info-details\" style=\"display:grid;gap:14px;min-width:0\"><h2 style=\"color:#3b2418;font-family:Georgia,serif;font-size:23px;margin:0 0 7px\">Williams Abbew Enoch</h2><div class=\"student-details-summary\"><table role=\"presentation\" style=\"border-collapse:collapse;margin:0;width:100%\"><tr><td style=\"padding:0 14px 8px 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Student ID:</strong> 268123</p></td><td style=\"padding:0 0 8px 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Total Roll:</strong> 1</p></td></tr><tr><td style=\"padding:0 14px 0 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Class:</strong> Basic 5</p></td><td style=\"padding:0 0 0 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong>Total attendance:</strong> 90 <strong>out of</strong> 100</p></td></tr></table><p class=\"student-position-detail\"><span><strong>Position:</strong> 1st</span></p></div></div><div class=\"student-info-photo\"><img src=\"/Nkum-B/uploads/students/profile/810d4a55b058c85e27e00b89c8d4e318.png\" alt=\"Williams Abbew Enoch profile photo\" style=\"border:1px solid #d5cabc;height:150px;object-fit:cover;padding:4px;width:150px\"></div></div><div class=\"report-table-wrapper\" style=\"overflow-x:auto\"><table class=\"report-table\" style=\"border-collapse:collapse;min-width:900px;width:100%\"><thead><tr><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Subject</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Class 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Exam 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Total / 100</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Grade</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Position</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Remarks</th></tr></thead><tbody><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">English Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">40.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">49.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">90.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Ghanaian Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">44.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">49.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">94.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Mathematics</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">49.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">99.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Science</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Creative Arts</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">6.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">52.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">5</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Average</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">History</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Computing</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">36.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">32.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">69.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">3</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">High</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">RME</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">49.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">99.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-overall-row\"><td colspan=\"3\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">Overall total</td><td style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">704.50</td><td style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:6px 4px;text-align:center\"><strong style=\"font-size:14px\">Pending</strong></td><td style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">1st</td><td style=\"background:#f5f0e8;border:1px solid #d5cabc\"></td></tr></tbody></table></div><div class=\"report-print-footer\" style=\"margin-top:10px;padding:8px 18px 0;page-break-inside:avoid\"><div class=\"report-print-footer-row\"><strong>Interest:</strong> <span class=\"report-print-dots\">................................................................................</span></div><div class=\"report-print-footer-row\"><strong>Conduct in class:</strong> <span class=\"report-print-dots\">...........................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Class Teacher):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Headmaster):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row report-print-footer-signatures\"><div class=\"report-print-footer-column\"><strong>Class Teacher’s Signature:</strong><span class=\"report-print-dots\">........................................</span><span class=\"report-print-signature-name\">Joseephine Pokua Sarpong</span></div><div class=\"report-print-footer-column\"><strong>Headmaster’s Signature:</strong><span class=\"report-print-dots\">........................................</span><span class=\"report-print-signature-name\">Quansah Abbew Enoch</span></div></div></div></div>', 'First Term 2025-2026\n\nClass: Basic 5\nClass teacher: Joseephine Pokua Sarpong\nStudent report cards: 1\n\nNKUM A.W.M.A \'B\' Basic School\n\nOfficial Academic Report\n2025-2026 · First Term\n\nAcademic report for Williams Abbew Enoch of Basic 5.\nStudent ID: 268123\nTotal Roll: 1\nTotal attendance: 90 out of 100\n\nSubject | Class 50% | Exam 50% | Total / 100 | Grade | Position | Remarks\nEnglish Language | 40.50 | 49.50 | 90.00 | 1 | 1st | Highest\nGhanaian Language | 44.50 | 49.50 | 94.00 | 1 | 1st | Highest\nMathematics | 50.00 | 49.50 | 99.50 | 1 | 1st | Highest\nScience | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nCreative Arts | 46.50 | 6.00 | 52.50 | 5 | 1st | Average\nHistory | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nComputing | 36.50 | 32.50 | 69.00 | 3 | 1st | High\nRME | 50.00 | 49.50 | 99.50 | 1 | 1st | Highest\n\nOverall total: 704.50 | Overall position: 1st\nAggregate (Core 4 + Best 2): Pending\n\nHeadmaster\nNKUM A.W.M.A \'B\' Basic School\n\n\n', 58, '2026-12-21 20:18:09', '2025-2026', 'First Term'),
(70, 12, 'Basic 6', 'First Term 2025-2026', '<div class=\"report-card\" style=\"max-width:1000px;margin:0 auto 24px;background:#fff;border:1px solid #e6ded2;border-radius:10px;overflow:hidden;font-family:Arial,sans-serif;color:#292522;line-height:1.55;page-break-after:always\"><div class=\"report-header\" style=\"background:#3b2418;border-bottom:4px solid #c49a50;color:#fff;padding:14px 18px\"><table role=\"presentation\" style=\"border-collapse:collapse;width:100%;table-layout:fixed\"><tr><td style=\"vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px\"></td><td style=\"text-align:center;vertical-align:middle\"><div style=\"color:#f5f0e8;font-size:18px;font-weight:900;letter-spacing:1px;text-transform:uppercase\">NKUM A.W.M.A \'B\' Basic School</div><h1 style=\"color:#fff;font-size:22px;line-height:1.2;margin:6px 0 0\">Academic Report</h1><p style=\"color:#f5f0e8;font-size:12px;margin:3px 0 0\">2025-2026 · First Term</p></td><td style=\"text-align:right;vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px;margin-left:auto\"></td></tr></table></div><div class=\"student-info\" style=\"align-items:flex-start;border-bottom:1px solid #e6ded2;display:flex;gap:28px;justify-content:space-between;padding:30px\"><div class=\"student-info-details\" style=\"display:grid;gap:14px;min-width:0\"><h2 style=\"color:#3b2418;font-family:Georgia,serif;font-size:23px;margin:0 0 7px\">Kwame Nana Williams</h2><div class=\"student-details-summary\"><table role=\"presentation\" style=\"border-collapse:collapse;margin:0;width:100%\"><tr><td style=\"padding:0 14px 8px 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Student ID:</strong> 268910</p></td><td style=\"padding:0 0 8px 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Total Roll:</strong> 2</p></td></tr><tr><td style=\"padding:0 14px 0 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Class:</strong> Basic 6</p></td><td style=\"padding:0 0 0 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong>Total attendance:</strong> 100 <strong>out of</strong> 100</p></td></tr></table><p class=\"student-position-detail\"><span><strong>Position:</strong> 1st</span></p></div></div><div class=\"student-info-photo\"><img src=\"/Nkum-B/uploads/students/profile/1297fe45e80ccaa00ed6a7252b69f20a.jpg\" alt=\"Kwame Nana Williams profile photo\" style=\"border:1px solid #d5cabc;height:150px;object-fit:cover;padding:4px;width:150px\"></div></div><div class=\"report-table-wrapper\" style=\"overflow-x:auto\"><table class=\"report-table\" style=\"border-collapse:collapse;min-width:900px;width:100%\"><thead><tr><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Subject</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Class 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Exam 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Total / 100</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Grade</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Position</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Remarks</th></tr></thead><tbody><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">English Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">41.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">43.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">7</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Low</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Ghanaian Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Mathematics</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">36.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">86.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Science</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">34.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">49.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">83.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Creative Arts</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">33.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">83.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">History</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Computing</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">96.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">RME</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">44.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">4.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">48.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">6</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Below average</td></tr><tr class=\"report-overall-row\"><td colspan=\"3\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">Overall total</td><td style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">640.50</td><td style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:6px 4px;text-align:center\"><strong style=\"font-size:14px\">Pending</strong></td><td style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">1st</td><td style=\"background:#f5f0e8;border:1px solid #d5cabc\"></td></tr></tbody></table></div><div class=\"report-print-footer\" style=\"margin-top:10px;padding:8px 18px 0;page-break-inside:avoid\"><div class=\"report-print-footer-row\"><strong>Interest:</strong> <span class=\"report-print-dots\">................................................................................</span></div><div class=\"report-print-footer-row\"><strong>Conduct in class:</strong> <span class=\"report-print-dots\">...........................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Class Teacher):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Headmaster):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row report-print-footer-signatures\"><div class=\"report-print-footer-column\"><strong>Class Teacher’s Signature:</strong><span class=\"report-print-dots\">........................................</span><span class=\"report-print-signature-name\">Joseephine Pokua Sarpong</span></div><div class=\"report-print-footer-column\"><strong>Headmaster’s Signature:</strong><span class=\"report-print-dots\">........................................</span><span class=\"report-print-signature-name\">Quansah Abbew Enoch</span></div></div></div></div><div class=\"report-card\" style=\"max-width:1000px;margin:0 auto 24px;background:#fff;border:1px solid #e6ded2;border-radius:10px;overflow:hidden;font-family:Arial,sans-serif;color:#292522;line-height:1.55;page-break-after:always\"><div class=\"report-header\" style=\"background:#3b2418;border-bottom:4px solid #c49a50;color:#fff;padding:14px 18px\"><table role=\"presentation\" style=\"border-collapse:collapse;width:100%;table-layout:fixed\"><tr><td style=\"vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px\"></td><td style=\"text-align:center;vertical-align:middle\"><div style=\"color:#f5f0e8;font-size:18px;font-weight:900;letter-spacing:1px;text-transform:uppercase\">NKUM A.W.M.A \'B\' Basic School</div><h1 style=\"color:#fff;font-size:22px;line-height:1.2;margin:6px 0 0\">Academic Report</h1><p style=\"color:#f5f0e8;font-size:12px;margin:3px 0 0\">2025-2026 · First Term</p></td><td style=\"text-align:right;vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px;margin-left:auto\"></td></tr></table></div><div class=\"student-info\" style=\"align-items:flex-start;border-bottom:1px solid #e6ded2;display:flex;gap:28px;justify-content:space-between;padding:30px\"><div class=\"student-info-details\" style=\"display:grid;gap:14px;min-width:0\"><h2 style=\"color:#3b2418;font-family:Georgia,serif;font-size:23px;margin:0 0 7px\">Loe Mackingley Quansah</h2><div class=\"student-details-summary\"><table role=\"presentation\" style=\"border-collapse:collapse;margin:0;width:100%\"><tr><td style=\"padding:0 14px 8px 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Student ID:</strong> 268299</p></td><td style=\"padding:0 0 8px 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Total Roll:</strong> 2</p></td></tr><tr><td style=\"padding:0 14px 0 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Class:</strong> Basic 6</p></td><td style=\"padding:0 0 0 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong>Total attendance:</strong> 100 <strong>out of</strong> 100</p></td></tr></table><p class=\"student-position-detail\"><span><strong>Position:</strong> 2nd</span></p></div></div><div class=\"student-info-photo\"><img src=\"/Nkum-B/uploads/students/profile/5a5d8af45e57fce4e7061396160f6f55.png\" alt=\"Loe Mackingley Quansah profile photo\" style=\"border:1px solid #d5cabc;height:150px;object-fit:cover;padding:4px;width:150px\"></div></div><div class=\"report-table-wrapper\" style=\"overflow-x:auto\"><table class=\"report-table\" style=\"border-collapse:collapse;min-width:900px;width:100%\"><thead><tr><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Subject</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Class 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Exam 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Total / 100</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Grade</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Position</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Remarks</th></tr></thead><tbody><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">English Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">36.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">86.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Ghanaian Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">16.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">62.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">3</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">High</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Mathematics</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Science</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Creative Arts</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">96.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">History</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">43.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">4.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">47.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">6</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Below average</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Computing</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">42.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">11.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">53.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">5</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Average</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">RME</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">38.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">88.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-overall-row\"><td colspan=\"3\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">Overall total</td><td style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">633.50</td><td style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:6px 4px;text-align:center\"><strong style=\"font-size:14px\">Pending</strong></td><td style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">2nd</td><td style=\"background:#f5f0e8;border:1px solid #d5cabc\"></td></tr></tbody></table></div><div class=\"report-print-footer\" style=\"margin-top:10px;padding:8px 18px 0;page-break-inside:avoid\"><div class=\"report-print-footer-row\"><strong>Interest:</strong> <span class=\"report-print-dots\">................................................................................</span></div><div class=\"report-print-footer-row\"><strong>Conduct in class:</strong> <span class=\"report-print-dots\">...........................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Class Teacher):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Headmaster):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row report-print-footer-signatures\"><div class=\"report-print-footer-column\"><strong>Class Teacher’s Signature:</strong><span class=\"report-print-dots\">........................................</span><span class=\"report-print-signature-name\">Joseephine Pokua Sarpong</span></div><div class=\"report-print-footer-column\"><strong>Headmaster’s Signature:</strong><span class=\"report-print-dots\">........................................</span><span class=\"report-print-signature-name\">Quansah Abbew Enoch</span></div></div></div></div>', 'First Term 2025-2026\n\nClass: Basic 6\nClass teacher: Joseephine Pokua Sarpong\nStudent report cards: 2\n\nNKUM A.W.M.A \'B\' Basic School\n\nOfficial Academic Report\n2025-2026 · First Term\n\nAcademic report for Kwame Nana Williams of Basic 6.\nStudent ID: 268910\nTotal Roll: 2\nTotal attendance: 100 out of 100\n\nSubject | Class 50% | Exam 50% | Total / 100 | Grade | Position | Remarks\nEnglish Language | 41.50 | 1.50 | 43.00 | 7 | 2nd | Low\nGhanaian Language | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nMathematics | 36.50 | 50.00 | 86.50 | 1 | 2nd | Highest\nScience | 34.00 | 49.50 | 83.50 | 1 | 2nd | Highest\nCreative Arts | 33.00 | 50.00 | 83.00 | 1 | 2nd | Highest\nHistory | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nComputing | 46.00 | 50.00 | 96.00 | 1 | 1st | Highest\nRME | 44.00 | 4.50 | 48.50 | 6 | 2nd | Below average\n\nOverall total: 640.50 | Overall position: 1st\nAggregate (Core 4 + Best 2): Pending\n\nHeadmaster\nNKUM A.W.M.A \'B\' Basic School\n\n\nNKUM A.W.M.A \'B\' Basic School\n\nOfficial Academic Report\n2025-2026 · First Term\n\nAcademic report for Loe Mackingley Quansah of Basic 6.\nStudent ID: 268299\nTotal Roll: 2\nTotal attendance: 100 out of 100\n\nSubject | Class 50% | Exam 50% | Total / 100 | Grade | Position | Remarks\nEnglish Language | 36.50 | 50.00 | 86.50 | 1 | 1st | Highest\nGhanaian Language | 46.50 | 16.00 | 62.50 | 3 | 2nd | High\nMathematics | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nScience | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nCreative Arts | 46.00 | 50.00 | 96.00 | 1 | 1st | Highest\nHistory | 43.00 | 4.00 | 47.00 | 6 | 2nd | Below average\nComputing | 42.00 | 11.00 | 53.00 | 5 | 2nd | Average\nRME | 38.50 | 50.00 | 88.50 | 1 | 1st | Highest\n\nOverall total: 633.50 | Overall position: 2nd\nAggregate (Core 4 + Best 2): Pending\n\nHeadmaster\nNKUM A.W.M.A \'B\' Basic School\n\n\n', 59, '2026-12-22 19:21:26', '2025-2026', 'First Term');
INSERT INTO `headmaster_report_submissions` (`id`, `class_id`, `class_name`, `title`, `report_html`, `report_text`, `sent_by_user_id`, `created_at`, `academic_year`, `term_name`) VALUES
(71, 14, 'Basic 8', 'First Term 2025-2026', '<div class=\"report-card\" style=\"max-width:1000px;margin:0 auto 24px;background:#fff;border:1px solid #e6ded2;border-radius:10px;overflow:hidden;font-family:Arial,sans-serif;color:#292522;line-height:1.55;page-break-after:always\"><div class=\"report-header\" style=\"background:#3b2418;border-bottom:4px solid #c49a50;color:#fff;padding:14px 18px\"><table role=\"presentation\" style=\"border-collapse:collapse;width:100%;table-layout:fixed\"><tr><td style=\"vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px\"></td><td style=\"text-align:center;vertical-align:middle\"><div style=\"color:#f5f0e8;font-size:18px;font-weight:900;letter-spacing:1px;text-transform:uppercase\">NKUM A.W.M.A \'B\' Basic School</div><h1 style=\"color:#fff;font-size:22px;line-height:1.2;margin:6px 0 0\">Academic Report</h1><p style=\"color:#f5f0e8;font-size:12px;margin:3px 0 0\">2025-2026 · First Term</p></td><td style=\"text-align:right;vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px;margin-left:auto\"></td></tr></table></div><div class=\"student-info\" style=\"align-items:flex-start;border-bottom:1px solid #e6ded2;display:flex;gap:28px;justify-content:space-between;padding:30px\"><div class=\"student-info-details\" style=\"display:grid;gap:14px;min-width:0\"><h2 style=\"color:#3b2418;font-family:Georgia,serif;font-size:23px;margin:0 0 7px\">Kwame Nana Williams</h2><div class=\"student-details-summary\"><table role=\"presentation\" style=\"border-collapse:collapse;margin:0;width:100%\"><tr><td style=\"padding:0 14px 8px 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Student ID:</strong> 260620</p></td><td style=\"padding:0 0 8px 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Total Roll:</strong> 1</p></td></tr><tr><td style=\"padding:0 14px 0 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Class:</strong> Basic 8</p></td><td style=\"padding:0 0 0 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong>Total attendance:</strong> 100 <strong>out of</strong> 150</p></td></tr></table><p class=\"student-position-detail\"><span><strong>Position:</strong> 1st</span></p></div></div><div class=\"student-info-photo\"><img src=\"/Nkum-B/uploads/students/profile/b951c7ee7091fd369e222ae0c48f7ee2.jpg\" alt=\"Kwame Nana Williams profile photo\" style=\"border:1px solid #d5cabc;height:150px;object-fit:cover;padding:4px;width:150px\"></div></div><div class=\"report-table-wrapper\" style=\"overflow-x:auto\"><table class=\"report-table\" style=\"border-collapse:collapse;min-width:900px;width:100%\"><thead><tr><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Subject</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Class 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Exam 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Total / 100</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Grade</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Position</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Remarks</th></tr></thead><tbody><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">English Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Mathematics</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">33.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">35.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">8</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Lower</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Integrated Science</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">25.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">21.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">6</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Below average</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Social Studies</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">22.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">72.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Higher</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Ghanaian Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">RME</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">33.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">17.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">5</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Average</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Computing</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">45.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">95.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Career Technology</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">96.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Creative Arts and Design</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">27.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">77.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Higher</td></tr><tr class=\"report-overall-row\"><td colspan=\"3\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">Overall total</td><td style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">673.00</td><td style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:6px 4px;text-align:center\"><strong style=\"font-size:14px\">19</strong></td><td style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">1st</td><td style=\"background:#f5f0e8;border:1px solid #d5cabc\"></td></tr></tbody></table></div><div class=\"report-print-footer\" style=\"margin-top:10px;padding:8px 18px 0;page-break-inside:avoid\"><div class=\"report-print-footer-row\"><strong>Interest:</strong> <span class=\"report-print-dots\">................................................................................</span></div><div class=\"report-print-footer-row\"><strong>Conduct in class:</strong> <span class=\"report-print-dots\">...........................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Class Teacher):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Headmaster):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row report-print-footer-signatures\"><div class=\"report-print-footer-column\"><strong>Class Teacher’s Signature:</strong><span class=\"report-print-dots\">........................................</span><span class=\"report-print-signature-name\">Josephine Nana Ama</span></div><div class=\"report-print-footer-column\"><strong>Headmaster’s Signature:</strong><span class=\"report-print-dots\">........................................</span><span class=\"report-print-signature-name\">Quansah Abbew Enoch</span></div></div></div></div>', 'First Term 2025-2026\n\nClass: Basic 8\nClass teacher: Josephine Nana Ama\nStudent report cards: 1\n\nNKUM A.W.M.A \'B\' Basic School\n\nOfficial Academic Report\n2025-2026 · First Term\n\nAcademic report for Kwame Nana Williams of Basic 8.\nStudent ID: 260620\nTotal Roll: 1\nTotal attendance: 100 out of 150\n\nSubject | Class 50% | Exam 50% | Total / 100 | Grade | Position | Remarks\nEnglish Language | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nMathematics | 33.50 | 2.00 | 35.50 | 8 | 1st | Lower\nIntegrated Science | 25.00 | 21.50 | 46.50 | 6 | 1st | Below average\nSocial Studies | 22.00 | 50.00 | 72.00 | 2 | 1st | Higher\nGhanaian Language | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nRME | 33.50 | 17.00 | 50.50 | 5 | 1st | Average\nComputing | 45.50 | 50.00 | 95.50 | 1 | 1st | Highest\nCareer Technology | 46.00 | 50.00 | 96.00 | 1 | 1st | Highest\nCreative Arts and Design | 27.00 | 50.00 | 77.00 | 2 | 1st | Higher\n\nOverall total: 673.00 | Overall position: 1st\nAggregate (Core 4 + Best 2): 19\n\nHeadmaster\nNKUM A.W.M.A \'B\' Basic School\n\n\n', 61, '2026-12-24 02:38:07', '2025-2026', 'First Term'),
(72, 14, 'Basic 8', 'First Term 2025-2026', '<div class=\"report-card\" style=\"max-width:1000px;margin:0 auto 24px;background:#fff;border:1px solid #e6ded2;border-radius:10px;overflow:hidden;font-family:Arial,sans-serif;color:#292522;line-height:1.55;page-break-after:always\"><div class=\"report-header\" style=\"background:#3b2418;border-bottom:4px solid #c49a50;color:#fff;padding:14px 18px\"><table role=\"presentation\" style=\"border-collapse:collapse;width:100%;table-layout:fixed\"><tr><td style=\"vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px\"></td><td style=\"text-align:center;vertical-align:middle\"><div style=\"color:#f5f0e8;font-size:18px;font-weight:900;letter-spacing:1px;text-transform:uppercase\">NKUM A.W.M.A \'B\' Basic School</div><h1 style=\"color:#fff;font-size:22px;line-height:1.2;margin:6px 0 0\">Academic Report</h1><p style=\"color:#f5f0e8;font-size:12px;margin:3px 0 0\">2025-2026 · First Term</p></td><td style=\"text-align:right;vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px;margin-left:auto\"></td></tr></table></div><div class=\"student-info\" style=\"align-items:flex-start;border-bottom:1px solid #e6ded2;display:flex;gap:28px;justify-content:space-between;padding:30px\"><div class=\"student-info-details\" style=\"display:grid;gap:14px;min-width:0\"><h2 style=\"color:#3b2418;font-family:Georgia,serif;font-size:23px;margin:0 0 7px\">Kwame Nana Williams</h2><div class=\"student-details-summary\"><table role=\"presentation\" style=\"border-collapse:collapse;margin:0;width:100%\"><tr><td style=\"padding:0 14px 8px 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Student ID:</strong> 260620</p></td><td style=\"padding:0 0 8px 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Total Roll:</strong> 1</p></td></tr><tr><td style=\"padding:0 14px 0 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Class:</strong> Basic 8</p></td><td style=\"padding:0 0 0 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong>Total attendance:</strong> 100 <strong>out of</strong> 150</p></td></tr></table><p class=\"student-position-detail\"><span><strong>Position:</strong> 1st</span></p></div></div><div class=\"student-info-photo\"><img src=\"/Nkum-B/uploads/students/profile/b951c7ee7091fd369e222ae0c48f7ee2.jpg\" alt=\"Kwame Nana Williams profile photo\" style=\"border:1px solid #d5cabc;height:150px;object-fit:cover;padding:4px;width:150px\"></div></div><div class=\"report-table-wrapper\" style=\"overflow-x:auto\"><table class=\"report-table\" style=\"border-collapse:collapse;min-width:900px;width:100%\"><thead><tr><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Subject</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Class 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Exam 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Total / 100</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Grade</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Position</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Remarks</th></tr></thead><tbody><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">English Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Mathematics</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">33.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">35.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">8</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Lower</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Integrated Science</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">25.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">21.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">6</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Below average</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Social Studies</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">22.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">72.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Higher</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Ghanaian Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">RME</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">33.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">17.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">5</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Average</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Computing</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">45.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">95.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Career Technology</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">96.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Creative Arts and Design</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">27.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">77.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Higher</td></tr><tr class=\"report-overall-row\"><td colspan=\"3\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">Overall total</td><td style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">673.00</td><td style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:6px 4px;text-align:center\"><strong style=\"font-size:14px\">19</strong></td><td style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">1st</td><td style=\"background:#f5f0e8;border:1px solid #d5cabc\"></td></tr></tbody></table></div><div class=\"report-print-footer\" style=\"margin-top:10px;padding:8px 18px 0;page-break-inside:avoid\"><div class=\"report-print-footer-row\"><strong>Interest:</strong> <span class=\"report-print-dots\">................................................................................</span></div><div class=\"report-print-footer-row\"><strong>Conduct in class:</strong> <span class=\"report-print-dots\">...........................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Class Teacher):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Headmaster):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row report-print-footer-signatures\"><div class=\"report-print-footer-column\"><strong>Class Teacher’s Signature:</strong><span class=\"report-print-dots\">........................................</span><span class=\"report-print-signature-name\">Josephine Nana Ama</span></div><div class=\"report-print-footer-column\"><strong>Headmaster’s Signature:</strong><span class=\"report-print-dots\">........................................</span><span class=\"report-print-signature-name\">Quansah Abbew Enoch</span></div></div></div></div>', 'First Term 2025-2026\n\nClass: Basic 8\nClass teacher: Josephine Nana Ama\nStudent report cards: 1\n\nNKUM A.W.M.A \'B\' Basic School\n\nOfficial Academic Report\n2025-2026 · First Term\n\nAcademic report for Kwame Nana Williams of Basic 8.\nStudent ID: 260620\nTotal Roll: 1\nTotal attendance: 100 out of 150\n\nSubject | Class 50% | Exam 50% | Total / 100 | Grade | Position | Remarks\nEnglish Language | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nMathematics | 33.50 | 2.00 | 35.50 | 8 | 1st | Lower\nIntegrated Science | 25.00 | 21.50 | 46.50 | 6 | 1st | Below average\nSocial Studies | 22.00 | 50.00 | 72.00 | 2 | 1st | Higher\nGhanaian Language | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nRME | 33.50 | 17.00 | 50.50 | 5 | 1st | Average\nComputing | 45.50 | 50.00 | 95.50 | 1 | 1st | Highest\nCareer Technology | 46.00 | 50.00 | 96.00 | 1 | 1st | Highest\nCreative Arts and Design | 27.00 | 50.00 | 77.00 | 2 | 1st | Higher\n\nOverall total: 673.00 | Overall position: 1st\nAggregate (Core 4 + Best 2): 19\n\nHeadmaster\nNKUM A.W.M.A \'B\' Basic School\n\n\n', 61, '2026-12-24 02:38:21', '2025-2026', 'First Term');

-- --------------------------------------------------------

--
-- Table structure for table `hidden_payment_transactions`
--

CREATE TABLE `hidden_payment_transactions` (
  `transaction_key` varchar(80) NOT NULL,
  `hidden_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `hidden_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `library_documents`
--

CREATE TABLE `library_documents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(180) NOT NULL,
  `description` text DEFAULT NULL,
  `original_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_mime` varchar(100) NOT NULL,
  `created_by_user_id` int(10) UNSIGNED NOT NULL,
  `created_by_role` varchar(24) NOT NULL,
  `status` varchar(16) NOT NULL DEFAULT 'pending',
  `reviewed_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `library_documents`
--

INSERT INTO `library_documents` (`id`, `title`, `description`, `original_name`, `file_path`, `file_mime`, `created_by_user_id`, `created_by_role`, `status`, `reviewed_by_user_id`, `reviewed_at`, `created_at`) VALUES
(4, 'passco', NULL, 'NKUM-B_Arkesel_Letter_of_Authorization.docx', 'uploads/library/39f00710d3e00e14be58fa28a23aacd9.docx', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', 58, 'teacher', 'approved', 1, '2026-12-21 20:16:50', '2026-12-21 20:15:14'),
(5, 'MATHS PASSCO', NULL, 'NKUM-B_Arkesel_Letter_of_Authorization.docx', 'uploads/library/876d43a45a3dc129e3d77b09114f53f6.docx', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', 59, 'teacher', 'approved', 1, '2026-12-22 18:46:44', '2026-12-22 18:46:31'),
(6, 'maths passco1', NULL, 'NKUM-B_Arkesel_Letter_of_Authorization.docx', 'uploads/library/662771cd5bee12a1de48c8293e945a2c.docx', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', 61, 'teacher', 'pending', NULL, NULL, '2026-12-24 02:17:45');

-- --------------------------------------------------------

--
-- Table structure for table `lower_school_subjects`
--

CREATE TABLE `lower_school_subjects` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lower_school_subjects`
--

INSERT INTO `lower_school_subjects` (`id`, `name`, `created_at`) VALUES
(1, 'English Language', '2026-08-28 21:35:54'),
(2, 'Integrated Science', '2026-08-28 21:35:54'),
(3, 'History', '2026-08-28 21:35:54'),
(4, 'Mathematics', '2026-08-28 21:35:54'),
(5, 'RME', '2026-08-28 21:35:54'),
(6, 'Fante', '2026-08-28 21:35:54'),
(7, 'Computing', '2026-08-28 21:35:54'),
(8, 'Creative Arts', '2026-08-28 21:35:54'),
(9, 'Language and Literacy', '2026-08-28 21:35:54'),
(10, 'Literacy', '2026-08-28 21:35:54'),
(11, 'OWOP', '2026-08-28 21:35:54'),
(12, 'Phonics', '2026-08-28 21:35:54'),
(13, 'Numbers and Numerals', '2026-08-28 21:35:54');

-- --------------------------------------------------------

--
-- Table structure for table `marks`
--

CREATE TABLE `marks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `examination_id` int(10) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `class_id` int(10) UNSIGNED NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL,
  `class_exercises` decimal(6,2) NOT NULL DEFAULT 0.00,
  `assignments` decimal(6,2) NOT NULL DEFAULT 0.00,
  `project` decimal(6,2) NOT NULL DEFAULT 0.00,
  `midterm` decimal(6,2) NOT NULL DEFAULT 0.00,
  `examination` decimal(6,2) NOT NULL DEFAULT 0.00,
  `status` enum('draft','submitted','approved') NOT NULL DEFAULT 'draft',
  `recorded_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media_comments`
--

CREATE TABLE `media_comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `media_key` varchar(255) NOT NULL,
  `commenter_name` varchar(80) NOT NULL,
  `comment_text` varchar(1000) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media_engagements`
--

CREATE TABLE `media_engagements` (
  `media_path` varchar(255) NOT NULL,
  `likes` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `comments` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `shares` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `downloads` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media_likes`
--

CREATE TABLE `media_likes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `media_key` varchar(255) NOT NULL,
  `visitor_token` varchar(64) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media_posts`
--

CREATE TABLE `media_posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` text NOT NULL,
  `media_path` varchar(255) NOT NULL,
  `media_mime` varchar(100) NOT NULL,
  `posted_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `media_posts`
--

INSERT INTO `media_posts` (`id`, `title`, `media_path`, `media_mime`, `posted_by_user_id`, `created_at`) VALUES
(179, 'Nana Ama', 'uploads/media/3b8da527717da704ad99e0e71a80611b.png', 'image/png', 1, '2026-12-24 01:39:03'),
(180, 'Nana Ama', 'uploads/media/9303160efb3d47190c2b824ad4ede30b.jpg', 'image/jpeg', 1, '2026-12-24 01:39:03'),
(181, 'Nana Ama', 'uploads/media/56c5dfc1da6ab8e3b3c1b1cca77f385a.jpg', 'image/jpeg', 1, '2026-12-24 01:39:03'),
(182, 'My World', 'uploads/media/85ed347548c605c9ff78a95e873c0fee.mp4', 'video/mp4', 1, '2026-12-24 01:40:26'),
(183, 'My World', 'uploads/media/1a3fac5b256cb0edca7c8b58ddf40666.mp4', 'video/mp4', 1, '2026-12-24 01:40:26'),
(184, 'My World', 'uploads/media/3fe695cb13e284680dbeb9a4fea38071.mp4', 'video/mp4', 1, '2026-12-24 01:40:26'),
(186, 'My World', 'uploads/media/58272305b61406758bdf88e947aa79ca.mp4', 'video/mp4', 1, '2026-12-24 01:40:26'),
(187, 'Untitled media', 'uploads/media/59feb50d2c3aa1d83c3897e77ae71e4d.mp4', 'video/mp4', 1, '2026-12-24 01:40:57'),
(188, 'try', 'uploads/media/21c0530a6fabcfa30cac086949a56eec.jpg', 'image/jpeg', 1, '2026-12-24 02:03:20');

-- --------------------------------------------------------

--
-- Table structure for table `parents`
--

CREATE TABLE `parents` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `email` varchar(190) DEFAULT NULL,
  `contact` varchar(50) DEFAULT NULL,
  `student_id` varchar(20) DEFAULT NULL,
  `role` varchar(20) DEFAULT NULL,
  `location` varchar(150) DEFAULT NULL,
  `occupation` varchar(150) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `must_change_password` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `password_reset_pending` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parents`
--

INSERT INTO `parents` (`id`, `name`, `email`, `contact`, `student_id`, `role`, `location`, `occupation`, `profile_image`, `password`, `must_change_password`, `created_at`, `updated_at`, `password_reset_pending`) VALUES
(17, 'Quansah Enoch Abbew', '4gsteelenterprise@gmail.com', '0241929986', '268299', 'father', 'Agona Abodom', 'Lecturer', NULL, '$2y$10$AkOBy6ubuyk2RBzLLKcLoeuI6H5ou.Ah4nug80XfOrINrESPy4/Gu', 0, '2026-12-22 17:59:30', '2026-12-22 17:59:45', 0),
(18, 'Josephine Quansah', 'phriendzyss@gmail.com', '0503469083', '268299', 'mother', 'Elmina', 'Lecturer', NULL, '$2y$10$ofeFx.zqQ1YR4/jlWeXK3OIrJSsSSczlZ.n909s/B9rIpAp0EOjVG', 0, '2026-12-22 18:00:54', '2026-12-22 18:01:04', 0),
(19, 'Josephine Quansah', 'charlesbaahhouse@gmail.com', '0241929986', '260620', 'mother', 'Uk', 'Lawyer/ Midwife', NULL, '$2y$10$zw8gkXbvfsDMA9wtZfbeYORs3GYHQnTHmkpkgQh9rxmwSrzNSJJmu', 0, '2026-12-24 02:42:14', '2026-12-24 02:42:40', 0);

-- --------------------------------------------------------

--
-- Table structure for table `parent_report_cards`
--

CREATE TABLE `parent_report_cards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(180) NOT NULL,
  `report_html` longtext NOT NULL,
  `report_text` longtext NOT NULL,
  `sent_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `academic_year` varchar(100) NOT NULL,
  `term_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parent_report_cards`
--

INSERT INTO `parent_report_cards` (`id`, `student_id`, `title`, `report_html`, `report_text`, `sent_by_user_id`, `created_at`, `academic_year`, `term_name`) VALUES
(188, 2315, 'First Term 2025-2026', '<div class=\"report-card\" style=\"max-width:1000px;margin:0 auto;background:#fff;border:1px solid #e6ded2;border-radius:10px;overflow:hidden;font-family:Arial,sans-serif;color:#292522;line-height:1.55\"><div class=\"report-header\" style=\"background:#3b2418;border-bottom:4px solid #c49a50;color:#fff;padding:14px 18px\"><table role=\"presentation\" style=\"border-collapse:collapse;width:100%;table-layout:fixed\"><tr><td style=\"vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px\"></td><td style=\"text-align:center;vertical-align:middle;width:auto\"><div style=\"color:#f5f0e8;display:block;font-size:18px;font-weight:900;letter-spacing:1px;text-transform:uppercase;white-space:nowrap;width:100%\">NKUM A.W.M.A \'B\' Basic School</div><h1 style=\"color:#fff;font-size:22px;line-height:1.2;margin:6px 0 0\">Academic Report</h1><p style=\"color:#f5f0e8;font-size:12px;margin:3px 0 0\">2025-2026 · First Term</p></td><td style=\"text-align:right;vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px;margin-left:auto\"></td></tr></table></div><div class=\"student-info\" style=\"align-items:flex-start;border-bottom:1px solid #e6ded2;display:flex;gap:28px;justify-content:space-between;padding:30px\"><div class=\"student-info-details\" style=\"display:grid;gap:14px;min-width:0\"><h2 style=\"color:#3b2418;font-family:Georgia,serif;font-size:23px;margin:0 0 7px\">Kwame Nana Williams</h2><div class=\"student-details-summary\"><table role=\"presentation\" style=\"border-collapse:collapse;margin:0;width:100%\"><tr><td style=\"padding:0 14px 8px 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Student ID:</strong> 268910</p></td><td style=\"padding:0 0 8px 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Total Roll:</strong> 2</p></td></tr><tr><td style=\"padding:0 10px 0 0;vertical-align:top;width:40%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Class:</strong> Basic 6</p></td><td style=\"padding:0 10px;vertical-align:top;width:60%\"><p style=\"color:#3b2418;font-size:13px;margin:0\"><strong>Total attendance:</strong> 100 <strong>out of</strong> 100</p></td></tr><tr><td style=\"padding:8px 8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Vacating Date:</strong> 12 Dec 2025</p></td><td style=\"padding:8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Resuming Date:</strong> 22 Dec 2025</p></td></tr></table><p class=\"student-position-detail\"><span><strong>Position:</strong> 1st</span></p></div></div><div class=\"student-info-photo\"><img src=\"/Nkum-B/uploads/students/profile/1297fe45e80ccaa00ed6a7252b69f20a.jpg\" alt=\"Kwame Nana Williams profile photo\" style=\"border:1px solid #d5cabc;height:150px;object-fit:cover;padding:4px;width:150px\"></div></div><div class=\"report-table-wrapper\" style=\"overflow-x:auto\"><table class=\"report-table\" style=\"border-collapse:collapse;min-width:900px;width:100%\"><thead><tr><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Subject</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Class 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Exam 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Total / 100</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Grade</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Position</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Remarks</th></tr></thead><tbody><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Computing</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">96.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Creative Arts</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">33.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">83.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">English Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">41.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">43.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">7</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Low</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Ghanaian Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">History</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Mathematics</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">36.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">86.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">RME</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">44.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">4.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">48.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">6</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Below average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Science</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">34.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">49.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">83.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-overall-row\"><td colspan=\"3\" data-label=\"Overall total\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">Overall total</td><td data-label=\"Total score\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">640.50</td><td data-label=\"Aggregate grade\" style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:6px 4px;text-align:center\"><strong style=\"font-size:14px\">Pending</strong></td><td colspan=\"2\" data-label=\"Overall position\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">1st</td></tr></tbody></table></div><div class=\"report-print-footer\" style=\"display:none;margin-top:10px;padding:8px 18px 0;page-break-inside:avoid\"><div class=\"report-print-footer-row\"><strong>Interest:</strong> <span class=\"report-print-dots\">................................................................................</span></div><div class=\"report-print-footer-row\"><strong>Conduct in class:</strong> <span class=\"report-print-dots\">...........................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Class Teacher):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Headmaster):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row report-print-footer-signatures\"><div class=\"report-print-footer-column\"><strong>Class Teacher’s Signature:</strong><span class=\"report-print-signature-name\">Joseephine Pokua Sarpong</span></div><div class=\"report-print-footer-column\"><strong>Headmaster’s Signature:</strong><span class=\"report-print-signature-name\">Quansah Abbew Enoch</span></div></div></div></div>', 'NKUM A.W.M.A \'B\' Basic School\n\nDear Parent/Guardian,\n\nOfficial Academic Report\n2025-2026 · First Term\n\nAcademic report for Kwame Nana Williams of Basic 6.\nStudent ID: 268910\nTotal Roll: 2\nTotal attendance: 100 out of 100\nVacating Date: 12 Dec 2025\nResuming Date: 22 Dec 2025\n\nSubject | Class 50% | Exam 50% | Total / 100 | Grade | Position | Remarks\nComputing | 46.00 | 50.00 | 96.00 | 1 | 1st | Highest\nCreative Arts | 33.00 | 50.00 | 83.00 | 1 | 2nd | Highest\nEnglish Language | 41.50 | 1.50 | 43.00 | 7 | 2nd | Low\nGhanaian Language | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nHistory | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nMathematics | 36.50 | 50.00 | 86.50 | 1 | 2nd | Highest\nRME | 44.00 | 4.50 | 48.50 | 6 | 2nd | Below average\nScience | 34.00 | 49.50 | 83.50 | 1 | 2nd | Highest\n\nOverall total: 640.50 | Overall position: 1st\nAggregate (Core 4 + Best 2): Pending\n\nHeadmaster\nNKUM A.W.M.A \'B\' Basic School\n', 1, '2026-12-22 22:50:11', '2025-2026', 'First Term'),
(189, 2314, 'First Term 2025-2026', '<div class=\"report-card\" style=\"max-width:1000px;margin:0 auto;background:#fff;border:1px solid #e6ded2;border-radius:10px;overflow:hidden;font-family:Arial,sans-serif;color:#292522;line-height:1.55\"><div class=\"report-header\" style=\"background:#3b2418;border-bottom:4px solid #c49a50;color:#fff;padding:14px 18px\"><table role=\"presentation\" style=\"border-collapse:collapse;width:100%;table-layout:fixed\"><tr><td style=\"vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px\"></td><td style=\"text-align:center;vertical-align:middle;width:auto\"><div style=\"color:#f5f0e8;display:block;font-size:18px;font-weight:900;letter-spacing:1px;text-transform:uppercase;white-space:nowrap;width:100%\">NKUM A.W.M.A \'B\' Basic School</div><h1 style=\"color:#fff;font-size:22px;line-height:1.2;margin:6px 0 0\">Academic Report</h1><p style=\"color:#f5f0e8;font-size:12px;margin:3px 0 0\">2025-2026 · First Term</p></td><td style=\"text-align:right;vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px;margin-left:auto\"></td></tr></table></div><div class=\"student-info\" style=\"align-items:flex-start;border-bottom:1px solid #e6ded2;display:flex;gap:28px;justify-content:space-between;padding:30px\"><div class=\"student-info-details\" style=\"display:grid;gap:14px;min-width:0\"><h2 style=\"color:#3b2418;font-family:Georgia,serif;font-size:23px;margin:0 0 7px\">Loe Mackingley Quansah</h2><div class=\"student-details-summary\"><table role=\"presentation\" style=\"border-collapse:collapse;margin:0;width:100%\"><tr><td style=\"padding:0 14px 8px 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Student ID:</strong> 268299</p></td><td style=\"padding:0 0 8px 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Total Roll:</strong> 2</p></td></tr><tr><td style=\"padding:0 10px 0 0;vertical-align:top;width:40%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Class:</strong> Basic 6</p></td><td style=\"padding:0 10px;vertical-align:top;width:60%\"><p style=\"color:#3b2418;font-size:13px;margin:0\"><strong>Total attendance:</strong> 100 <strong>out of</strong> 100</p></td></tr><tr><td style=\"padding:8px 8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Vacating Date:</strong> 12 Dec 2025</p></td><td style=\"padding:8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Resuming Date:</strong> 22 Dec 2025</p></td></tr></table><p class=\"student-position-detail\"><span><strong>Position:</strong> 2nd</span></p></div></div><div class=\"student-info-photo\"><img src=\"/Nkum-B/uploads/students/profile/5a5d8af45e57fce4e7061396160f6f55.png\" alt=\"Loe Mackingley Quansah profile photo\" style=\"border:1px solid #d5cabc;height:150px;object-fit:cover;padding:4px;width:150px\"></div></div><div class=\"report-table-wrapper\" style=\"overflow-x:auto\"><table class=\"report-table\" style=\"border-collapse:collapse;min-width:900px;width:100%\"><thead><tr><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Subject</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Class 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Exam 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Total / 100</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Grade</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Position</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Remarks</th></tr></thead><tbody><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Computing</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">42.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">11.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">53.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">5</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Creative Arts</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">96.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">English Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">36.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">86.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Ghanaian Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">16.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">62.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">3</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">High</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">History</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">43.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">4.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">47.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">6</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Below average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Mathematics</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">RME</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">38.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">88.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Science</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-overall-row\"><td colspan=\"3\" data-label=\"Overall total\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">Overall total</td><td data-label=\"Total score\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">633.50</td><td data-label=\"Aggregate grade\" style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:6px 4px;text-align:center\"><strong style=\"font-size:14px\">Pending</strong></td><td colspan=\"2\" data-label=\"Overall position\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">2nd</td></tr></tbody></table></div><div class=\"report-print-footer\" style=\"display:none;margin-top:10px;padding:8px 18px 0;page-break-inside:avoid\"><div class=\"report-print-footer-row\"><strong>Interest:</strong> <span class=\"report-print-dots\">................................................................................</span></div><div class=\"report-print-footer-row\"><strong>Conduct in class:</strong> <span class=\"report-print-dots\">...........................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Class Teacher):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Headmaster):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row report-print-footer-signatures\"><div class=\"report-print-footer-column\"><strong>Class Teacher’s Signature:</strong><span class=\"report-print-signature-name\">Joseephine Pokua Sarpong</span></div><div class=\"report-print-footer-column\"><strong>Headmaster’s Signature:</strong><span class=\"report-print-signature-name\">Quansah Abbew Enoch</span></div></div></div></div>', 'NKUM A.W.M.A \'B\' Basic School\n\nDear Parent/Guardian,\n\nOfficial Academic Report\n2025-2026 · First Term\n\nAcademic report for Loe Mackingley Quansah of Basic 6.\nStudent ID: 268299\nTotal Roll: 2\nTotal attendance: 100 out of 100\nVacating Date: 12 Dec 2025\nResuming Date: 22 Dec 2025\n\nSubject | Class 50% | Exam 50% | Total / 100 | Grade | Position | Remarks\nComputing | 42.00 | 11.00 | 53.00 | 5 | 2nd | Average\nCreative Arts | 46.00 | 50.00 | 96.00 | 1 | 1st | Highest\nEnglish Language | 36.50 | 50.00 | 86.50 | 1 | 1st | Highest\nGhanaian Language | 46.50 | 16.00 | 62.50 | 3 | 2nd | High\nHistory | 43.00 | 4.00 | 47.00 | 6 | 2nd | Below average\nMathematics | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nRME | 38.50 | 50.00 | 88.50 | 1 | 1st | Highest\nScience | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\n\nOverall total: 633.50 | Overall position: 2nd\nAggregate (Core 4 + Best 2): Pending\n\nHeadmaster\nNKUM A.W.M.A \'B\' Basic School\n', 1, '2026-12-22 22:56:26', '2025-2026', 'First Term');
INSERT INTO `parent_report_cards` (`id`, `student_id`, `title`, `report_html`, `report_text`, `sent_by_user_id`, `created_at`, `academic_year`, `term_name`) VALUES
(190, 2315, 'First Term 2025-2026', '<div class=\"report-card\" style=\"max-width:1000px;margin:0 auto;background:#fff;border:1px solid #e6ded2;border-radius:10px;overflow:hidden;font-family:Arial,sans-serif;color:#292522;line-height:1.55\"><div class=\"report-header\" style=\"background:#3b2418;border-bottom:4px solid #c49a50;color:#fff;padding:14px 18px\"><table role=\"presentation\" style=\"border-collapse:collapse;width:100%;table-layout:fixed\"><tr><td style=\"vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px\"></td><td style=\"text-align:center;vertical-align:middle;width:auto\"><div style=\"color:#f5f0e8;display:block;font-size:18px;font-weight:900;letter-spacing:1px;text-transform:uppercase;white-space:nowrap;width:100%\">NKUM A.W.M.A \'B\' Basic School</div><h1 style=\"color:#fff;font-size:22px;line-height:1.2;margin:6px 0 0\">Academic Report</h1><p style=\"color:#f5f0e8;font-size:12px;margin:3px 0 0\">2025-2026 · First Term</p></td><td style=\"text-align:right;vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px;margin-left:auto\"></td></tr></table></div><div class=\"student-info\" style=\"align-items:flex-start;border-bottom:1px solid #e6ded2;display:flex;gap:28px;justify-content:space-between;padding:30px\"><div class=\"student-info-details\" style=\"display:grid;gap:14px;min-width:0\"><h2 style=\"color:#3b2418;font-family:Georgia,serif;font-size:23px;margin:0 0 7px\">Kwame Nana Williams</h2><div class=\"student-details-summary\"><table role=\"presentation\" style=\"border-collapse:collapse;margin:0;width:100%\"><tr><td style=\"padding:0 14px 8px 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Student ID:</strong> 268910</p></td><td style=\"padding:0 0 8px 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Total Roll:</strong> 2</p></td></tr><tr><td style=\"padding:0 10px 0 0;vertical-align:top;width:40%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Class:</strong> Basic 6</p></td><td style=\"padding:0 10px;vertical-align:top;width:60%\"><p style=\"color:#3b2418;font-size:13px;margin:0\"><strong>Total attendance:</strong> 100 <strong>out of</strong> 100</p></td></tr><tr><td style=\"padding:8px 8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Vacating Date:</strong> 12 Dec 2025</p></td><td style=\"padding:8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Resuming Date:</strong> 22 Dec 2025</p></td></tr></table><p class=\"student-position-detail\"><span><strong>Position:</strong> 1st</span></p></div></div><div class=\"student-info-photo\"><img src=\"/Nkum-B/uploads/students/profile/1297fe45e80ccaa00ed6a7252b69f20a.jpg\" alt=\"Kwame Nana Williams profile photo\" style=\"border:1px solid #d5cabc;height:150px;object-fit:cover;padding:4px;width:150px\"></div></div><div class=\"report-table-wrapper\" style=\"overflow-x:auto\"><table class=\"report-table\" style=\"border-collapse:collapse;min-width:900px;width:100%\"><thead><tr><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Subject</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Class 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Exam 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Total / 100</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Grade</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Position</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Remarks</th></tr></thead><tbody><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Computing</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">96.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Creative Arts</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">33.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">83.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">English Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">41.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">43.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">7</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Low</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Ghanaian Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">History</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Mathematics</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">36.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">86.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">RME</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">44.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">4.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">48.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">6</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Below average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Science</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">34.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">49.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">83.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-overall-row\"><td colspan=\"3\" data-label=\"Overall total\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">Overall total</td><td data-label=\"Total score\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">640.50</td><td data-label=\"Aggregate grade\" style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:6px 4px;text-align:center\"><strong style=\"font-size:14px\">Pending</strong></td><td colspan=\"2\" data-label=\"Overall position\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">1st</td></tr></tbody></table></div><div class=\"report-print-footer\" style=\"display:none;margin-top:10px;padding:8px 18px 0;page-break-inside:avoid\"><div class=\"report-print-footer-row\"><strong>Interest:</strong> <span class=\"report-print-dots\">................................................................................</span></div><div class=\"report-print-footer-row\"><strong>Conduct in class:</strong> <span class=\"report-print-dots\">...........................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Class Teacher):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Headmaster):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row report-print-footer-signatures\"><div class=\"report-print-footer-column\"><strong>Class Teacher’s Signature:</strong><span class=\"report-print-signature-name\">Joseephine Pokua Sarpong</span></div><div class=\"report-print-footer-column\"><strong>Headmaster’s Signature:</strong><span class=\"report-print-signature-name\">Quansah Abbew Enoch</span></div></div></div></div>', 'NKUM A.W.M.A \'B\' Basic School\n\nDear Parent/Guardian,\n\nOfficial Academic Report\n2025-2026 · First Term\n\nAcademic report for Kwame Nana Williams of Basic 6.\nStudent ID: 268910\nTotal Roll: 2\nTotal attendance: 100 out of 100\nVacating Date: 12 Dec 2025\nResuming Date: 22 Dec 2025\n\nSubject | Class 50% | Exam 50% | Total / 100 | Grade | Position | Remarks\nComputing | 46.00 | 50.00 | 96.00 | 1 | 1st | Highest\nCreative Arts | 33.00 | 50.00 | 83.00 | 1 | 2nd | Highest\nEnglish Language | 41.50 | 1.50 | 43.00 | 7 | 2nd | Low\nGhanaian Language | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nHistory | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nMathematics | 36.50 | 50.00 | 86.50 | 1 | 2nd | Highest\nRME | 44.00 | 4.50 | 48.50 | 6 | 2nd | Below average\nScience | 34.00 | 49.50 | 83.50 | 1 | 2nd | Highest\n\nOverall total: 640.50 | Overall position: 1st\nAggregate (Core 4 + Best 2): Pending\n\nHeadmaster\nNKUM A.W.M.A \'B\' Basic School\n', 1, '2026-12-22 22:59:32', '2025-2026', 'First Term'),
(191, 2314, 'First Term 2025-2026', '<div class=\"report-card\" style=\"max-width:1000px;margin:0 auto;background:#fff;border:1px solid #e6ded2;border-radius:10px;overflow:hidden;font-family:Arial,sans-serif;color:#292522;line-height:1.55\"><div class=\"report-header\" style=\"background:#3b2418;border-bottom:4px solid #c49a50;color:#fff;padding:14px 18px\"><table role=\"presentation\" style=\"border-collapse:collapse;width:100%;table-layout:fixed\"><tr><td style=\"vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px\"></td><td style=\"text-align:center;vertical-align:middle;width:auto\"><div style=\"color:#f5f0e8;display:block;font-size:18px;font-weight:900;letter-spacing:1px;text-transform:uppercase;white-space:nowrap;width:100%\">NKUM A.W.M.A \'B\' Basic School</div><h1 style=\"color:#fff;font-size:22px;line-height:1.2;margin:6px 0 0\">Academic Report</h1><p style=\"color:#f5f0e8;font-size:12px;margin:3px 0 0\">2025-2026 · First Term</p></td><td style=\"text-align:right;vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px;margin-left:auto\"></td></tr></table></div><div class=\"student-info\" style=\"align-items:flex-start;border-bottom:1px solid #e6ded2;display:flex;gap:28px;justify-content:space-between;padding:30px\"><div class=\"student-info-details\" style=\"display:grid;gap:14px;min-width:0\"><h2 style=\"color:#3b2418;font-family:Georgia,serif;font-size:23px;margin:0 0 7px\">Loe Mackingley Quansah</h2><div class=\"student-details-summary\"><table role=\"presentation\" style=\"border-collapse:collapse;margin:0;width:100%\"><tr><td style=\"padding:0 14px 8px 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Student ID:</strong> 268299</p></td><td style=\"padding:0 0 8px 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Total Roll:</strong> 2</p></td></tr><tr><td style=\"padding:0 10px 0 0;vertical-align:top;width:40%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Class:</strong> Basic 6</p></td><td style=\"padding:0 10px;vertical-align:top;width:60%\"><p style=\"color:#3b2418;font-size:13px;margin:0\"><strong>Total attendance:</strong> 100 <strong>out of</strong> 100</p></td></tr><tr><td style=\"padding:8px 8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Vacating Date:</strong> 12 Dec 2025</p></td><td style=\"padding:8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Resuming Date:</strong> 22 Dec 2025</p></td></tr></table><p class=\"student-position-detail\"><span><strong>Position:</strong> 2nd</span></p></div></div><div class=\"student-info-photo\"><img src=\"/Nkum-B/uploads/students/profile/5a5d8af45e57fce4e7061396160f6f55.png\" alt=\"Loe Mackingley Quansah profile photo\" style=\"border:1px solid #d5cabc;height:150px;object-fit:cover;padding:4px;width:150px\"></div></div><div class=\"report-table-wrapper\" style=\"overflow-x:auto\"><table class=\"report-table\" style=\"border-collapse:collapse;min-width:900px;width:100%\"><thead><tr><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Subject</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Class 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Exam 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Total / 100</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Grade</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Position</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Remarks</th></tr></thead><tbody><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Computing</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">42.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">11.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">53.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">5</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Creative Arts</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">96.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">English Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">36.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">86.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Ghanaian Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">16.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">62.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">3</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">High</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">History</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">43.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">4.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">47.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">6</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Below average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Mathematics</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">RME</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">38.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">88.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Science</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-overall-row\"><td colspan=\"3\" data-label=\"Overall total\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">Overall total</td><td data-label=\"Total score\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">633.50</td><td data-label=\"Aggregate grade\" style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:6px 4px;text-align:center\"><strong style=\"font-size:14px\">11</strong></td><td colspan=\"2\" data-label=\"Overall position\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">2nd</td></tr></tbody></table></div><div class=\"report-print-footer\" style=\"display:none;margin-top:10px;padding:8px 18px 0;page-break-inside:avoid\"><div class=\"report-print-footer-row\"><strong>Interest:</strong> <span class=\"report-print-dots\">................................................................................</span></div><div class=\"report-print-footer-row\"><strong>Conduct in class:</strong> <span class=\"report-print-dots\">...........................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Class Teacher):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Headmaster):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row report-print-footer-signatures\"><div class=\"report-print-footer-column\"><strong>Class Teacher’s Signature:</strong><span class=\"report-print-signature-name\">Joseephine Pokua Sarpong</span></div><div class=\"report-print-footer-column\"><strong>Headmaster’s Signature:</strong><span class=\"report-print-signature-name\">Quansah Abbew Enoch</span></div></div></div></div>', 'NKUM A.W.M.A \'B\' Basic School\n\nDear Parent/Guardian,\n\nOfficial Academic Report\n2025-2026 · First Term\n\nAcademic report for Loe Mackingley Quansah of Basic 6.\nStudent ID: 268299\nTotal Roll: 2\nTotal attendance: 100 out of 100\nVacating Date: 12 Dec 2025\nResuming Date: 22 Dec 2025\n\nSubject | Class 50% | Exam 50% | Total / 100 | Grade | Position | Remarks\nComputing | 42.00 | 11.00 | 53.00 | 5 | 2nd | Average\nCreative Arts | 46.00 | 50.00 | 96.00 | 1 | 1st | Highest\nEnglish Language | 36.50 | 50.00 | 86.50 | 1 | 1st | Highest\nGhanaian Language | 46.50 | 16.00 | 62.50 | 3 | 2nd | High\nHistory | 43.00 | 4.00 | 47.00 | 6 | 2nd | Below average\nMathematics | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nRME | 38.50 | 50.00 | 88.50 | 1 | 1st | Highest\nScience | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\n\nOverall total: 633.50 | Overall position: 2nd\nAggregate (Core 4 + Best 2): 11\n\nHeadmaster\nNKUM A.W.M.A \'B\' Basic School\n', 1, '2026-12-22 23:03:41', '2025-2026', 'First Term');
INSERT INTO `parent_report_cards` (`id`, `student_id`, `title`, `report_html`, `report_text`, `sent_by_user_id`, `created_at`, `academic_year`, `term_name`) VALUES
(192, 2315, 'First Term 2025-2026', '<div class=\"report-card\" style=\"max-width:1000px;margin:0 auto;background:#fff;border:1px solid #e6ded2;border-radius:10px;overflow:hidden;font-family:Arial,sans-serif;color:#292522;line-height:1.55\"><div class=\"report-header\" style=\"background:#3b2418;border-bottom:4px solid #c49a50;color:#fff;padding:14px 18px\"><table role=\"presentation\" style=\"border-collapse:collapse;width:100%;table-layout:fixed\"><tr><td style=\"vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px\"></td><td style=\"text-align:center;vertical-align:middle;width:auto\"><div style=\"color:#f5f0e8;display:block;font-size:18px;font-weight:900;letter-spacing:1px;text-transform:uppercase;white-space:nowrap;width:100%\">NKUM A.W.M.A \'B\' Basic School</div><h1 style=\"color:#fff;font-size:22px;line-height:1.2;margin:6px 0 0\">Academic Report</h1><p style=\"color:#f5f0e8;font-size:12px;margin:3px 0 0\">2025-2026 · First Term</p></td><td style=\"text-align:right;vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px;margin-left:auto\"></td></tr></table></div><div class=\"student-info\" style=\"align-items:flex-start;border-bottom:1px solid #e6ded2;display:flex;gap:28px;justify-content:space-between;padding:30px\"><div class=\"student-info-details\" style=\"display:grid;gap:14px;min-width:0\"><h2 style=\"color:#3b2418;font-family:Georgia,serif;font-size:23px;margin:0 0 7px\">Kwame Nana Williams</h2><div class=\"student-details-summary\"><table role=\"presentation\" style=\"border-collapse:collapse;margin:0;width:100%\"><tr><td style=\"padding:0 14px 8px 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Student ID:</strong> 268910</p></td><td style=\"padding:0 0 8px 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Total Roll:</strong> 2</p></td></tr><tr><td style=\"padding:0 10px 0 0;vertical-align:top;width:40%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Class:</strong> Basic 6</p></td><td style=\"padding:0 10px;vertical-align:top;width:60%\"><p style=\"color:#3b2418;font-size:13px;margin:0\"><strong>Total attendance:</strong> 100 <strong>out of</strong> 100</p></td></tr><tr><td style=\"padding:8px 8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Vacating Date:</strong> 12 Dec 2025</p></td><td style=\"padding:8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Resuming Date:</strong> 22 Dec 2025</p></td></tr></table><p class=\"student-position-detail\"><span><strong>Position:</strong> 1st</span></p></div></div><div class=\"student-info-photo\"><img src=\"/Nkum-B/uploads/students/profile/1297fe45e80ccaa00ed6a7252b69f20a.jpg\" alt=\"Kwame Nana Williams profile photo\" style=\"border:1px solid #d5cabc;height:150px;object-fit:cover;padding:4px;width:150px\"></div></div><div class=\"report-table-wrapper\" style=\"overflow-x:auto\"><table class=\"report-table\" style=\"border-collapse:collapse;min-width:900px;width:100%\"><thead><tr><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Subject</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Class 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Exam 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Total / 100</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Grade</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Position</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Remarks</th></tr></thead><tbody><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Computing</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">96.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Creative Arts</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">33.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">83.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">English Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">41.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">43.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">7</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Low</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Ghanaian Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">History</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Mathematics</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">36.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">86.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">RME</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">44.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">4.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">48.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">6</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Below average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Science</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">34.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">49.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">83.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-overall-row\"><td colspan=\"3\" data-label=\"Overall total\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">Overall total</td><td data-label=\"Total score\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">640.50</td><td data-label=\"Aggregate grade\" style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:6px 4px;text-align:center\"><strong style=\"font-size:14px\">12</strong></td><td colspan=\"2\" data-label=\"Overall position\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">1st</td></tr></tbody></table></div><div class=\"report-print-footer\" style=\"display:none;margin-top:10px;padding:8px 18px 0;page-break-inside:avoid\"><div class=\"report-print-footer-row\"><strong>Interest:</strong> <span class=\"report-print-dots\">................................................................................</span></div><div class=\"report-print-footer-row\"><strong>Conduct in class:</strong> <span class=\"report-print-dots\">...........................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Class Teacher):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Headmaster):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row report-print-footer-signatures\"><div class=\"report-print-footer-column\"><strong>Class Teacher’s Signature:</strong><span class=\"report-print-signature-name\">Joseephine Pokua Sarpong</span></div><div class=\"report-print-footer-column\"><strong>Headmaster’s Signature:</strong><span class=\"report-print-signature-name\">Quansah Abbew Enoch</span></div></div></div></div>', 'NKUM A.W.M.A \'B\' Basic School\n\nDear Parent/Guardian,\n\nOfficial Academic Report\n2025-2026 · First Term\n\nAcademic report for Kwame Nana Williams of Basic 6.\nStudent ID: 268910\nTotal Roll: 2\nTotal attendance: 100 out of 100\nVacating Date: 12 Dec 2025\nResuming Date: 22 Dec 2025\n\nSubject | Class 50% | Exam 50% | Total / 100 | Grade | Position | Remarks\nComputing | 46.00 | 50.00 | 96.00 | 1 | 1st | Highest\nCreative Arts | 33.00 | 50.00 | 83.00 | 1 | 2nd | Highest\nEnglish Language | 41.50 | 1.50 | 43.00 | 7 | 2nd | Low\nGhanaian Language | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nHistory | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nMathematics | 36.50 | 50.00 | 86.50 | 1 | 2nd | Highest\nRME | 44.00 | 4.50 | 48.50 | 6 | 2nd | Below average\nScience | 34.00 | 49.50 | 83.50 | 1 | 2nd | Highest\n\nOverall total: 640.50 | Overall position: 1st\nAggregate (Core 4 + Best 2): 12\n\nHeadmaster\nNKUM A.W.M.A \'B\' Basic School\n', 1, '2026-12-22 23:08:47', '2025-2026', 'First Term'),
(193, 2314, 'First Term 2025-2026', '<div class=\"report-card\" style=\"max-width:1000px;margin:0 auto;background:#fff;border:1px solid #e6ded2;border-radius:10px;overflow:hidden;font-family:Arial,sans-serif;color:#292522;line-height:1.55\"><div class=\"report-header\" style=\"background:#3b2418;border-bottom:4px solid #c49a50;color:#fff;padding:14px 18px\"><table role=\"presentation\" style=\"border-collapse:collapse;width:100%;table-layout:fixed\"><tr><td style=\"vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px\"></td><td style=\"text-align:center;vertical-align:middle;width:auto\"><div style=\"color:#f5f0e8;display:block;font-size:18px;font-weight:900;letter-spacing:1px;text-transform:uppercase;white-space:nowrap;width:100%\">NKUM A.W.M.A \'B\' Basic School</div><h1 style=\"color:#fff;font-size:22px;line-height:1.2;margin:6px 0 0\">Academic Report</h1><p style=\"color:#f5f0e8;font-size:12px;margin:3px 0 0\">2025-2026 · First Term</p></td><td style=\"text-align:right;vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px;margin-left:auto\"></td></tr></table></div><div class=\"student-info\" style=\"align-items:flex-start;border-bottom:1px solid #e6ded2;display:flex;gap:28px;justify-content:space-between;padding:30px\"><div class=\"student-info-details\" style=\"display:grid;gap:14px;min-width:0\"><h2 style=\"color:#3b2418;font-family:Georgia,serif;font-size:23px;margin:0 0 7px\">Loe Mackingley Quansah</h2><div class=\"student-details-summary\"><table role=\"presentation\" style=\"border-collapse:collapse;margin:0;width:100%\"><tr><td style=\"padding:0 14px 8px 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Student ID:</strong> 268299</p></td><td style=\"padding:0 0 8px 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Total Roll:</strong> 2</p></td></tr><tr><td style=\"padding:0 10px 0 0;vertical-align:top;width:40%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Class:</strong> Basic 6</p></td><td style=\"padding:0 10px;vertical-align:top;width:60%\"><p style=\"color:#3b2418;font-size:13px;margin:0\"><strong>Total attendance:</strong> 100 <strong>out of</strong> 100</p></td></tr><tr><td style=\"padding:8px 8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Vacating Date:</strong> 12 Dec 2025</p></td><td style=\"padding:8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Resuming Date:</strong> 22 Dec 2025</p></td></tr></table><p class=\"student-position-detail\"><span><strong>Position:</strong> 2nd</span></p></div></div><div class=\"student-info-photo\"><img src=\"/Nkum-B/uploads/students/profile/5a5d8af45e57fce4e7061396160f6f55.png\" alt=\"Loe Mackingley Quansah profile photo\" style=\"border:1px solid #d5cabc;height:150px;object-fit:cover;padding:4px;width:150px\"></div></div><div class=\"report-table-wrapper\" style=\"overflow-x:auto\"><table class=\"report-table\" style=\"border-collapse:collapse;min-width:900px;width:100%\"><thead><tr><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Subject</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Class 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Exam 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Total / 100</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Grade</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Position</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Remarks</th></tr></thead><tbody><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Computing</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">42.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">11.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">53.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">5</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Creative Arts</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">96.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">English Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">36.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">86.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Ghanaian Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">16.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">62.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">3</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">High</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">History</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">43.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">4.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">47.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">6</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Below average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Mathematics</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">RME</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">38.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">88.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Science</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-overall-row\"><td colspan=\"3\" data-label=\"Overall total\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">Overall total</td><td data-label=\"Total score\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">633.50</td><td data-label=\"Aggregate grade\" style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:6px 4px;text-align:center\"><strong style=\"font-size:14px\">11</strong></td><td colspan=\"2\" data-label=\"Overall position\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">2nd</td></tr></tbody></table></div><div class=\"report-print-footer\" style=\"display:none;margin-top:10px;padding:8px 18px 0;page-break-inside:avoid\"><div class=\"report-print-footer-row\"><strong>Interest:</strong> <span class=\"report-print-dots\">................................................................................</span></div><div class=\"report-print-footer-row\"><strong>Conduct in class:</strong> <span class=\"report-print-dots\">...........................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Class Teacher):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Headmaster):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row report-print-footer-signatures\"><div class=\"report-print-footer-column\"><strong>Class Teacher’s Signature:</strong><span class=\"report-print-signature-name\">Joseephine Pokua Sarpong</span></div><div class=\"report-print-footer-column\"><strong>Headmaster’s Signature:</strong><span class=\"report-print-signature-name\">Quansah Abbew Enoch</span></div></div></div></div>', 'NKUM A.W.M.A \'B\' Basic School\n\nDear Parent/Guardian,\n\nOfficial Academic Report\n2025-2026 · First Term\n\nAcademic report for Loe Mackingley Quansah of Basic 6.\nStudent ID: 268299\nTotal Roll: 2\nTotal attendance: 100 out of 100\nVacating Date: 12 Dec 2025\nResuming Date: 22 Dec 2025\n\nSubject | Class 50% | Exam 50% | Total / 100 | Grade | Position | Remarks\nComputing | 42.00 | 11.00 | 53.00 | 5 | 2nd | Average\nCreative Arts | 46.00 | 50.00 | 96.00 | 1 | 1st | Highest\nEnglish Language | 36.50 | 50.00 | 86.50 | 1 | 1st | Highest\nGhanaian Language | 46.50 | 16.00 | 62.50 | 3 | 2nd | High\nHistory | 43.00 | 4.00 | 47.00 | 6 | 2nd | Below average\nMathematics | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nRME | 38.50 | 50.00 | 88.50 | 1 | 1st | Highest\nScience | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\n\nOverall total: 633.50 | Overall position: 2nd\nAggregate (Core 4 + Best 2): 11\n\nHeadmaster\nNKUM A.W.M.A \'B\' Basic School\n', 1, '2026-12-22 23:12:05', '2025-2026', 'First Term');
INSERT INTO `parent_report_cards` (`id`, `student_id`, `title`, `report_html`, `report_text`, `sent_by_user_id`, `created_at`, `academic_year`, `term_name`) VALUES
(194, 2314, 'First Term 2025-2026', '<div class=\"report-card\" style=\"max-width:1000px;margin:0 auto;background:#fff;border:1px solid #e6ded2;border-radius:10px;overflow:hidden;font-family:Arial,sans-serif;color:#292522;line-height:1.55\"><div class=\"report-header\" style=\"background:#3b2418;border-bottom:4px solid #c49a50;color:#fff;padding:14px 18px\"><table role=\"presentation\" style=\"border-collapse:collapse;width:100%;table-layout:fixed\"><tr><td style=\"vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px\"></td><td style=\"text-align:center;vertical-align:middle;width:auto\"><div style=\"color:#f5f0e8;display:block;font-size:18px;font-weight:900;letter-spacing:1px;text-transform:uppercase;white-space:nowrap;width:100%\">NKUM A.W.M.A \'B\' Basic School</div><h1 style=\"color:#fff;font-size:22px;line-height:1.2;margin:6px 0 0\">Academic Report</h1><p style=\"color:#f5f0e8;font-size:12px;margin:3px 0 0\">2025-2026 · First Term</p></td><td style=\"text-align:right;vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px;margin-left:auto\"></td></tr></table></div><div class=\"student-info\" style=\"align-items:flex-start;border-bottom:1px solid #e6ded2;display:flex;gap:28px;justify-content:space-between;padding:30px\"><div class=\"student-info-details\" style=\"display:grid;gap:14px;min-width:0\"><h2 style=\"color:#3b2418;font-family:Georgia,serif;font-size:23px;margin:0 0 7px\">Loe Mackingley Quansah</h2><div class=\"student-details-summary\"><table role=\"presentation\" style=\"border-collapse:collapse;margin:0;width:100%\"><tr><td style=\"padding:0 14px 8px 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Student ID:</strong> 268299</p></td><td style=\"padding:0 0 8px 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Total Roll:</strong> 2</p></td></tr><tr><td style=\"padding:0 10px 0 0;vertical-align:top;width:40%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Class:</strong> Basic 6</p></td><td style=\"padding:0 10px;vertical-align:top;width:60%\"><p style=\"color:#3b2418;font-size:13px;margin:0\"><strong>Total attendance:</strong> 100 <strong>out of</strong> 100</p></td></tr><tr><td style=\"padding:8px 8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Vacating Date:</strong> 12 Dec 2025</p></td><td style=\"padding:8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Resuming Date:</strong> 22 Dec 2025</p></td></tr></table><p class=\"student-position-detail\"><span><strong>Position:</strong> 2nd</span></p></div></div><div class=\"student-info-photo\"><img src=\"/Nkum-B/uploads/students/profile/5a5d8af45e57fce4e7061396160f6f55.png\" alt=\"Loe Mackingley Quansah profile photo\" style=\"border:1px solid #d5cabc;height:150px;object-fit:cover;padding:4px;width:150px\"></div></div><div class=\"report-table-wrapper\" style=\"overflow-x:auto\"><table class=\"report-table\" style=\"border-collapse:collapse;min-width:900px;width:100%\"><thead><tr><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Subject</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Class 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Exam 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Total / 100</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Grade</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Position</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Remarks</th></tr></thead><tbody><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Computing</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">42.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">11.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">53.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">5</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Creative Arts</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">96.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">English Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">36.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">86.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Ghanaian Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">16.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">62.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">3</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">High</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">History</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">43.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">4.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">47.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">6</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Below average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Mathematics</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">RME</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">38.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">88.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Science</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-overall-row\"><td colspan=\"3\" data-label=\"Overall total\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">Overall total</td><td data-label=\"Total score\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">633.50</td><td data-label=\"Aggregate grade\" style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:6px 4px;text-align:center\"><strong style=\"font-size:14px\">11</strong></td><td colspan=\"2\" data-label=\"Overall position\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">2nd</td></tr></tbody></table></div><div class=\"report-print-footer\" style=\"display:none;margin-top:10px;padding:8px 18px 0;page-break-inside:avoid\"><div class=\"report-print-footer-row\"><strong>Interest:</strong> <span class=\"report-print-dots\">................................................................................</span></div><div class=\"report-print-footer-row\"><strong>Conduct in class:</strong> <span class=\"report-print-dots\">...........................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Class Teacher):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Headmaster):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row report-print-footer-signatures\"><div class=\"report-print-footer-column\"><strong>Class Teacher’s Signature:</strong><span class=\"report-print-signature-name\">Joseephine Pokua Sarpong</span></div><div class=\"report-print-footer-column\"><strong>Headmaster’s Signature:</strong><span class=\"report-print-signature-name\">Quansah Abbew Enoch</span></div></div></div></div>', 'NKUM A.W.M.A \'B\' Basic School\n\nDear Parent/Guardian,\n\nOfficial Academic Report\n2025-2026 · First Term\n\nAcademic report for Loe Mackingley Quansah of Basic 6.\nStudent ID: 268299\nTotal Roll: 2\nTotal attendance: 100 out of 100\nVacating Date: 12 Dec 2025\nResuming Date: 22 Dec 2025\n\nSubject | Class 50% | Exam 50% | Total / 100 | Grade | Position | Remarks\nComputing | 42.00 | 11.00 | 53.00 | 5 | 2nd | Average\nCreative Arts | 46.00 | 50.00 | 96.00 | 1 | 1st | Highest\nEnglish Language | 36.50 | 50.00 | 86.50 | 1 | 1st | Highest\nGhanaian Language | 46.50 | 16.00 | 62.50 | 3 | 2nd | High\nHistory | 43.00 | 4.00 | 47.00 | 6 | 2nd | Below average\nMathematics | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nRME | 38.50 | 50.00 | 88.50 | 1 | 1st | Highest\nScience | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\n\nOverall total: 633.50 | Overall position: 2nd\nAggregate (Core 4 + Best 2): 11\n\nHeadmaster\nNKUM A.W.M.A \'B\' Basic School\n', 1, '2026-12-22 23:15:46', '2025-2026', 'First Term'),
(195, 2314, 'First Term 2025-2026', '<div class=\"report-card\" style=\"max-width:1000px;margin:0 auto;background:#fff;border:1px solid #e6ded2;border-radius:10px;overflow:hidden;font-family:Arial,sans-serif;color:#292522;line-height:1.55\"><div class=\"report-header\" style=\"background:#3b2418;border-bottom:4px solid #c49a50;color:#fff;padding:14px 18px\"><table role=\"presentation\" style=\"border-collapse:collapse;width:100%;table-layout:fixed\"><tr><td style=\"vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px\"></td><td style=\"text-align:center;vertical-align:middle;width:auto\"><div style=\"color:#f5f0e8;display:block;font-size:18px;font-weight:900;letter-spacing:1px;text-transform:uppercase;white-space:nowrap;width:100%\">NKUM A.W.M.A \'B\' Basic School</div><h1 style=\"color:#fff;font-size:22px;line-height:1.2;margin:6px 0 0\">Academic Report</h1><p style=\"color:#f5f0e8;font-size:12px;margin:3px 0 0\">2025-2026 · First Term</p></td><td style=\"text-align:right;vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px;margin-left:auto\"></td></tr></table></div><div class=\"student-info\" style=\"align-items:flex-start;border-bottom:1px solid #e6ded2;display:flex;gap:28px;justify-content:space-between;padding:30px\"><div class=\"student-info-details\" style=\"display:grid;gap:14px;min-width:0\"><h2 style=\"color:#3b2418;font-family:Georgia,serif;font-size:23px;margin:0 0 7px\">Loe Mackingley Quansah</h2><div class=\"student-details-summary\"><table role=\"presentation\" style=\"border-collapse:collapse;margin:0;width:100%\"><tr><td style=\"padding:0 14px 8px 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Student ID:</strong> 268299</p></td><td style=\"padding:0 0 8px 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Total Roll:</strong> 2</p></td></tr><tr><td style=\"padding:0 10px 0 0;vertical-align:top;width:40%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Class:</strong> Basic 6</p></td><td style=\"padding:0 10px;vertical-align:top;width:60%\"><p style=\"color:#3b2418;font-size:13px;margin:0\"><strong>Total attendance:</strong> 100 <strong>out of</strong> 100</p></td></tr><tr><td style=\"padding:8px 8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Vacating Date:</strong> 12 Dec 2025</p></td><td style=\"padding:8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Resuming Date:</strong> 22 Dec 2025</p></td></tr></table><p class=\"student-position-detail\"><span><strong>Position:</strong> 2nd</span></p></div></div><div class=\"student-info-photo\"><img src=\"/Nkum-B/uploads/students/profile/5a5d8af45e57fce4e7061396160f6f55.png\" alt=\"Loe Mackingley Quansah profile photo\" style=\"border:1px solid #d5cabc;height:150px;object-fit:cover;padding:4px;width:150px\"></div></div><div class=\"report-table-wrapper\" style=\"overflow-x:auto\"><table class=\"report-table\" style=\"border-collapse:collapse;min-width:900px;width:100%\"><thead><tr><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Subject</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Class 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Exam 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Total / 100</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Grade</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Position</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Remarks</th></tr></thead><tbody><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Computing</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">42.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">11.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">53.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">5</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Creative Arts</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">96.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">English Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">36.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">86.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Ghanaian Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">16.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">62.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">3</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">High</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">History</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">43.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">4.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">47.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">6</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Below average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Mathematics</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">RME</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">38.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">88.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Science</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-overall-row\"><td colspan=\"3\" data-label=\"Overall total\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">Overall total</td><td data-label=\"Total score\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">633.50</td><td data-label=\"Aggregate grade\" style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:6px 4px;text-align:center\"><strong style=\"font-size:14px\">11</strong></td><td colspan=\"2\" data-label=\"Overall position\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">2nd</td></tr></tbody></table></div><div class=\"report-print-footer\" style=\"display:none;margin-top:10px;padding:8px 18px 0;page-break-inside:avoid\"><div class=\"report-print-footer-row\"><strong>Interest:</strong> <span class=\"report-print-dots\">................................................................................</span></div><div class=\"report-print-footer-row\"><strong>Conduct in class:</strong> <span class=\"report-print-dots\">...........................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Class Teacher):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Headmaster):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row report-print-footer-signatures\"><div class=\"report-print-footer-column\"><strong>Class Teacher’s Signature:</strong><span class=\"report-print-signature-name\">Joseephine Pokua Sarpong</span></div><div class=\"report-print-footer-column\"><strong>Headmaster’s Signature:</strong><span class=\"report-print-signature-name\">Quansah Abbew Enoch</span></div></div></div></div>', 'NKUM A.W.M.A \'B\' Basic School\n\nDear Parent/Guardian,\n\nOfficial Academic Report\n2025-2026 · First Term\n\nAcademic report for Loe Mackingley Quansah of Basic 6.\nStudent ID: 268299\nTotal Roll: 2\nTotal attendance: 100 out of 100\nVacating Date: 12 Dec 2025\nResuming Date: 22 Dec 2025\n\nSubject | Class 50% | Exam 50% | Total / 100 | Grade | Position | Remarks\nComputing | 42.00 | 11.00 | 53.00 | 5 | 2nd | Average\nCreative Arts | 46.00 | 50.00 | 96.00 | 1 | 1st | Highest\nEnglish Language | 36.50 | 50.00 | 86.50 | 1 | 1st | Highest\nGhanaian Language | 46.50 | 16.00 | 62.50 | 3 | 2nd | High\nHistory | 43.00 | 4.00 | 47.00 | 6 | 2nd | Below average\nMathematics | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nRME | 38.50 | 50.00 | 88.50 | 1 | 1st | Highest\nScience | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\n\nOverall total: 633.50 | Overall position: 2nd\nAggregate (Core 4 + Best 2): 11\n\nHeadmaster\nNKUM A.W.M.A \'B\' Basic School\n', 1, '2026-12-22 23:19:13', '2025-2026', 'First Term');
INSERT INTO `parent_report_cards` (`id`, `student_id`, `title`, `report_html`, `report_text`, `sent_by_user_id`, `created_at`, `academic_year`, `term_name`) VALUES
(196, 2315, 'First Term 2025-2026', '<div class=\"report-card\" style=\"max-width:1000px;margin:0 auto;background:#fff;border:1px solid #e6ded2;border-radius:10px;overflow:hidden;font-family:Arial,sans-serif;color:#292522;line-height:1.55\"><div class=\"report-header\" style=\"background:#3b2418;border-bottom:4px solid #c49a50;color:#fff;padding:14px 18px\"><table role=\"presentation\" style=\"border-collapse:collapse;width:100%;table-layout:fixed\"><tr><td style=\"vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px\"></td><td style=\"text-align:center;vertical-align:middle;width:auto\"><div style=\"color:#f5f0e8;display:block;font-size:18px;font-weight:900;letter-spacing:1px;text-transform:uppercase;white-space:nowrap;width:100%\">NKUM A.W.M.A \'B\' Basic School</div><h1 style=\"color:#fff;font-size:22px;line-height:1.2;margin:6px 0 0\">Academic Report</h1><p style=\"color:#f5f0e8;font-size:12px;margin:3px 0 0\">2025-2026 · First Term</p></td><td style=\"text-align:right;vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px;margin-left:auto\"></td></tr></table></div><div class=\"student-info\" style=\"align-items:flex-start;border-bottom:1px solid #e6ded2;display:flex;gap:28px;justify-content:space-between;padding:30px\"><div class=\"student-info-details\" style=\"display:grid;gap:14px;min-width:0\"><h2 style=\"color:#3b2418;font-family:Georgia,serif;font-size:23px;margin:0 0 7px\">Kwame Nana Williams</h2><div class=\"student-details-summary\"><table role=\"presentation\" style=\"border-collapse:collapse;margin:0;width:100%\"><tr><td style=\"padding:0 14px 8px 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Student ID:</strong> 268910</p></td><td style=\"padding:0 0 8px 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Total Roll:</strong> 2</p></td></tr><tr><td style=\"padding:0 10px 0 0;vertical-align:top;width:40%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Class:</strong> Basic 6</p></td><td style=\"padding:0 10px;vertical-align:top;width:60%\"><p style=\"color:#3b2418;font-size:13px;margin:0\"><strong>Total attendance:</strong> 100 <strong>out of</strong> 100</p></td></tr><tr><td style=\"padding:8px 8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Vacating Date:</strong> 12 Dec 2025</p></td><td style=\"padding:8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Resuming Date:</strong> 22 Dec 2025</p></td></tr></table><p class=\"student-position-detail\"><span><strong>Position:</strong> 1st</span></p></div></div><div class=\"student-info-photo\"><img src=\"/Nkum-B/uploads/students/profile/1297fe45e80ccaa00ed6a7252b69f20a.jpg\" alt=\"Kwame Nana Williams profile photo\" style=\"border:1px solid #d5cabc;height:150px;object-fit:cover;padding:4px;width:150px\"></div></div><div class=\"report-table-wrapper\" style=\"overflow-x:auto\"><table class=\"report-table\" style=\"border-collapse:collapse;min-width:900px;width:100%\"><thead><tr><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Subject</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Class 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Exam 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Total / 100</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Grade</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Position</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Remarks</th></tr></thead><tbody><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Computing</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">96.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Creative Arts</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">33.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">83.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">English Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">41.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">43.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">7</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Low</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Ghanaian Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">History</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Mathematics</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">36.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">86.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">RME</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">44.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">4.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">48.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">6</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Below average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:18.75mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Science</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">34.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">49.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">83.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2nd</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-overall-row\"><td colspan=\"3\" data-label=\"Overall total\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">Overall total</td><td data-label=\"Total score\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">640.50</td><td data-label=\"Aggregate grade\" style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:6px 4px;text-align:center\"><strong style=\"font-size:14px\">12</strong></td><td colspan=\"2\" data-label=\"Overall position\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">1st</td></tr></tbody></table></div><div class=\"report-print-footer\" style=\"display:none;margin-top:10px;padding:8px 18px 0;page-break-inside:avoid\"><div class=\"report-print-footer-row\"><strong>Interest:</strong> <span class=\"report-print-dots\">................................................................................</span></div><div class=\"report-print-footer-row\"><strong>Conduct in class:</strong> <span class=\"report-print-dots\">...........................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Class Teacher):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Headmaster):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row report-print-footer-signatures\"><div class=\"report-print-footer-column\"><strong>Class Teacher’s Signature:</strong><span class=\"report-print-signature-name\">Joseephine Pokua Sarpong</span></div><div class=\"report-print-footer-column\"><strong>Headmaster’s Signature:</strong><span class=\"report-print-signature-name\">Quansah Abbew Enoch</span></div></div></div></div>', 'NKUM A.W.M.A \'B\' Basic School\n\nDear Parent/Guardian,\n\nOfficial Academic Report\n2025-2026 · First Term\n\nAcademic report for Kwame Nana Williams of Basic 6.\nStudent ID: 268910\nTotal Roll: 2\nTotal attendance: 100 out of 100\nVacating Date: 12 Dec 2025\nResuming Date: 22 Dec 2025\n\nSubject | Class 50% | Exam 50% | Total / 100 | Grade | Position | Remarks\nComputing | 46.00 | 50.00 | 96.00 | 1 | 1st | Highest\nCreative Arts | 33.00 | 50.00 | 83.00 | 1 | 2nd | Highest\nEnglish Language | 41.50 | 1.50 | 43.00 | 7 | 2nd | Low\nGhanaian Language | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nHistory | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nMathematics | 36.50 | 50.00 | 86.50 | 1 | 2nd | Highest\nRME | 44.00 | 4.50 | 48.50 | 6 | 2nd | Below average\nScience | 34.00 | 49.50 | 83.50 | 1 | 2nd | Highest\n\nOverall total: 640.50 | Overall position: 1st\nAggregate (Core 4 + Best 2): 12\n\nHeadmaster\nNKUM A.W.M.A \'B\' Basic School\n', 1, '2026-12-24 00:05:48', '2025-2026', 'First Term'),
(197, 2316, 'First Term 2025-2026', '<div class=\"report-card\" style=\"max-width:1000px;margin:0 auto;background:#fff;border:1px solid #e6ded2;border-radius:10px;overflow:hidden;font-family:Arial,sans-serif;color:#292522;line-height:1.55\"><div class=\"report-header\" style=\"background:#3b2418;border-bottom:4px solid #c49a50;color:#fff;padding:14px 18px\"><table role=\"presentation\" style=\"border-collapse:collapse;width:100%;table-layout:fixed\"><tr><td style=\"vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px\"></td><td style=\"text-align:center;vertical-align:middle;width:auto\"><div style=\"color:#f5f0e8;display:block;font-size:18px;font-weight:900;letter-spacing:1px;text-transform:uppercase;white-space:nowrap;width:100%\">NKUM A.W.M.A \'B\' Basic School</div><h1 style=\"color:#fff;font-size:22px;line-height:1.2;margin:6px 0 0\">Academic Report</h1><p style=\"color:#f5f0e8;font-size:12px;margin:3px 0 0\">2025-2026 · First Term</p></td><td style=\"text-align:right;vertical-align:middle;width:82px\"><img src=\"/Nkum-B/assets/images/favicon.png\" alt=\"NKUM A.W.M.A \'B\' Basic School logo\" width=\"72\" height=\"72\" style=\"background:#fff;border-radius:4px;display:block;height:72px;object-fit:contain;width:72px;margin-left:auto\"></td></tr></table></div><div class=\"student-info\" style=\"align-items:flex-start;border-bottom:1px solid #e6ded2;display:flex;gap:28px;justify-content:space-between;padding:30px\"><div class=\"student-info-details\" style=\"display:grid;gap:14px;min-width:0\"><h2 style=\"color:#3b2418;font-family:Georgia,serif;font-size:23px;margin:0 0 7px\">Kwame Nana Williams</h2><div class=\"student-details-summary\"><table role=\"presentation\" style=\"border-collapse:collapse;margin:0;width:100%\"><tr><td style=\"padding:0 14px 8px 0;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Student ID:</strong> 260620</p></td><td style=\"padding:0 0 8px 14px;vertical-align:top\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Total Roll:</strong> 1</p></td></tr><tr><td style=\"padding:0 10px 0 0;vertical-align:top;width:40%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Class:</strong> Basic 8</p></td><td style=\"padding:0 10px;vertical-align:top;width:60%\"><p style=\"color:#3b2418;font-size:13px;margin:0\"><strong>Total attendance:</strong> 100 <strong>out of</strong> 150</p></td></tr><tr><td style=\"padding:8px 8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Vacating Date:</strong> 12 Dec 2025</p></td><td style=\"padding:8px 0 0;vertical-align:top;width:50%\"><p style=\"margin:0;color:#292522;font-size:13px\"><strong style=\"color:#3b2418\">Resuming Date:</strong> 22 Dec 2025</p></td></tr></table><p class=\"student-position-detail\"><span><strong>Position:</strong> 1st</span></p></div></div><div class=\"student-info-photo\"><img src=\"/Nkum-B/uploads/students/profile/b951c7ee7091fd369e222ae0c48f7ee2.jpg\" alt=\"Kwame Nana Williams profile photo\" style=\"border:1px solid #d5cabc;height:150px;object-fit:cover;padding:4px;width:150px\"></div></div><div class=\"report-table-wrapper\" style=\"overflow-x:auto\"><table class=\"report-table\" style=\"border-collapse:collapse;min-width:900px;width:100%\"><thead><tr><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Subject</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Class 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Exam 50%</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Total / 100</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Grade</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Position</th><th style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:15px 18px;text-align:left;font-size:11px;text-transform:uppercase\">Remarks</th></tr></thead><tbody><tr class=\"report-subject-row\" style=\"--report-print-row-height:16.67mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Career Technology</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">96.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:16.67mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Computing</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">45.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">95.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:16.67mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Creative Arts and Design</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">27.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">77.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Higher</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:16.67mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">English Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:16.67mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Ghanaian Language</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">100.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Highest</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:16.67mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Integrated Science</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">25.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">21.50</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">46.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">6</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Below average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:16.67mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Mathematics</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">33.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">35.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">8</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Lower</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:16.67mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">RME</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">33.50</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">17.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.50</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">5</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Average</td></tr><tr class=\"report-subject-row\" style=\"--report-print-row-height:16.67mm\"><td data-label=\"Subject\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Social Studies</td><td data-label=\"Class 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">22.00</td><td data-label=\"Exam 50%\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">50.00</td><td data-label=\"Total / 100\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">72.00</td><td data-label=\"Grade\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">2</td><td data-label=\"Position\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">1st</td><td data-label=\"Remarks\" style=\"border:1px solid #d5cabc;padding:15px 18px;text-align:left;white-space:nowrap;color:#292522;font-size:13px\">Higher</td></tr><tr class=\"report-overall-row\"><td colspan=\"3\" data-label=\"Overall total\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">Overall total</td><td data-label=\"Total score\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">673.00</td><td data-label=\"Aggregate grade\" style=\"background:#f5f0e8;border:1px solid #d5cabc;color:#3b2418;padding:6px 4px;text-align:center\"><strong style=\"font-size:14px\">19</strong></td><td colspan=\"2\" data-label=\"Overall position\" style=\"background:#f5f0e8;border:1px solid #d5cabc;padding:12px 18px;font-weight:bold;color:#3b2418\">1st</td></tr></tbody></table></div><div class=\"report-print-footer\" style=\"display:none;margin-top:10px;padding:8px 18px 0;page-break-inside:avoid\"><div class=\"report-print-footer-row\"><strong>Interest:</strong> <span class=\"report-print-dots\">................................................................................</span></div><div class=\"report-print-footer-row\"><strong>Conduct in class:</strong> <span class=\"report-print-dots\">...........................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Class Teacher):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row\"><strong>Remarks (Headmaster):</strong> <span class=\"report-print-dots\">.................................................................</span></div><div class=\"report-print-footer-row report-print-footer-signatures\"><div class=\"report-print-footer-column\"><strong>Class Teacher’s Signature:</strong><span class=\"report-print-signature-name\">Josephine Nana Ama</span></div><div class=\"report-print-footer-column\"><strong>Headmaster’s Signature:</strong><span class=\"report-print-signature-name\">Quansah Abbew Enoch</span></div></div></div></div>', 'NKUM A.W.M.A \'B\' Basic School\n\nDear Parent/Guardian,\n\nOfficial Academic Report\n2025-2026 · First Term\n\nAcademic report for Kwame Nana Williams of Basic 8.\nStudent ID: 260620\nTotal Roll: 1\nTotal attendance: 100 out of 150\nVacating Date: 12 Dec 2025\nResuming Date: 22 Dec 2025\n\nSubject | Class 50% | Exam 50% | Total / 100 | Grade | Position | Remarks\nCareer Technology | 46.00 | 50.00 | 96.00 | 1 | 1st | Highest\nComputing | 45.50 | 50.00 | 95.50 | 1 | 1st | Highest\nCreative Arts and Design | 27.00 | 50.00 | 77.00 | 2 | 1st | Higher\nEnglish Language | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nGhanaian Language | 50.00 | 50.00 | 100.00 | 1 | 1st | Highest\nIntegrated Science | 25.00 | 21.50 | 46.50 | 6 | 1st | Below average\nMathematics | 33.50 | 2.00 | 35.50 | 8 | 1st | Lower\nRME | 33.50 | 17.00 | 50.50 | 5 | 1st | Average\nSocial Studies | 22.00 | 50.00 | 72.00 | 2 | 1st | Higher\n\nOverall total: 673.00 | Overall position: 1st\nAggregate (Core 4 + Best 2): 19\n\nHeadmaster\nNKUM A.W.M.A \'B\' Basic School\n', 1, '2026-12-24 02:40:55', '2025-2026', 'First Term');

-- --------------------------------------------------------

--
-- Table structure for table `parent_report_deliveries`
--

CREATE TABLE `parent_report_deliveries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(180) NOT NULL,
  `email_sent` tinyint(1) NOT NULL DEFAULT 0,
  `sms_sent` tinyint(1) NOT NULL DEFAULT 0,
  `delivered_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `academic_year` varchar(100) NOT NULL,
  `term_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parent_report_deliveries`
--

INSERT INTO `parent_report_deliveries` (`id`, `student_id`, `title`, `email_sent`, `sms_sent`, `delivered_at`, `academic_year`, `term_name`) VALUES
(85, 2315, 'First Term 2025-2026', 1, 1, '2026-12-24 00:05:56', '2025-2026', 'First Term'),
(86, 2314, 'First Term 2025-2026', 1, 1, '2026-12-22 23:19:19', '2025-2026', 'First Term'),
(94, 2316, 'First Term 2025-2026', 1, 1, '2026-12-24 02:41:03', '2025-2026', 'First Term');

-- --------------------------------------------------------

--
-- Table structure for table `results`
--

CREATE TABLE `results` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `examination_id` int(10) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `class_id` int(10) UNSIGNED NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL,
  `total_score` decimal(6,2) NOT NULL DEFAULT 0.00,
  `grade_id` int(10) UNSIGNED DEFAULT NULL,
  `position` int(10) UNSIGNED DEFAULT NULL,
  `teacher_remark` varchar(255) DEFAULT NULL,
  `status` enum('draft','approved','locked','final') NOT NULL DEFAULT 'draft',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `school_activity_logs`
--

CREATE TABLE `school_activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `activity_type` varchar(40) NOT NULL,
  `activity_title` varchar(512) NOT NULL,
  `activity_description` varchar(1000) NOT NULL DEFAULT '',
  `actor_type` varchar(40) NOT NULL,
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `occurred_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `school_activity_logs`
--

INSERT INTO `school_activity_logs` (`id`, `activity_type`, `activity_title`, `activity_description`, `actor_type`, `actor_id`, `occurred_at`) VALUES
(129, 'logout', 'Headmaster logged out: Quansah Abbew Enoch', 'Successful account logout', 'headmaster', 1, '2026-12-21 18:06:05'),
(130, 'login', 'Headmaster logged in: Quansah Abbew Enoch', 'Successful account login', 'headmaster', 1, '2026-12-21 18:06:09'),
(131, 'logout', 'Headmaster logged out: Quansah Abbew Enoch', 'Successful account logout', 'headmaster', 1, '2026-12-21 18:08:15'),
(132, 'login', 'Headmaster logged in: Quansah Abbew Enoch', 'Successful account login', 'headmaster', 1, '2026-12-21 18:10:27'),
(133, 'login', 'Teacher logged in: Joseephine Pokua Sarpong', 'Successful account login', 'teacher', 57, '2026-12-21 18:17:23'),
(134, 'login', 'Headmaster logged in: Quansah Abbew Enoch', 'Successful account login', 'headmaster', 1, '2026-12-21 19:20:40'),
(135, 'login', 'Parent logged in: Quansah Enoch Abbew', 'Successful parent portal login', 'parent', 15, '2026-12-21 19:26:32'),
(136, 'logout', 'Parent logged out: Quansah Enoch Abbew', 'Successful account logout', 'parent', 15, '2026-12-21 19:29:40'),
(137, 'login', 'Parent logged in: Quansah Enoch Abbew', 'Successful parent portal login', 'parent', 15, '2026-12-21 19:29:56'),
(138, 'logout', 'Parent logged out: Quansah Enoch Abbew', 'Successful account logout', 'parent', 15, '2026-12-21 19:30:27'),
(139, 'login', 'Parent logged in: Rela Mensah', 'Successful parent portal login', 'parent', 16, '2026-12-21 19:30:45'),
(140, 'logout', 'Parent logged out: Rela Mensah', 'Successful account logout', 'parent', 16, '2026-12-21 19:31:21'),
(141, 'login', 'Parent logged in: Quansah Enoch Abbew', 'Successful parent portal login', 'parent', 15, '2026-12-21 19:31:28'),
(142, 'logout', 'Headmaster logged out: Quansah Abbew Enoch', 'Successful account logout', 'headmaster', 1, '2026-12-21 20:01:50'),
(143, 'login', 'Teacher logged in: Joseephine Pokua Sarpong', 'Successful account login', 'teacher', 58, '2026-12-21 20:02:34'),
(144, 'logout', 'Parent logged out: Quansah Enoch Abbew', 'Successful account logout', 'parent', 15, '2026-12-21 20:10:26'),
(145, 'message', 'Teacher post shared with parent', '17 media file(s) · Williams Abbew Enoch · Basic 5', 'teacher', 58, '2026-12-21 20:14:34'),
(146, 'login', 'Parent logged in: Quansah Enoch Abbew', 'Successful parent portal login', 'parent', 17, '2026-12-22 17:59:30'),
(147, 'login', 'Parent logged in: Josephine Quansah', 'Successful parent portal login', 'parent', 18, '2026-12-22 18:00:54'),
(148, 'login', 'Teacher logged in: Joseephine Pokua Sarpong', 'Successful account login', 'teacher', 59, '2026-12-22 18:01:59'),
(149, 'message', 'Teacher post shared with parent', '3 media file(s) · Kwame Nana Williams · Basic 6', 'teacher', 59, '2026-12-22 18:13:10'),
(150, 'message', 'Teacher post shared with parent', '3 media file(s) · Loe Mackingley Quansah · Basic 6', 'teacher', 59, '2026-12-22 18:13:31'),
(151, 'logout', 'Teacher logged out: Joseephine Pokua Sarpong', 'Successful account logout', 'teacher', 59, '2026-12-22 19:03:31'),
(152, 'login', 'Teacher logged in: Joseephine Pokua Sarpong', 'Successful account login', 'teacher', 59, '2026-12-22 19:04:44'),
(153, 'login', 'Teacher logged in: Joseephine Pokua Sarpong', 'Successful account login', 'teacher', 59, '2026-12-22 19:05:17'),
(154, 'logout', 'Parent logged out: Quansah Enoch Abbew', 'Successful account logout', 'parent', 17, '2026-12-22 19:05:49'),
(155, 'login', 'Teacher logged in: Joseephine Pokua Sarpong', 'Successful account login', 'teacher', 59, '2026-12-22 19:05:52'),
(156, 'login', 'Headmaster logged in: Quansah Abbew Enoch', 'Successful account login', 'headmaster', 1, '2026-12-24 00:03:17'),
(157, 'logout', 'Headmaster logged out: Quansah Abbew Enoch', 'Successful account logout', 'headmaster', 1, '2026-12-24 00:04:03'),
(158, 'login', 'Headmaster logged in: Quansah Abbew Enoch', 'Successful account login', 'headmaster', 1, '2026-12-24 00:04:55'),
(159, 'logout', 'Headmaster logged out: Quansah Abbew Enoch', 'Successful account logout', 'headmaster', 1, '2026-12-24 00:08:49'),
(160, 'login', 'Teacher logged in: Joseephine Pokua Sarpong', 'Successful account login', 'teacher', 59, '2026-12-24 00:09:02'),
(161, 'login', 'Teacher logged in: Joseephine Pokua Sarpong', 'Successful account login', 'teacher', 59, '2026-12-24 00:11:50'),
(162, 'logout', 'Teacher logged out: Joseephine Pokua Sarpong', 'Successful account logout', 'teacher', 59, '2026-12-24 00:11:53'),
(163, 'login', 'Headmaster logged in: Quansah Abbew Enoch', 'Successful account login', 'headmaster', 1, '2026-12-24 00:11:56'),
(164, 'login', 'Teacher logged in: nana hwase', 'Successful account login', 'teacher', 60, '2026-12-24 00:14:35'),
(165, 'logout', 'Teacher logged out: nana hwase', 'Successful account logout', 'teacher', 60, '2026-12-24 00:21:51'),
(166, 'login', 'Teacher logged in: nana hwase', 'Successful account login', 'teacher', 60, '2026-12-24 00:22:16'),
(167, 'logout', 'Headmaster logged out: Quansah Abbew Enoch', 'Successful account logout', 'headmaster', 1, '2026-12-24 00:58:12'),
(168, 'login', 'Headmaster logged in: Quansah Abbew Enoch', 'Successful account login', 'headmaster', 1, '2026-12-24 01:35:10'),
(169, 'login', 'Headmaster logged in: Quansah Abbew Enoch', 'Successful account login', 'headmaster', 1, '2026-12-24 01:47:01'),
(170, 'logout', 'Headmaster logged out: Quansah Abbew Enoch', 'Successful account logout', 'headmaster', 1, '2026-12-24 01:47:07'),
(171, 'login', 'Headmaster logged in: Quansah Abbew Enoch', 'Successful account login', 'headmaster', 1, '2026-12-24 01:54:40'),
(172, 'logout', 'Headmaster logged out: Quansah Abbew Enoch', 'Successful account logout', 'headmaster', 1, '2026-12-24 02:10:37'),
(173, 'login', 'Headmaster logged in: Quansah Abbew Enoch', 'Successful account login', 'headmaster', 1, '2026-12-24 02:10:55'),
(174, 'logout', 'Headmaster logged out: Quansah Abbew Enoch', 'Successful account logout', 'headmaster', 1, '2026-12-24 02:14:20'),
(175, 'login', 'Headmaster logged in: Quansah Abbew Enoch', 'Successful account login', 'headmaster', 1, '2026-12-24 02:14:23'),
(176, 'login', 'Teacher logged in: Josephine Nana Ama', 'Successful account login', 'teacher', 61, '2026-12-24 02:14:48'),
(177, 'message', 'Teacher post shared with parent', '1 media file(s) · Kwame Nana Williams · Basic 8', 'teacher', 61, '2026-12-24 02:17:01'),
(178, 'login', 'Teacher logged in: Joseephine Pokua Sarpong', 'Successful account login', 'teacher', 62, '2026-12-24 02:22:25'),
(179, 'login', 'Teacher logged in: Joseephine Pokua Sarpong', 'Successful account login', 'teacher', 62, '2026-12-24 02:29:49'),
(180, 'login', 'Teacher logged in: Joseephine Pokua Sarpong', 'Successful account login', 'teacher', 62, '2026-12-24 02:30:56'),
(181, 'logout', 'Teacher logged out: Joseephine Pokua Sarpong', 'Successful account logout', 'teacher', 62, '2026-12-24 02:32:13'),
(182, 'login', 'Teacher logged in: Joseephine Pokua Sarpong', 'Successful account login', 'teacher', 62, '2026-12-24 02:33:13'),
(183, 'logout', 'Teacher logged out: Josephine Nana Ama', 'Successful account logout', 'teacher', 61, '2026-12-24 02:41:32'),
(184, 'login', 'Parent logged in: Josephine Quansah', 'Successful parent portal login', 'parent', 19, '2026-12-24 02:42:14');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `setting_key` varchar(50) NOT NULL,
  `setting_value` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`setting_key`, `setting_value`) VALUES
('academic_year', '2025-2026'),
('current_term', 'First Term'),
('report_attendance_total_ab73008984cc251e076986de', '150'),
('resuming_date', '2025-12-22'),
('school_address', 'AGONA NKUM'),
('school_email', '4gsteelenterprise@gmail.com'),
('school_motto', 'KNOWLEDGE IS POWER'),
('school_name', 'NKUM A.W.M.A \'B\' BASIC SCHOOL'),
('school_phone', '0241577555'),
('school_short_name', 'NKUM - B SCHOOL'),
('school_website', 'https://www.nkumbbasic.com'),
('vacating_date', '2025-12-12');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `admission_number` varchar(20) DEFAULT NULL,
  `first_name` varchar(100) NOT NULL,
  `middle_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(100) NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `nhis_or_ghana_card_number` varchar(30) DEFAULT NULL,
  `gender` enum('Male','Female','Other') DEFAULT NULL,
  `class_id` int(11) DEFAULT NULL,
  `admission_date` date DEFAULT NULL,
  `status` enum('active','inactive','graduated') NOT NULL DEFAULT 'active',
  `created_by` int(11) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `terminal_report` varchar(255) DEFAULT NULL,
  `father_name` varchar(150) DEFAULT NULL,
  `father_email` varchar(150) DEFAULT NULL,
  `father_contact` varchar(50) DEFAULT NULL,
  `father_occupation` varchar(150) DEFAULT NULL,
  `father_location` varchar(255) DEFAULT NULL,
  `mother_name` varchar(150) DEFAULT NULL,
  `mother_email` varchar(150) DEFAULT NULL,
  `mother_contact` varchar(50) DEFAULT NULL,
  `mother_occupation` varchar(150) DEFAULT NULL,
  `mother_location` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `payment_method` varchar(30) DEFAULT NULL,
  `payment_amount` decimal(10,2) DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `payment_status` varchar(30) DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `admission_number`, `first_name`, `middle_name`, `last_name`, `date_of_birth`, `nhis_or_ghana_card_number`, `gender`, `class_id`, `admission_date`, `status`, `created_by`, `created_at`, `updated_at`, `terminal_report`, `father_name`, `father_email`, `father_contact`, `father_occupation`, `father_location`, `mother_name`, `mother_email`, `mother_contact`, `mother_occupation`, `mother_location`, `location`, `profile_image`, `payment_method`, `payment_amount`, `payment_date`, `payment_status`) VALUES
(2316, '260620', 'Kwame', 'Nana', 'Williams', '2011-12-24', 'GHA-123234454-5', 'Male', 14, '2026-12-24', 'active', 1, '2026-12-24 02:09:24', '2026-12-24 02:09:24', NULL, 'Quansah Enoch Abbew', '4gsteelenterprise@gmail.com', '0241577555', 'Lawyer/ Midwife', 'Uk', 'Josephine Quansah', 'charlesbaahhouse@gmail.com', '0241929986', 'Lawyer/ Midwife', 'Uk', 'Uk', 'uploads/students/profile/b951c7ee7091fd369e222ae0c48f7ee2.jpg', NULL, NULL, NULL, 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `student_attendance_totals`
--

CREATE TABLE `student_attendance_totals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `class_id` int(10) UNSIGNED NOT NULL,
  `academic_year` varchar(100) NOT NULL,
  `term_name` varchar(100) NOT NULL,
  `present_count` int(10) UNSIGNED NOT NULL,
  `total_count` int(10) UNSIGNED NOT NULL,
  `recorded_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_attendance_totals`
--

INSERT INTO `student_attendance_totals` (`id`, `student_id`, `class_id`, `academic_year`, `term_name`, `present_count`, `total_count`, `recorded_by_user_id`, `updated_at`) VALUES
(406, 2313, 11, '2025-2026', 'First Term', 90, 100, 58, '2026-12-21 20:13:59'),
(409, 2315, 12, '2025-2026', 'First Term', 100, 100, 59, '2026-12-22 18:12:36'),
(413, 2314, 12, '2025-2026', 'First Term', 100, 100, 59, '2026-12-22 18:12:41'),
(418, 2316, 14, '2025-2026', 'First Term', 100, 150, 61, '2026-12-24 02:16:34');

-- --------------------------------------------------------

--
-- Table structure for table `student_birthday_notification_log`
--

CREATE TABLE `student_birthday_notification_log` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `birthday_year` smallint(5) UNSIGNED NOT NULL,
  `channel` varchar(10) NOT NULL,
  `recipient_hash` char(64) NOT NULL,
  `status` varchar(16) NOT NULL DEFAULT 'pending',
  `attempt_count` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `last_attempt_at` datetime DEFAULT NULL,
  `sent_at` datetime DEFAULT NULL,
  `last_error` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_birthday_notification_log`
--

INSERT INTO `student_birthday_notification_log` (`id`, `student_id`, `birthday_year`, `channel`, `recipient_hash`, `status`, `attempt_count`, `last_attempt_at`, `sent_at`, `last_error`, `created_at`, `updated_at`) VALUES
(1, 2314, 2026, 'email', 'bcb847aff6948438fabd9226e966e85553a35308c8e41233e14a5bc9462541f9', 'sent', 1, '2026-12-24 00:41:11', '2026-12-24 00:41:11', NULL, '2026-12-24 00:41:07', '2026-12-24 00:41:11'),
(2, 2314, 2026, 'email', 'cb1a49fbb49bc0d90d96ce6520fcdb1fc37d75ca9377eb7337f2489c6214a1c6', 'sent', 1, '2026-12-24 00:41:14', '2026-12-24 00:41:14', NULL, '2026-12-24 00:41:11', '2026-12-24 00:41:14'),
(3, 2314, 2026, 'sms', '18ba5ad3d43a7e9a4680dc7ac843fa0a9c2d5a04ff1d5767665ac4675aec2067', 'sent', 1, '2026-12-24 00:41:18', '2026-12-24 00:41:18', NULL, '2026-12-24 00:41:14', '2026-12-24 00:41:18'),
(4, 2314, 2026, 'sms', 'aee50566f4b2a62d1958365e4a1d93f8631c4084d75173244442e632aeba4645', 'sent', 1, '2026-12-24 00:41:21', '2026-12-24 00:41:21', NULL, '2026-12-24 00:41:18', '2026-12-24 00:41:21'),
(29, 2315, 2026, 'email', 'bcb847aff6948438fabd9226e966e85553a35308c8e41233e14a5bc9462541f9', 'sent', 1, '2026-12-24 00:53:37', '2026-12-24 00:53:37', NULL, '2026-12-24 00:53:34', '2026-12-24 00:53:37'),
(30, 2315, 2026, 'email', 'c291cb32a5955eb06208ca0015eb2df9cf6910527378dbfe4bad02895fd75367', 'sent', 1, '2026-12-24 00:53:41', '2026-12-24 00:53:41', NULL, '2026-12-24 00:53:37', '2026-12-24 00:53:41'),
(31, 2315, 2026, 'sms', 'a4de94f7411398294a68f9cb0c76160409daaba10b37881770aa5e200fb78a5f', 'failed', 1, '2026-12-24 00:53:45', NULL, 'SMS provider did not confirm the birthday message (HTTP 422).', '2026-12-24 00:53:41', '2026-12-24 00:53:45'),
(32, 2315, 2026, 'sms', '18ba5ad3d43a7e9a4680dc7ac843fa0a9c2d5a04ff1d5767665ac4675aec2067', 'failed', 1, '2026-12-24 00:53:48', NULL, 'SMS provider did not confirm the birthday message (HTTP 422).', '2026-12-24 00:53:45', '2026-12-24 00:53:48'),
(33, 2316, 2026, 'email', 'bcb847aff6948438fabd9226e966e85553a35308c8e41233e14a5bc9462541f9', 'sent', 1, '2026-12-24 02:15:20', '2026-12-24 02:15:20', NULL, '2026-12-24 02:15:17', '2026-12-24 02:15:20'),
(34, 2316, 2026, 'email', 'c291cb32a5955eb06208ca0015eb2df9cf6910527378dbfe4bad02895fd75367', 'sent', 1, '2026-12-24 02:15:23', '2026-12-24 02:15:23', NULL, '2026-12-24 02:15:20', '2026-12-24 02:15:23'),
(35, 2316, 2026, 'sms', 'a4de94f7411398294a68f9cb0c76160409daaba10b37881770aa5e200fb78a5f', 'failed', 1, '2026-12-24 02:15:26', NULL, 'SMS provider did not confirm the birthday message (HTTP 422).', '2026-12-24 02:15:23', '2026-12-24 02:15:26'),
(36, 2316, 2026, 'sms', '18ba5ad3d43a7e9a4680dc7ac843fa0a9c2d5a04ff1d5767665ac4675aec2067', 'failed', 1, '2026-12-24 02:15:29', NULL, 'SMS provider did not confirm the birthday message (HTTP 422).', '2026-12-24 02:15:26', '2026-12-24 02:15:29');

-- --------------------------------------------------------

--
-- Table structure for table `student_promotions`
--

CREATE TABLE `student_promotions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `class_id` int(10) UNSIGNED NOT NULL,
  `promotion_status` enum('promoted','repeated') NOT NULL,
  `recorded_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `academic_year` varchar(100) NOT NULL,
  `term_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`id`, `name`, `created_at`) VALUES
(1, 'English Language', '2026-08-22 07:52:43'),
(2, 'Mathematics', '2026-08-22 07:52:43'),
(3, 'Science', '2026-08-22 07:52:43'),
(4, 'Social Studies', '2026-08-22 07:52:43'),
(5, 'Computing / ICT', '2026-08-22 07:52:43'),
(6, 'Career Technology', '2026-08-22 07:52:43'),
(7, 'Creative Arts & Design', '2026-08-22 07:52:43'),
(8, 'Religious and Moral Education (RME)', '2026-08-22 07:52:43'),
(9, 'Ghanaian Language', '2026-08-22 07:52:43'),
(361, 'Integrated Science', '2026-08-26 11:25:25'),
(362, 'History', '2026-08-26 11:25:25'),
(363, 'Religious and Moral Education (R.M.E)', '2026-08-26 11:25:25'),
(364, 'Ghanaian Language (Mfantse)', '2026-08-26 11:25:25'),
(365, 'Computing', '2026-08-26 11:25:25'),
(366, 'Creative Arts', '2026-08-26 11:25:25'),
(367, 'Language and Literacy', '2026-08-26 11:25:25'),
(369, 'Our World Our People (OWOP)', '2026-08-26 11:25:25'),
(370, 'Phonics', '2026-08-26 11:25:25'),
(371, 'Numbers and Numeracy ', '2026-08-26 11:25:25'),
(372, 'Language and Literature', '2026-08-26 15:08:19'),
(373, 'RME', '2026-08-29 07:41:03'),
(374, 'Fante', '2026-08-29 07:41:03'),
(375, 'Literacy', '2026-08-29 07:41:03'),
(376, 'OWOP', '2026-08-29 07:41:03'),
(377, 'Numbers and Numerals', '2026-08-29 07:41:03'),
(379, 'Numeracy', '2026-11-29 10:21:50'),
(381, 'Our World and Our People (OWOP)', '2026-11-29 10:21:50'),
(392, 'Creative Arts and Design', '2026-11-29 10:21:50');

-- --------------------------------------------------------

--
-- Table structure for table `teacher_assignments`
--

CREATE TABLE `teacher_assignments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `teacher_id` int(10) UNSIGNED NOT NULL,
  `class_id` int(10) UNSIGNED NOT NULL,
  `subject_id` int(10) UNSIGNED DEFAULT NULL,
  `academic_year_id` int(10) UNSIGNED DEFAULT NULL,
  `term_id` int(10) UNSIGNED DEFAULT NULL,
  `assignment_type` enum('class_teacher','subject_teacher') NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teacher_assignments`
--

INSERT INTO `teacher_assignments` (`id`, `teacher_id`, `class_id`, `subject_id`, `academic_year_id`, `term_id`, `assignment_type`, `is_active`, `start_date`, `end_date`, `created_by`, `created_at`, `updated_at`) VALUES
(109, 59, 7, NULL, NULL, NULL, 'class_teacher', 0, '2026-12-22', '2026-12-22', 1, '2026-12-22 18:02:32', '2026-12-22 18:04:46');

-- --------------------------------------------------------

--
-- Table structure for table `teacher_media_submissions`
--

CREATE TABLE `teacher_media_submissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `teacher_id` int(10) UNSIGNED NOT NULL,
  `title` text NOT NULL,
  `media_path` varchar(255) NOT NULL,
  `media_mime` varchar(100) NOT NULL,
  `status` varchar(16) NOT NULL DEFAULT 'pending',
  `reviewed_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teacher_media_submissions`
--

INSERT INTO `teacher_media_submissions` (`id`, `teacher_id`, `title`, `media_path`, `media_mime`, `status`, `reviewed_by_user_id`, `reviewed_at`, `created_at`) VALUES
(16, 61, 'try1', 'uploads/media/fb77c0a3efb7e2edb83784edee56ce99.png', 'image/png', 'pending', NULL, NULL, '2026-12-24 02:17:22'),
(17, 61, 'try1', 'uploads/media/f49aaff3a0ec7cae4c96eca1d08aec30.png', 'image/png', 'pending', NULL, NULL, '2026-12-24 02:17:22'),
(18, 61, 'try1', 'uploads/media/0c188a8ac764501f51ead5687202621c.png', 'image/png', 'pending', NULL, NULL, '2026-12-24 02:17:22'),
(19, 61, 'try1', 'uploads/media/f1f406e1f9b75ae32a26b60b11518914.png', 'image/png', 'pending', NULL, NULL, '2026-12-24 02:17:22'),
(20, 61, 'try1', 'uploads/media/ec24fdf49fb12f76ae55ad915a8e7215.png', 'image/png', 'pending', NULL, NULL, '2026-12-24 02:17:22'),
(21, 61, 'try1', 'uploads/media/19ebfaebaa432120e8993c70494c5446.png', 'image/png', 'pending', NULL, NULL, '2026-12-24 02:17:22'),
(22, 61, 'try1', 'uploads/media/da4b64f5b830ba0692e13bc40703c856.png', 'image/png', 'pending', NULL, NULL, '2026-12-24 02:17:22'),
(23, 61, 'try1', 'uploads/media/cc8384c3cb90e5d4c4a54924fb5b751b.png', 'image/png', 'pending', NULL, NULL, '2026-12-24 02:17:22'),
(24, 61, 'try1', 'uploads/media/fc153fce6d6af29df835e1a3bfdfdf34.png', 'image/png', 'pending', NULL, NULL, '2026-12-24 02:17:22'),
(25, 61, 'try1', 'uploads/media/1e835d9ea45d033526deb07e60deaba3.png', 'image/png', 'pending', NULL, NULL, '2026-12-24 02:17:22'),
(26, 61, 'try1', 'uploads/media/1d148fc2f85c67c3997e5be89a2af782.png', 'image/png', 'pending', NULL, NULL, '2026-12-24 02:17:22'),
(27, 61, 'try1', 'uploads/media/09ab67e6c0d34e91a31224641decb519.png', 'image/png', 'pending', NULL, NULL, '2026-12-24 02:17:22'),
(28, 61, 'try1', 'uploads/media/3a94789b1322c59a37d99aba88cf97d6.png', 'image/png', 'pending', NULL, NULL, '2026-12-24 02:17:22'),
(29, 61, 'try1', 'uploads/media/2f649fcc829db1fd77c66ae404976a2a.png', 'image/png', 'pending', NULL, NULL, '2026-12-24 02:17:22'),
(30, 61, 'try1', 'uploads/media/6279adcdba3a611e5782cf506ee4bcb8.png', 'image/png', 'pending', NULL, NULL, '2026-12-24 02:17:22');

-- --------------------------------------------------------

--
-- Table structure for table `teacher_posts`
--

CREATE TABLE `teacher_posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `teacher_id` int(10) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `caption` text DEFAULT NULL,
  `media_path` varchar(255) NOT NULL,
  `media_mime` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teacher_posts`
--

INSERT INTO `teacher_posts` (`id`, `teacher_id`, `student_id`, `caption`, `media_path`, `media_mime`, `created_at`) VALUES
(20, 35, 1909, 'nice pic', 'uploads/student-posts/a74336cd3b45b10b54d59de9faccfc41.jpg', 'image/jpeg', '2026-11-29 09:42:30'),
(21, 35, 1909, 'trying', 'uploads/student-posts/2a405b80a32dac29b26cd09151623dee.mp4', 'video/mp4', '2026-11-29 09:42:56'),
(22, 41, 2234, 'try', 'uploads/student-posts/37061854e04782db33d875cf09d60fa4.mp4', 'video/mp4', '2026-11-29 14:44:15'),
(23, 39, 2216, 'hard working student', 'uploads/student-posts/e09b93b330e2aeffa3a1d0df38fa3f82.mp4', 'video/mp4', '2026-12-13 09:57:54'),
(24, 39, 2216, 'try', 'uploads/student-posts/395615ea502c93d7e61ecc25b6c09bf4.mp4', 'video/mp4', '2026-12-13 10:11:52'),
(25, 39, 2216, 'try', 'uploads/student-posts/60f18abfa939e7b6ce2e33cdfeff7e62.jpg', 'image/jpeg', '2026-12-13 10:13:32'),
(26, 39, 2216, 'try', 'uploads/student-posts/9f47b079b54106221dd257d34e05b644.jpg', 'image/jpeg', '2026-12-13 10:13:32'),
(27, 39, 2216, 'try', 'uploads/student-posts/4ed6e2587ac5666e87b747e6fe0bfa5d.jpg', 'image/jpeg', '2026-12-13 10:13:32'),
(28, 39, 2216, 'try', 'uploads/student-posts/c39849fe22ee63df5c090c6ac9a87d3b.jpg', 'image/jpeg', '2026-12-13 10:13:32'),
(29, 39, 2216, 'try', 'uploads/student-posts/4cc6b9f8ce177a322bbb7c676ef9545d.jpg', 'image/jpeg', '2026-12-13 10:13:32'),
(30, 39, 2216, 'try', 'uploads/student-posts/07cd9806720f2a4a9675959e81e403ae.jpg', 'image/jpeg', '2026-12-13 10:13:32'),
(31, 58, 2313, 'trying', 'uploads/student-posts/0f78e668be75e7b442125dba6f1c29c3.png', 'image/png', '2026-12-21 20:14:34'),
(32, 58, 2313, 'trying', 'uploads/student-posts/a44abb64964af4180a4f56386e1198d6.png', 'image/png', '2026-12-21 20:14:34'),
(33, 58, 2313, 'trying', 'uploads/student-posts/e7a4ce48456912a87938dfc60ef18e91.png', 'image/png', '2026-12-21 20:14:34'),
(34, 58, 2313, 'trying', 'uploads/student-posts/c23ae23ce8178dd1a4f5d67113844486.png', 'image/png', '2026-12-21 20:14:34'),
(35, 58, 2313, 'trying', 'uploads/student-posts/5a6e9a6696eb04c48ce77dde17f1fff6.png', 'image/png', '2026-12-21 20:14:34'),
(36, 58, 2313, 'trying', 'uploads/student-posts/23c38158dd07177a22ce53f96937caae.png', 'image/png', '2026-12-21 20:14:34'),
(37, 58, 2313, 'trying', 'uploads/student-posts/b149417fc98fa633cd1eb1f78991e9f3.png', 'image/png', '2026-12-21 20:14:34'),
(38, 58, 2313, 'trying', 'uploads/student-posts/8f5d41ca83fb510610e0da23c16f83ff.png', 'image/png', '2026-12-21 20:14:34'),
(39, 58, 2313, 'trying', 'uploads/student-posts/0c6c98c26948a33ec36c0453db13a194.png', 'image/png', '2026-12-21 20:14:34'),
(40, 58, 2313, 'trying', 'uploads/student-posts/153b3f8c8965af25dc40eb27a69e89a1.png', 'image/png', '2026-12-21 20:14:34'),
(41, 58, 2313, 'trying', 'uploads/student-posts/31bea589e021af3eabf1b651c31768ac.png', 'image/png', '2026-12-21 20:14:34'),
(42, 58, 2313, 'trying', 'uploads/student-posts/91accfa782b09bc6775c2691a5a6e9cc.png', 'image/png', '2026-12-21 20:14:34'),
(43, 58, 2313, 'trying', 'uploads/student-posts/0338539703ddbcbc6a311dc863d9a64b.png', 'image/png', '2026-12-21 20:14:34'),
(44, 58, 2313, 'trying', 'uploads/student-posts/3a7ed0bfe6b0bf32882b4b0bb65330bc.png', 'image/png', '2026-12-21 20:14:34'),
(45, 58, 2313, 'trying', 'uploads/student-posts/3bb60a741e74dfdc7e6a15caabb1d674.png', 'image/png', '2026-12-21 20:14:34'),
(46, 58, 2313, 'trying', 'uploads/student-posts/6dea841cc7d82a1879fc477258a3c060.png', 'image/png', '2026-12-21 20:14:34'),
(47, 58, 2313, 'trying', 'uploads/student-posts/b88e5111927d5bbc89d98cd71e82b0a4.png', 'image/png', '2026-12-21 20:14:34'),
(48, 59, 2315, 'trying1', 'uploads/student-posts/84015945001894471b75332a0b898718.png', 'image/png', '2026-12-22 18:13:10'),
(49, 59, 2315, 'trying1', 'uploads/student-posts/be1c0cca29b644f7bb2cfa25f5535c5c.png', 'image/png', '2026-12-22 18:13:10'),
(50, 59, 2315, 'trying1', 'uploads/student-posts/7907da5ed8500d2d294255c6a4e3b8f3.png', 'image/png', '2026-12-22 18:13:10'),
(51, 59, 2314, 'tyring2', 'uploads/student-posts/9fbd171c1962e4ce6e6101f53f65743e.png', 'image/png', '2026-12-22 18:13:31'),
(52, 59, 2314, 'tyring2', 'uploads/student-posts/2304499482748883f8ab719c074438df.png', 'image/png', '2026-12-22 18:13:31'),
(53, 59, 2314, 'tyring2', 'uploads/student-posts/27af6ffef0163974a55d960dbe58ab6f.png', 'image/png', '2026-12-22 18:13:31'),
(54, 61, 2316, NULL, 'uploads/student-posts/58fb3b5e587e35c2feffb65ca05e86d8.png', 'image/png', '2026-12-24 02:17:01');

-- --------------------------------------------------------

--
-- Table structure for table `teacher_profiles`
--

CREATE TABLE `teacher_profiles` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `emergency_contact` varchar(100) DEFAULT NULL,
  `qualification` varchar(180) DEFAULT NULL,
  `specialization` varchar(180) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teacher_profiles`
--

INSERT INTO `teacher_profiles` (`id`, `user_id`, `gender`, `date_of_birth`, `address`, `emergency_contact`, `qualification`, `specialization`, `updated_at`) VALUES
(10, 58, 'Female', '1998-02-12', 'Swedro\r\nCO-1166-8447', '0248588390', 'Dilpoma', 'maths', '2026-12-21 20:05:23');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `contact` varchar(30) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('headmaster','admin','academic','teacher','accountant','store_keeper','media') NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `profile_image` varchar(255) DEFAULT NULL,
  `profile_completed` tinyint(1) NOT NULL DEFAULT 0,
  `staff_id` char(6) DEFAULT NULL,
  `must_change_password` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `contact`, `password`, `role`, `status`, `created_at`, `profile_image`, `profile_completed`, `staff_id`, `must_change_password`) VALUES
(1, 'Quansah Abbew Enoch', '4gsteelenterprise@gmail.com', '0241577555', '$2y$10$NyhDCE4VrdSowJB8oQaaHedP0dC1zgjaQSXAyy6hMAMr3w3kbgahW', 'headmaster', 'active', '2026-08-18 02:14:39', NULL, 0, NULL, 0),
(61, 'Josephine Nana Ama', 'charlesbaahhouse@gmail.com', '0241577555', '$2y$10$aFZyYNeqtEXrtK.7Z88.nuZbdmTm1AHPzYABHUsC/h0B4cAY7hL6y', 'teacher', 'active', '2026-12-24 02:11:34', 'uploads/profile/c36ed5e52dd111f249bd2ddbeef31afb.png', 1, '925776', 0),
(62, 'Joseephine Pokua Sarpong', 'sarpongjosephine28@gmail.com', '0241577555', '$2y$10$QnTdmxCVVrBy.0sP6wiNG.o2/5xohr2JajNdWmyFGPdVz/71vmtlW', 'teacher', 'active', '2026-12-24 02:21:42', 'uploads/profile/9ede6650ec5b04b9dd36b7aae11d83d8.png', 1, '475649', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `academic_assignments`
--
ALTER TABLE `academic_assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assignment_class_subject` (`class_id`,`subject_id`),
  ADD KEY `assignment_due_date` (`due_date`);

--
-- Indexes for table `academic_calendar`
--
ALTER TABLE `academic_calendar`
  ADD PRIMARY KEY (`id`),
  ADD KEY `calendar_dates` (`starts_on`,`ends_on`);

--
-- Indexes for table `academic_grading_scale`
--
ALTER TABLE `academic_grading_scale`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `grade` (`grade`);

--
-- Indexes for table `academic_report_card_folders`
--
ALTER TABLE `academic_report_card_folders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `report_folder_class` (`class_id`),
  ADD KEY `report_folder_created` (`created_at`);

--
-- Indexes for table `academic_years`
--
ALTER TABLE `academic_years`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `classes`
--
ALTER TABLE `classes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `class_name` (`class_name`),
  ADD KEY `idx_classes_teacher_id` (`teacher_id`);

--
-- Indexes for table `class_subjects`
--
ALTER TABLE `class_subjects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `class_subject_unique` (`class_id`,`subject_id`),
  ADD KEY `class_subject_teacher` (`teacher_id`);

--
-- Indexes for table `continuous_assessment_records`
--
ALTER TABLE `continuous_assessment_records`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_class_subject_period` (`student_id`,`class_id`,`subject_id`,`academic_year`,`term_name`);

--
-- Indexes for table `continuous_assessment_scores`
--
ALTER TABLE `continuous_assessment_scores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_class_subject` (`student_id`,`class_id`,`subject_id`);

--
-- Indexes for table `continuous_assessment_submissions`
--
ALTER TABLE `continuous_assessment_submissions`
  ADD PRIMARY KEY (`class_id`,`subject_id`,`academic_year`,`term_name`);

--
-- Indexes for table `continuous_assessment_submission_events`
--
ALTER TABLE `continuous_assessment_submission_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assessment_submission_activity` (`submitted_at`);

--
-- Indexes for table `dashboard_dismissed_activities`
--
ALTER TABLE `dashboard_dismissed_activities`
  ADD PRIMARY KEY (`activity_key`);

--
-- Indexes for table `email_messages`
--
ALTER TABLE `email_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `email_messages_parent_email` (`parent_email`);

--
-- Indexes for table `grades`
--
ALTER TABLE `grades`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `grade_range` (`minimum_percentage`,`maximum_percentage`);

--
-- Indexes for table `headmaster_report_submissions`
--
ALTER TABLE `headmaster_report_submissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `headmaster_report_class` (`class_id`),
  ADD KEY `headmaster_report_created` (`created_at`);

--
-- Indexes for table `hidden_payment_transactions`
--
ALTER TABLE `hidden_payment_transactions`
  ADD PRIMARY KEY (`transaction_key`);

--
-- Indexes for table `library_documents`
--
ALTER TABLE `library_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `library_status_created` (`status`,`created_at`),
  ADD KEY `library_creator_created` (`created_by_user_id`,`created_at`);

--
-- Indexes for table `lower_school_subjects`
--
ALTER TABLE `lower_school_subjects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `marks`
--
ALTER TABLE `marks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_exam_subject` (`examination_id`,`student_id`,`subject_id`);

--
-- Indexes for table `media_comments`
--
ALTER TABLE `media_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `media_comment_key` (`media_key`,`created_at`);

--
-- Indexes for table `media_engagements`
--
ALTER TABLE `media_engagements`
  ADD PRIMARY KEY (`media_path`);

--
-- Indexes for table `media_likes`
--
ALTER TABLE `media_likes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `media_like_visitor` (`media_key`,`visitor_token`),
  ADD KEY `media_like_key` (`media_key`);

--
-- Indexes for table `media_posts`
--
ALTER TABLE `media_posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `media_posts_created_at` (`created_at`);

--
-- Indexes for table `parents`
--
ALTER TABLE `parents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `email_2` (`email`);

--
-- Indexes for table `parent_report_cards`
--
ALTER TABLE `parent_report_cards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `parent_report_student` (`student_id`,`created_at`);

--
-- Indexes for table `parent_report_deliveries`
--
ALTER TABLE `parent_report_deliveries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `parent_report_delivery_period` (`student_id`,`title`,`academic_year`,`term_name`),
  ADD KEY `parent_report_delivery_student` (`student_id`,`delivered_at`);

--
-- Indexes for table `results`
--
ALTER TABLE `results`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `result_exam_student_subject` (`examination_id`,`student_id`,`subject_id`);

--
-- Indexes for table `school_activity_logs`
--
ALTER TABLE `school_activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `school_activity_occurred` (`occurred_at`),
  ADD KEY `school_activity_actor` (`actor_type`,`actor_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`setting_key`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admission_number` (`admission_number`),
  ADD UNIQUE KEY `admission_number_2` (`admission_number`),
  ADD KEY `fk_students_class` (`class_id`),
  ADD KEY `idx_created_by` (`created_by`);

--
-- Indexes for table `student_attendance_totals`
--
ALTER TABLE `student_attendance_totals`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_class_attendance_period` (`student_id`,`class_id`,`academic_year`,`term_name`),
  ADD KEY `attendance_period_class` (`class_id`,`academic_year`,`term_name`);

--
-- Indexes for table `student_birthday_notification_log`
--
ALTER TABLE `student_birthday_notification_log`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_student_birthday_recipient` (`student_id`,`birthday_year`,`channel`,`recipient_hash`),
  ADD KEY `idx_birthday_notification_status` (`birthday_year`,`status`);

--
-- Indexes for table `student_promotions`
--
ALTER TABLE `student_promotions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_class_promotion_period` (`student_id`,`class_id`,`academic_year`,`term_name`),
  ADD KEY `promotion_class` (`class_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `teacher_assignments`
--
ALTER TABLE `teacher_assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `teacher_assignment_scope` (`teacher_id`,`class_id`,`subject_id`,`is_active`),
  ADD KEY `teacher_assignment_history` (`teacher_id`,`start_date`,`end_date`);

--
-- Indexes for table `teacher_media_submissions`
--
ALTER TABLE `teacher_media_submissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `teacher_media_status_created` (`status`,`created_at`),
  ADD KEY `teacher_media_teacher_created` (`teacher_id`,`created_at`);

--
-- Indexes for table `teacher_posts`
--
ALTER TABLE `teacher_posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `teacher_posts_teacher` (`teacher_id`,`created_at`),
  ADD KEY `teacher_posts_student` (`student_id`,`created_at`);

--
-- Indexes for table `teacher_profiles`
--
ALTER TABLE `teacher_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `uq_users_staff_id` (`staff_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `academic_assignments`
--
ALTER TABLE `academic_assignments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `academic_calendar`
--
ALTER TABLE `academic_calendar`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `academic_grading_scale`
--
ALTER TABLE `academic_grading_scale`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `academic_report_card_folders`
--
ALTER TABLE `academic_report_card_folders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `academic_years`
--
ALTER TABLE `academic_years`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `classes`
--
ALTER TABLE `classes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `class_subjects`
--
ALTER TABLE `class_subjects`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1554;

--
-- AUTO_INCREMENT for table `continuous_assessment_records`
--
ALTER TABLE `continuous_assessment_records`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5845;

--
-- AUTO_INCREMENT for table `continuous_assessment_scores`
--
ALTER TABLE `continuous_assessment_scores`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `continuous_assessment_submission_events`
--
ALTER TABLE `continuous_assessment_submission_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT for table `email_messages`
--
ALTER TABLE `email_messages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=111;

--
-- AUTO_INCREMENT for table `grades`
--
ALTER TABLE `grades`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `headmaster_report_submissions`
--
ALTER TABLE `headmaster_report_submissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `library_documents`
--
ALTER TABLE `library_documents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `lower_school_subjects`
--
ALTER TABLE `lower_school_subjects`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=833;

--
-- AUTO_INCREMENT for table `marks`
--
ALTER TABLE `marks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `media_comments`
--
ALTER TABLE `media_comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `media_likes`
--
ALTER TABLE `media_likes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `media_posts`
--
ALTER TABLE `media_posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=189;

--
-- AUTO_INCREMENT for table `parents`
--
ALTER TABLE `parents`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `parent_report_cards`
--
ALTER TABLE `parent_report_cards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=198;

--
-- AUTO_INCREMENT for table `parent_report_deliveries`
--
ALTER TABLE `parent_report_deliveries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=95;

--
-- AUTO_INCREMENT for table `results`
--
ALTER TABLE `results`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `school_activity_logs`
--
ALTER TABLE `school_activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=185;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2317;

--
-- AUTO_INCREMENT for table `student_attendance_totals`
--
ALTER TABLE `student_attendance_totals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=421;

--
-- AUTO_INCREMENT for table `student_birthday_notification_log`
--
ALTER TABLE `student_birthday_notification_log`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `student_promotions`
--
ALTER TABLE `student_promotions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1723;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1908;

--
-- AUTO_INCREMENT for table `teacher_assignments`
--
ALTER TABLE `teacher_assignments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=110;

--
-- AUTO_INCREMENT for table `teacher_media_submissions`
--
ALTER TABLE `teacher_media_submissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `teacher_posts`
--
ALTER TABLE `teacher_posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `teacher_profiles`
--
ALTER TABLE `teacher_profiles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `classes`
--
ALTER TABLE `classes`
  ADD CONSTRAINT `fk_classes_teacher_id` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `fk_students_class` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
