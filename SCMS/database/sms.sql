-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Sep 05, 2025 at 03:57 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sms`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `present` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `classes`
--

CREATE TABLE `classes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `section` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

CREATE TABLE `enrollments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `class_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
-- Table structure for table `fees`
--

CREATE TABLE `fees` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(8,2) NOT NULL,
  `paid_on` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `role` varchar(255) NOT NULL,
  `order` int(11) NOT NULL DEFAULT 0,
  `icon` varchar(255) DEFAULT NULL,
  `roles` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `title`, `url`, `parent_id`, `role`, `order`, `icon`, `roles`, `created_at`, `updated_at`) VALUES
(1, 'Admin Dashboard', '/admin/dashboard', NULL, '', 0, NULL, 'admin', NULL, NULL),
(2, 'User Management', '/admin/users', 1, '', 0, '<i class=\"fas fa-users\"></i>', 'admin', NULL, NULL),
(3, 'Roles & Permissions', '/admin/roles', 1, '', 0, NULL, 'admin', NULL, NULL),
(4, 'Site Settings', '/admin/settings', 1, '', 0, NULL, 'admin', NULL, NULL),
(5, 'Reports & Analytics', '/admin/reports', 1, '', 0, NULL, 'admin', NULL, NULL),
(6, 'Security Settings', '/admin/security', 1, '', 0, NULL, 'admin', NULL, NULL),
(7, 'Notifications & Logs', '/admin/logs', 1, '', 0, NULL, 'admin', NULL, NULL),
(8, 'Statistics Cards', NULL, 1, '', 0, NULL, 'admin', NULL, NULL),
(9, 'Total Users', '/admin/statistics/users', 8, '', 0, NULL, 'admin', NULL, NULL),
(10, 'Active Teachers', '/admin/statistics/teachers', 8, '', 0, NULL, 'admin', NULL, NULL),
(11, 'Active Students', '/admin/statistics/students', 8, '', 0, NULL, 'admin', NULL, NULL),
(12, 'Parents Registered', '/admin/statistics/parents', 8, '', 0, NULL, 'admin', NULL, NULL),
(13, 'Graphs & Charts', NULL, 1, '', 0, NULL, 'admin', NULL, NULL),
(14, 'System Usage Analytics', '/admin/charts/usage', 13, '', 0, NULL, 'admin', NULL, NULL),
(15, 'User Growth Graph', '/admin/charts/growth', 13, '', 0, NULL, 'admin', NULL, NULL),
(16, 'Recent Activities', '/admin/activities', 1, '', 0, NULL, 'admin', NULL, NULL),
(17, 'Teacher Dashboard', '/teacher/dashboard', NULL, '', 0, NULL, 'teacher', NULL, NULL),
(18, 'Manage Students', '/teacher/students', 17, '', 0, NULL, 'teacher', NULL, NULL),
(19, 'Upload Materials', '/teacher/materials', 17, '', 0, NULL, 'teacher', NULL, NULL),
(20, 'Assignments & Submissions', '/teacher/assignments', 17, '', 0, NULL, 'teacher', NULL, NULL),
(21, 'Class Schedule', '/teacher/schedule', 17, '', 0, NULL, 'teacher', NULL, NULL),
(22, 'Settings', '/teacher/settings', 17, '', 0, NULL, 'teacher', NULL, NULL),
(23, 'Statistics Cards', NULL, 17, '', 0, NULL, 'teacher', NULL, NULL),
(24, 'Total Students', '/teacher/statistics/students', 23, '', 0, NULL, 'teacher', NULL, NULL),
(25, 'Active Classes', '/teacher/statistics/classes', 23, '', 0, NULL, 'teacher', NULL, NULL),
(26, 'Pending Assignments', '/teacher/statistics/pending', 23, '', 0, NULL, 'teacher', NULL, NULL),
(27, 'Charts', NULL, 17, '', 0, NULL, 'teacher', NULL, NULL),
(28, 'Student Performance Graph', '/teacher/charts/performance', 27, '', 0, NULL, 'teacher', NULL, NULL),
(29, 'Attendance Pie Chart', '/teacher/charts/attendance', 27, '', 0, NULL, 'teacher', NULL, NULL),
(30, 'Recent Activities', '/teacher/activities', 17, '', 0, NULL, 'teacher', NULL, NULL),
(31, 'Student Dashboard', '/student/dashboard', NULL, '', 0, NULL, 'student', NULL, NULL),
(32, 'My Courses / Classes', '/student/courses', 31, '', 0, NULL, 'student', NULL, NULL),
(33, 'Assignments & Submissions', '/student/assignments', 31, '', 0, NULL, 'student', NULL, NULL),
(34, 'Results & Progress', '/student/results', 31, '', 0, NULL, 'student', NULL, NULL),
(35, 'Attendance', '/student/attendance', 31, '', 0, NULL, 'student', NULL, NULL),
(36, 'Settings', '/student/settings', 31, '', 0, NULL, 'student', NULL, NULL),
(37, 'Statistics Cards', NULL, 31, '', 0, NULL, 'student', NULL, NULL),
(38, 'Total Subjects Enrolled', '/student/statistics/subjects', 37, '', 0, NULL, 'student', NULL, NULL),
(39, 'Assignments Pending', '/student/statistics/pending', 37, '', 0, NULL, 'student', NULL, NULL),
(40, 'Exams Upcoming', '/student/statistics/exams', 37, '', 0, NULL, 'student', NULL, NULL),
(41, 'Charts', NULL, 31, '', 0, NULL, 'student', NULL, NULL),
(42, 'Performance Trend', '/student/charts/performance', 41, '', 0, NULL, 'student', NULL, NULL),
(43, 'Attendance Record', '/student/charts/attendance', 41, '', 0, NULL, 'student', NULL, NULL),
(44, 'Recent Updates', '/student/updates', 31, '', 0, NULL, 'student', NULL, NULL),
(45, 'Parent Dashboard', '/parent/dashboard', NULL, '', 0, NULL, 'parent', NULL, NULL),
(46, 'Children’s Progress Reports', '/parent/progress', 45, '', 0, NULL, 'parent', NULL, NULL),
(47, 'Attendance Records', '/parent/attendance', 45, '', 0, NULL, 'parent', NULL, NULL),
(48, 'Fee Payments & History', '/parent/fees', 45, '', 0, NULL, 'parent', NULL, NULL),
(49, 'Communication with Teachers', '/parent/communication', 45, '', 0, NULL, 'parent', NULL, NULL),
(50, 'Settings', '/parent/settings', 45, '', 0, NULL, 'parent', NULL, NULL),
(51, 'Statistics Cards', NULL, 45, '', 0, NULL, 'parent', NULL, NULL),
(52, 'Children Enrolled', '/parent/statistics/children', 51, '', 0, NULL, 'parent', NULL, NULL),
(53, 'Pending Fees', '/parent/statistics/fees', 51, '', 0, NULL, 'parent', NULL, NULL),
(54, 'Attendance Summary', '/parent/statistics/attendance', 51, '', 0, NULL, 'parent', NULL, NULL),
(55, 'Charts', NULL, 45, '', 0, NULL, 'parent', NULL, NULL),
(56, 'Child’s Performance Graph', '/parent/charts/performance', 55, '', 0, NULL, 'parent', NULL, NULL),
(57, 'Attendance Overview', '/parent/charts/attendance', 55, '', 0, NULL, 'parent', NULL, NULL),
(58, 'Recent Activities', '/parent/activities', 45, '', 0, NULL, 'parent', NULL, NULL);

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
(4, '2025_08_17_162610_create_teachers_table', 1),
(5, '2025_08_17_162808_create_classes_table', 1),
(6, '2025_08_17_162937_create_subjects_table', 1),
(7, '2025_08_17_164530_create_students_table', 1),
(8, '2025_08_17_165242_create_enrollments_table', 1),
(9, '2025_08_17_165630_create_results_table', 1),
(10, '2025_08_17_165824_create_attendance_table', 1),
(11, '2025_08_17_165955_create_fees_table', 1),
(12, '2025_08_17_190220_create_admins_table', 1),
(13, '2025_09_03_180119_create_menus_table', 1),
(14, '2025_09_03_193634_add_role_to_users_table', 2),
(15, '2025_09_04_155823_add_role_and_order_to_menus_table', 3);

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
-- Table structure for table `results`
--

CREATE TABLE `results` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `subject_id` bigint(20) UNSIGNED NOT NULL,
  `marks` int(11) NOT NULL,
  `grade` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `stud_name` varchar(255) NOT NULL,
  `stud_email` varchar(255) NOT NULL,
  `stud_phone` varchar(255) DEFAULT NULL,
  `stud_dob` date DEFAULT NULL,
  `stud_address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `teacher_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `teachers`
--

CREATE TABLE `teachers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `specialization` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','teacher','student','parent') NOT NULL DEFAULT 'student',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Emmanuel Rohan DVM', 'rkoelpin@example.org', '2025-09-03 14:14:33', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'admin', '1p5gSMpqqD', '2025-09-03 14:14:33', '2025-09-03 14:14:33'),
(2, 'Lavina Satterfield PhD', 'pete.murphy@example.com', '2025-09-03 14:14:33', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'admin', 'ub15q67uA8', '2025-09-03 14:14:33', '2025-09-03 14:14:33'),
(3, 'Mr. Ahmed Grimes', 'davon.mckenzie@example.org', '2025-09-03 14:14:33', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'admin', 'Vq92pyY4GB', '2025-09-03 14:14:33', '2025-09-03 14:14:33'),
(4, 'Coleman O\'Conner', 'barrows.oleta@example.com', '2025-09-03 14:14:33', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'teacher', '8oECJl1Zz5', '2025-09-03 14:14:33', '2025-09-03 14:14:33'),
(5, 'Xavier Nader', 'jones.nyasia@example.com', '2025-09-03 14:14:33', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'teacher', 'zVp4VlH7nN', '2025-09-03 14:14:33', '2025-09-03 14:14:33'),
(6, 'Mr. Harry Grady', 'annamarie.shanahan@example.net', '2025-09-03 14:14:33', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'teacher', '5Q6mVUzJHn', '2025-09-03 14:14:33', '2025-09-03 14:14:33'),
(7, 'Kacey Strosin V', 'roscoe41@example.net', '2025-09-03 14:14:33', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'teacher', '9u19936bhp', '2025-09-03 14:14:33', '2025-09-03 14:14:33'),
(8, 'Nathaniel Davis', 'rolando.zemlak@example.org', '2025-09-03 14:14:33', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'teacher', 'tGSraP9fgx', '2025-09-03 14:14:33', '2025-09-03 14:14:33'),
(9, 'Guido Kozey', 'kuhlman.wilmer@example.com', '2025-09-03 14:14:33', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'teacher', 'bPPkcdJ0sX', '2025-09-03 14:14:33', '2025-09-03 14:14:33'),
(10, 'Genoveva Kling', 'yleuschke@example.net', '2025-09-03 14:14:33', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'teacher', 'ueD12nTbQE', '2025-09-03 14:14:33', '2025-09-03 14:14:33'),
(11, 'Doug Parker', 'bauch.saul@example.org', '2025-09-03 14:14:33', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'teacher', '9rcKCFW3dP', '2025-09-03 14:14:33', '2025-09-03 14:14:33'),
(12, 'Micheal Bogisich', 'ohyatt@example.org', '2025-09-03 14:14:33', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'teacher', 'RNSD2xkg38', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(13, 'Ova Mann', 'freida19@example.com', '2025-09-03 14:14:33', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'teacher', 'IkoEoN8kMe', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(14, 'Albin Boehm', 'macie.wintheiser@example.org', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'wfmHCUYoUl', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(15, 'Miss Marjorie Heller', 'derick.monahan@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', '0g53xt3lmo', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(16, 'Clovis Schumm', 'eldridge.conroy@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'ZtoIY1XTTa', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(17, 'Prof. Constantin Durgan', 'streich.kendra@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'QSE7Gb4HDm', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(18, 'Wyatt Steuber', 'littel.hellen@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'AZdkS1M6rc', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(19, 'Roslyn Yundt', 'sabrina37@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'xFD8qKiegb', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(20, 'Howell Bergstrom', 'vonrueden.dawn@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'E6sdZDwNLd', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(21, 'Pete Marvin', 'toney36@example.org', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', '3uAZfP6nJV', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(22, 'Patrick Kozey', 'gusikowski.maryse@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'r5c27Ihzy9', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(23, 'Prof. Elfrieda Considine PhD', 'weissnat.kamren@example.org', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'Xq9EPBQErs', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(24, 'Minnie Kihn', 'jhoppe@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'brhhj9KExR', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(25, 'Alexane Lindgren', 'xhomenick@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'eqy0cOVsa2', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(26, 'Micheal Armstrong', 'rahsaan24@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'M4U5YXsU3v', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(27, 'Durward Mertz', 'raphael51@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'dpGVD1wlpm', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(28, 'Dr. Gerard Doyle II', 'kaia86@example.org', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'faRYjBms3q', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(29, 'Sabrina Funk', 'amie86@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'qjCp7kQRSB', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(30, 'Herminia Stokes', 'magnolia81@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'BK0fFGDVPd', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(31, 'Rosendo Bergnaum', 'shanahan.armand@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', '8b4lkO7lQH', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(32, 'Percy Koss', 'corkery.jimmie@example.org', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'Ukx1lcQFr1', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(33, 'Mr. Jeramie Schaefer DVM', 'johnston.zelda@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'zTsjG04sRz', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(34, 'Cordie Krajcik', 'chloe22@example.org', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', '9KmGhlM7do', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(35, 'Mariane Feest', 'nicolette08@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'dRvD5AnSMY', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(36, 'Cydney O\'Keefe', 'ike.funk@example.org', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'mBjmTnHHhU', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(37, 'Mr. Murl Gerlach DDS', 'grace.walsh@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'u00DX50QZV', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(38, 'Carmella Kessler II', 'kutch.whitney@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'kW3KK7Zgdm', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(39, 'Milo Grant', 'darrion98@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'rCemTi5roV', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(40, 'Willa Heaney MD', 'jkuphal@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'zqyyLpNEIl', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(41, 'Jonathan Jones', 'margaret62@example.org', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'nDRXC2wkwE', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(42, 'Hector Little', 'casimer.lakin@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'S9SHf6dm0K', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(43, 'Dr. Jessyca Legros', 'reva32@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'NRBEGHxeqL', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(44, 'Bruce Pfeffer', 'kayla04@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'l6yw1uUFSC', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(45, 'Jensen Predovic', 'ken.romaguera@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'xrd6HQrH33', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(46, 'Derek Pacocha', 'cquigley@example.org', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'vq2RGVjIaE', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(47, 'Jonatan Osinski', 'altenwerth.alexandra@example.org', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'IBAnvsKMOm', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(48, 'Ignatius Bernhard', 'qfarrell@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'Cj1Xy0VV3o', '2025-09-03 14:14:34', '2025-09-03 14:14:34'),
(49, 'Letha Barton', 'uconsidine@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'btIeiXZU36', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(50, 'Kaden Graham', 'rlindgren@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'dtRpGKWmhN', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(51, 'Grover Collier', 'stanton.asa@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'RrTbIeHZsu', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(52, 'Dr. Tillman Hodkiewicz DDS', 'barbara.stanton@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'EMAOhr5FX4', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(53, 'Miss Lupe Bergstrom DDS', 'olockman@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'CXwqOA1mLT', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(54, 'Mrs. Caitlyn Reilly', 'tavares84@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'A77zOO2jzy', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(55, 'Jaylon Koss', 'tschinner@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'Wou3aFUhVm', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(56, 'Dasia Waelchi', 'connor.pfannerstill@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'rCEAoucWNG', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(57, 'Curt Graham', 'ywolff@example.org', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'RVDyAL0w8P', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(58, 'Mr. Boris Sawayn', 'sylvester.ferry@example.org', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'dSkoWpGit3', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(59, 'Trey Quitzon', 'mosciski.dejon@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'C6gBk4wlhZ', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(60, 'Mr. Abdullah Blanda', 'larue36@example.org', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'vPFGLwvMUg', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(61, 'Emely Johnson', 'marisa.wyman@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'Aq7nqdxWoZ', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(62, 'Brook Lakin', 'cdouglas@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'F8v1XFHU1W', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(63, 'Mrs. Kirsten Borer III', 'deckow.sydni@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'dqO3O70n7o', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(64, 'Dr. Pierre Welch', 'shanie.white@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'a94KYb42ZY', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(65, 'Fernando VonRueden', 'yvette.towne@example.org', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'dJDAgYNJwz', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(66, 'Anna Reichel DDS', 'jacobi.jordan@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'ufgTFUSiHg', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(67, 'Dr. Kailee Parker IV', 'ferry.lexie@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'o6H2QNhgs7', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(68, 'Jaleel Miller', 'vbrakus@example.org', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'WM8Vrx1btS', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(69, 'Wanda Gleichner', 'heaney.hank@example.com', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'wBdmdEabVX', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(70, 'Jasper Streich', 'donald50@example.net', '2025-09-03 14:14:34', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'parent', 'HLOZ6m2UsT', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(71, 'Brandy Keeling I', 'pkutch@example.org', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'moJclDC2jF', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(72, 'Reanna Abshire', 'annamarie88@example.org', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'O2Y4YVitxz', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(73, 'Geoffrey Hill', 'rgreenholt@example.net', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'A3RulylItl', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(74, 'Ricardo Schimmel DVM', 'reichel.willow@example.net', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'RRZoEVLZvl', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(75, 'Ian Macejkovic', 'conn.lisette@example.com', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', '9hmyggZb1C', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(76, 'Donny Ritchie', 'xdonnelly@example.org', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'UqGVWbwtDn', '2025-09-03 14:14:35', '2025-09-03 14:14:35'),
(77, 'Mohammad Stiedemann', 'ward.jeromy@example.com', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'o2WGlRKfgF', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(78, 'Fern Cormier', 'walter.boris@example.org', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'tVVCh0ljqO', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(79, 'Prof. Aylin Lang', 'corene74@example.org', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'ulLU3idn1s', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(80, 'Prof. Freeda Dare DVM', 'dana32@example.net', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'uvuhCvLuim', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(81, 'Allison Bailey DVM', 'aliyah.luettgen@example.com', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', '8dJMj2gmUk', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(82, 'Dr. Fredy Zemlak I', 'kherman@example.org', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'JP4XkcO5kd', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(83, 'Jayde Botsford MD', 'elittle@example.net', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'UqMJTfd86f', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(84, 'Kaylah Schoen', 'jpurdy@example.net', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'HBSUtubGmS', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(85, 'Alf Kemmer DDS', 'green.reina@example.org', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'qnLN9SemiB', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(86, 'Bonnie Gaylord', 'raina08@example.net', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'QuhFICAjnw', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(87, 'Dr. Ezekiel Wisozk PhD', 'rylan75@example.net', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'oYwqbiHWhB', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(88, 'Ms. Dortha Kulas Sr.', 'jhickle@example.org', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'euhb5zPWJC', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(89, 'Prof. Loyal Koelpin Sr.', 'brown37@example.net', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'FmQqn1MHkJ', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(90, 'Alicia O\'Kon DDS', 'zfranecki@example.com', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', '3QM8FL2DH9', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(91, 'Cristal Johnson', 'eosinski@example.com', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'xtTs0cdEhG', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(92, 'Kiel Haley', 'dan58@example.net', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'GY1Etf1EzS', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(93, 'Quentin Towne Sr.', 'wuckert.camren@example.org', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'D8OV37Gfs3', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(94, 'Tommie Murphy', 'abner50@example.net', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'S4Qm41GWDF', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(95, 'Adelia Gaylord', 'emilia.gerhold@example.net', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'BfwAQjH1n6', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(96, 'Prof. Ursula Reichel', 'sydnie.herzog@example.com', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'AT5U25tPXZ', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(97, 'Toby Kihn', 'elsie73@example.net', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'y1Ofsi2l79', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(98, 'Prof. Kaycee Bahringer PhD', 'tamara81@example.com', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'Gcnlyf1LHJ', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(99, 'Miss Elenor Rutherford', 'rex.balistreri@example.net', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'lP4cpD1v9m', '2025-09-03 14:14:36', '2025-09-03 14:14:36'),
(100, 'Dr. Monica Langosh', 'jaquan58@example.com', '2025-09-03 14:14:35', '$2y$12$Odf9218WucsWthmaymy9PeeQ3ZDzWG1zdZ3Sy4zg0w3RN7qFEg0/y', 'student', 'GRnWZ29C5c', '2025-09-03 14:14:36', '2025-09-03 14:14:36');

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
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attendance_student_id_foreign` (`student_id`);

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
-- Indexes for table `classes`
--
ALTER TABLE `classes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `enrollments_student_id_foreign` (`student_id`),
  ADD KEY `enrollments_class_id_foreign` (`class_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `fees`
--
ALTER TABLE `fees`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fees_student_id_foreign` (`student_id`);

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
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menus_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `results`
--
ALTER TABLE `results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `results_student_id_foreign` (`student_id`),
  ADD KEY `results_subject_id_foreign` (`subject_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `students_stud_email_unique` (`stud_email`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subjects_teacher_id_foreign` (`teacher_id`);

--
-- Indexes for table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `teachers_email_unique` (`email`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `classes`
--
ALTER TABLE `classes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `enrollments`
--
ALTER TABLE `enrollments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fees`
--
ALTER TABLE `fees`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `results`
--
ALTER TABLE `results`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `teachers`
--
ALTER TABLE `teachers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `attendance_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD CONSTRAINT `enrollments_class_id_foreign` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `enrollments_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `fees`
--
ALTER TABLE `fees`
  ADD CONSTRAINT `fees_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menus`
--
ALTER TABLE `menus`
  ADD CONSTRAINT `menus_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `results`
--
ALTER TABLE `results`
  ADD CONSTRAINT `results_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `results_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `subjects`
--
ALTER TABLE `subjects`
  ADD CONSTRAINT `subjects_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
