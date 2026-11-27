-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Sep 24, 2026 at 04:37 AM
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
-- Database: `dermaapp`
--

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `label` varchar(255) NOT NULL DEFAULT 'Home',
  `recipient_name` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `address_line` text NOT NULL,
  `city` varchar(255) NOT NULL,
  `province` varchar(255) NOT NULL,
  `postal_code` varchar(255) NOT NULL,
  `country` varchar(255) NOT NULL DEFAULT 'Philippines',
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `addresses`
--

INSERT INTO `addresses` (`id`, `user_id`, `label`, `recipient_name`, `phone`, `address_line`, `city`, `province`, `postal_code`, `country`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 3, 'Home', 'Karen Angela Carullo', '0991 379 6477', 'Blk 14 Lot 25 Cyberville, Sabang', 'Dasma', 'Cavite', '4103', 'Philippines', 1, '2026-09-23 01:36:05', '2026-09-23 01:36:05');

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `appointment_number` varchar(255) NOT NULL,
  `patient_id` bigint(20) UNSIGNED NOT NULL,
  `service_id` bigint(20) UNSIGNED NOT NULL,
  `clinic_id` bigint(20) UNSIGNED NOT NULL,
  `dermatologist_id` bigint(20) UNSIGNED DEFAULT NULL,
  `consultation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `duration_minutes` int(11) NOT NULL DEFAULT 30,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `rating` tinyint(4) DEFAULT NULL,
  `review` text DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `service_price` decimal(10,2) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `downpayment_amount` decimal(10,2) DEFAULT NULL,
  `amount_paid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `payment_status` varchar(255) NOT NULL DEFAULT 'unpaid',
  `payment_method` varchar(255) DEFAULT NULL,
  `payment_reference` varchar(255) DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `patient_notes` text DEFAULT NULL,
  `clinic_notes` text DEFAULT NULL,
  `cancellation_reason` text DEFAULT NULL,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `cancelled_by` bigint(20) UNSIGNED DEFAULT NULL,
  `started_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_name` varchar(255) DEFAULT NULL,
  `user_email` varchar(255) DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `action_category` varchar(255) NOT NULL,
  `auditable_type` varchar(255) DEFAULT NULL,
  `auditable_id` bigint(20) UNSIGNED DEFAULT NULL,
  `auditable_name` varchar(255) DEFAULT NULL,
  `old_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`old_values`)),
  `new_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`new_values`)),
  `description` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `method` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `tenant_id`, `user_id`, `user_name`, `user_email`, `action`, `action_category`, `auditable_type`, `auditable_id`, `auditable_name`, `old_values`, `new_values`, `description`, `ip_address`, `user_agent`, `method`, `url`, `metadata`, `created_at`, `updated_at`) VALUES
(1, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 1, 'Vacation Leave', NULL, '{\"name\":\"Vacation Leave\",\"code\":\"VL\",\"description\":\"Paid time off for personal rest, travel, or recreation.\",\"default_days_per_year\":\"15.00\",\"is_paid\":true,\"is_carry_over\":true,\"max_carry_over_days\":\"5.00\",\"requires_document\":false,\"tenant_id\":1,\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":1}', 'Vacation Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(2, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 2, 'Sick Leave', NULL, '{\"name\":\"Sick Leave\",\"code\":\"SL\",\"description\":\"Paid leave for illness or medical appointments.\",\"default_days_per_year\":\"15.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":true,\"tenant_id\":1,\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":2}', 'Sick Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(3, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 3, 'Emergency Leave', NULL, '{\"name\":\"Emergency Leave\",\"code\":\"EL\",\"description\":\"Leave for unforeseen personal or family emergencies.\",\"default_days_per_year\":\"3.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":false,\"tenant_id\":1,\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":3}', 'Emergency Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(4, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 4, 'Bereavement Leave', NULL, '{\"name\":\"Bereavement Leave\",\"code\":\"BL\",\"description\":\"Leave granted upon the death of an immediate family member.\",\"default_days_per_year\":\"5.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":true,\"tenant_id\":1,\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":4}', 'Bereavement Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(5, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 5, 'Service Incentive Leave', NULL, '{\"name\":\"Service Incentive Leave\",\"code\":\"SIL\",\"description\":\"Mandated under Art. 95 of the Labor Code. 5 days paid leave after 1 year of service.\",\"default_days_per_year\":\"5.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":false,\"tenant_id\":1,\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":5}', 'Service Incentive Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(6, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 6, 'Maternity Leave', NULL, '{\"name\":\"Maternity Leave\",\"code\":\"ML\",\"description\":\"RA 11210 (Expanded Maternity Leave Law). 105 days for live childbirth.\",\"default_days_per_year\":\"105.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":true,\"tenant_id\":1,\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":6}', 'Maternity Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(7, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 7, 'Paternity Leave', NULL, '{\"name\":\"Paternity Leave\",\"code\":\"PL\",\"description\":\"RA 8187 (Paternity Leave Act). 7 days paid leave for married male employees.\",\"default_days_per_year\":\"7.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":true,\"tenant_id\":1,\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":7}', 'Paternity Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(8, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 8, 'Solo Parent Leave', NULL, '{\"name\":\"Solo Parent Leave\",\"code\":\"SPL\",\"description\":\"RA 8972 (Solo Parents Welfare Act). 7 working days per year for solo parents.\",\"default_days_per_year\":\"7.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":true,\"tenant_id\":1,\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":8}', 'Solo Parent Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(9, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 9, 'VAWC Leave', NULL, '{\"name\":\"VAWC Leave\",\"code\":\"VAWC\",\"description\":\"RA 9262 (Anti-VAWC Act). 10 days paid leave for women victims of violence.\",\"default_days_per_year\":\"10.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":true,\"tenant_id\":1,\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":9}', 'VAWC Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(10, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 10, 'Special Leave for Women', NULL, '{\"name\":\"Special Leave for Women\",\"code\":\"SLW\",\"description\":\"RA 9710 (Magna Carta of Women). Up to 60 days for gynecological surgery.\",\"default_days_per_year\":\"60.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":true,\"tenant_id\":1,\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":10}', 'Special Leave for Women was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(11, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrDepartment', 4, 'Clinical Services', NULL, '{\"tenant_id\":1,\"name\":\"Clinical Services\",\"code\":\"CLINICAL\",\"description\":\"Dermatology consultations, treatments, and patient care\",\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":4}', 'Clinical Services was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(12, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 9, 'Dermatologist', NULL, '{\"tenant_id\":1,\"department_id\":4,\"title\":\"Dermatologist\",\"code\":\"DERM\",\"description\":\"Licensed dermatologist providing consultations and treatments\",\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":9}', 'Dermatologist was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(13, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 10, 'Clinic Nurse', NULL, '{\"tenant_id\":1,\"department_id\":4,\"title\":\"Clinic Nurse\",\"code\":\"NURSE\",\"description\":\"Assists dermatologists and provides patient care\",\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":10}', 'Clinic Nurse was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(14, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 11, 'Medical Technologist', NULL, '{\"tenant_id\":1,\"department_id\":4,\"title\":\"Medical Technologist\",\"code\":\"MEDTECH\",\"description\":\"Performs laboratory and diagnostic procedures\",\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":11}', 'Medical Technologist was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(15, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrDepartment', 5, 'Administration', NULL, '{\"tenant_id\":1,\"name\":\"Administration\",\"code\":\"ADMIN\",\"description\":\"Clinic management, operations, and administration\",\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":5}', 'Administration was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(16, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 12, 'Branch Manager', NULL, '{\"tenant_id\":1,\"department_id\":5,\"title\":\"Branch Manager\",\"code\":\"CMGR\",\"description\":\"Oversees day-to-day clinic operations\",\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":12}', 'Branch Manager was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(17, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 13, 'Receptionist', NULL, '{\"tenant_id\":1,\"department_id\":5,\"title\":\"Receptionist\",\"code\":\"RECEP\",\"description\":\"Front desk, appointment scheduling, and patient intake\",\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":13}', 'Receptionist was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(18, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 14, 'Administrative Assistant', NULL, '{\"tenant_id\":1,\"department_id\":5,\"title\":\"Administrative Assistant\",\"code\":\"ASST\",\"description\":\"General administrative and clerical support\",\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":14}', 'Administrative Assistant was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(19, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrDepartment', 6, 'Finance', NULL, '{\"tenant_id\":1,\"name\":\"Finance\",\"code\":\"FIN\",\"description\":\"Billing, payments, and financial operations\",\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":6}', 'Finance was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(20, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 15, 'Billing Officer', NULL, '{\"tenant_id\":1,\"department_id\":6,\"title\":\"Billing Officer\",\"code\":\"BILL\",\"description\":\"Manages patient billing and insurance claims\",\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":15}', 'Billing Officer was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(21, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 16, 'Cashier', NULL, '{\"tenant_id\":1,\"department_id\":6,\"title\":\"Cashier\",\"code\":\"CASH\",\"description\":\"Processes payments and handles cash transactions\",\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":16}', 'Cashier was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(22, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 17, 'Receptionist', NULL, '{\"title\":\"Receptionist\",\"code\":\"RCPT\",\"description\":\"Handles patient check-in, appointment scheduling, and front-desk inquiries.\",\"salary_grade\":\"D\",\"tenant_id\":1,\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":17}', 'Receptionist was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(23, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 18, 'Aesthetician', NULL, '{\"title\":\"Aesthetician\",\"code\":\"ESTH\",\"description\":\"Performs non-invasive skin treatments such as facials, peels, and laser procedures.\",\"salary_grade\":\"C\",\"tenant_id\":1,\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":18}', 'Aesthetician was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(24, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 19, 'Medical Assistant', NULL, '{\"title\":\"Medical Assistant\",\"code\":\"MA\",\"description\":\"Supports clinical staff with patient intake, vitals, and record-keeping.\",\"salary_grade\":\"D\",\"tenant_id\":1,\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":19}', 'Medical Assistant was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(25, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 20, 'Pharmacist', NULL, '{\"title\":\"Pharmacist\",\"code\":\"PHRM\",\"description\":\"Manages in-clinic dispensary, medication inventory, and patient counseling.\",\"salary_grade\":\"B\",\"tenant_id\":1,\"is_active\":true,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":20}', 'Pharmacist was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(26, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 1, 'Basic Salary', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"Basic Salary\",\"code\":\"BASIC\",\"type\":\"earning\",\"category\":\"basic\",\"is_taxable\":true,\"is_mandatory\":true,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":1,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":1}', 'Basic Salary was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(27, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 2, 'Overtime Pay', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"Overtime Pay\",\"code\":\"OT_PAY\",\"type\":\"earning\",\"category\":\"allowance\",\"is_taxable\":true,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":2,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":2}', 'Overtime Pay was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(28, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 3, 'Holiday Pay', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"Holiday Pay\",\"code\":\"HOL_PAY\",\"type\":\"earning\",\"category\":\"allowance\",\"is_taxable\":true,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":3,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":3}', 'Holiday Pay was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(29, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 4, 'Night Differential', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"Night Differential\",\"code\":\"NIGHT_DIFF\",\"type\":\"earning\",\"category\":\"allowance\",\"is_taxable\":true,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":4,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":4}', 'Night Differential was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(30, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 5, 'Transportation Allowance', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"Transportation Allowance\",\"code\":\"TRANSPO\",\"type\":\"earning\",\"category\":\"allowance\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":5,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":5}', 'Transportation Allowance was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(31, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 6, 'Meal Allowance', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"Meal Allowance\",\"code\":\"MEAL\",\"type\":\"earning\",\"category\":\"allowance\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":6,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":6}', 'Meal Allowance was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(32, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 7, 'Rice Subsidy', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"Rice Subsidy\",\"code\":\"RICE\",\"type\":\"earning\",\"category\":\"allowance\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":7,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":7}', 'Rice Subsidy was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(33, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 8, 'Clothing Allowance', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"Clothing Allowance\",\"code\":\"CLOTHING\",\"type\":\"earning\",\"category\":\"allowance\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":8,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":8}', 'Clothing Allowance was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(34, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 9, '13th Month Pay', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"13th Month Pay\",\"code\":\"13TH_MONTH\",\"type\":\"earning\",\"category\":\"bonus\",\"is_taxable\":false,\"is_mandatory\":true,\"apply_frequency\":\"yearly\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":9,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":9}', '13th Month Pay was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(35, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 10, 'SSS Contribution', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"SSS Contribution\",\"code\":\"SSS\",\"type\":\"deduction\",\"category\":\"government\",\"is_taxable\":false,\"is_mandatory\":true,\"apply_frequency\":\"second_cutoff\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":20,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":10}', 'SSS Contribution was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(36, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 11, 'PhilHealth Contribution', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"PhilHealth Contribution\",\"code\":\"PHILHEALTH\",\"type\":\"deduction\",\"category\":\"government\",\"is_taxable\":false,\"is_mandatory\":true,\"apply_frequency\":\"every_run\",\"computation_type\":\"percentage\",\"default_amount\":\"0.00\",\"sort_order\":21,\"percentage_base\":\"basic_salary\",\"percentage_value\":\"0.0250\",\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":11}', 'PhilHealth Contribution was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(37, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 12, 'Pag-IBIG Contribution', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"Pag-IBIG Contribution\",\"code\":\"PAGIBIG\",\"type\":\"deduction\",\"category\":\"government\",\"is_taxable\":false,\"is_mandatory\":true,\"apply_frequency\":\"second_cutoff\",\"computation_type\":\"fixed\",\"default_amount\":\"200.00\",\"sort_order\":22,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":12}', 'Pag-IBIG Contribution was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(38, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 13, 'Withholding Tax', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"Withholding Tax\",\"code\":\"TAX\",\"type\":\"deduction\",\"category\":\"tax\",\"is_taxable\":false,\"is_mandatory\":true,\"apply_frequency\":\"second_cutoff\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":23,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":13}', 'Withholding Tax was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(39, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 14, 'SSS Loan', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"SSS Loan\",\"code\":\"SSS_LOAN\",\"type\":\"deduction\",\"category\":\"loan\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":30,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":14}', 'SSS Loan was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(40, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 15, 'Pag-IBIG Loan', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"Pag-IBIG Loan\",\"code\":\"PAGIBIG_LOAN\",\"type\":\"deduction\",\"category\":\"loan\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":31,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":15}', 'Pag-IBIG Loan was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(41, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 16, 'Company Loan', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"Company Loan\",\"code\":\"CO_LOAN\",\"type\":\"deduction\",\"category\":\"loan\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":32,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":16}', 'Company Loan was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(42, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 17, 'Cash Advance', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"Cash Advance\",\"code\":\"CASH_ADV\",\"type\":\"deduction\",\"category\":\"other\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":33,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":17}', 'Cash Advance was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(43, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 18, 'Late / Undertime Deduction', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"Late \\/ Undertime Deduction\",\"code\":\"LATE_UT\",\"type\":\"deduction\",\"category\":\"attendance\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":34,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":18}', 'Late / Undertime Deduction was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(44, NULL, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 19, 'Absent Deduction', NULL, '{\"tenant_id\":1,\"is_active\":true,\"name\":\"Absent Deduction\",\"code\":\"ABSENT\",\"type\":\"deduction\",\"category\":\"attendance\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":35,\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":19}', 'Absent Deduction was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(45, 1, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrEmployee', 1, 'HrEmployee #1', NULL, '{\"tenant_id\":1,\"user_id\":2,\"employment_type\":\"full_time\",\"employment_status\":\"active\",\"date_hired\":\"2026-09-08T16:00:00.000000Z\",\"basic_salary\":\"0.00\",\"pay_frequency\":\"semi_monthly\",\"employee_number\":\"EMP-2026-0001\",\"updated_at\":\"2026-09-09T06:47:49.000000Z\",\"created_at\":\"2026-09-09T06:47:49.000000Z\",\"id\":1}', 'HrEmployee #1 was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(46, 1, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'system', 'App\\Models\\ScmSupplier', 1, 'MediCare Derma Distributors, Inc.', NULL, '{\"name\":\"MediCare Derma Distributors, Inc.\",\"contact_person\":\"Ma. Angela R. Fernandez (Key Account Manager)\",\"email\":\"angela.fernandez@medicarederma.ph\",\"phone\":\"09178234561\",\"address\":\"Unit 12B, Cavite Business Park, Governor\'s Drive, Dasmari\\u00f1as, Cavite, 4114\",\"payment_terms\":\"Net 30\",\"lead_time_days\":7,\"tenant_id\":1,\"code\":\"SUP-001\",\"updated_at\":\"2026-09-09T17:13:41.000000Z\",\"created_at\":\"2026-09-09T17:13:41.000000Z\",\"id\":1}', 'MediCare Derma Distributors, Inc. was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/scm/suppliers', NULL, '2026-09-09 17:13:41', '2026-09-09 17:13:41'),
(47, 1, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'system', 'App\\Models\\ScmSupplier', 2, 'Cavite Pharma Trading Corporation', NULL, '{\"name\":\"Cavite Pharma Trading Corporation\",\"contact_person\":\"Dr. Liza P. Domingo (Accounts Manager)\",\"email\":\"liza.domingo@cavitepharma.ph\",\"phone\":\"09206718834\",\"address\":\"78 Emilio Aguinaldo Highway, Imus, Cavite, 4103\",\"payment_terms\":\"COD (Cash on Delivery)\",\"lead_time_days\":3,\"tenant_id\":1,\"code\":\"SUP-002\",\"updated_at\":\"2026-09-09T17:15:03.000000Z\",\"created_at\":\"2026-09-09T17:15:03.000000Z\",\"id\":2}', 'Cavite Pharma Trading Corporation was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/scm/suppliers', NULL, '2026-09-09 17:15:03', '2026-09-09 17:15:03'),
(48, 1, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'system', 'App\\Models\\ScmSupplier', 3, 'Luzon Aesthetic Equipment Supply Co.', NULL, '{\"name\":\"Luzon Aesthetic Equipment Supply Co.\",\"contact_person\":\"Ronald M. Santos (Sales & Service Manager)\",\"email\":\"ronald.santos@luzonaesthetic.com.ph\",\"phone\":\"09184452290\",\"address\":\"45 Aguinaldo Highway, Bacoor, Cavite, 4102\",\"payment_terms\":\"Net 15\",\"lead_time_days\":14,\"tenant_id\":1,\"code\":\"SUP-003\",\"updated_at\":\"2026-09-09T17:17:46.000000Z\",\"created_at\":\"2026-09-09T17:17:46.000000Z\",\"id\":3}', 'Luzon Aesthetic Equipment Supply Co. was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/scm/suppliers', NULL, '2026-09-09 17:17:46', '2026-09-09 17:17:46'),
(49, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 11, 'Vacation Leave', NULL, '{\"name\":\"Vacation Leave\",\"code\":\"VL\",\"description\":\"Paid time off for personal rest, travel, or recreation.\",\"default_days_per_year\":\"15.00\",\"is_paid\":true,\"is_carry_over\":true,\"max_carry_over_days\":\"5.00\",\"requires_document\":false,\"tenant_id\":2,\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:04.000000Z\",\"created_at\":\"2026-09-10T13:03:04.000000Z\",\"id\":11}', 'Vacation Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(50, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 12, 'Sick Leave', NULL, '{\"name\":\"Sick Leave\",\"code\":\"SL\",\"description\":\"Paid leave for illness or medical appointments.\",\"default_days_per_year\":\"15.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":true,\"tenant_id\":2,\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":12}', 'Sick Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(51, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 13, 'Emergency Leave', NULL, '{\"name\":\"Emergency Leave\",\"code\":\"EL\",\"description\":\"Leave for unforeseen personal or family emergencies.\",\"default_days_per_year\":\"3.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":false,\"tenant_id\":2,\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":13}', 'Emergency Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(52, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 14, 'Bereavement Leave', NULL, '{\"name\":\"Bereavement Leave\",\"code\":\"BL\",\"description\":\"Leave granted upon the death of an immediate family member.\",\"default_days_per_year\":\"5.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":true,\"tenant_id\":2,\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":14}', 'Bereavement Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(53, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 15, 'Service Incentive Leave', NULL, '{\"name\":\"Service Incentive Leave\",\"code\":\"SIL\",\"description\":\"Mandated under Art. 95 of the Labor Code. 5 days paid leave after 1 year of service.\",\"default_days_per_year\":\"5.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":false,\"tenant_id\":2,\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":15}', 'Service Incentive Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(54, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 16, 'Maternity Leave', NULL, '{\"name\":\"Maternity Leave\",\"code\":\"ML\",\"description\":\"RA 11210 (Expanded Maternity Leave Law). 105 days for live childbirth.\",\"default_days_per_year\":\"105.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":true,\"tenant_id\":2,\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":16}', 'Maternity Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(55, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 17, 'Paternity Leave', NULL, '{\"name\":\"Paternity Leave\",\"code\":\"PL\",\"description\":\"RA 8187 (Paternity Leave Act). 7 days paid leave for married male employees.\",\"default_days_per_year\":\"7.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":true,\"tenant_id\":2,\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":17}', 'Paternity Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(56, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 18, 'Solo Parent Leave', NULL, '{\"name\":\"Solo Parent Leave\",\"code\":\"SPL\",\"description\":\"RA 8972 (Solo Parents Welfare Act). 7 working days per year for solo parents.\",\"default_days_per_year\":\"7.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":true,\"tenant_id\":2,\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":18}', 'Solo Parent Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(57, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 19, 'VAWC Leave', NULL, '{\"name\":\"VAWC Leave\",\"code\":\"VAWC\",\"description\":\"RA 9262 (Anti-VAWC Act). 10 days paid leave for women victims of violence.\",\"default_days_per_year\":\"10.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":true,\"tenant_id\":2,\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":19}', 'VAWC Leave was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(58, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_leave', 'App\\Models\\HrLeaveType', 20, 'Special Leave for Women', NULL, '{\"name\":\"Special Leave for Women\",\"code\":\"SLW\",\"description\":\"RA 9710 (Magna Carta of Women). Up to 60 days for gynecological surgery.\",\"default_days_per_year\":\"60.00\",\"is_paid\":true,\"is_carry_over\":false,\"max_carry_over_days\":\"0.00\",\"requires_document\":true,\"tenant_id\":2,\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":20}', 'Special Leave for Women was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(59, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrDepartment', 7, 'Clinical Services', NULL, '{\"tenant_id\":2,\"name\":\"Clinical Services\",\"code\":\"CLINICAL\",\"description\":\"Dermatology consultations, treatments, and patient care\",\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":7}', 'Clinical Services was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(60, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 21, 'Dermatologist', NULL, '{\"tenant_id\":2,\"department_id\":7,\"title\":\"Dermatologist\",\"code\":\"DERM\",\"description\":\"Licensed dermatologist providing consultations and treatments\",\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":21}', 'Dermatologist was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(61, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 22, 'Clinic Nurse', NULL, '{\"tenant_id\":2,\"department_id\":7,\"title\":\"Clinic Nurse\",\"code\":\"NURSE\",\"description\":\"Assists dermatologists and provides patient care\",\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":22}', 'Clinic Nurse was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(62, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 23, 'Medical Technologist', NULL, '{\"tenant_id\":2,\"department_id\":7,\"title\":\"Medical Technologist\",\"code\":\"MEDTECH\",\"description\":\"Performs laboratory and diagnostic procedures\",\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":23}', 'Medical Technologist was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05');
INSERT INTO `audit_logs` (`id`, `tenant_id`, `user_id`, `user_name`, `user_email`, `action`, `action_category`, `auditable_type`, `auditable_id`, `auditable_name`, `old_values`, `new_values`, `description`, `ip_address`, `user_agent`, `method`, `url`, `metadata`, `created_at`, `updated_at`) VALUES
(63, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrDepartment', 8, 'Administration', NULL, '{\"tenant_id\":2,\"name\":\"Administration\",\"code\":\"ADMIN\",\"description\":\"Clinic management, operations, and administration\",\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":8}', 'Administration was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(64, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 24, 'Branch Manager', NULL, '{\"tenant_id\":2,\"department_id\":8,\"title\":\"Branch Manager\",\"code\":\"CMGR\",\"description\":\"Oversees day-to-day clinic operations\",\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":24}', 'Branch Manager was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(65, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 25, 'Receptionist', NULL, '{\"tenant_id\":2,\"department_id\":8,\"title\":\"Receptionist\",\"code\":\"RECEP\",\"description\":\"Front desk, appointment scheduling, and patient intake\",\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":25}', 'Receptionist was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(66, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 26, 'Administrative Assistant', NULL, '{\"tenant_id\":2,\"department_id\":8,\"title\":\"Administrative Assistant\",\"code\":\"ASST\",\"description\":\"General administrative and clerical support\",\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":26}', 'Administrative Assistant was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(67, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrDepartment', 9, 'Finance', NULL, '{\"tenant_id\":2,\"name\":\"Finance\",\"code\":\"FIN\",\"description\":\"Billing, payments, and financial operations\",\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":9}', 'Finance was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(68, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 27, 'Billing Officer', NULL, '{\"tenant_id\":2,\"department_id\":9,\"title\":\"Billing Officer\",\"code\":\"BILL\",\"description\":\"Manages patient billing and insurance claims\",\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":27}', 'Billing Officer was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(69, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 28, 'Cashier', NULL, '{\"tenant_id\":2,\"department_id\":9,\"title\":\"Cashier\",\"code\":\"CASH\",\"description\":\"Processes payments and handles cash transactions\",\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":28}', 'Cashier was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(70, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 29, 'Receptionist', NULL, '{\"title\":\"Receptionist\",\"code\":\"RCPT\",\"description\":\"Handles patient check-in, appointment scheduling, and front-desk inquiries.\",\"salary_grade\":\"D\",\"tenant_id\":2,\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":29}', 'Receptionist was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(71, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 30, 'Aesthetician', NULL, '{\"title\":\"Aesthetician\",\"code\":\"ESTH\",\"description\":\"Performs non-invasive skin treatments such as facials, peels, and laser procedures.\",\"salary_grade\":\"C\",\"tenant_id\":2,\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":30}', 'Aesthetician was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(72, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 31, 'Medical Assistant', NULL, '{\"title\":\"Medical Assistant\",\"code\":\"MA\",\"description\":\"Supports clinical staff with patient intake, vitals, and record-keeping.\",\"salary_grade\":\"D\",\"tenant_id\":2,\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":31}', 'Medical Assistant was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(73, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 32, 'Pharmacist', NULL, '{\"title\":\"Pharmacist\",\"code\":\"PHRM\",\"description\":\"Manages in-clinic dispensary, medication inventory, and patient counseling.\",\"salary_grade\":\"B\",\"tenant_id\":2,\"is_active\":true,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":32}', 'Pharmacist was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(74, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 20, 'Basic Salary', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"Basic Salary\",\"code\":\"BASIC\",\"type\":\"earning\",\"category\":\"basic\",\"is_taxable\":true,\"is_mandatory\":true,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":1,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":20}', 'Basic Salary was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(75, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 21, 'Overtime Pay', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"Overtime Pay\",\"code\":\"OT_PAY\",\"type\":\"earning\",\"category\":\"allowance\",\"is_taxable\":true,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":2,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":21}', 'Overtime Pay was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(76, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 22, 'Holiday Pay', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"Holiday Pay\",\"code\":\"HOL_PAY\",\"type\":\"earning\",\"category\":\"allowance\",\"is_taxable\":true,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":3,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":22}', 'Holiday Pay was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(77, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 23, 'Night Differential', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"Night Differential\",\"code\":\"NIGHT_DIFF\",\"type\":\"earning\",\"category\":\"allowance\",\"is_taxable\":true,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":4,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":23}', 'Night Differential was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(78, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 24, 'Transportation Allowance', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"Transportation Allowance\",\"code\":\"TRANSPO\",\"type\":\"earning\",\"category\":\"allowance\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":5,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":24}', 'Transportation Allowance was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(79, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 25, 'Meal Allowance', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"Meal Allowance\",\"code\":\"MEAL\",\"type\":\"earning\",\"category\":\"allowance\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":6,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":25}', 'Meal Allowance was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(80, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 26, 'Rice Subsidy', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"Rice Subsidy\",\"code\":\"RICE\",\"type\":\"earning\",\"category\":\"allowance\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":7,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":26}', 'Rice Subsidy was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(81, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 27, 'Clothing Allowance', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"Clothing Allowance\",\"code\":\"CLOTHING\",\"type\":\"earning\",\"category\":\"allowance\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":8,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":27}', 'Clothing Allowance was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(82, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 28, '13th Month Pay', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"13th Month Pay\",\"code\":\"13TH_MONTH\",\"type\":\"earning\",\"category\":\"bonus\",\"is_taxable\":false,\"is_mandatory\":true,\"apply_frequency\":\"yearly\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":9,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":28}', '13th Month Pay was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(83, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 29, 'SSS Contribution', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"SSS Contribution\",\"code\":\"SSS\",\"type\":\"deduction\",\"category\":\"government\",\"is_taxable\":false,\"is_mandatory\":true,\"apply_frequency\":\"second_cutoff\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":20,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":29}', 'SSS Contribution was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(84, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 30, 'PhilHealth Contribution', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"PhilHealth Contribution\",\"code\":\"PHILHEALTH\",\"type\":\"deduction\",\"category\":\"government\",\"is_taxable\":false,\"is_mandatory\":true,\"apply_frequency\":\"every_run\",\"computation_type\":\"percentage\",\"default_amount\":\"0.00\",\"sort_order\":21,\"percentage_base\":\"basic_salary\",\"percentage_value\":\"0.0250\",\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":30}', 'PhilHealth Contribution was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(85, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 31, 'Pag-IBIG Contribution', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"Pag-IBIG Contribution\",\"code\":\"PAGIBIG\",\"type\":\"deduction\",\"category\":\"government\",\"is_taxable\":false,\"is_mandatory\":true,\"apply_frequency\":\"second_cutoff\",\"computation_type\":\"fixed\",\"default_amount\":\"200.00\",\"sort_order\":22,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":31}', 'Pag-IBIG Contribution was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(86, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 32, 'Withholding Tax', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"Withholding Tax\",\"code\":\"TAX\",\"type\":\"deduction\",\"category\":\"tax\",\"is_taxable\":false,\"is_mandatory\":true,\"apply_frequency\":\"second_cutoff\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":23,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":32}', 'Withholding Tax was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(87, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 33, 'SSS Loan', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"SSS Loan\",\"code\":\"SSS_LOAN\",\"type\":\"deduction\",\"category\":\"loan\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":30,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":33}', 'SSS Loan was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(88, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 34, 'Pag-IBIG Loan', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"Pag-IBIG Loan\",\"code\":\"PAGIBIG_LOAN\",\"type\":\"deduction\",\"category\":\"loan\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":31,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":34}', 'Pag-IBIG Loan was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(89, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 35, 'Company Loan', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"Company Loan\",\"code\":\"CO_LOAN\",\"type\":\"deduction\",\"category\":\"loan\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":32,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":35}', 'Company Loan was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(90, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 36, 'Cash Advance', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"Cash Advance\",\"code\":\"CASH_ADV\",\"type\":\"deduction\",\"category\":\"other\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":33,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":36}', 'Cash Advance was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(91, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 37, 'Late / Undertime Deduction', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"Late \\/ Undertime Deduction\",\"code\":\"LATE_UT\",\"type\":\"deduction\",\"category\":\"attendance\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":34,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":37}', 'Late / Undertime Deduction was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(92, NULL, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_payroll', 'App\\Models\\HrSalaryComponent', 38, 'Absent Deduction', NULL, '{\"tenant_id\":2,\"is_active\":true,\"name\":\"Absent Deduction\",\"code\":\"ABSENT\",\"type\":\"deduction\",\"category\":\"attendance\",\"is_taxable\":false,\"is_mandatory\":false,\"apply_frequency\":\"every_run\",\"computation_type\":\"fixed\",\"default_amount\":\"0.00\",\"sort_order\":35,\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":38}', 'Absent Deduction was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(93, 2, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrEmployee', 2, 'HrEmployee #2', NULL, '{\"tenant_id\":2,\"user_id\":4,\"employment_type\":\"full_time\",\"employment_status\":\"active\",\"date_hired\":\"2026-09-09T16:00:00.000000Z\",\"basic_salary\":\"0.00\",\"pay_frequency\":\"semi_monthly\",\"employee_number\":\"EMP-2026-0001\",\"updated_at\":\"2026-09-10T13:03:05.000000Z\",\"created_at\":\"2026-09-10T13:03:05.000000Z\",\"id\":2}', 'HrEmployee #2 was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/clinic-setup/clinic-info', NULL, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(94, NULL, NULL, NULL, NULL, 'created', 'hr_employee', 'App\\Models\\HrEmployee', 3, 'HrEmployee #3', NULL, '{\"tenant_id\":2,\"user_id\":5,\"employment_type\":\"full_time\",\"employment_status\":\"active\",\"date_hired\":\"2026-09-09T16:00:00.000000Z\",\"basic_salary\":\"0.00\",\"pay_frequency\":\"semi_monthly\",\"employee_number\":\"EMP-2026-0002\",\"updated_at\":\"2026-09-10T13:34:57.000000Z\",\"created_at\":\"2026-09-10T13:34:57.000000Z\",\"id\":3}', 'HrEmployee #3 was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/invitations/accept/OkhWXzJkXEZYAjohzSwxzmPrpfbvVuHdVDyqC8WmYl6cKgWtX4lntltceUp3xunn', NULL, '2026-09-10 13:34:57', '2026-09-10 13:34:57'),
(95, 2, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'updated', 'hr_employee', 'App\\Models\\HrEmployee', 3, 'HrEmployee #3', '{\"clinic_id\":null,\"position_id\":null,\"work_schedule_id\":null,\"date_hired\":\"2026-09-09T16:00:00.000000Z\",\"basic_salary\":\"0.00\",\"bank_name\":null,\"bank_account_number\":null,\"bank_account_name\":null,\"tax_id_number\":null,\"sss_number\":null,\"philhealth_number\":null,\"pagibig_number\":null,\"emergency_contact_name\":null,\"emergency_contact_phone\":null,\"emergency_contact_relationship\":null,\"updated_at\":\"2026-09-10T13:34:57.000000Z\"}', '{\"clinic_id\":2,\"position_id\":26,\"work_schedule_id\":1,\"date_hired\":\"2026-09-08T16:00:00.000000Z\",\"basic_salary\":\"18500.00\",\"bank_name\":\"BDO Unibank\",\"bank_account_number\":\"0012 3456 7891\",\"bank_account_name\":\"Cristal Villanueva\",\"tax_id_number\":\"123-456-789-000\",\"sss_number\":\"34-1234567-8\",\"philhealth_number\":\"12-345678901-2\",\"pagibig_number\":\"1234-5678-9012\",\"emergency_contact_name\":\"Marife Villanueva\",\"emergency_contact_phone\":\"0917-234-5678\",\"emergency_contact_relationship\":\"Mother\",\"updated_at\":\"2026-09-10T13:50:39.000000Z\"}', 'HrEmployee #3 was updated', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'PUT', 'http://127.0.0.1:8000/api/hr/employees/3', NULL, '2026-09-10 13:50:39', '2026-09-10 13:50:39'),
(96, 2, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'updated', 'hr_employee', 'App\\Models\\HrEmployee', 2, 'HrEmployee #2', '{\"clinic_id\":null,\"position_id\":null,\"date_hired\":\"2026-09-09T16:00:00.000000Z\",\"basic_salary\":\"0.00\",\"bank_name\":null,\"bank_account_number\":null,\"bank_account_name\":null,\"tax_id_number\":null,\"sss_number\":null,\"philhealth_number\":null,\"pagibig_number\":null,\"emergency_contact_name\":null,\"emergency_contact_phone\":null,\"emergency_contact_relationship\":null,\"updated_at\":\"2026-09-10T13:03:05.000000Z\"}', '{\"clinic_id\":2,\"position_id\":24,\"date_hired\":\"2026-09-08T16:00:00.000000Z\",\"basic_salary\":\"65000.00\",\"bank_name\":\"BPI (Bank of the Philippine Islands)\",\"bank_account_number\":\"0451 2345 6789\",\"bank_account_name\":\"Frian Legaspi\",\"tax_id_number\":\"987-654-321-000\",\"sss_number\":\"04-9876543-2\",\"philhealth_number\":\"09-876543210-1\",\"pagibig_number\":\"9876-5432-1098\",\"emergency_contact_name\":\"Ychicko Frian Legaspi\",\"emergency_contact_phone\":\"09695908385\",\"emergency_contact_relationship\":\"Brother\",\"updated_at\":\"2026-09-10T13:53:37.000000Z\"}', 'HrEmployee #2 was updated', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'PUT', 'http://127.0.0.1:8000/api/hr/employees/2', NULL, '2026-09-10 13:53:37', '2026-09-10 13:53:37'),
(97, 2, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'hr_employee', 'App\\Models\\HrPosition', 33, 'The Owner', NULL, '{\"title\":\"The Owner\",\"code\":\"CO\",\"description\":\"Oversees overall clinic operations, strategic direction, and business management. Holds ultimate decision-making authority across all departments including finance, HR, inventory, and patient services.\",\"salary_grade\":\"N\\/A\",\"is_active\":true,\"tenant_id\":2,\"updated_at\":\"2026-09-10T13:56:38.000000Z\",\"created_at\":\"2026-09-10T13:56:38.000000Z\",\"id\":33}', 'The Owner was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/hr/positions', NULL, '2026-09-10 13:56:38', '2026-09-10 13:56:38'),
(98, 2, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'updated', 'hr_employee', 'App\\Models\\HrEmployee', 2, 'HrEmployee #2', '{\"position_id\":24,\"date_hired\":\"2026-09-08T16:00:00.000000Z\",\"updated_at\":\"2026-09-10T13:53:37.000000Z\"}', '{\"position_id\":33,\"date_hired\":\"2026-09-07T16:00:00.000000Z\",\"updated_at\":\"2026-09-10T13:56:53.000000Z\"}', 'HrEmployee #2 was updated', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'PUT', 'http://127.0.0.1:8000/api/hr/employees/2', NULL, '2026-09-10 13:56:53', '2026-09-10 13:56:53'),
(99, 1, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'system', 'App\\Models\\ScmPurchaseOrder', 1, 'ScmPurchaseOrder #1', NULL, '{\"tenant_id\":1,\"supplier_id\":1,\"clinic_id\":null,\"order_date\":\"2026-09-20T16:00:00.000000Z\",\"expected_delivery_date\":\"2026-09-27T16:00:00.000000Z\",\"tax_type\":\"vat_12\",\"shipping_cost\":\"250.00\",\"notes\":\"Restocking order for Neutrogena product line \\u2014 all three items currently at zero stock following initial product setup.\",\"created_by\":2,\"status\":\"draft\",\"po_number\":\"PO-2026-00001\",\"updated_at\":\"2026-09-21T16:34:51.000000Z\",\"created_at\":\"2026-09-21T16:34:51.000000Z\",\"id\":1}', 'ScmPurchaseOrder #1 was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/scm/purchase-orders', NULL, '2026-09-21 16:34:51', '2026-09-21 16:34:51'),
(100, 1, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'updated', 'system', 'App\\Models\\ScmPurchaseOrder', 1, 'ScmPurchaseOrder #1', '[]', '{\"subtotal\":\"14975.00\",\"tax_amount\":\"1797.00\",\"total_amount\":\"17022.00\"}', 'ScmPurchaseOrder #1 was updated', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/scm/purchase-orders', NULL, '2026-09-21 16:34:51', '2026-09-21 16:34:51'),
(101, 1, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'system', 'App\\Models\\ScmPurchaseOrder', 2, 'ScmPurchaseOrder #2', NULL, '{\"tenant_id\":1,\"supplier_id\":2,\"clinic_id\":null,\"order_date\":\"2026-09-20T16:00:00.000000Z\",\"expected_delivery_date\":\"2026-09-23T16:00:00.000000Z\",\"tax_type\":\"none\",\"shipping_cost\":\"150.00\",\"notes\":\"Restocking order for Cetaphil product line \\u2014 all three items currently at zero stock. Payment via COD upon delivery\",\"created_by\":2,\"status\":\"draft\",\"po_number\":\"PO-2026-00002\",\"updated_at\":\"2026-09-21T16:37:37.000000Z\",\"created_at\":\"2026-09-21T16:37:37.000000Z\",\"id\":2}', 'ScmPurchaseOrder #2 was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/scm/purchase-orders', NULL, '2026-09-21 16:37:37', '2026-09-21 16:37:37'),
(102, 1, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'updated', 'system', 'App\\Models\\ScmPurchaseOrder', 2, 'ScmPurchaseOrder #2', '[]', '{\"subtotal\":\"16750.00\",\"tax_amount\":\"0.00\",\"total_amount\":\"16900.00\"}', 'ScmPurchaseOrder #2 was updated', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/scm/purchase-orders', NULL, '2026-09-21 16:37:37', '2026-09-21 16:37:37'),
(103, 1, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'updated', 'system', 'App\\Models\\ScmPurchaseOrder', 1, 'ScmPurchaseOrder #1', '{\"status\":\"draft\",\"updated_at\":\"2026-09-21T16:34:51.000000Z\"}', '{\"status\":\"submitted\",\"updated_at\":\"2026-09-21T16:49:25.000000Z\"}', 'ScmPurchaseOrder #1 was updated', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/scm/purchase-orders/1/submit', NULL, '2026-09-21 16:49:25', '2026-09-21 16:49:25'),
(104, 1, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'updated', 'system', 'App\\Models\\ScmPurchaseOrder', 1, 'ScmPurchaseOrder #1', '{\"status\":\"submitted\",\"approved_by\":null,\"approved_at\":null}', '{\"status\":\"approved\",\"approved_by\":2,\"approved_at\":\"2026-09-21T16:49:25.000000Z\"}', 'ScmPurchaseOrder #1 was updated', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/scm/purchase-orders/1/submit', NULL, '2026-09-21 16:49:25', '2026-09-21 16:49:25'),
(105, 1, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'updated', 'system', 'App\\Models\\ScmPurchaseOrder', 1, 'ScmPurchaseOrder #1', '{\"status\":\"approved\",\"received_date\":null,\"updated_at\":\"2026-09-21T16:49:25.000000Z\"}', '{\"status\":\"received\",\"received_date\":\"2026-09-21T16:00:00.000000Z\",\"updated_at\":\"2026-09-21T16:49:32.000000Z\"}', 'ScmPurchaseOrder #1 was updated', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/scm/purchase-orders/1/receive', NULL, '2026-09-21 16:49:32', '2026-09-21 16:49:32'),
(106, NULL, 3, 'Karen Angela Carullo', 'karencarullo00@gmail.com', 'created', 'system', 'App\\Models\\CrmCustomer', 1, 'karencarullo00@gmail.com', NULL, '{\"tenant_id\":1,\"user_id\":3,\"first_name\":\"Karen\",\"last_name\":\"Angela Carullo\",\"email\":\"karencarullo00@gmail.com\",\"phone\":null,\"source\":\"online\",\"status\":\"active\",\"segment\":\"new\",\"updated_at\":\"2026-09-21T17:02:13.000000Z\",\"created_at\":\"2026-09-21T17:02:13.000000Z\",\"id\":1}', 'karencarullo00@gmail.com was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/patient/consultations', NULL, '2026-09-21 17:02:13', '2026-09-21 17:02:13'),
(107, NULL, 3, 'Karen Angela Carullo', 'karencarullo00@gmail.com', 'updated', 'system', 'App\\Models\\CrmCustomer', 1, 'karencarullo00@gmail.com', '[]', '{\"total_consultations\":1}', 'karencarullo00@gmail.com was updated', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/patient/consultations', NULL, '2026-09-21 17:02:13', '2026-09-21 17:02:13'),
(108, NULL, 3, 'Karen Angela Carullo', 'karencarullo00@gmail.com', 'updated', 'system', 'App\\Models\\CrmCustomer', 1, 'karencarullo00@gmail.com', '[]', '{\"last_interaction_at\":\"2026-09-21T17:02:13.000000Z\"}', 'karencarullo00@gmail.com was updated', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/patient/consultations', NULL, '2026-09-21 17:02:13', '2026-09-21 17:02:13'),
(109, NULL, 3, 'Karen Angela Carullo', 'karencarullo00@gmail.com', 'created', 'system', 'App\\Models\\CrmInteraction', 1, 'CrmInteraction #1', NULL, '{\"tenant_id\":1,\"customer_id\":1,\"user_id\":3,\"type\":\"consultation\",\"subject\":\"Consultation CONS-20260922-AF6E46 created\",\"interaction_date\":\"2026-09-21T17:02:13.000000Z\",\"related_type\":\"App\\\\Models\\\\Consultation\",\"related_id\":1,\"updated_at\":\"2026-09-21T17:02:13.000000Z\",\"created_at\":\"2026-09-21T17:02:13.000000Z\",\"id\":1}', 'CrmInteraction #1 was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/patient/consultations', NULL, '2026-09-21 17:02:13', '2026-09-21 17:02:13'),
(110, NULL, 3, 'Karen Angela Carullo', 'karencarullo00@gmail.com', 'updated', 'system', 'App\\Models\\CrmCustomer', 1, 'karencarullo00@gmail.com', '{\"total_orders\":0}', '{\"total_orders\":1}', 'karencarullo00@gmail.com was updated', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/orders/checkout', NULL, '2026-09-23 01:32:29', '2026-09-23 01:32:29'),
(111, NULL, 3, 'Karen Angela Carullo', 'karencarullo00@gmail.com', 'updated', 'system', 'App\\Models\\CrmCustomer', 1, 'karencarullo00@gmail.com', '{\"lifetime_value\":\"0.00\"}', '{\"lifetime_value\":\"1148.00\"}', 'karencarullo00@gmail.com was updated', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/orders/checkout', NULL, '2026-09-23 01:32:29', '2026-09-23 01:32:29'),
(112, NULL, 3, 'Karen Angela Carullo', 'karencarullo00@gmail.com', 'updated', 'system', 'App\\Models\\CrmCustomer', 1, 'karencarullo00@gmail.com', '{\"last_interaction_at\":\"2026-09-21T17:02:13.000000Z\",\"last_purchase_at\":null,\"updated_at\":\"2026-09-21T17:02:13.000000Z\"}', '{\"last_interaction_at\":\"2026-09-23T01:32:29.000000Z\",\"last_purchase_at\":\"2026-09-23T01:32:29.000000Z\",\"updated_at\":\"2026-09-23T01:32:29.000000Z\"}', 'karencarullo00@gmail.com was updated', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/orders/checkout', NULL, '2026-09-23 01:32:29', '2026-09-23 01:32:29'),
(113, NULL, 3, 'Karen Angela Carullo', 'karencarullo00@gmail.com', 'created', 'system', 'App\\Models\\CrmInteraction', 2, 'CrmInteraction #2', NULL, '{\"tenant_id\":1,\"customer_id\":1,\"user_id\":3,\"type\":\"order\",\"subject\":\"Order ORD-2026-00001 placed\",\"interaction_date\":\"2026-09-23T01:32:29.000000Z\",\"related_type\":\"App\\\\Models\\\\Order\",\"related_id\":1,\"updated_at\":\"2026-09-23T01:32:29.000000Z\",\"created_at\":\"2026-09-23T01:32:29.000000Z\",\"id\":2}', 'CrmInteraction #2 was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/orders/checkout', NULL, '2026-09-23 01:32:29', '2026-09-23 01:32:29'),
(114, NULL, 3, 'Karen Angela Carullo', 'karencarullo00@gmail.com', 'created', 'system', 'App\\Models\\CrmConversation', 1, 'CrmConversation #1', NULL, '{\"tenant_id\":1,\"user_id\":3,\"customer_id\":1,\"subject\":\"I would like to ask about your services\",\"category\":\"consultation\",\"status\":\"awaiting_staff\",\"related_type\":null,\"related_id\":null,\"last_message_at\":\"2026-09-23T01:38:02.000000Z\",\"updated_at\":\"2026-09-23T01:38:02.000000Z\",\"created_at\":\"2026-09-23T01:38:02.000000Z\",\"id\":1}', 'CrmConversation #1 was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/patient/support/conversations', NULL, '2026-09-23 01:38:02', '2026-09-23 01:38:02'),
(115, NULL, 3, 'Karen Angela Carullo', 'karencarullo00@gmail.com', 'created', 'system', 'App\\Models\\CrmInteraction', 3, 'CrmInteraction #3', NULL, '{\"tenant_id\":1,\"customer_id\":1,\"user_id\":3,\"type\":\"support_chat\",\"subject\":\"I would like to ask about your services\",\"notes\":\"Support conversation initiated by patient.\",\"related_type\":\"App\\\\Models\\\\CrmConversation\",\"related_id\":1,\"updated_at\":\"2026-09-23T01:38:02.000000Z\",\"created_at\":\"2026-09-23T01:38:02.000000Z\",\"id\":3}', 'CrmInteraction #3 was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/patient/support/conversations', NULL, '2026-09-23 01:38:02', '2026-09-23 01:38:02'),
(116, 2, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'updated', 'hr_employee', 'App\\Models\\HrEmployee', 2, 'HrEmployee #2', '{\"work_schedule_id\":null,\"updated_at\":\"2026-09-10T13:56:53.000000Z\"}', '{\"work_schedule_id\":1,\"updated_at\":\"2026-09-23T14:08:39.000000Z\"}', 'HrEmployee #2 was updated', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'PUT', 'http://127.0.0.1:8000/api/hr/employees/2/schedule', NULL, '2026-09-23 14:08:39', '2026-09-23 14:08:39'),
(117, 2, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'system', 'App\\Models\\ScmSupplier', 4, 'Trias Cosmetic Manufacturing Corp.', NULL, '{\"name\":\"Trias Cosmetic Manufacturing Corp.\",\"contact_person\":\"Engr. Paolo B. Matias (Production & Accounts Manager)\",\"email\":\"paolo.matias@triascosmetic.com.ph\",\"phone\":\"09192567743\",\"address\":\"Block 5, Lot 12, Governor\'s Drive Industrial Complex, General Trias, Cavite, 4107\",\"payment_terms\":\"Net 45\",\"is_vat_registered\":true,\"lead_time_days\":21,\"tenant_id\":2,\"code\":\"SUP-001\",\"updated_at\":\"2026-09-23T14:17:03.000000Z\",\"created_at\":\"2026-09-23T14:17:03.000000Z\",\"id\":4}', 'Trias Cosmetic Manufacturing Corp. was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/scm/suppliers', NULL, '2026-09-23 14:17:03', '2026-09-23 14:17:03'),
(118, 2, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'system', 'App\\Models\\ScmSupplier', 5, 'GenTrias Packaging & Ingredients Supply', NULL, '{\"name\":\"GenTrias Packaging & Ingredients Supply\",\"contact_person\":\"Anna Marie C. Villareal (Sales Coordinator)\",\"email\":\"anna.villareal@gentriaspackaging.com\",\"phone\":\"09178023356\",\"address\":\"88 Tejero Road, Barangay Panungyanan, General Trias, Cavite, 4107\",\"payment_terms\":\"Net 30\",\"is_vat_registered\":true,\"lead_time_days\":10,\"tenant_id\":2,\"code\":\"SUP-002\",\"updated_at\":\"2026-09-23T14:19:07.000000Z\",\"created_at\":\"2026-09-23T14:19:07.000000Z\",\"id\":5}', 'GenTrias Packaging & Ingredients Supply was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/scm/suppliers', NULL, '2026-09-23 14:19:07', '2026-09-23 14:19:07'),
(119, 2, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'created', 'system', 'App\\Models\\ScmSupplier', 6, 'Wellness Essentials Trading', NULL, '{\"name\":\"Wellness Essentials Trading\",\"contact_person\":\"Mark Anthony D. Cruz (Account Executive)\",\"email\":\"mark.cruz@wellnessessentials.ph\",\"phone\":\"09201148862\",\"address\":\"33 Governor\'s Drive, Barangay Alingaro, General Trias, Cavite, 4107\",\"payment_terms\":\"COD\",\"is_vat_registered\":false,\"lead_time_days\":5,\"tenant_id\":2,\"code\":\"SUP-003\",\"updated_at\":\"2026-09-23T14:25:15.000000Z\",\"created_at\":\"2026-09-23T14:25:15.000000Z\",\"id\":6}', 'Wellness Essentials Trading was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/scm/suppliers', NULL, '2026-09-23 14:25:15', '2026-09-23 14:25:15'),
(120, NULL, NULL, NULL, NULL, 'created', 'hr_employee', 'App\\Models\\HrEmployee', 4, 'HrEmployee #4', NULL, '{\"tenant_id\":2,\"user_id\":7,\"employment_type\":\"full_time\",\"employment_status\":\"active\",\"date_hired\":\"2026-09-23T16:00:00.000000Z\",\"basic_salary\":\"0.00\",\"pay_frequency\":\"semi_monthly\",\"employee_number\":\"EMP-2026-0003\",\"updated_at\":\"2026-09-23T17:25:55.000000Z\",\"created_at\":\"2026-09-23T17:25:55.000000Z\",\"id\":4}', 'HrEmployee #4 was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/invitations/accept/ZJuE5Smzklw2pC6l7WArpEa0HlbGg373dPxmR5xYRuR8zceR5lCTTkT85ij9JGbg', NULL, '2026-09-23 17:25:55', '2026-09-23 17:25:55'),
(121, NULL, NULL, NULL, NULL, 'created', 'hr_employee', 'App\\Models\\HrEmployee', 5, 'HrEmployee #5', NULL, '{\"tenant_id\":1,\"user_id\":8,\"employment_type\":\"full_time\",\"employment_status\":\"active\",\"date_hired\":\"2026-09-23T16:00:00.000000Z\",\"basic_salary\":\"0.00\",\"pay_frequency\":\"semi_monthly\",\"employee_number\":\"EMP-2026-0002\",\"updated_at\":\"2026-09-24T02:37:16.000000Z\",\"created_at\":\"2026-09-24T02:37:16.000000Z\",\"id\":5}', 'HrEmployee #5 was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/invitations/accept/aEkpRths74clHm1Jl5K56lmdMbr3RDNQblgDEj2pHWWtFDSSOUa59VNV0gl3jbbU', NULL, '2026-09-24 02:37:16', '2026-09-24 02:37:16');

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
('dermaappspatie.permission.cache', 'a:3:{s:5:\"alias\";a:7:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";s:1:\"j\";s:9:\"tenant_id\";s:1:\"k\";s:14:\"is_system_role\";s:1:\"l\";s:11:\"description\";}s:11:\"permissions\";a:133:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:10:\"view_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:12:\"manage_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:13:\"suspend_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:22:\"approve_dermatologists\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:19:\"view_system_reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:22:\"manage_system_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:11:\"view_clinic\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:13:\"manage_clinic\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:8;a:4:{s:1:\"a\";i:9;s:1:\"b\";s:19:\"manage_clinic_staff\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:22:\"manage_clinic_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:16:\"view_all_clinics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:19:\"create_consultation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:22:\"view_own_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:27:\"view_assigned_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:22:\"view_all_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:27:\"view_consultation_analytics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:16;a:4:{s:1:\"a\";i:17;s:1:\"b\";s:20:\"conduct_consultation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:18:\"close_consultation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:16:\"create_diagnosis\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:14:\"view_diagnosis\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:6;}}i:20;a:4:{s:1:\"a\";i:21;s:1:\"b\";s:21:\"create_treatment_plan\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:21;a:4:{s:1:\"a\";i:22;s:1:\"b\";s:19:\"view_treatment_plan\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:6;}}i:22;a:4:{s:1:\"a\";i:23;s:1:\"b\";s:7:\"use_dss\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:23;a:4:{s:1:\"a\";i:24;s:1:\"b\";s:15:\"manage_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:24;a:4:{s:1:\"a\";i:25;s:1:\"b\";s:13:\"view_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;}}i:25;a:4:{s:1:\"a\";i:26;s:1:\"b\";s:15:\"browse_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:26;a:4:{s:1:\"a\";i:27;s:1:\"b\";s:15:\"manage_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:27;a:4:{s:1:\"a\";i:28;s:1:\"b\";s:13:\"view_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;}}i:28;a:4:{s:1:\"a\";i:29;s:1:\"b\";s:15:\"browse_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:29;a:4:{s:1:\"a\";i:30;s:1:\"b\";s:12:\"book_service\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:30;a:4:{s:1:\"a\";i:31;s:1:\"b\";s:19:\"manage_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;i:4;i:8;}}i:31;a:4:{s:1:\"a\";i:32;s:1:\"b\";s:24:\"view_clinic_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;i:4;i:8;}}i:32;a:4:{s:1:\"a\";i:33;s:1:\"b\";s:21:\"view_own_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:33;a:4:{s:1:\"a\";i:34;s:1:\"b\";s:16:\"book_appointment\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:34;a:4:{s:1:\"a\";i:35;s:1:\"b\";s:13:\"manage_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:35;a:4:{s:1:\"a\";i:36;s:1:\"b\";s:18:\"view_clinic_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:36;a:4:{s:1:\"a\";i:37;s:1:\"b\";s:15:\"view_own_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:37;a:4:{s:1:\"a\";i:38;s:1:\"b\";s:16:\"process_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;i:4;i:9;}}i:38;a:4:{s:1:\"a\";i:39;s:1:\"b\";s:20:\"confirm_cash_payment\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;i:4;i:8;i:5;i:9;}}i:39;a:4:{s:1:\"a\";i:40;s:1:\"b\";s:20:\"view_clinic_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;i:4;i:8;i:5;i:9;}}i:40;a:4:{s:1:\"a\";i:41;s:1:\"b\";s:17:\"view_own_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:41;a:4:{s:1:\"a\";i:42;s:1:\"b\";s:12:\"make_payment\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:42;a:4:{s:1:\"a\";i:43;s:1:\"b\";s:17:\"view_all_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:43;a:4:{s:1:\"a\";i:44;s:1:\"b\";s:19:\"manage_own_schedule\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:44;a:4:{s:1:\"a\";i:45;s:1:\"b\";s:23:\"manage_service_schedule\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:45;a:4:{s:1:\"a\";i:46;s:1:\"b\";s:17:\"send_chat_message\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:6;i:5;i:7;i:6;i:8;}}i:46;a:4:{s:1:\"a\";i:47;s:1:\"b\";s:19:\"send_recommendation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:4;i:2;i:7;i:3;i:8;}}i:47;a:4:{s:1:\"a\";i:48;s:1:\"b\";s:19:\"view_clinic_reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:48;a:4:{s:1:\"a\";i:49;s:1:\"b\";s:15:\"view_audit_logs\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:49;a:4:{s:1:\"a\";i:50;s:1:\"b\";s:24:\"view_own_medical_records\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:50;a:4:{s:1:\"a\";i:51;s:1:\"b\";s:28:\"view_patient_medical_records\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:4;i:2;i:7;i:3;i:8;}}i:51;a:4:{s:1:\"a\";i:52;s:1:\"b\";s:18:\"manage_own_profile\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:52;a:4:{s:1:\"a\";i:53;s:1:\"b\";s:13:\"submit_review\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:53;a:4:{s:1:\"a\";i:54;s:1:\"b\";s:12:\"view_reviews\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:54;a:4:{s:1:\"a\";i:55;s:1:\"b\";s:20:\"view_dashboard_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:55;a:4:{s:1:\"a\";i:56;s:1:\"b\";s:22:\"view_dashboard_clinics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:56;a:4:{s:1:\"a\";i:57;s:1:\"b\";s:28:\"view_dashboard_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:7;i:5;i:8;}}i:57;a:4:{s:1:\"a\";i:58;s:1:\"b\";s:26:\"view_dashboard_credentials\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:58;a:4:{s:1:\"a\";i:59;s:1:\"b\";s:27:\"view_dashboard_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:59;a:4:{s:1:\"a\";i:60;s:1:\"b\";s:21:\"view_dashboard_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:60;a:4:{s:1:\"a\";i:61;s:1:\"b\";s:23:\"view_dashboard_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:61;a:4:{s:1:\"a\";i:62;s:1:\"b\";s:23:\"view_dashboard_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:62;a:4:{s:1:\"a\";i:63;s:1:\"b\";s:22:\"view_dashboard_revenue\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:63;a:4:{s:1:\"a\";i:64;s:1:\"b\";s:23:\"view_dashboard_schedule\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:64;a:4:{s:1:\"a\";i:65;s:1:\"b\";s:20:\"view_clinic_holidays\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:65;a:4:{s:1:\"a\";i:66;s:1:\"b\";s:22:\"manage_clinic_holidays\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:66;a:4:{s:1:\"a\";i:67;s:1:\"b\";s:19:\"view_hr_departments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:67;a:4:{s:1:\"a\";i:68;s:1:\"b\";s:21:\"manage_hr_departments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:68;a:4:{s:1:\"a\";i:69;s:1:\"b\";s:17:\"view_hr_positions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:69;a:4:{s:1:\"a\";i:70;s:1:\"b\";s:19:\"manage_hr_positions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:70;a:4:{s:1:\"a\";i:71;s:1:\"b\";s:17:\"view_hr_employees\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:71;a:4:{s:1:\"a\";i:72;s:1:\"b\";s:19:\"manage_hr_employees\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:72;a:4:{s:1:\"a\";i:73;s:1:\"b\";s:17:\"view_hr_schedules\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:73;a:4:{s:1:\"a\";i:74;s:1:\"b\";s:19:\"manage_hr_schedules\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:74;a:4:{s:1:\"a\";i:75;s:1:\"b\";s:24:\"manage_hr_payroll_config\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;i:4;i:9;}}i:75;a:4:{s:1:\"a\";i:76;s:1:\"b\";s:18:\"view_hr_attendance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:76;a:4:{s:1:\"a\";i:77;s:1:\"b\";s:20:\"manage_hr_attendance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:77;a:4:{s:1:\"a\";i:78;s:1:\"b\";s:19:\"approve_hr_overtime\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:78;a:4:{s:1:\"a\";i:79;s:1:\"b\";s:12:\"clock_in_out\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;}}i:79;a:4:{s:1:\"a\";i:80;s:1:\"b\";s:19:\"view_hr_leave_types\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:80;a:4:{s:1:\"a\";i:81;s:1:\"b\";s:21:\"manage_hr_leave_types\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:81;a:4:{s:1:\"a\";i:82;s:1:\"b\";s:14:\"view_hr_leaves\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:82;a:4:{s:1:\"a\";i:83;s:1:\"b\";s:16:\"manage_hr_leaves\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:83;a:4:{s:1:\"a\";i:84;s:1:\"b\";s:13:\"request_leave\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;}}i:84;a:4:{s:1:\"a\";i:85;s:1:\"b\";s:15:\"view_own_leaves\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;}}i:85;a:4:{s:1:\"a\";i:86;s:1:\"b\";s:25:\"view_hr_salary_components\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:86;a:4:{s:1:\"a\";i:87;s:1:\"b\";s:27:\"manage_hr_salary_components\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:87;a:4:{s:1:\"a\";i:88;s:1:\"b\";s:15:\"view_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:88;a:4:{s:1:\"a\";i:89;s:1:\"b\";s:17:\"manage_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:89;a:4:{s:1:\"a\";i:90;s:1:\"b\";s:18:\"approve_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;i:4;i:9;}}i:90;a:4:{s:1:\"a\";i:91;s:1:\"b\";s:18:\"release_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;i:4;i:9;}}i:91;a:4:{s:1:\"a\";i:92;s:1:\"b\";s:16:\"view_hr_payslips\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:92;a:4:{s:1:\"a\";i:93;s:1:\"b\";s:17:\"view_own_payslips\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;i:6;i:9;}}i:93;a:4:{s:1:\"a\";i:94;s:1:\"b\";s:23:\"view_approval_hierarchy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;}}i:94;a:4:{s:1:\"a\";i:95;s:1:\"b\";s:25:\"manage_approval_hierarchy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;}}i:95;a:4:{s:1:\"a\";i:96;s:1:\"b\";s:20:\"view_support_tickets\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:96;a:4:{s:1:\"a\";i:97;s:1:\"b\";s:22:\"manage_support_tickets\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:97;a:4:{s:1:\"a\";i:98;s:1:\"b\";s:21:\"create_support_ticket\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:98;a:4:{s:1:\"a\";i:99;s:1:\"b\";s:24:\"view_own_support_tickets\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:99;a:4:{s:1:\"a\";i:100;s:1:\"b\";s:20:\"view_hr_job_postings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:100;a:4:{s:1:\"a\";i:101;s:1:\"b\";s:22:\"manage_hr_job_postings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:101;a:4:{s:1:\"a\";i:102;s:1:\"b\";s:20:\"view_hr_applications\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:102;a:4:{s:1:\"a\";i:103;s:1:\"b\";s:22:\"manage_hr_applications\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:103;a:4:{s:1:\"a\";i:104;s:1:\"b\";s:18:\"view_hr_interviews\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:104;a:4:{s:1:\"a\";i:105;s:1:\"b\";s:20:\"manage_hr_interviews\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:105;a:4:{s:1:\"a\";i:106;s:1:\"b\";s:22:\"view_platform_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:106;a:4:{s:1:\"a\";i:107;s:1:\"b\";s:24:\"manage_platform_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:107;a:4:{s:1:\"a\";i:108;s:1:\"b\";s:21:\"view_platform_finance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:108;a:4:{s:1:\"a\";i:109;s:1:\"b\";s:23:\"manage_platform_finance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:109;a:4:{s:1:\"a\";i:110;s:1:\"b\";s:27:\"view_platform_subscriptions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:110;a:4:{s:1:\"a\";i:111;s:1:\"b\";s:19:\"view_tenant_finance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;i:4;i:9;}}i:111;a:4:{s:1:\"a\";i:112;s:1:\"b\";s:23:\"view_tenant_commissions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;i:4;i:9;}}i:112;a:4:{s:1:\"a\";i:113;s:1:\"b\";s:26:\"manage_tenant_subscription\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:7;i:2;i:8;i:3;i:9;}}i:113;a:4:{s:1:\"a\";i:114;s:1:\"b\";s:20:\"view_own_commissions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;i:4;i:9;}}i:114;a:4:{s:1:\"a\";i:115;s:1:\"b\";s:24:\"view_discovery_analytics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:7;i:2;i:8;i:3;i:9;}}i:115;a:4:{s:1:\"a\";i:116;s:1:\"b\";s:18:\"view_crm_customers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:116;a:4:{s:1:\"a\";i:117;s:1:\"b\";s:20:\"manage_crm_customers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:117;a:4:{s:1:\"a\";i:118;s:1:\"b\";s:21:\"view_crm_interactions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:118;a:4:{s:1:\"a\";i:119;s:1:\"b\";s:23:\"manage_crm_interactions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:119;a:4:{s:1:\"a\";i:120;s:1:\"b\";s:14:\"view_crm_tasks\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:120;a:4:{s:1:\"a\";i:121;s:1:\"b\";s:16:\"manage_crm_tasks\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:121;a:4:{s:1:\"a\";i:122;s:1:\"b\";s:15:\"manage_crm_tags\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:122;a:4:{s:1:\"a\";i:123;s:1:\"b\";s:16:\"view_crm_reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:123;a:4:{s:1:\"a\";i:124;s:1:\"b\";s:22:\"view_crm_conversations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:124;a:4:{s:1:\"a\";i:125;s:1:\"b\";s:24:\"manage_crm_conversations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:125;a:4:{s:1:\"a\";i:126;s:1:\"b\";s:18:\"view_scm_suppliers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:126;a:4:{s:1:\"a\";i:127;s:1:\"b\";s:20:\"manage_scm_suppliers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:127;a:4:{s:1:\"a\";i:128;s:1:\"b\";s:24:\"view_scm_purchase_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:128;a:4:{s:1:\"a\";i:129;s:1:\"b\";s:26:\"manage_scm_purchase_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:129;a:4:{s:1:\"a\";i:130;s:1:\"b\";s:27:\"approve_scm_purchase_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;i:4;i:9;}}i:130;a:4:{s:1:\"a\";i:131;s:1:\"b\";s:17:\"receive_scm_stock\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:131;a:4:{s:1:\"a\";i:132;s:1:\"b\";s:24:\"view_scm_stock_movements\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:132;a:4:{s:1:\"a\";i:133;s:1:\"b\";s:28:\"manage_scm_stock_adjustments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}}s:5:\"roles\";a:9:{i:0;a:6:{s:1:\"a\";i:1;s:1:\"j\";N;s:1:\"b\";s:14:\"platform_admin\";s:1:\"k\";i:1;s:1:\"l\";s:68:\"Platform owner/admin who manages the website and platform operations\";s:1:\"c\";s:3:\"web\";}i:1;a:6:{s:1:\"a\";i:2;s:1:\"j\";N;s:1:\"b\";s:5:\"owner\";s:1:\"k\";i:1;s:1:\"l\";s:70:\"The Owner - high-level authority, handles final approvals and finances\";s:1:\"c\";s:3:\"web\";}i:2;a:6:{s:1:\"a\";i:3;s:1:\"j\";N;s:1:\"b\";s:14:\"branch_manager\";s:1:\"k\";i:1;s:1:\"l\";s:43:\"Branch Manager who handles daily operations\";s:1:\"c\";s:3:\"web\";}i:3;a:6:{s:1:\"a\";i:5;s:1:\"j\";N;s:1:\"b\";s:5:\"staff\";s:1:\"k\";i:1;s:1:\"l\";s:51:\"Staff defined by role name (Secretary, Nurse, etc.)\";s:1:\"c\";s:3:\"web\";}i:4;a:6:{s:1:\"a\";i:7;s:1:\"j\";i:1;s:1:\"b\";s:5:\"Owner\";s:1:\"k\";i:0;s:1:\"l\";s:70:\"Full access to all tenant features. Auto-generated on tenant creation.\";s:1:\"c\";s:3:\"web\";}i:5;a:6:{s:1:\"a\";i:8;s:1:\"j\";i:2;s:1:\"b\";s:5:\"Owner\";s:1:\"k\";i:0;s:1:\"l\";s:70:\"Full access to all tenant features. Auto-generated on tenant creation.\";s:1:\"c\";s:3:\"web\";}i:6;a:6:{s:1:\"a\";i:6;s:1:\"j\";N;s:1:\"b\";s:7:\"patient\";s:1:\"k\";i:1;s:1:\"l\";s:41:\"Patient user seeking dermatology services\";s:1:\"c\";s:3:\"web\";}i:7;a:6:{s:1:\"a\";i:4;s:1:\"j\";N;s:1:\"b\";s:13:\"dermatologist\";s:1:\"k\";i:1;s:1:\"l\";s:48:\"Licensed dermatologist for medical consultations\";s:1:\"c\";s:3:\"web\";}i:8;a:6:{s:1:\"a\";i:9;s:1:\"j\";i:2;s:1:\"b\";s:7:\"Finance\";s:1:\"k\";i:0;s:1:\"l\";N;s:1:\"c\";s:3:\"web\";}}}', 1790273855),
('dermaappuser:2:consultations_last_seen_at', 's:19:\"2026-09-24 02:22:58\";', 1797963778);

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
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `clinic_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('active','converted','abandoned') NOT NULL DEFAULT 'active',
  `converted_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `tenant_id`, `user_id`, `clinic_id`, `status`, `converted_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, NULL, 3, 1, 'converted', '2026-09-23 01:32:29', '2026-09-16 16:49:16', '2026-09-09 16:49:16', '2026-09-23 01:32:29'),
(2, NULL, 6, NULL, 'active', NULL, '2026-09-28 16:26:13', '2026-09-21 16:26:13', '2026-09-21 16:26:13'),
(3, NULL, 3, NULL, 'active', NULL, '2026-09-30 01:32:31', '2026-09-23 01:32:31', '2026-09-23 01:32:31');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cart_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `unit_price` decimal(10,2) NOT NULL COMMENT 'Price at time of adding',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`id`, `cart_id`, `product_id`, `quantity`, `unit_price`, `created_at`, `updated_at`) VALUES
(1, 1, 8, 1, 149.00, '2026-09-23 01:29:54', '2026-09-23 01:30:09'),
(2, 1, 9, 1, 899.00, '2026-09-23 01:30:45', '2026-09-23 01:30:45');

-- --------------------------------------------------------

--
-- Table structure for table `clinics`
--

CREATE TABLE `clinics` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `owner_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `logo_path` varchar(2048) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `landline_number` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `province` varchar(100) DEFAULT NULL,
  `postal_code` varchar(20) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `operating_hours` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`operating_hours`)),
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `booking_policies` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`booking_policies`)),
  `setup_status` enum('draft','pending_review','approved','rejected') NOT NULL DEFAULT 'draft',
  `rejection_reason` text DEFAULT NULL,
  `submitted_at` timestamp NULL DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `subscription_plan` enum('free','basic','premium') NOT NULL DEFAULT 'free',
  `subscription_expires_at` timestamp NULL DEFAULT NULL,
  `settings` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`settings`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `clinics`
--

INSERT INTO `clinics` (`id`, `tenant_id`, `owner_id`, `name`, `slug`, `description`, `logo_path`, `email`, `phone_number`, `landline_number`, `address`, `city`, `province`, `postal_code`, `latitude`, `longitude`, `operating_hours`, `is_active`, `booking_policies`, `setup_status`, `rejection_reason`, `submitted_at`, `approved_at`, `approved_by`, `verified_at`, `subscription_plan`, `subscription_expires_at`, `settings`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 2, 'DermaCare Clinic', 'dermacare-clinic-aah1h9', 'DermaCare Clinic is committed to providing personalized skin care solutions in a safe, effective, and professional environment. We help you achieve healthy, radiant skin with care you can trust.', NULL, 'Ychickolegaspi+DermaCare@gmail.com', '09695908385', NULL, 'DermaCare Clinic\r\nUnit 105, Anabu Commercial Building\r\nAnabu II-D, Imus City, Cavite 4103', 'Imus', 'Cavite', '4103', 14.37102365, 120.93857557, NULL, 1, NULL, 'approved', NULL, '2026-09-09 06:50:03', '2026-09-09 06:50:49', 1, '2026-09-09 06:50:49', 'free', NULL, NULL, '2026-09-09 06:47:49', '2026-09-09 06:50:49', NULL),
(2, 2, 4, 'Cavite Skin & Wellness Clinic', 'cavite-skin-wellness-clinic-4pgoam', 'A skin and wellness clinic offering dermatological consultations, facial treatments, acne management, and customized skincare recommendations.', NULL, 'lta.yftlegaspi@gmail.com', '09695908385', NULL, '45 Governor\'s Drive, General Trias, Cavite', 'General Trias', 'Cavite', '4107', 14.29072040, 120.90450900, NULL, 1, NULL, 'approved', NULL, '2026-09-10 13:20:24', '2026-09-10 13:21:30', 1, '2026-09-10 13:21:30', 'free', NULL, NULL, '2026-09-10 13:03:05', '2026-09-10 13:21:30', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `clinic_holidays`
--

CREATE TABLE `clinic_holidays` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `clinic_id` bigint(20) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` enum('holiday','blackout') NOT NULL DEFAULT 'holiday',
  `is_recurring` tinyint(1) NOT NULL DEFAULT 0,
  `reason` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clinic_invitations`
--

CREATE TABLE `clinic_invitations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `clinic_id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `invited_by` bigint(20) UNSIGNED NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'dermatologist',
  `token` varchar(100) NOT NULL,
  `status` enum('pending','accepted','expired','cancelled') NOT NULL DEFAULT 'pending',
  `expires_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `accepted_at` timestamp NULL DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `clinic_invitations`
--

INSERT INTO `clinic_invitations` (`id`, `clinic_id`, `email`, `invited_by`, `role`, `token`, `status`, `expires_at`, `accepted_at`, `first_name`, `last_name`, `message`, `created_at`, `updated_at`) VALUES
(1, 2, 'dermaapp.staff@gmail.com', 4, 'staff', 'OkhWXzJkXEZYAjohzSwxzmPrpfbvVuHdVDyqC8WmYl6cKgWtX4lntltceUp3xunn', 'accepted', '2026-09-10 13:34:57', '2026-09-10 13:34:57', NULL, NULL, NULL, '2026-09-10 13:28:40', '2026-09-10 13:34:57'),
(2, 2, 'legaspi.ychicko090604@gmail.com', 4, 'dermatologist', 'ZJuE5Smzklw2pC6l7WArpEa0HlbGg373dPxmR5xYRuR8zceR5lCTTkT85ij9JGbg', 'accepted', '2026-09-23 17:25:55', '2026-09-23 17:25:55', NULL, NULL, NULL, '2026-09-23 17:23:52', '2026-09-23 17:25:55'),
(3, 1, 'aleyahderma@gmail.com', 2, 'staff', 'aEkpRths74clHm1Jl5K56lmdMbr3RDNQblgDEj2pHWWtFDSSOUa59VNV0gl3jbbU', 'accepted', '2026-09-24 02:37:16', '2026-09-24 02:37:16', NULL, NULL, NULL, '2026-09-24 02:35:51', '2026-09-24 02:37:16');

-- --------------------------------------------------------

--
-- Table structure for table `clinic_users`
--

CREATE TABLE `clinic_users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `clinic_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `role_in_clinic` varchar(255) NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `joined_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `clinic_users`
--

INSERT INTO `clinic_users` (`id`, `clinic_id`, `user_id`, `role_in_clinic`, `is_primary`, `joined_at`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 'owner', 1, '2026-09-09 06:47:49', 'active', NULL, NULL),
(2, 2, 4, 'owner', 1, '2026-09-10 13:03:05', 'active', NULL, NULL),
(3, 2, 5, 'Finance', 0, '2026-09-10 13:34:57', 'active', NULL, NULL),
(4, 2, 7, 'dermatologist', 0, '2026-09-23 17:25:55', 'active', NULL, NULL),
(5, 1, 8, 'staff', 0, '2026-09-24 02:37:16', 'active', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `consultations`
--

CREATE TABLE `consultations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `consultation_number` varchar(50) NOT NULL,
  `patient_id` bigint(20) UNSIGNED DEFAULT NULL,
  `dermatologist_id` bigint(20) UNSIGNED DEFAULT NULL,
  `clinic_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` enum('online_chat','online_video','in_person') NOT NULL DEFAULT 'online_chat',
  `status` enum('pending','assigned','in_progress','completed','cancelled') NOT NULL DEFAULT 'pending',
  `priority` enum('low','normal','high','urgent') NOT NULL DEFAULT 'normal',
  `chief_complaint` text NOT NULL,
  `symptoms` text DEFAULT NULL,
  `duration_of_symptoms` varchar(255) DEFAULT NULL,
  `previous_treatments` text DEFAULT NULL,
  `allergies` text DEFAULT NULL,
  `medications` text DEFAULT NULL,
  `requested_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `scheduled_at` timestamp NULL DEFAULT NULL,
  `assigned_at` timestamp NULL DEFAULT NULL,
  `started_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `closed_by` enum('patient','dermatologist','system') DEFAULT NULL,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `cancellation_reason` text DEFAULT NULL,
  `consultation_fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `is_paid` tinyint(1) NOT NULL DEFAULT 0,
  `paid_at` timestamp NULL DEFAULT NULL,
  `payment_reference` varchar(255) DEFAULT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `rating` tinyint(4) DEFAULT NULL COMMENT '1-5 rating',
  `review` text DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `consultations`
--

INSERT INTO `consultations` (`id`, `tenant_id`, `consultation_number`, `patient_id`, `dermatologist_id`, `clinic_id`, `type`, `status`, `priority`, `chief_complaint`, `symptoms`, `duration_of_symptoms`, `previous_treatments`, `allergies`, `medications`, `requested_at`, `scheduled_at`, `assigned_at`, `started_at`, `completed_at`, `closed_by`, `cancelled_at`, `cancellation_reason`, `consultation_fee`, `is_paid`, `paid_at`, `payment_reference`, `payment_method`, `rating`, `review`, `reviewed_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'CONS-20260922-AF6E46', 3, 2, 1, 'online_chat', 'in_progress', 'normal', 'I noticed red, itchy rashes on the back of my right hand that started about 4 days ago. There\'s mild swelling and small bumps that feel warm to the touch. It gets itchier at night and slightly worse after I use dishwashing soap or hand sanitizer. No fever, but I\'m concerned it might be an allergic reaction.', NULL, 'less_than_week', NULL, NULL, NULL, '2026-09-21 17:02:13', '2026-09-23 01:00:00', '2026-09-21 17:07:02', '2026-09-23 01:10:59', NULL, NULL, NULL, NULL, 1200.00, 1, '2026-09-21 17:08:54', 'PM-BCADF5E04AA1', 'gcash', NULL, NULL, NULL, '2026-09-21 17:02:13', '2026-09-23 01:10:59');

-- --------------------------------------------------------

--
-- Table structure for table `consultation_images`
--

CREATE TABLE `consultation_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `consultation_id` bigint(20) UNSIGNED NOT NULL,
  `image_path` varchar(2048) NOT NULL,
  `image_metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`image_metadata`)),
  `image_type` enum('initial','progress','other') NOT NULL DEFAULT 'initial',
  `body_part` varchar(255) DEFAULT NULL,
  `angle` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `consultation_images`
--

INSERT INTO `consultation_images` (`id`, `consultation_id`, `image_path`, `image_metadata`, `image_type`, `body_part`, `angle`, `notes`, `order`, `created_at`, `updated_at`) VALUES
(1, 1, 'consultations/images/3bskgRqAZdlGWE2Y8LXF9t7eJXoAUMMrqmPoncEJ.png', '{\"width\":768,\"height\":508,\"size_bytes\":243267,\"mime_type\":\"image\\/png\"}', 'initial', NULL, NULL, NULL, 0, '2026-09-21 17:02:14', '2026-09-21 17:02:14');

-- --------------------------------------------------------

--
-- Table structure for table `consultation_messages`
--

CREATE TABLE `consultation_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `consultation_id` bigint(20) UNSIGNED NOT NULL,
  `sender_id` bigint(20) UNSIGNED NOT NULL,
  `sender_type` enum('patient','dermatologist') NOT NULL,
  `message_type` enum('text','image','system','recommendation') DEFAULT 'text',
  `is_auto_reply` tinyint(1) NOT NULL DEFAULT 0,
  `message` text DEFAULT NULL,
  `image_path` varchar(2048) DEFAULT NULL,
  `image_metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`image_metadata`)),
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `service_id` bigint(20) UNSIGNED DEFAULT NULL,
  `recommendation_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`recommendation_data`)),
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `consultation_messages`
--

INSERT INTO `consultation_messages` (`id`, `consultation_id`, `sender_id`, `sender_type`, `message_type`, `is_auto_reply`, `message`, `image_path`, `image_metadata`, `product_id`, `service_id`, `recommendation_data`, `is_read`, `read_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 2, 'dermatologist', 'system', 0, 'New consultation request from Karen Angela Carullo\nChief Complaint: I noticed red, itchy rashes on the back of my right hand that started about 4 days ago. There\'s mild swelling and small bumps that feel warm to the touch. It gets itchier at night and slightly worse after I use dishwashing soap or hand sanitizer. No fever, but I\'m concerned it might be an allergic reaction.\nDuration: Less than a week', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:11:05', '2026-09-21 17:02:14', '2026-09-23 01:11:05', NULL),
(2, 1, 2, 'dermatologist', 'system', 0, 'Dermatologist has accepted your booking. Please proceed with payment to start the conversation.', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:11:05', '2026-09-21 17:07:02', '2026-09-23 01:11:05', NULL),
(3, 1, 2, 'dermatologist', 'system', 0, 'Payment confirmed! Your consultation is scheduled for Sep 23, 2026 at 9:00 AM. Chat will open at that time.', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:11:05', '2026-09-21 17:08:54', '2026-09-23 01:11:05', NULL),
(4, 1, 2, 'dermatologist', 'system', 0, 'Your scheduled time has arrived. The chat is now open!', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:11:05', '2026-09-23 01:10:59', '2026-09-23 01:11:05', NULL),
(5, 1, 3, 'patient', 'text', 0, 'Good morning, Dr. Legaspi! Thank you for accepting my consultation.', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:11:49', '2026-09-23 01:11:38', '2026-09-23 01:11:49', NULL),
(6, 1, 2, 'dermatologist', 'text', 1, 'Thank you for your message. Dr. Ychicko Frian T Legaspi has been notified and will reply as soon as they are available. If this is a medical emergency, please go to the nearest hospital. This is an automated reply.', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:11:39', '2026-09-23 01:11:39', '2026-09-23 01:11:39', NULL),
(7, 1, 2, 'dermatologist', 'text', 0, 'Good morning, Karen! No problem at all. I\'ve reviewed your chief complaint — the rash on the back of your right hand. Can you tell me a bit more about how it looks right now?', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:12:11', '2026-09-23 01:12:09', '2026-09-23 01:12:11', NULL),
(8, 1, 3, 'patient', 'text', 0, 'It\'s still red and slightly raised, with tiny bumps clustered together. The skin around it feels a bit dry and tight too.', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:12:26', '2026-09-23 01:12:25', '2026-09-23 01:12:26', NULL),
(9, 1, 2, 'dermatologist', 'text', 0, 'I see. Does it feel painful, or mostly itchy?', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:12:47', '2026-09-23 01:12:45', '2026-09-23 01:12:47', NULL),
(10, 1, 3, 'patient', 'text', 0, 'Mostly itchy, especially at night. It\'s not really painful unless I scratch it too much.', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:13:05', '2026-09-23 01:13:04', '2026-09-23 01:13:05', NULL),
(11, 1, 2, 'dermatologist', 'text', 0, 'Understood. You mentioned it gets worse after using dishwashing soap or hand sanitizer — do you notice the reaction happening quickly after contact, like within minutes, or more gradually over a few hours?', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:13:26', '2026-09-23 01:13:25', '2026-09-23 01:13:26', NULL),
(12, 1, 3, 'patient', 'text', 0, 'More gradually, usually a few hours after. It doesn\'t happen immediately.', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:13:43', '2026-09-23 01:13:42', '2026-09-23 01:13:43', NULL),
(13, 1, 2, 'dermatologist', 'text', 0, 'That\'s helpful. Based on the pattern you\'re describing — location, gradual onset after contact with soap and sanitizer, and nighttime itching — this looks consistent with contact dermatitis, likely irritant or mild allergic type. Could you upload a clear photo of the affected area so I can confirm?', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:14:11', '2026-09-23 01:14:10', '2026-09-23 01:14:11', NULL),
(14, 1, 3, 'patient', 'text', 0, 'Sure, uploading it now.', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:14:32', '2026-09-23 01:14:31', '2026-09-23 01:14:32', NULL),
(15, 1, 3, 'patient', 'image', 0, NULL, 'consultations/1/messages/2Ssi6050hTs8WYYZJe0y5lBrQu2TWSFisgEuBa1a.png', '{\"width\":768,\"height\":508,\"size_bytes\":243267,\"mime_type\":\"image\\/png\"}', NULL, NULL, NULL, 1, '2026-09-23 01:14:39', '2026-09-23 01:14:39', '2026-09-23 01:14:39', NULL),
(16, 1, 2, 'dermatologist', 'text', 0, 'Thank you, this confirms what I suspected. The redness and small bumps are typical of contact dermatitis. I\'ll recommend a mild topical corticosteroid cream and a fragrance-free moisturizer. Please avoid direct contact with dishwashing soap and alcohol-based sanitizers for now — use gloves if needed.', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:14:59', '2026-09-23 01:14:57', '2026-09-23 01:14:59', NULL),
(17, 1, 3, 'patient', 'text', 0, 'Got it, thank you so much! Should I follow up if it doesn\'t improve?', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:15:11', '2026-09-23 01:15:10', '2026-09-23 01:15:11', NULL),
(18, 1, 2, 'dermatologist', 'text', 0, 'Yes, if there\'s no improvement within 5-7 days, or if it worsens, please book a follow-up consultation so we can reassess. Take care, Karen!', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:15:29', '2026-09-23 01:15:27', '2026-09-23 01:15:29', NULL),
(19, 1, 3, 'patient', 'text', 0, 'Will do. Thank you, Doctor!', NULL, NULL, NULL, NULL, NULL, 1, '2026-09-23 01:15:40', '2026-09-23 01:15:39', '2026-09-23 01:15:40', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `credential_submissions`
--

CREATE TABLE `credential_submissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `credential_type` enum('clinic','dermatologist') NOT NULL DEFAULT 'dermatologist',
  `clinic_id` bigint(20) UNSIGNED DEFAULT NULL,
  `medical_license_path` varchar(2048) DEFAULT NULL,
  `medical_license_number` varchar(100) DEFAULT NULL,
  `government_id_path` varchar(2048) DEFAULT NULL,
  `government_id_number` varchar(100) DEFAULT NULL,
  `selfie_photo_path` varchar(2048) DEFAULT NULL,
  `signature_path` text DEFAULT NULL,
  `clinic_documents_path` varchar(2048) DEFAULT NULL,
  `business_permit_path` text DEFAULT NULL,
  `business_permit_number` varchar(100) DEFAULT NULL,
  `dti_registration_path` text DEFAULT NULL,
  `dti_registration_number` varchar(100) DEFAULT NULL,
  `bir_registration_path` text DEFAULT NULL,
  `doh_lto_path` text DEFAULT NULL,
  `sanitary_permit_path` text DEFAULT NULL,
  `prc_license_number` varchar(100) DEFAULT NULL,
  `specializations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`specializations`)),
  `years_of_experience` int(11) DEFAULT NULL,
  `consultation_fee` decimal(10,2) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `education` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`education`)),
  `certifications` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`certifications`)),
  `additional_notes` text DEFAULT NULL,
  `submitted_at` timestamp NULL DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('pending','under_review','approved','rejected') NOT NULL DEFAULT 'pending',
  `admin_notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `credential_submissions`
--

INSERT INTO `credential_submissions` (`id`, `user_id`, `credential_type`, `clinic_id`, `medical_license_path`, `medical_license_number`, `government_id_path`, `government_id_number`, `selfie_photo_path`, `signature_path`, `clinic_documents_path`, `business_permit_path`, `business_permit_number`, `dti_registration_path`, `dti_registration_number`, `bir_registration_path`, `doh_lto_path`, `sanitary_permit_path`, `prc_license_number`, `specializations`, `years_of_experience`, `consultation_fee`, `bio`, `education`, `certifications`, `additional_notes`, `submitted_at`, `reviewed_at`, `reviewed_by`, `status`, `admin_notes`, `created_at`, `updated_at`) VALUES
(1, 2, 'clinic', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'credentials/clinic/1/vXlLWXXNw3Ox9o3OnUoZsx8nZuJ7Z9tY4MxxBnNH.jpg', NULL, 'credentials/clinic/1/Nw81flFw9Ko0mG8mmQftHAx2RYh5pi2GRbWCGpZp.jpg', NULL, 'credentials/clinic/1/4ICLpekIUCCx858LesLMVnTPbyyiisG2e4CAFw5M.jpg', 'credentials/clinic/1/cq9mC77bm9eXlka3V0haILzvfOWNok86RwV0GiiQ.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-09-09 06:50:03', '2026-09-09 06:50:49', 1, 'approved', NULL, '2026-09-09 06:48:05', '2026-09-09 06:50:49'),
(2, 2, 'dermatologist', 1, 'credential-documents/sxntyFNvoJBGSnMUoRCYtEcQYjXBfTP2tcx6Jh2P.jpg', '0123456', 'credential-documents/BGc7Yz5OMxTWJD3s1Pt9DeonVvoft7AYnR3xwYp1.png', '1234-5678-9012-3456', 'credential-documents/MdMXr8KEe12jslRInK6ZZ9zWZTF3Q5kNkgGVKgnH.jpg', 'credentials/signatures/GvlzcNPpibDkztpAEsVPCvYnShH9hLOhLAEh1TnN.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0123456', '[\"General Dermatology\",\"Cosmetic\\/Aesthetic Dermatology\",\"Clinical Dermatology\",\"Laser & Light Therapy\"]', 8, 1200.00, 'Dr. Ychicko Legaspi is a board-certified dermatologist dedicated to helping patients achieve healthy, radiant skin through personalized and evidence-based treatments. With years of experience in medical and cosmetic dermatology, he specializes in acne management, skin rejuvenation, laser procedures, and preventive skin care. Dr. Legaspi is committed to providing compassionate, professional, and patient-centered care in a comfortable clinical environment.', '[{\"degree\":\"Bachelor of Science in Medical Technology\",\"institution\":\"De La Salle Medical and Health Sciences Institute Dasmari\\u00f1as City, Cavite\",\"year\":\"2012\"},{\"degree\":\"Doctor of Medicine (M.D.)\",\"institution\":\"University of Santo Tomas Faculty of Medicine and Surgery Manila, Philippines\",\"year\":\"2016\"}]', '[{\"name\":\"Diplomate, Philippine Dermatological Society (PDS)\",\"year\":\"2021\"},{\"name\":\"Advanced Certificate in Cosmetic Dermatology and Laser Medicine\",\"year\":\"2026\"}]', NULL, '2026-09-09 06:49:56', '2026-09-09 06:51:00', 1, 'approved', NULL, '2026-09-09 06:49:56', '2026-09-09 06:51:00'),
(3, 4, 'clinic', 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'credentials/clinic/2/YgHd6ugZ9JETQTKGdtHngRpLhZc3oyobMNQGEX6I.png', NULL, 'credentials/clinic/2/WH7xO9PsnbeG8oTbrml4HyVuNPzXWJutgL5MmjEd.jpg', NULL, 'credentials/clinic/2/kwC7FBf5zbRHCK33DR0xTJlM6SEW1MqDc6cEKlCu.png', 'credentials/clinic/2/eZi5zWGFViiow87Y2oGvzWs3QnZHPeb4Sda3OnNT.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-09-10 13:20:24', '2026-09-10 13:21:30', 1, 'approved', NULL, '2026-09-10 13:20:19', '2026-09-10 13:21:30'),
(4, 7, 'dermatologist', NULL, 'credentials/medical_licenses/ZdNhxr3JzfrrsXsTTlU0BKQDaaGE1mImfmG8SW90.jpg', 'MD-2017-04521', 'credentials/government_ids/VJoePTxFSoKhg47lxBLadD2m9ZcmgkCCtyywCj02.png', 'PSA-1990-08-14-021458', 'credentials/selfie_photos/JPrMzH22qchXLYUxiTXEH4JMUmg8z4d4ept8Yad4.jpg', 'credentials/signatures/TmLcXXJMx9MdFP6tcn0VkTqqZ4LZ8rvhIqSjnieX.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0123456', '[\"General Dermatology\",\"Pigmentation Disorders\",\"Skin Rejuvenation\",\"Acne & Acne Scarring\"]', 5, 800.00, 'I am a dermatology professional with experience in managing common skin conditions, acne, pigmentation, and skin rejuvenation concerns. I focus on providing personalized treatment plans based on each patient\'s skin condition, lifestyle, and goals.', '[{\"degree\":\"Bachelor of Science in Biology\",\"institution\":\"Southern Luzon College\",\"year\":\"2023\"},{\"degree\":\"Doctor of Medicine (MD)\",\"institution\":\"Cavite Medical University\",\"year\":\"2017\"},{\"degree\":\"Dermatology Residency Training\",\"institution\":\"Cavite Medical Center\",\"year\":\"2021\"}]', NULL, NULL, '2026-09-23 17:34:53', '2026-09-23 17:41:22', 1, 'approved', NULL, '2026-09-23 17:34:53', '2026-09-23 17:41:22');

-- --------------------------------------------------------

--
-- Table structure for table `crm_conversations`
--

CREATE TABLE `crm_conversations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `assigned_to` bigint(20) UNSIGNED DEFAULT NULL,
  `subject` varchar(255) NOT NULL,
  `category` enum('general','order','consultation','appointment','product','billing','complaint','other') NOT NULL DEFAULT 'general',
  `status` enum('open','awaiting_patient','awaiting_staff','resolved','closed') NOT NULL DEFAULT 'open',
  `priority` enum('low','normal','high','urgent') NOT NULL DEFAULT 'normal',
  `related_type` varchar(255) DEFAULT NULL,
  `related_id` bigint(20) UNSIGNED DEFAULT NULL,
  `last_message_at` datetime DEFAULT NULL,
  `resolved_at` datetime DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `crm_conversations`
--

INSERT INTO `crm_conversations` (`id`, `tenant_id`, `user_id`, `customer_id`, `assigned_to`, `subject`, `category`, `status`, `priority`, `related_type`, `related_id`, `last_message_at`, `resolved_at`, `closed_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 3, 1, NULL, 'I would like to ask about your services', 'consultation', 'awaiting_staff', 'normal', NULL, NULL, '2026-09-23 09:38:02', NULL, NULL, '2026-09-23 01:38:02', '2026-09-23 01:38:02', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `crm_customers`
--

CREATE TABLE `crm_customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `source` enum('walk_in','online','referral','social_media','imported','other') NOT NULL DEFAULT 'online',
  `status` enum('active','inactive','churned') NOT NULL DEFAULT 'active',
  `segment` enum('new','regular','loyal','vip') NOT NULL DEFAULT 'new',
  `lifetime_value` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_orders` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `total_consultations` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `total_appointments` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `last_interaction_at` datetime DEFAULT NULL,
  `last_purchase_at` datetime DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `custom_fields` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`custom_fields`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `crm_customers`
--

INSERT INTO `crm_customers` (`id`, `tenant_id`, `user_id`, `first_name`, `last_name`, `email`, `phone`, `source`, `status`, `segment`, `lifetime_value`, `total_orders`, `total_consultations`, `total_appointments`, `last_interaction_at`, `last_purchase_at`, `notes`, `custom_fields`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 3, 'Karen', 'Angela Carullo', 'karencarullo00@gmail.com', NULL, 'online', 'active', 'new', 1148.00, 1, 1, 0, '2026-09-23 09:32:29', '2026-09-23 09:32:29', NULL, NULL, '2026-09-21 17:02:13', '2026-09-23 01:32:29', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `crm_customer_tag`
--

CREATE TABLE `crm_customer_tag` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `tag_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `crm_interactions`
--

CREATE TABLE `crm_interactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` enum('note','call','email','consultation','order','appointment','support_chat','other') NOT NULL DEFAULT 'note',
  `subject` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `interaction_date` datetime DEFAULT NULL,
  `next_follow_up_date` date DEFAULT NULL,
  `related_type` varchar(255) DEFAULT NULL,
  `related_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `crm_interactions`
--

INSERT INTO `crm_interactions` (`id`, `tenant_id`, `customer_id`, `user_id`, `type`, `subject`, `notes`, `interaction_date`, `next_follow_up_date`, `related_type`, `related_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 3, 'consultation', 'Consultation CONS-20260922-AF6E46 created', NULL, '2026-09-22 01:02:13', NULL, 'App\\Models\\Consultation', 1, '2026-09-21 17:02:13', '2026-09-21 17:02:13'),
(2, 1, 1, 3, 'order', 'Order ORD-2026-00001 placed', NULL, '2026-09-23 09:32:29', NULL, 'App\\Models\\Order', 1, '2026-09-23 01:32:29', '2026-09-23 01:32:29'),
(3, 1, 1, 3, 'support_chat', 'I would like to ask about your services', 'Support conversation initiated by patient.', NULL, NULL, 'App\\Models\\CrmConversation', 1, '2026-09-23 01:38:02', '2026-09-23 01:38:02');

-- --------------------------------------------------------

--
-- Table structure for table `crm_messages`
--

CREATE TABLE `crm_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `conversation_id` bigint(20) UNSIGNED NOT NULL,
  `sender_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sender_type` enum('patient','staff') NOT NULL,
  `message_type` enum('text','image','system') NOT NULL DEFAULT 'text',
  `is_auto_reply` tinyint(1) NOT NULL DEFAULT 0,
  `message` text DEFAULT NULL,
  `image_path` varchar(2048) DEFAULT NULL,
  `image_metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`image_metadata`)),
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `crm_messages`
--

INSERT INTO `crm_messages` (`id`, `conversation_id`, `sender_id`, `sender_type`, `message_type`, `is_auto_reply`, `message`, `image_path`, `image_metadata`, `is_read`, `read_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 3, 'patient', 'text', 0, 'does your services have to be booked in advance? And if so, what is the timeframe of booking a service? Thank you!', NULL, NULL, 0, NULL, '2026-09-23 01:38:02', '2026-09-23 01:38:02', NULL),
(2, 1, NULL, 'staff', 'text', 1, 'Thank you for reaching out to clinic support. We have received your message and a member of our team will get back to you as soon as possible. This is an automated reply.', NULL, NULL, 1, '2026-09-23 01:38:02', '2026-09-23 01:38:02', '2026-09-23 01:38:02', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `crm_tags`
--

CREATE TABLE `crm_tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `color` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `crm_tasks`
--

CREATE TABLE `crm_tasks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `assigned_to` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `priority` enum('low','medium','high','urgent') NOT NULL DEFAULT 'medium',
  `status` enum('pending','in_progress','completed','cancelled') NOT NULL DEFAULT 'pending',
  `completed_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dermatologist_blocked_dates`
--

CREATE TABLE `dermatologist_blocked_dates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `dermatologist_id` bigint(20) UNSIGNED NOT NULL,
  `blocked_date` date NOT NULL,
  `start_time` time DEFAULT NULL COMMENT 'Null = entire day blocked',
  `end_time` time DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dermatologist_break_times`
--

CREATE TABLE `dermatologist_break_times` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `dermatologist_id` bigint(20) UNSIGNED NOT NULL,
  `day_of_week` tinyint(4) NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `label` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dermatologist_break_times`
--

INSERT INTO `dermatologist_break_times` (`id`, `dermatologist_id`, `day_of_week`, `start_time`, `end_time`, `label`, `created_at`, `updated_at`) VALUES
(1, 2, 1, '12:00:00', '13:00:00', 'Lunch Break', '2026-09-09 06:53:53', '2026-09-09 06:53:53'),
(2, 2, 2, '12:00:00', '13:00:00', 'Lunch Break', '2026-09-09 06:53:53', '2026-09-09 06:53:53'),
(3, 2, 3, '12:00:00', '13:00:00', 'Lunch Break', '2026-09-09 06:53:54', '2026-09-09 06:53:54'),
(4, 2, 4, '12:00:00', '13:00:00', 'Lunch Break', '2026-09-09 06:53:55', '2026-09-09 06:53:55'),
(5, 2, 5, '12:00:00', '13:00:00', 'Lunch Break', '2026-09-09 06:53:55', '2026-09-09 06:53:55');

-- --------------------------------------------------------

--
-- Table structure for table `dermatologist_profiles`
--

CREATE TABLE `dermatologist_profiles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `specialties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`specialties`)),
  `years_of_experience` int(11) NOT NULL DEFAULT 0,
  `consultation_fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `bio` text DEFAULT NULL,
  `education` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`education`)),
  `certifications` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`certifications`)),
  `is_accepting_patients` tinyint(1) NOT NULL DEFAULT 1,
  `average_rating` decimal(3,2) NOT NULL DEFAULT 0.00,
  `total_reviews` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dermatologist_profiles`
--

INSERT INTO `dermatologist_profiles` (`id`, `user_id`, `specialties`, `years_of_experience`, `consultation_fee`, `bio`, `education`, `certifications`, `is_accepting_patients`, `average_rating`, `total_reviews`, `created_at`, `updated_at`) VALUES
(1, 2, '[\"General Dermatology\",\"Cosmetic\\/Aesthetic Dermatology\",\"Clinical Dermatology\",\"Laser & Light Therapy\"]', 8, 1200.00, 'Dr. Ychicko Legaspi is a board-certified dermatologist dedicated to helping patients achieve healthy, radiant skin through personalized and evidence-based treatments. With years of experience in medical and cosmetic dermatology, he specializes in acne management, skin rejuvenation, laser procedures, and preventive skin care. Dr. Legaspi is committed to providing compassionate, professional, and patient-centered care in a comfortable clinical environment.', '[{\"degree\":\"Bachelor of Science in Medical Technology\",\"institution\":\"De La Salle Medical and Health Sciences Institute Dasmari\\u00f1as City, Cavite\",\"year\":\"2012\"},{\"degree\":\"Doctor of Medicine (M.D.)\",\"institution\":\"University of Santo Tomas Faculty of Medicine and Surgery Manila, Philippines\",\"year\":\"2016\"}]', '[{\"name\":\"Diplomate, Philippine Dermatological Society (PDS)\",\"year\":\"2021\"},{\"name\":\"Advanced Certificate in Cosmetic Dermatology and Laser Medicine\",\"year\":\"2026\"}]', 1, 0.00, 0, '2026-09-09 06:51:00', '2026-09-09 06:51:00'),
(2, 7, '[\"General Dermatology\",\"Pigmentation Disorders\",\"Skin Rejuvenation\",\"Acne & Acne Scarring\"]', 5, 800.00, 'I am a dermatology professional with experience in managing common skin conditions, acne, pigmentation, and skin rejuvenation concerns. I focus on providing personalized treatment plans based on each patient\'s skin condition, lifestyle, and goals.', '[{\"degree\":\"Bachelor of Science in Biology\",\"institution\":\"Southern Luzon College\",\"year\":\"2023\"},{\"degree\":\"Doctor of Medicine (MD)\",\"institution\":\"Cavite Medical University\",\"year\":\"2017\"},{\"degree\":\"Dermatology Residency Training\",\"institution\":\"Cavite Medical Center\",\"year\":\"2021\"}]', NULL, 1, 0.00, 0, '2026-09-23 17:25:55', '2026-09-23 17:41:22');

-- --------------------------------------------------------

--
-- Table structure for table `dermatologist_schedules`
--

CREATE TABLE `dermatologist_schedules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `dermatologist_id` bigint(20) UNSIGNED NOT NULL,
  `day_of_week` tinyint(4) NOT NULL COMMENT '0=Sunday, 1=Monday, ..., 6=Saturday',
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `slot_duration_minutes` int(11) NOT NULL DEFAULT 30,
  `max_consultations_per_slot` int(11) NOT NULL DEFAULT 1,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dermatologist_schedules`
--

INSERT INTO `dermatologist_schedules` (`id`, `dermatologist_id`, `day_of_week`, `start_time`, `end_time`, `slot_duration_minutes`, `max_consultations_per_slot`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 2, 0, '09:00:00', '17:00:00', 30, 1, 0, '2026-09-09 06:53:51', '2026-09-23 18:14:53'),
(2, 2, 1, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-09 06:53:51', '2026-09-23 18:14:53'),
(3, 2, 2, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-09 06:53:51', '2026-09-23 18:14:53'),
(4, 2, 3, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-09 06:53:51', '2026-09-23 18:14:53'),
(5, 2, 4, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-09 06:53:51', '2026-09-23 18:14:53'),
(6, 2, 5, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-09 06:53:51', '2026-09-23 18:14:53'),
(7, 2, 6, '09:00:00', '17:00:00', 30, 1, 0, '2026-09-09 06:53:51', '2026-09-23 18:14:53');

-- --------------------------------------------------------

--
-- Table structure for table `diagnoses`
--

CREATE TABLE `diagnoses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `consultation_id` bigint(20) UNSIGNED NOT NULL,
  `dermatologist_id` bigint(20) UNSIGNED NOT NULL,
  `condition_name` varchar(255) NOT NULL,
  `severity` enum('mild','moderate','severe') NOT NULL DEFAULT 'moderate',
  `description` text NOT NULL,
  `recommendations` text DEFAULT NULL,
  `follow_up_date` date DEFAULT NULL,
  `icd_codes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`icd_codes`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `diagnoses`
--

INSERT INTO `diagnoses` (`id`, `consultation_id`, `dermatologist_id`, `condition_name`, `severity`, `description`, `recommendations`, `follow_up_date`, `icd_codes`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 'Contact Dermatitis', 'mild', 'Patient presents with erythema and small papules on the dorsal aspect of the right hand, onset approximately 4 days prior to consultation. Skin appears dry with mild tightness around the affected area. Symptoms are pruritic, worsening at night, with gradual onset several hours after contact with dishwashing soap and alcohol-based hand sanitizer. No fever or signs of systemic involvement. Clinical presentation and photo review are consistent with irritant/mild allergic contact dermatitis.', 'Prescribe mild topical corticosteroid cream (e.g., hydrocortisone 1%) applied to affected area twice daily. Recommend fragrance-free, hypoallergenic moisturizer to restore skin barrier. Advise patient to avoid direct contact with dishwashing soap and alcohol-based sanitizers; use protective gloves when handling household chemicals. Follow-up recommended if no improvement within 5-7 days or if condition worsens.', '2026-10-01', NULL, '2026-09-23 01:16:41', '2026-09-23 01:16:41');

-- --------------------------------------------------------

--
-- Table structure for table `dss_product_conditions`
--

CREATE TABLE `dss_product_conditions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `condition_id` bigint(20) UNSIGNED NOT NULL,
  `relevance_score` decimal(3,2) NOT NULL DEFAULT 0.50,
  `is_contraindicated` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dss_service_conditions`
--

CREATE TABLE `dss_service_conditions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `service_id` bigint(20) UNSIGNED NOT NULL,
  `condition_id` bigint(20) UNSIGNED NOT NULL,
  `relevance_score` decimal(3,2) NOT NULL DEFAULT 0.50,
  `is_contraindicated` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dss_skin_conditions`
--

CREATE TABLE `dss_skin_conditions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(50) NOT NULL,
  `common_symptoms` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`common_symptoms`)),
  `body_areas` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`body_areas`)),
  `severity_levels` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`severity_levels`)),
  `risk_factors` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`risk_factors`)),
  `icd_code` varchar(20) DEFAULT NULL,
  `recommended_product_categories` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`recommended_product_categories`)),
  `recommended_service_categories` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`recommended_service_categories`)),
  `skin_types_affected` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`skin_types_affected`)),
  `contraindicated_ingredients` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`contraindicated_ingredients`)),
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dss_skin_conditions`
--

INSERT INTO `dss_skin_conditions` (`id`, `name`, `slug`, `description`, `category`, `common_symptoms`, `body_areas`, `severity_levels`, `risk_factors`, `icd_code`, `recommended_product_categories`, `recommended_service_categories`, `skin_types_affected`, `contraindicated_ingredients`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Acne Vulgaris', 'acne-vulgaris', 'Common skin condition causing pimples, blackheads, and whiteheads due to clogged pores.', 'inflammatory', '[\"pimples\",\"blackheads\",\"whiteheads\",\"oily skin\",\"inflammation\",\"redness\",\"scarring\"]', '[\"face\",\"chest\",\"back\",\"shoulders\"]', '[\"mild\",\"moderate\",\"severe\",\"cystic\"]', '[\"hormonal\",\"oily_skin\",\"stress\",\"diet\",\"genetics\"]', 'L70.0', '[\"cleanser\",\"moisturizer\",\"treatment\",\"sunscreen\"]', '[\"facial\",\"chemical_peel\",\"laser\"]', '[\"oily\",\"combination\"]', '[\"heavy_oils\",\"coconut_oil\"]', 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(2, 'Eczema (Atopic Dermatitis)', 'eczema-atopic-dermatitis', 'Chronic condition causing itchy, inflamed, dry skin patches.', 'inflammatory', '[\"itching\",\"dry skin\",\"redness\",\"cracking\",\"scaling\",\"thickened skin\",\"oozing\"]', '[\"face\",\"hands\",\"elbows\",\"knees\",\"neck\"]', '[\"mild\",\"moderate\",\"severe\"]', '[\"genetics\",\"allergies\",\"dry_climate\",\"stress\",\"irritants\"]', 'L20.9', '[\"moisturizer\",\"cleanser\",\"treatment\"]', '[\"consultation\"]', '[\"dry\",\"sensitive\"]', '[\"fragrances\",\"alcohol\",\"retinol\"]', 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(3, 'Psoriasis', 'psoriasis', 'Autoimmune condition causing rapid skin cell buildup resulting in thick, silvery scales.', 'autoimmune', '[\"thick patches\",\"silvery scales\",\"itching\",\"redness\",\"dry cracking skin\",\"burning\",\"joint pain\"]', '[\"scalp\",\"elbows\",\"knees\",\"lower back\",\"nails\"]', '[\"mild\",\"moderate\",\"severe\"]', '[\"genetics\",\"stress\",\"infections\",\"cold_weather\",\"smoking\"]', 'L40.0', '[\"moisturizer\",\"treatment\",\"shampoo\"]', '[\"phototherapy\",\"consultation\"]', '[\"all\"]', '[\"fragrances\",\"harsh_chemicals\"]', 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(4, 'Rosacea', 'rosacea', 'Chronic condition causing facial redness, visible blood vessels, and sometimes small bumps.', 'inflammatory', '[\"facial redness\",\"visible blood vessels\",\"bumps\",\"flushing\",\"burning\",\"eye irritation\",\"swelling\"]', '[\"face\",\"nose\",\"cheeks\",\"forehead\",\"chin\"]', '[\"mild\",\"moderate\",\"severe\"]', '[\"sun_exposure\",\"hot_beverages\",\"spicy_food\",\"alcohol\",\"stress\"]', 'L71.9', '[\"sunscreen\",\"moisturizer\",\"cleanser\"]', '[\"laser\",\"consultation\"]', '[\"sensitive\",\"dry\",\"combination\"]', '[\"retinol\",\"benzoyl_peroxide\",\"alcohol\",\"fragrances\"]', 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(5, 'Melasma', 'melasma', 'Dark, discolored patches on the skin, commonly on the face, caused by hormonal changes or sun exposure.', 'pigmentation', '[\"dark patches\",\"brown spots\",\"discoloration\",\"hyperpigmentation\"]', '[\"face\",\"forehead\",\"cheeks\",\"upper lip\",\"chin\"]', '[\"mild\",\"moderate\",\"severe\"]', '[\"sun_exposure\",\"hormonal\",\"pregnancy\",\"birth_control\",\"genetics\"]', 'L81.1', '[\"sunscreen\",\"treatment\",\"serum\"]', '[\"chemical_peel\",\"laser\",\"facial\"]', '[\"all\"]', '[]', 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(6, 'Contact Dermatitis', 'contact-dermatitis', 'Skin inflammation caused by direct contact with an irritant or allergen.', 'inflammatory', '[\"redness\",\"itching\",\"rash\",\"blisters\",\"burning\",\"swelling\",\"dry cracking skin\"]', '[\"hands\",\"face\",\"neck\",\"arms\",\"legs\"]', '[\"mild\",\"moderate\",\"severe\"]', '[\"chemical_exposure\",\"allergies\",\"occupation\",\"fragrances\"]', 'L25.9', '[\"moisturizer\",\"cleanser\"]', '[\"consultation\"]', '[\"sensitive\",\"all\"]', '[\"fragrances\",\"preservatives\",\"nickel\"]', 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(7, 'Fungal Skin Infection (Tinea)', 'fungal-skin-infection-tinea', 'Skin infection caused by fungi, including ringworm, athlete\'s foot, and jock itch.', 'infectious', '[\"ring-shaped rash\",\"itching\",\"redness\",\"scaling\",\"cracking\",\"peeling\"]', '[\"feet\",\"groin\",\"scalp\",\"body\",\"nails\"]', '[\"mild\",\"moderate\",\"severe\"]', '[\"moisture\",\"sweating\",\"tight_clothing\",\"shared_facilities\",\"weak_immunity\"]', 'B35.9', '[\"treatment\",\"cleanser\"]', '[\"consultation\"]', '[\"all\"]', '[]', 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(8, 'Hyperpigmentation', 'hyperpigmentation', 'Darkened areas of skin caused by excess melanin production from sun damage, inflammation, or hormones.', 'pigmentation', '[\"dark spots\",\"uneven skin tone\",\"brown patches\",\"discoloration\"]', '[\"face\",\"hands\",\"chest\",\"arms\"]', '[\"mild\",\"moderate\",\"severe\"]', '[\"sun_exposure\",\"inflammation\",\"acne_scarring\",\"hormonal\",\"aging\"]', 'L81.0', '[\"sunscreen\",\"serum\",\"treatment\"]', '[\"chemical_peel\",\"laser\",\"facial\"]', '[\"all\"]', '[]', 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(9, 'Seborrheic Dermatitis', 'seborrheic-dermatitis', 'Common condition causing flaky, white to yellowish scales on oily areas like the scalp and face.', 'inflammatory', '[\"flaking\",\"dandruff\",\"redness\",\"itching\",\"greasy patches\",\"scaling\"]', '[\"scalp\",\"face\",\"eyebrows\",\"ears\",\"chest\"]', '[\"mild\",\"moderate\",\"severe\"]', '[\"oily_skin\",\"stress\",\"cold_weather\",\"weak_immunity\"]', 'L21.9', '[\"shampoo\",\"cleanser\",\"treatment\"]', '[\"consultation\"]', '[\"oily\",\"combination\"]', '[\"heavy_oils\"]', 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(10, 'Warts', 'warts', 'Small, rough growths caused by the human papillomavirus (HPV).', 'infectious', '[\"rough bumps\",\"skin growths\",\"cauliflower texture\",\"dark spots\"]', '[\"hands\",\"feet\",\"face\",\"body\"]', '[\"mild\",\"moderate\"]', '[\"weak_immunity\",\"skin_injuries\",\"shared_surfaces\"]', 'B07.9', '[\"treatment\"]', '[\"removal\",\"cryotherapy\"]', '[\"all\"]', '[]', 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(11, 'Skin Tags', 'skin-tags', 'Small, soft, flesh-colored growths that hang off the skin.', 'cosmetic', '[\"soft growths\",\"hanging skin\",\"flesh colored bumps\"]', '[\"neck\",\"armpits\",\"groin\",\"eyelids\"]', '[\"mild\"]', '[\"obesity\",\"friction\",\"aging\",\"diabetes\",\"genetics\"]', 'L91.8', '[]', '[\"removal\"]', '[\"all\"]', '[]', 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(12, 'Sun Damage (Photoaging)', 'sun-damage-photoaging', 'Premature skin aging from chronic sun exposure, including wrinkles, spots, and texture changes.', 'cosmetic', '[\"wrinkles\",\"age spots\",\"rough texture\",\"uneven skin tone\",\"sagging\",\"fine lines\"]', '[\"face\",\"hands\",\"chest\",\"neck\",\"arms\"]', '[\"mild\",\"moderate\",\"severe\"]', '[\"sun_exposure\",\"fair_skin\",\"no_sunscreen\",\"outdoor_work\"]', 'L57.0', '[\"sunscreen\",\"serum\",\"moisturizer\",\"treatment\"]', '[\"chemical_peel\",\"laser\",\"facial\"]', '[\"all\"]', '[]', 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(13, 'Urticaria (Hives)', 'urticaria-hives', 'Raised, itchy welts on the skin caused by allergic reactions or other triggers.', 'inflammatory', '[\"raised welts\",\"itching\",\"swelling\",\"redness\",\"burning\"]', '[\"face\",\"arms\",\"legs\",\"trunk\",\"body\"]', '[\"mild\",\"moderate\",\"severe\"]', '[\"allergies\",\"stress\",\"medications\",\"infections\",\"food\"]', 'L50.9', '[\"moisturizer\",\"cleanser\"]', '[\"consultation\"]', '[\"all\"]', '[\"fragrances\",\"harsh_chemicals\"]', 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(14, 'Vitiligo', 'vitiligo', 'Loss of skin pigment in patches due to destruction of melanocytes.', 'autoimmune', '[\"white patches\",\"loss of pigment\",\"premature graying\",\"discoloration\"]', '[\"face\",\"hands\",\"arms\",\"feet\",\"body\"]', '[\"mild\",\"moderate\",\"severe\"]', '[\"autoimmune\",\"genetics\",\"stress\",\"sunburn\"]', 'L80', '[\"sunscreen\",\"treatment\"]', '[\"phototherapy\",\"consultation\"]', '[\"all\"]', '[]', 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(15, 'Dry Skin (Xerosis)', 'dry-skin-xerosis', 'Condition where the skin lacks sufficient moisture, leading to tightness, flaking, and cracking.', 'cosmetic', '[\"dry skin\",\"flaking\",\"tightness\",\"cracking\",\"rough texture\",\"itching\"]', '[\"face\",\"hands\",\"legs\",\"arms\",\"body\"]', '[\"mild\",\"moderate\",\"severe\"]', '[\"cold_weather\",\"low_humidity\",\"hot_showers\",\"harsh_soaps\",\"aging\"]', 'L85.3', '[\"moisturizer\",\"cleanser\",\"serum\"]', '[\"facial\",\"consultation\"]', '[\"dry\",\"sensitive\"]', '[\"alcohol\",\"fragrances\"]', 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27');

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
-- Table structure for table `hr_applications`
--

CREATE TABLE `hr_applications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `job_posting_id` bigint(20) UNSIGNED NOT NULL,
  `applicant_name` varchar(255) NOT NULL,
  `applicant_email` varchar(255) NOT NULL,
  `applicant_phone` varchar(50) DEFAULT NULL,
  `resume_path` varchar(500) DEFAULT NULL,
  `cover_letter` text DEFAULT NULL,
  `status` enum('submitted','under_review','shortlisted','rejected','hired') NOT NULL DEFAULT 'submitted',
  `reviewer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `reviewer_notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hr_approval_hierarchies`
--

CREATE TABLE `hr_approval_hierarchies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `approval_type` enum('payroll','leave','overtime','purchase_order') NOT NULL,
  `level` int(11) NOT NULL,
  `approver_id` bigint(20) UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hr_departments`
--

CREATE TABLE `hr_departments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `clinic_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `head_employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hr_departments`
--

INSERT INTO `hr_departments` (`id`, `tenant_id`, `clinic_id`, `name`, `code`, `description`, `head_employee_id`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, NULL, NULL, 'Clinical Services', 'CLINICAL', 'Dermatology consultations, treatments, and patient care', NULL, 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27', NULL),
(2, NULL, NULL, 'Administration', 'ADMIN', 'Clinic management, operations, and administration', NULL, 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27', NULL),
(3, NULL, NULL, 'Finance', 'FIN', 'Billing, payments, and financial operations', NULL, 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27', NULL),
(4, 1, NULL, 'Clinical Services', 'CLINICAL', 'Dermatology consultations, treatments, and patient care', NULL, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(5, 1, NULL, 'Administration', 'ADMIN', 'Clinic management, operations, and administration', NULL, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(6, 1, NULL, 'Finance', 'FIN', 'Billing, payments, and financial operations', NULL, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(7, 2, NULL, 'Clinical Services', 'CLINICAL', 'Dermatology consultations, treatments, and patient care', NULL, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05', NULL),
(8, 2, NULL, 'Administration', 'ADMIN', 'Clinic management, operations, and administration', NULL, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05', NULL),
(9, 2, NULL, 'Finance', 'FIN', 'Billing, payments, and financial operations', NULL, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `hr_employees`
--

CREATE TABLE `hr_employees` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `clinic_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `employee_number` varchar(50) NOT NULL,
  `department_id` bigint(20) UNSIGNED DEFAULT NULL,
  `position_id` bigint(20) UNSIGNED DEFAULT NULL,
  `work_schedule_id` bigint(20) UNSIGNED DEFAULT NULL,
  `employment_type` enum('full_time','part_time','contract','probationary') NOT NULL DEFAULT 'full_time',
  `employment_status` enum('active','on_leave','suspended','terminated','resigned') NOT NULL DEFAULT 'active',
  `date_hired` date NOT NULL,
  `date_regularized` date DEFAULT NULL,
  `date_separated` date DEFAULT NULL,
  `basic_salary` decimal(12,2) NOT NULL DEFAULT 0.00,
  `pay_frequency` enum('monthly','semi_monthly','weekly') NOT NULL DEFAULT 'monthly',
  `bank_name` varchar(255) DEFAULT NULL,
  `bank_account_number` text DEFAULT NULL,
  `bank_account_name` varchar(255) DEFAULT NULL,
  `tax_id_number` varchar(50) DEFAULT NULL,
  `sss_number` varchar(50) DEFAULT NULL,
  `philhealth_number` varchar(50) DEFAULT NULL,
  `pagibig_number` varchar(50) DEFAULT NULL,
  `emergency_contact_name` varchar(255) DEFAULT NULL,
  `emergency_contact_phone` varchar(50) DEFAULT NULL,
  `emergency_contact_relationship` varchar(100) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hr_employees`
--

INSERT INTO `hr_employees` (`id`, `tenant_id`, `clinic_id`, `user_id`, `employee_number`, `department_id`, `position_id`, `work_schedule_id`, `employment_type`, `employment_status`, `date_hired`, `date_regularized`, `date_separated`, `basic_salary`, `pay_frequency`, `bank_name`, `bank_account_number`, `bank_account_name`, `tax_id_number`, `sss_number`, `philhealth_number`, `pagibig_number`, `emergency_contact_name`, `emergency_contact_phone`, `emergency_contact_relationship`, `notes`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, NULL, 2, 'EMP-2026-0001', NULL, NULL, NULL, 'full_time', 'active', '2026-09-09', NULL, NULL, 0.00, 'semi_monthly', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(2, 2, 2, 4, 'EMP-2026-0001', NULL, 33, 1, 'full_time', 'active', '2026-09-08', NULL, NULL, 65000.00, 'semi_monthly', 'BPI (Bank of the Philippine Islands)', 'eyJpdiI6ImpnYmlicmY3SG9CaWRMWDFCTkpmUkE9PSIsInZhbHVlIjoiRERtVlh5OVFIVS9xb09zNGJBTDU1UT09IiwibWFjIjoiNTFhMzk1MjdjYzUzY2E0ZjdkNTQ2MWIyZTUzNzhlZDFhYTYxNjgxYjhlYTBkMzg1NWQ1MTlkZTQ5ZDljMGMxNCIsInRhZyI6IiJ9', 'Frian Legaspi', '987-654-321-000', '04-9876543-2', '09-876543210-1', '9876-5432-1098', 'Ychicko Frian Legaspi', '09695908385', 'Brother', NULL, '2026-09-10 13:03:05', '2026-09-23 14:08:39', NULL),
(3, 2, 2, 5, 'EMP-2026-0002', NULL, 26, 1, 'full_time', 'active', '2026-09-09', NULL, NULL, 18500.00, 'semi_monthly', 'BDO Unibank', 'eyJpdiI6InE0c21TZnUzRUVHQ1ZseWs2anY1RUE9PSIsInZhbHVlIjoibWRVcjNJRWFCb2FPYmlKSHlReUltZz09IiwibWFjIjoiNDkyNmE4NGE0ZGY3MTYyY2Y2MDI3ODQwNjEwZTljOWNlNTBmOGJiZTJmMGM1ZmYzNDIyODMwNTA2NjJjYTU2MCIsInRhZyI6IiJ9', 'Cristal Villanueva', '123-456-789-000', '34-1234567-8', '12-345678901-2', '1234-5678-9012', 'Marife Villanueva', '0917-234-5678', 'Mother', NULL, '2026-09-10 13:34:57', '2026-09-10 13:50:39', NULL),
(4, 2, NULL, 7, 'EMP-2026-0003', NULL, NULL, NULL, 'full_time', 'active', '2026-09-24', NULL, NULL, 0.00, 'semi_monthly', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-09-23 17:25:55', '2026-09-23 17:25:55', NULL),
(5, 1, NULL, 8, 'EMP-2026-0002', NULL, NULL, NULL, 'full_time', 'active', '2026-09-24', NULL, NULL, 0.00, 'semi_monthly', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-09-24 02:37:16', '2026-09-24 02:37:16', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `hr_interviews`
--

CREATE TABLE `hr_interviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `scheduled_at` datetime NOT NULL,
  `duration_minutes` int(11) NOT NULL DEFAULT 30,
  `type` enum('in_person','video','phone') NOT NULL DEFAULT 'in_person',
  `location` varchar(255) DEFAULT NULL,
  `meeting_link` varchar(500) DEFAULT NULL,
  `status` enum('scheduled','completed','cancelled','no_show') NOT NULL DEFAULT 'scheduled',
  `outcome` enum('passed','failed','pending') NOT NULL DEFAULT 'pending',
  `interviewer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hr_job_postings`
--

CREATE TABLE `hr_job_postings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `clinic_id` bigint(20) UNSIGNED NOT NULL,
  `position_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `requirements` text DEFAULT NULL,
  `type` enum('full_time','part_time','contract') NOT NULL DEFAULT 'full_time',
  `status` enum('draft','published','closed') NOT NULL DEFAULT 'draft',
  `deadline` date DEFAULT NULL,
  `slots` int(11) NOT NULL DEFAULT 1,
  `published_at` timestamp NULL DEFAULT NULL,
  `closed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hr_leave_balances`
--

CREATE TABLE `hr_leave_balances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `leave_type_id` bigint(20) UNSIGNED NOT NULL,
  `year` year(4) NOT NULL,
  `total_days` decimal(5,2) NOT NULL DEFAULT 0.00,
  `used_days` decimal(5,2) NOT NULL DEFAULT 0.00,
  `pending_days` decimal(5,2) NOT NULL DEFAULT 0.00,
  `remaining_days` decimal(5,2) NOT NULL DEFAULT 0.00,
  `carried_over_days` decimal(5,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hr_leave_balances`
--

INSERT INTO `hr_leave_balances` (`id`, `tenant_id`, `employee_id`, `leave_type_id`, `year`, `total_days`, `used_days`, `pending_days`, `remaining_days`, `carried_over_days`, `created_at`, `updated_at`) VALUES
(1, 2, 3, 14, '2026', 5.00, 0.00, 0.00, 5.00, 0.00, '2026-09-10 13:36:44', '2026-09-10 13:36:44'),
(2, 2, 3, 13, '2026', 3.00, 0.00, 0.00, 3.00, 0.00, '2026-09-10 13:36:44', '2026-09-10 13:36:44'),
(3, 2, 3, 16, '2026', 105.00, 0.00, 0.00, 105.00, 0.00, '2026-09-10 13:36:44', '2026-09-10 13:36:44'),
(4, 2, 3, 17, '2026', 7.00, 0.00, 0.00, 7.00, 0.00, '2026-09-10 13:36:44', '2026-09-10 13:36:44'),
(5, 2, 3, 15, '2026', 5.00, 0.00, 0.00, 5.00, 0.00, '2026-09-10 13:36:44', '2026-09-10 13:36:44'),
(6, 2, 3, 12, '2026', 15.00, 0.00, 0.00, 15.00, 0.00, '2026-09-10 13:36:44', '2026-09-10 13:36:44'),
(7, 2, 3, 20, '2026', 60.00, 0.00, 0.00, 60.00, 0.00, '2026-09-10 13:36:44', '2026-09-10 13:36:44'),
(8, 2, 3, 18, '2026', 7.00, 0.00, 0.00, 7.00, 0.00, '2026-09-10 13:36:44', '2026-09-10 13:36:44'),
(9, 2, 3, 19, '2026', 10.00, 0.00, 0.00, 10.00, 0.00, '2026-09-10 13:36:44', '2026-09-10 13:36:44'),
(10, 2, 3, 11, '2026', 15.00, 0.00, 0.00, 15.00, 0.00, '2026-09-10 13:36:44', '2026-09-10 13:36:44'),
(11, 2, 2, 14, '2026', 5.00, 0.00, 0.00, 5.00, 0.00, '2026-09-10 13:57:07', '2026-09-10 13:57:07'),
(12, 2, 2, 13, '2026', 3.00, 0.00, 0.00, 3.00, 0.00, '2026-09-10 13:57:07', '2026-09-10 13:57:07'),
(13, 2, 2, 16, '2026', 105.00, 0.00, 0.00, 105.00, 0.00, '2026-09-10 13:57:07', '2026-09-10 13:57:07'),
(14, 2, 2, 17, '2026', 7.00, 0.00, 0.00, 7.00, 0.00, '2026-09-10 13:57:07', '2026-09-10 13:57:07'),
(15, 2, 2, 15, '2026', 5.00, 0.00, 0.00, 5.00, 0.00, '2026-09-10 13:57:07', '2026-09-10 13:57:07'),
(16, 2, 2, 12, '2026', 15.00, 0.00, 0.00, 15.00, 0.00, '2026-09-10 13:57:07', '2026-09-10 13:57:07'),
(17, 2, 2, 20, '2026', 60.00, 0.00, 0.00, 60.00, 0.00, '2026-09-10 13:57:07', '2026-09-10 13:57:07'),
(18, 2, 2, 18, '2026', 7.00, 0.00, 0.00, 7.00, 0.00, '2026-09-10 13:57:07', '2026-09-10 13:57:07'),
(19, 2, 2, 19, '2026', 10.00, 0.00, 0.00, 10.00, 0.00, '2026-09-10 13:57:07', '2026-09-10 13:57:07'),
(20, 2, 2, 11, '2026', 15.00, 0.00, 0.00, 15.00, 0.00, '2026-09-10 13:57:07', '2026-09-10 13:57:07'),
(21, 1, 1, 4, '2026', 5.00, 0.00, 0.00, 5.00, 0.00, '2026-09-23 18:28:53', '2026-09-23 18:28:53'),
(22, 1, 1, 3, '2026', 3.00, 0.00, 0.00, 3.00, 0.00, '2026-09-23 18:28:53', '2026-09-23 18:28:53'),
(23, 1, 1, 6, '2026', 105.00, 0.00, 0.00, 105.00, 0.00, '2026-09-23 18:28:53', '2026-09-23 18:28:53'),
(24, 1, 1, 7, '2026', 7.00, 0.00, 0.00, 7.00, 0.00, '2026-09-23 18:28:53', '2026-09-23 18:28:53'),
(25, 1, 1, 5, '2026', 5.00, 0.00, 0.00, 5.00, 0.00, '2026-09-23 18:28:53', '2026-09-23 18:28:53'),
(26, 1, 1, 2, '2026', 15.00, 0.00, 0.00, 15.00, 0.00, '2026-09-23 18:28:53', '2026-09-23 18:28:53'),
(27, 1, 1, 10, '2026', 60.00, 0.00, 0.00, 60.00, 0.00, '2026-09-23 18:28:53', '2026-09-23 18:28:53'),
(28, 1, 1, 8, '2026', 7.00, 0.00, 0.00, 7.00, 0.00, '2026-09-23 18:28:53', '2026-09-23 18:28:53'),
(29, 1, 1, 9, '2026', 10.00, 0.00, 0.00, 10.00, 0.00, '2026-09-23 18:28:53', '2026-09-23 18:28:53'),
(30, 1, 1, 1, '2026', 15.00, 0.00, 0.00, 15.00, 0.00, '2026-09-23 18:28:53', '2026-09-23 18:28:53');

-- --------------------------------------------------------

--
-- Table structure for table `hr_leave_requests`
--

CREATE TABLE `hr_leave_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `clinic_id` bigint(20) UNSIGNED DEFAULT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `leave_type_id` bigint(20) UNSIGNED NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `total_days` decimal(5,2) NOT NULL,
  `is_half_day` tinyint(1) NOT NULL DEFAULT 0,
  `half_day_period` enum('am','pm') DEFAULT NULL,
  `reason` text NOT NULL,
  `document_path` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected','cancelled') NOT NULL DEFAULT 'pending',
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `reviewer_notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hr_leave_types`
--

CREATE TABLE `hr_leave_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(20) NOT NULL,
  `description` text DEFAULT NULL,
  `default_days_per_year` decimal(5,2) NOT NULL DEFAULT 0.00,
  `is_paid` tinyint(1) NOT NULL DEFAULT 1,
  `is_carry_over` tinyint(1) NOT NULL DEFAULT 0,
  `max_carry_over_days` decimal(5,2) DEFAULT NULL,
  `requires_document` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hr_leave_types`
--

INSERT INTO `hr_leave_types` (`id`, `tenant_id`, `name`, `code`, `description`, `default_days_per_year`, `is_paid`, `is_carry_over`, `max_carry_over_days`, `requires_document`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Vacation Leave', 'VL', 'Paid time off for personal rest, travel, or recreation.', 15.00, 1, 1, 5.00, 0, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(2, 1, 'Sick Leave', 'SL', 'Paid leave for illness or medical appointments.', 15.00, 1, 0, 0.00, 1, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(3, 1, 'Emergency Leave', 'EL', 'Leave for unforeseen personal or family emergencies.', 3.00, 1, 0, 0.00, 0, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(4, 1, 'Bereavement Leave', 'BL', 'Leave granted upon the death of an immediate family member.', 5.00, 1, 0, 0.00, 1, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(5, 1, 'Service Incentive Leave', 'SIL', 'Mandated under Art. 95 of the Labor Code. 5 days paid leave after 1 year of service.', 5.00, 1, 0, 0.00, 0, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(6, 1, 'Maternity Leave', 'ML', 'RA 11210 (Expanded Maternity Leave Law). 105 days for live childbirth.', 105.00, 1, 0, 0.00, 1, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(7, 1, 'Paternity Leave', 'PL', 'RA 8187 (Paternity Leave Act). 7 days paid leave for married male employees.', 7.00, 1, 0, 0.00, 1, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(8, 1, 'Solo Parent Leave', 'SPL', 'RA 8972 (Solo Parents Welfare Act). 7 working days per year for solo parents.', 7.00, 1, 0, 0.00, 1, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(9, 1, 'VAWC Leave', 'VAWC', 'RA 9262 (Anti-VAWC Act). 10 days paid leave for women victims of violence.', 10.00, 1, 0, 0.00, 1, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(10, 1, 'Special Leave for Women', 'SLW', 'RA 9710 (Magna Carta of Women). Up to 60 days for gynecological surgery.', 60.00, 1, 0, 0.00, 1, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(11, 2, 'Vacation Leave', 'VL', 'Paid time off for personal rest, travel, or recreation.', 15.00, 1, 1, 5.00, 0, 1, '2026-09-10 13:03:04', '2026-09-10 13:03:04'),
(12, 2, 'Sick Leave', 'SL', 'Paid leave for illness or medical appointments.', 15.00, 1, 0, 0.00, 1, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(13, 2, 'Emergency Leave', 'EL', 'Leave for unforeseen personal or family emergencies.', 3.00, 1, 0, 0.00, 0, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(14, 2, 'Bereavement Leave', 'BL', 'Leave granted upon the death of an immediate family member.', 5.00, 1, 0, 0.00, 1, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(15, 2, 'Service Incentive Leave', 'SIL', 'Mandated under Art. 95 of the Labor Code. 5 days paid leave after 1 year of service.', 5.00, 1, 0, 0.00, 0, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(16, 2, 'Maternity Leave', 'ML', 'RA 11210 (Expanded Maternity Leave Law). 105 days for live childbirth.', 105.00, 1, 0, 0.00, 1, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(17, 2, 'Paternity Leave', 'PL', 'RA 8187 (Paternity Leave Act). 7 days paid leave for married male employees.', 7.00, 1, 0, 0.00, 1, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(18, 2, 'Solo Parent Leave', 'SPL', 'RA 8972 (Solo Parents Welfare Act). 7 working days per year for solo parents.', 7.00, 1, 0, 0.00, 1, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(19, 2, 'VAWC Leave', 'VAWC', 'RA 9262 (Anti-VAWC Act). 10 days paid leave for women victims of violence.', 10.00, 1, 0, 0.00, 1, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(20, 2, 'Special Leave for Women', 'SLW', 'RA 9710 (Magna Carta of Women). Up to 60 days for gynecological surgery.', 60.00, 1, 0, 0.00, 1, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05');

-- --------------------------------------------------------

--
-- Table structure for table `hr_payroll_approvals`
--

CREATE TABLE `hr_payroll_approvals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `payroll_run_id` bigint(20) UNSIGNED NOT NULL,
  `approval_level` int(11) NOT NULL,
  `approver_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `comments` text DEFAULT NULL,
  `acted_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hr_payroll_configs`
--

CREATE TABLE `hr_payroll_configs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `grace_period_minutes` int(11) NOT NULL DEFAULT 15,
  `late_deduction_type` varchar(30) NOT NULL DEFAULT 'per_minute_salary',
  `late_deduction_rate` decimal(10,2) NOT NULL DEFAULT 0.00,
  `undertime_deduction_type` varchar(30) NOT NULL DEFAULT 'per_minute_salary',
  `undertime_deduction_rate` decimal(10,2) NOT NULL DEFAULT 0.00,
  `ot_regular_multiplier` decimal(4,2) NOT NULL DEFAULT 1.25,
  `ot_rest_day_multiplier` decimal(4,2) NOT NULL DEFAULT 1.30,
  `ot_regular_holiday_multiplier` decimal(4,2) NOT NULL DEFAULT 2.00,
  `ot_special_holiday_multiplier` decimal(4,2) NOT NULL DEFAULT 1.30,
  `regular_holiday_rate` decimal(4,2) NOT NULL DEFAULT 2.00,
  `special_holiday_rate` decimal(4,2) NOT NULL DEFAULT 1.30,
  `night_diff_multiplier` decimal(4,2) NOT NULL DEFAULT 1.10,
  `night_diff_start` time NOT NULL DEFAULT '22:00:00',
  `night_diff_end` time NOT NULL DEFAULT '06:00:00',
  `minimum_ot_minutes` int(11) NOT NULL DEFAULT 30,
  `require_ot_approval` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hr_payroll_configs`
--

INSERT INTO `hr_payroll_configs` (`id`, `tenant_id`, `grace_period_minutes`, `late_deduction_type`, `late_deduction_rate`, `undertime_deduction_type`, `undertime_deduction_rate`, `ot_regular_multiplier`, `ot_rest_day_multiplier`, `ot_regular_holiday_multiplier`, `ot_special_holiday_multiplier`, `regular_holiday_rate`, `special_holiday_rate`, `night_diff_multiplier`, `night_diff_start`, `night_diff_end`, `minimum_ot_minutes`, `require_ot_approval`, `created_at`, `updated_at`) VALUES
(1, 1, 15, 'per_minute_salary', 0.00, 'per_minute_salary', 0.00, 1.25, 1.30, 2.00, 1.30, 2.00, 1.30, 1.10, '22:00:00', '06:00:00', 30, 1, '2026-09-09 06:55:51', '2026-09-09 06:55:51'),
(2, 2, 15, 'per_minute_salary', 0.00, 'per_minute_salary', 0.00, 1.25, 1.30, 2.00, 1.30, 2.00, 1.30, 1.10, '22:00:00', '06:00:00', 30, 1, '2026-09-10 13:59:03', '2026-09-10 13:59:03');

-- --------------------------------------------------------

--
-- Table structure for table `hr_payroll_items`
--

CREATE TABLE `hr_payroll_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `payroll_run_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `basic_salary` decimal(12,2) NOT NULL DEFAULT 0.00,
  `days_worked` decimal(5,2) NOT NULL DEFAULT 0.00,
  `scheduled_days` int(11) NOT NULL DEFAULT 0,
  `absent_days` decimal(6,2) NOT NULL DEFAULT 0.00,
  `leave_days_paid` decimal(6,2) NOT NULL DEFAULT 0.00,
  `leave_days_unpaid` decimal(6,2) NOT NULL DEFAULT 0.00,
  `holiday_days_worked` int(11) NOT NULL DEFAULT 0,
  `rest_day_days_worked` int(11) NOT NULL DEFAULT 0,
  `hours_worked` decimal(7,2) NOT NULL DEFAULT 0.00,
  `overtime_hours` decimal(5,2) NOT NULL DEFAULT 0.00,
  `late_deduction_minutes` int(11) NOT NULL DEFAULT 0,
  `late_deduction_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `undertime_deduction_minutes` int(11) NOT NULL DEFAULT 0,
  `undertime_deduction_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `absences` decimal(5,2) NOT NULL DEFAULT 0.00,
  `absence_deduction_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `unpaid_leave_deduction` decimal(12,2) NOT NULL DEFAULT 0.00,
  `gross_pay` decimal(12,2) NOT NULL DEFAULT 0.00,
  `overtime_pay` decimal(12,2) NOT NULL DEFAULT 0.00,
  `holiday_pay` decimal(12,2) NOT NULL DEFAULT 0.00,
  `leave_pay` decimal(12,2) NOT NULL DEFAULT 0.00,
  `night_diff_pay` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_earnings` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_deductions` decimal(12,2) NOT NULL DEFAULT 0.00,
  `net_pay` decimal(12,2) NOT NULL DEFAULT 0.00,
  `earnings_breakdown` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`earnings_breakdown`)),
  `deductions_breakdown` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`deductions_breakdown`)),
  `leave_breakdown` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`leave_breakdown`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hr_payroll_runs`
--

CREATE TABLE `hr_payroll_runs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `clinic_id` bigint(20) UNSIGNED DEFAULT NULL,
  `payroll_number` varchar(50) NOT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `pay_date` date NOT NULL,
  `pay_frequency` enum('monthly','semi_monthly','weekly') NOT NULL DEFAULT 'monthly',
  `cutoff_number` tinyint(4) DEFAULT NULL,
  `department_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('draft','pending_approval','rejected','approved','released') NOT NULL DEFAULT 'draft',
  `total_gross` decimal(14,2) NOT NULL DEFAULT 0.00,
  `total_deductions` decimal(14,2) NOT NULL DEFAULT 0.00,
  `total_net` decimal(14,2) NOT NULL DEFAULT 0.00,
  `employee_count` int(11) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `released_by` bigint(20) UNSIGNED DEFAULT NULL,
  `released_at` datetime DEFAULT NULL,
  `rejection_reason` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hr_payslips`
--

CREATE TABLE `hr_payslips` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `payroll_item_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `payslip_number` varchar(50) NOT NULL,
  `pdf_path` varchar(255) DEFAULT NULL,
  `is_sent` tinyint(1) NOT NULL DEFAULT 0,
  `sent_at` datetime DEFAULT NULL,
  `sent_via` enum('email','system') DEFAULT NULL,
  `viewed_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hr_positions`
--

CREATE TABLE `hr_positions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `department_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `code` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `salary_grade` varchar(20) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hr_positions`
--

INSERT INTO `hr_positions` (`id`, `tenant_id`, `department_id`, `title`, `code`, `description`, `salary_grade`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, NULL, 1, 'Dermatologist', 'DERM', 'Licensed dermatologist providing consultations and treatments', NULL, 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27', NULL),
(2, NULL, 1, 'Clinic Nurse', 'NURSE', 'Assists dermatologists and provides patient care', NULL, 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27', NULL),
(3, NULL, 1, 'Medical Technologist', 'MEDTECH', 'Performs laboratory and diagnostic procedures', NULL, 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27', NULL),
(4, NULL, 2, 'Branch Manager', 'CMGR', 'Oversees day-to-day clinic operations', NULL, 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27', NULL),
(5, NULL, 2, 'Receptionist', 'RECEP', 'Front desk, appointment scheduling, and patient intake', NULL, 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27', NULL),
(6, NULL, 2, 'Administrative Assistant', 'ASST', 'General administrative and clerical support', NULL, 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27', NULL),
(7, NULL, 3, 'Billing Officer', 'BILL', 'Manages patient billing and insurance claims', NULL, 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27', NULL),
(8, NULL, 3, 'Cashier', 'CASH', 'Processes payments and handles cash transactions', NULL, 1, '2026-09-09 06:46:27', '2026-09-09 06:46:27', NULL),
(9, 1, 4, 'Dermatologist', 'DERM', 'Licensed dermatologist providing consultations and treatments', NULL, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(10, 1, 4, 'Clinic Nurse', 'NURSE', 'Assists dermatologists and provides patient care', NULL, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(11, 1, 4, 'Medical Technologist', 'MEDTECH', 'Performs laboratory and diagnostic procedures', NULL, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(12, 1, 5, 'Branch Manager', 'CMGR', 'Oversees day-to-day clinic operations', NULL, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(13, 1, 5, 'Receptionist', 'RECEP', 'Front desk, appointment scheduling, and patient intake', NULL, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(14, 1, 5, 'Administrative Assistant', 'ASST', 'General administrative and clerical support', NULL, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(15, 1, 6, 'Billing Officer', 'BILL', 'Manages patient billing and insurance claims', NULL, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(16, 1, 6, 'Cashier', 'CASH', 'Processes payments and handles cash transactions', NULL, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(17, 1, NULL, 'Receptionist', 'RCPT', 'Handles patient check-in, appointment scheduling, and front-desk inquiries.', 'D', 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(18, 1, NULL, 'Aesthetician', 'ESTH', 'Performs non-invasive skin treatments such as facials, peels, and laser procedures.', 'C', 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(19, 1, NULL, 'Medical Assistant', 'MA', 'Supports clinical staff with patient intake, vitals, and record-keeping.', 'D', 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(20, 1, NULL, 'Pharmacist', 'PHRM', 'Manages in-clinic dispensary, medication inventory, and patient counseling.', 'B', 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(21, 2, 7, 'Dermatologist', 'DERM', 'Licensed dermatologist providing consultations and treatments', NULL, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05', NULL),
(22, 2, 7, 'Clinic Nurse', 'NURSE', 'Assists dermatologists and provides patient care', NULL, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05', NULL),
(23, 2, 7, 'Medical Technologist', 'MEDTECH', 'Performs laboratory and diagnostic procedures', NULL, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05', NULL),
(24, 2, 8, 'Branch Manager', 'CMGR', 'Oversees day-to-day clinic operations', NULL, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05', NULL),
(25, 2, 8, 'Receptionist', 'RECEP', 'Front desk, appointment scheduling, and patient intake', NULL, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05', NULL),
(26, 2, 8, 'Administrative Assistant', 'ASST', 'General administrative and clerical support', NULL, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05', NULL),
(27, 2, 9, 'Billing Officer', 'BILL', 'Manages patient billing and insurance claims', NULL, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05', NULL),
(28, 2, 9, 'Cashier', 'CASH', 'Processes payments and handles cash transactions', NULL, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05', NULL),
(29, 2, NULL, 'Receptionist', 'RCPT', 'Handles patient check-in, appointment scheduling, and front-desk inquiries.', 'D', 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05', NULL),
(30, 2, NULL, 'Aesthetician', 'ESTH', 'Performs non-invasive skin treatments such as facials, peels, and laser procedures.', 'C', 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05', NULL),
(31, 2, NULL, 'Medical Assistant', 'MA', 'Supports clinical staff with patient intake, vitals, and record-keeping.', 'D', 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05', NULL),
(32, 2, NULL, 'Pharmacist', 'PHRM', 'Manages in-clinic dispensary, medication inventory, and patient counseling.', 'B', 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05', NULL),
(33, 2, NULL, 'The Owner', 'CO', 'Oversees overall clinic operations, strategic direction, and business management. Holds ultimate decision-making authority across all departments including finance, HR, inventory, and patient services.', 'N/A', 1, '2026-09-10 13:56:38', '2026-09-10 13:56:38', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `hr_salary_components`
--

CREATE TABLE `hr_salary_components` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(30) NOT NULL,
  `type` enum('earning','deduction') NOT NULL,
  `category` enum('basic','allowance','overtime','bonus','government','tax','loan','attendance','other') NOT NULL DEFAULT 'other',
  `is_taxable` tinyint(1) NOT NULL DEFAULT 1,
  `is_mandatory` tinyint(1) NOT NULL DEFAULT 0,
  `apply_frequency` varchar(20) NOT NULL DEFAULT 'every_run',
  `computation_type` enum('fixed','percentage','formula') NOT NULL DEFAULT 'fixed',
  `default_amount` decimal(12,2) DEFAULT NULL,
  `percentage_base` varchar(255) DEFAULT NULL,
  `percentage_value` decimal(5,4) DEFAULT NULL,
  `formula` text DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hr_salary_components`
--

INSERT INTO `hr_salary_components` (`id`, `tenant_id`, `name`, `code`, `type`, `category`, `is_taxable`, `is_mandatory`, `apply_frequency`, `computation_type`, `default_amount`, `percentage_base`, `percentage_value`, `formula`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Basic Salary', 'BASIC', 'earning', 'basic', 1, 1, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 1, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(2, 1, 'Overtime Pay', 'OT_PAY', 'earning', 'allowance', 1, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 2, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(3, 1, 'Holiday Pay', 'HOL_PAY', 'earning', 'allowance', 1, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 3, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(4, 1, 'Night Differential', 'NIGHT_DIFF', 'earning', 'allowance', 1, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 4, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(5, 1, 'Transportation Allowance', 'TRANSPO', 'earning', 'allowance', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 5, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(6, 1, 'Meal Allowance', 'MEAL', 'earning', 'allowance', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 6, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(7, 1, 'Rice Subsidy', 'RICE', 'earning', 'allowance', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 7, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(8, 1, 'Clothing Allowance', 'CLOTHING', 'earning', 'allowance', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 8, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(9, 1, '13th Month Pay', '13TH_MONTH', 'earning', 'bonus', 0, 1, 'yearly', 'fixed', 0.00, NULL, NULL, NULL, 9, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(10, 1, 'SSS Contribution', 'SSS', 'deduction', 'government', 0, 1, 'second_cutoff', 'fixed', 0.00, NULL, NULL, NULL, 20, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(11, 1, 'PhilHealth Contribution', 'PHILHEALTH', 'deduction', 'government', 0, 1, 'every_run', 'percentage', 0.00, 'basic_salary', 0.0250, NULL, 21, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(12, 1, 'Pag-IBIG Contribution', 'PAGIBIG', 'deduction', 'government', 0, 1, 'second_cutoff', 'fixed', 200.00, NULL, NULL, NULL, 22, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(13, 1, 'Withholding Tax', 'TAX', 'deduction', 'tax', 0, 1, 'second_cutoff', 'fixed', 0.00, NULL, NULL, NULL, 23, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(14, 1, 'SSS Loan', 'SSS_LOAN', 'deduction', 'loan', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 30, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(15, 1, 'Pag-IBIG Loan', 'PAGIBIG_LOAN', 'deduction', 'loan', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 31, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(16, 1, 'Company Loan', 'CO_LOAN', 'deduction', 'loan', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 32, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(17, 1, 'Cash Advance', 'CASH_ADV', 'deduction', 'other', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 33, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(18, 1, 'Late / Undertime Deduction', 'LATE_UT', 'deduction', 'attendance', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 34, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(19, 1, 'Absent Deduction', 'ABSENT', 'deduction', 'attendance', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 35, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(20, 2, 'Basic Salary', 'BASIC', 'earning', 'basic', 1, 1, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 1, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(21, 2, 'Overtime Pay', 'OT_PAY', 'earning', 'allowance', 1, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 2, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(22, 2, 'Holiday Pay', 'HOL_PAY', 'earning', 'allowance', 1, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 3, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(23, 2, 'Night Differential', 'NIGHT_DIFF', 'earning', 'allowance', 1, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 4, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(24, 2, 'Transportation Allowance', 'TRANSPO', 'earning', 'allowance', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 5, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(25, 2, 'Meal Allowance', 'MEAL', 'earning', 'allowance', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 6, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(26, 2, 'Rice Subsidy', 'RICE', 'earning', 'allowance', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 7, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(27, 2, 'Clothing Allowance', 'CLOTHING', 'earning', 'allowance', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 8, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(28, 2, '13th Month Pay', '13TH_MONTH', 'earning', 'bonus', 0, 1, 'yearly', 'fixed', 0.00, NULL, NULL, NULL, 9, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(29, 2, 'SSS Contribution', 'SSS', 'deduction', 'government', 0, 1, 'second_cutoff', 'fixed', 0.00, NULL, NULL, NULL, 20, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(30, 2, 'PhilHealth Contribution', 'PHILHEALTH', 'deduction', 'government', 0, 1, 'every_run', 'percentage', 0.00, 'basic_salary', 0.0250, NULL, 21, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(31, 2, 'Pag-IBIG Contribution', 'PAGIBIG', 'deduction', 'government', 0, 1, 'second_cutoff', 'fixed', 200.00, NULL, NULL, NULL, 22, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(32, 2, 'Withholding Tax', 'TAX', 'deduction', 'tax', 0, 1, 'second_cutoff', 'fixed', 0.00, NULL, NULL, NULL, 23, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(33, 2, 'SSS Loan', 'SSS_LOAN', 'deduction', 'loan', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 30, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(34, 2, 'Pag-IBIG Loan', 'PAGIBIG_LOAN', 'deduction', 'loan', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 31, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(35, 2, 'Company Loan', 'CO_LOAN', 'deduction', 'loan', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 32, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(36, 2, 'Cash Advance', 'CASH_ADV', 'deduction', 'other', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 33, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(37, 2, 'Late / Undertime Deduction', 'LATE_UT', 'deduction', 'attendance', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 34, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05'),
(38, 2, 'Absent Deduction', 'ABSENT', 'deduction', 'attendance', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 35, 1, '2026-09-10 13:03:05', '2026-09-10 13:03:05');

-- --------------------------------------------------------

--
-- Table structure for table `hr_tickets`
--

CREATE TABLE `hr_tickets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `assigned_to` bigint(20) UNSIGNED DEFAULT NULL,
  `subject` varchar(255) NOT NULL,
  `category` enum('billing','technical_issue','account','feature_request','clinic_setup','subscription','compliance','bug_report','other') NOT NULL DEFAULT 'other',
  `status` enum('open','in_progress','resolved','closed') NOT NULL DEFAULT 'open',
  `priority` enum('low','normal','high','urgent') NOT NULL DEFAULT 'normal',
  `last_message_at` timestamp NULL DEFAULT NULL,
  `resolved_at` timestamp NULL DEFAULT NULL,
  `closed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hr_ticket_messages`
--

CREATE TABLE `hr_ticket_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `hr_ticket_id` bigint(20) UNSIGNED NOT NULL,
  `sender_id` bigint(20) UNSIGNED NOT NULL,
  `sender_type` enum('tenant_user','support_agent') NOT NULL DEFAULT 'tenant_user',
  `message_type` enum('text','image','system') NOT NULL DEFAULT 'text',
  `message` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `image_metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`image_metadata`)),
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hr_time_entries`
--

CREATE TABLE `hr_time_entries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `clinic_id` bigint(20) UNSIGNED DEFAULT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `clock_in` datetime NOT NULL,
  `clock_in_latitude` decimal(10,8) DEFAULT NULL,
  `clock_in_longitude` decimal(11,8) DEFAULT NULL,
  `clock_in_address` varchar(255) DEFAULT NULL,
  `clock_in_photo_path` varchar(255) DEFAULT NULL,
  `clock_out` datetime DEFAULT NULL,
  `clock_out_latitude` decimal(10,8) DEFAULT NULL,
  `clock_out_longitude` decimal(11,8) DEFAULT NULL,
  `clock_out_address` varchar(255) DEFAULT NULL,
  `clock_out_photo_path` varchar(255) DEFAULT NULL,
  `scheduled_start` time DEFAULT NULL,
  `scheduled_end` time DEFAULT NULL,
  `is_rest_day_work` tinyint(1) NOT NULL DEFAULT 0,
  `is_holiday_work` tinyint(1) NOT NULL DEFAULT 0,
  `holiday_type` varchar(20) DEFAULT NULL,
  `break_minutes` int(11) NOT NULL DEFAULT 0,
  `total_hours` decimal(5,2) DEFAULT NULL,
  `overtime_hours` decimal(5,2) NOT NULL DEFAULT 0.00,
  `detected_overtime_minutes` int(11) NOT NULL DEFAULT 0,
  `overtime_status` varchar(20) NOT NULL DEFAULT 'none',
  `overtime_type` varchar(20) DEFAULT NULL,
  `approved_overtime_hours` decimal(5,2) NOT NULL DEFAULT 0.00,
  `overtime_approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `overtime_approved_at` timestamp NULL DEFAULT NULL,
  `overtime_notes` text DEFAULT NULL,
  `is_overtime_legacy` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('clocked_in','clocked_out','missed','adjusted') NOT NULL DEFAULT 'clocked_in',
  `adjustment_reason` text DEFAULT NULL,
  `adjusted_by` bigint(20) UNSIGNED DEFAULT NULL,
  `is_late` tinyint(1) NOT NULL DEFAULT 0,
  `late_minutes` int(11) NOT NULL DEFAULT 0,
  `is_undertime` tinyint(1) NOT NULL DEFAULT 0,
  `undertime_minutes` int(11) NOT NULL DEFAULT 0,
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hr_work_schedules`
--

CREATE TABLE `hr_work_schedules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hr_work_schedules`
--

INSERT INTO `hr_work_schedules` (`id`, `tenant_id`, `name`, `code`, `description`, `is_default`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 2, 'Regular Clinic Shift', 'REG-CSW', 'Standard weekly working schedule for full-time staff at Cavite Skin & Wellness Clinic, General Trias.', 1, 1, '2026-09-10 13:46:16', '2026-09-10 13:46:16', NULL),
(2, 1, 'Regular Shift', NULL, NULL, 1, 1, '2026-09-23 18:28:24', '2026-09-23 18:28:24', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `hr_work_schedule_days`
--

CREATE TABLE `hr_work_schedule_days` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `work_schedule_id` bigint(20) UNSIGNED NOT NULL,
  `day_of_week` tinyint(4) NOT NULL,
  `is_rest_day` tinyint(1) NOT NULL DEFAULT 0,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `break_start` time DEFAULT NULL,
  `break_end` time DEFAULT NULL,
  `total_hours` decimal(4,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hr_work_schedule_days`
--

INSERT INTO `hr_work_schedule_days` (`id`, `work_schedule_id`, `day_of_week`, `is_rest_day`, `start_time`, `end_time`, `break_start`, `break_end`, `total_hours`, `created_at`, `updated_at`) VALUES
(1, 1, 0, 1, NULL, NULL, NULL, NULL, NULL, '2026-09-10 13:46:16', '2026-09-10 13:46:16'),
(2, 1, 1, 0, '08:00:00', '17:00:00', '12:00:00', '13:00:00', 8.00, '2026-09-10 13:46:16', '2026-09-10 13:46:16'),
(3, 1, 2, 0, '08:00:00', '17:00:00', '12:00:00', '13:00:00', 8.00, '2026-09-10 13:46:16', '2026-09-10 13:46:16'),
(4, 1, 3, 0, '08:00:00', '17:00:00', '12:00:00', '13:00:00', 8.00, '2026-09-10 13:46:16', '2026-09-10 13:46:16'),
(5, 1, 4, 0, '08:00:00', '17:00:00', '12:00:00', '13:00:00', 8.00, '2026-09-10 13:46:16', '2026-09-10 13:46:16'),
(6, 1, 5, 0, '08:00:00', '17:00:00', '12:00:00', '13:00:00', 8.00, '2026-09-10 13:46:16', '2026-09-10 13:46:16'),
(7, 1, 6, 0, '08:00:00', '12:00:00', '12:00:00', '13:00:00', 3.00, '2026-09-10 13:46:16', '2026-09-10 13:46:16'),
(8, 2, 0, 1, NULL, NULL, NULL, NULL, NULL, '2026-09-23 18:28:24', '2026-09-23 18:28:24'),
(9, 2, 1, 0, '08:00:00', '17:00:00', '12:00:00', '13:00:00', 8.00, '2026-09-23 18:28:24', '2026-09-23 18:28:24'),
(10, 2, 2, 0, '08:00:00', '17:00:00', '12:00:00', '13:00:00', 8.00, '2026-09-23 18:28:24', '2026-09-23 18:28:24'),
(11, 2, 3, 0, '08:00:00', '17:00:00', '12:00:00', '13:00:00', 8.00, '2026-09-23 18:28:24', '2026-09-23 18:28:24'),
(12, 2, 4, 0, '08:00:00', '17:00:00', '12:00:00', '13:00:00', 8.00, '2026-09-23 18:28:24', '2026-09-23 18:28:24'),
(13, 2, 5, 0, '08:00:00', '17:00:00', '12:00:00', '13:00:00', 8.00, '2026-09-23 18:28:24', '2026-09-23 18:28:24'),
(14, 2, 6, 1, NULL, NULL, NULL, NULL, NULL, '2026-09-23 18:28:24', '2026-09-23 18:28:24');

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
(4, '2026_01_11_020334_create_permission_tables', 1),
(5, '2026_01_11_020335_create_personal_access_tokens_table', 1),
(6, '2026_01_11_020347_modify_users_table_for_dermaapp', 1),
(7, '2026_01_11_020350_create_clinics_table', 1),
(8, '2026_01_11_020350_create_credential_submissions_table', 1),
(9, '2026_01_11_020351_create_clinic_users_table', 1),
(10, '2026_01_11_020351_create_patients_table', 1),
(11, '2026_01_12_133239_add_selfie_photo_path_to_credential_submissions_table', 1),
(12, '2026_01_12_151051_create_products_table', 1),
(13, '2026_01_12_151058_create_services_table', 1),
(14, '2026_01_13_010849_create_consultations_table', 1),
(15, '2026_01_13_010854_create_consultation_images_table', 1),
(16, '2026_01_13_024755_create_dermatologist_profiles_table', 1),
(17, '2026_01_13_100000_create_carts_table', 1),
(18, '2026_01_13_100001_create_cart_items_table', 1),
(19, '2026_01_13_100002_create_orders_table', 1),
(20, '2026_01_13_100003_create_order_items_table', 1),
(21, '2026_01_13_120000_create_addresses_table', 1),
(22, '2026_01_13_130000_create_dermatologist_schedules_table', 1),
(23, '2026_01_13_130001_create_dermatologist_blocked_dates_table', 1),
(24, '2026_01_13_130002_create_consultation_messages_table', 1),
(25, '2026_01_13_130003_add_scheduling_fields_to_consultations_table', 1),
(26, '2026_01_17_161754_create_diagnoses_table', 1),
(27, '2026_01_17_161800_create_prescriptions_table', 1),
(28, '2026_01_17_161802_create_prescription_items_table', 1),
(29, '2026_01_17_163152_add_recommendation_type_to_consultation_messages', 1),
(30, '2026_01_18_025429_add_profile_fields_to_credential_submissions_table', 1),
(31, '2026_01_18_040750_change_specialization_to_specializations_in_credential_submissions', 1),
(32, '2026_01_18_100000_create_service_schedules_table', 1),
(33, '2026_01_18_110000_create_appointments_table', 1),
(34, '2026_01_25_100000_add_order_tracking_columns', 1),
(35, '2026_01_25_120000_add_new_permissions', 1),
(36, '2026_01_25_140000_add_dashboard_permissions', 1),
(37, '2026_02_03_082306_create_notifications_table', 1),
(38, '2026_02_03_144832_add_access_level_to_users_table', 1),
(39, '2026_02_03_150000_add_owner_role_and_invitation_fields', 1),
(40, '2026_02_03_150001_create_clinic_invitations_table', 1),
(41, '2026_02_03_150002_add_credential_type_to_credential_submissions', 1),
(42, '2026_02_03_150003_add_owner_fields_to_clinics', 1),
(43, '2026_02_05_000001_create_tenants_table', 1),
(44, '2026_02_05_000002_add_tenant_id_to_tables', 1),
(45, '2026_02_05_000003_migrate_existing_data_to_tenants', 1),
(46, '2026_02_05_100000_add_tenant_scope_to_roles', 1),
(47, '2026_02_06_000001_rename_permissions_to_new_convention', 1),
(48, '2026_02_07_000001_create_audit_logs_table', 1),
(49, '2026_02_08_000001_create_hr_foundation_tables', 1),
(50, '2026_02_08_000002_create_hr_attendance_leave_tables', 1),
(51, '2026_02_08_000003_create_hr_payroll_tables', 1),
(52, '2026_02_08_000004_create_hr_auxiliary_tables', 1),
(53, '2026_02_08_124434_add_staff_and_clinic_admin_to_clinic_users_role_enum', 1),
(54, '2026_02_24_000001_change_role_column_on_clinic_invitations', 1),
(55, '2026_02_24_000002_change_role_in_clinic_to_string_on_clinic_users', 1),
(56, '2026_02_26_000001_create_platform_settings_table', 1),
(57, '2026_02_26_000002_create_platform_commissions_table', 1),
(58, '2026_02_26_000003_create_tenant_subscriptions_table', 1),
(59, '2026_02_27_000001_create_crm_conversations_table', 1),
(60, '2026_02_27_000002_create_crm_messages_table', 1),
(61, '2026_02_27_000003_add_support_chat_to_crm_interactions_type', 1),
(62, '2026_02_27_100001_create_crm_customers_table', 1),
(63, '2026_02_27_100002_create_crm_tags_table', 1),
(64, '2026_02_27_100003_create_crm_customer_tag_table', 1),
(65, '2026_02_27_100004_create_crm_interactions_table', 1),
(66, '2026_02_27_100005_create_crm_tasks_table', 1),
(67, '2026_02_27_200001_create_scm_suppliers_table', 1),
(68, '2026_02_27_200002_create_scm_purchase_orders_table', 1),
(69, '2026_02_27_200003_create_scm_purchase_order_items_table', 1),
(70, '2026_02_27_200004_create_scm_stock_movements_table', 1),
(71, '2026_03_21_000001_add_discrepancy_fields_to_scm_purchase_order_items', 1),
(72, '2026_03_22_000001_add_medical_history_to_consultations', 1),
(73, '2026_03_22_000002_add_apply_frequency_to_hr_salary_components', 1),
(74, '2026_03_22_000003_add_cutoff_number_to_hr_payroll_runs', 1),
(75, '2026_03_22_000004_add_review_fields_to_appointments', 1),
(76, '2026_03_23_000001_add_clinic_id_to_hr_tables', 1),
(77, '2026_03_24_000001_add_rating_fields_to_services', 1),
(78, '2026_03_24_000002_add_payment_reference_to_orders', 1),
(79, '2026_03_24_000003_create_dss_tables', 1),
(80, '2026_03_28_000001_create_referrals_table', 1),
(81, '2026_04_03_000001_make_patient_id_nullable_on_consultations', 1),
(82, '2026_04_07_092846_add_payment_reference_to_appointments_table', 1),
(83, '2026_04_09_000001_create_dermatologist_break_times_table', 1),
(84, '2026_04_10_000001_fix_default_salary_components', 1),
(85, '2026_04_10_000002_fix_tenant6_salary_components', 1),
(86, '2026_04_10_000003_standardize_salary_component_frequencies', 1),
(87, '2026_04_14_000001_reassign_legacy_clinic_admin_roles', 1),
(88, '2026_04_19_000001_add_doh_lto_to_credential_submissions', 1),
(89, '2026_04_19_000002_add_overtime_approval_to_hr_time_entries', 1),
(90, '2026_04_20_000001_add_leave_breakdown_to_hr_payroll_items', 1),
(91, '2026_07_04_000001_add_uom_and_detail_fields_to_products', 1),
(92, '2026_07_04_000002_add_specialty_to_services', 1),
(93, '2026_07_04_000003_add_educational_attainment_to_patients', 1),
(94, '2026_07_04_000004_add_downpayment_and_booking_policies', 1),
(95, '2026_07_04_000005_add_purchase_order_approval_chain', 1),
(96, '2026_07_04_000006_normalize_phone_numbers_to_11_digits', 1),
(97, '2026_07_04_000007_add_landline_number_to_clinics', 1),
(98, '2026_07_04_000008_scope_role_uniqueness_to_tenant', 1),
(99, '2026_08_10_000001_add_signature_to_credential_submissions', 1),
(100, '2026_09_13_000001_add_tax_type_to_scm_purchase_orders', 1),
(101, '2026_09_13_000002_add_is_vat_registered_to_scm_suppliers', 1),
(102, '2026_09_13_000003_add_auto_reply_to_chat_messages', 1),
(103, '2026_09_13_000004_make_crm_message_sender_nullable', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(2, 'App\\Models\\User', 4),
(4, 'App\\Models\\User', 7),
(5, 'App\\Models\\User', 8),
(6, 'App\\Models\\User', 3),
(6, 'App\\Models\\User', 6),
(9, 'App\\Models\\User', 5);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `type`, `notifiable_type`, `notifiable_id`, `data`, `read_at`, `created_at`, `updated_at`) VALUES
('0a6038f7-6085-4392-b9ab-a456003469d1', 'App\\Notifications\\NewChatMessageNotification', 'App\\Models\\User', 2, '{\"type\":\"new_chat_message\",\"consultation_id\":1,\"message_id\":14,\"sender_name\":\"Karen Angela Carullo\",\"sender_type\":\"patient\",\"message_type\":\"text\",\"preview\":\"Sure, uploading it now.\",\"message\":\"Karen Angela Carullo: Sure, uploading it now.\"}', NULL, '2026-09-23 01:14:31', '2026-09-23 01:14:31'),
('0c3a420e-fda1-4d70-9b67-7e43c3bb1011', 'App\\Notifications\\NewChatMessageNotification', 'App\\Models\\User', 2, '{\"type\":\"new_chat_message\",\"consultation_id\":1,\"message_id\":19,\"sender_name\":\"Karen Angela Carullo\",\"sender_type\":\"patient\",\"message_type\":\"text\",\"preview\":\"Will do. Thank you, Doctor!\",\"message\":\"Karen Angela Carullo: Will do. Thank you, Doctor!\"}', NULL, '2026-09-23 01:15:41', '2026-09-23 01:15:41'),
('288eff2b-ec29-4204-be20-8b4d0ec53667', 'App\\Notifications\\NewChatMessageNotification', 'App\\Models\\User', 3, '{\"type\":\"new_chat_message\",\"consultation_id\":1,\"message_id\":13,\"sender_name\":\"Ychicko Frian T Legaspi\",\"sender_type\":\"dermatologist\",\"message_type\":\"text\",\"preview\":\"That\'s helpful. Based on the pattern you\'re descri...\",\"message\":\"Ychicko Frian T Legaspi: That\'s helpful. Based on the pattern you\'re descri...\"}', '2026-09-23 01:33:47', '2026-09-23 01:14:10', '2026-09-23 01:33:47'),
('43b71926-5b8b-47d8-b8ed-878646990dda', 'App\\Notifications\\NewChatMessageNotification', 'App\\Models\\User', 2, '{\"type\":\"new_chat_message\",\"consultation_id\":1,\"message_id\":5,\"sender_name\":\"Karen Angela Carullo\",\"sender_type\":\"patient\",\"message_type\":\"text\",\"preview\":\"Good morning, Dr. Legaspi! Thank you for accepting...\",\"message\":\"Karen Angela Carullo: Good morning, Dr. Legaspi! Thank you for accepting...\"}', NULL, '2026-09-23 01:11:40', '2026-09-23 01:11:40'),
('5e94ef61-135b-4c56-8537-a2fd9414cf74', 'App\\Notifications\\NewChatMessageNotification', 'App\\Models\\User', 2, '{\"type\":\"new_chat_message\",\"consultation_id\":1,\"message_id\":17,\"sender_name\":\"Karen Angela Carullo\",\"sender_type\":\"patient\",\"message_type\":\"text\",\"preview\":\"Got it, thank you so much! Should I follow up if i...\",\"message\":\"Karen Angela Carullo: Got it, thank you so much! Should I follow up if i...\"}', NULL, '2026-09-23 01:15:11', '2026-09-23 01:15:11'),
('67e13ef7-f235-4594-a586-a41ab3ebce37', 'App\\Notifications\\NewChatMessageNotification', 'App\\Models\\User', 3, '{\"type\":\"new_chat_message\",\"consultation_id\":1,\"message_id\":9,\"sender_name\":\"Ychicko Frian T Legaspi\",\"sender_type\":\"dermatologist\",\"message_type\":\"text\",\"preview\":\"I see. Does it feel painful, or mostly itchy?\",\"message\":\"Ychicko Frian T Legaspi: I see. Does it feel painful, or mostly itchy?\"}', '2026-09-23 01:33:47', '2026-09-23 01:12:46', '2026-09-23 01:33:47'),
('682a561b-8c43-4b87-8bee-adaf27db1892', 'App\\Notifications\\CredentialApprovedNotification', 'App\\Models\\User', 4, '{\"submission_id\":3,\"message\":\"Your credentials have been approved!\"}', NULL, '2026-09-10 13:21:59', '2026-09-10 13:21:59'),
('68be1aa0-ebd5-4e68-98b7-2691ca697ec9', 'App\\Notifications\\CredentialSubmittedNotification', 'App\\Models\\User', 1, '{\"submission_id\":4,\"user_name\":\"Dr. Maria Elena Santos\",\"message\":\"New credential submission from Dr. Maria Elena Santos\"}', NULL, '2026-09-23 17:34:59', '2026-09-23 17:34:59'),
('68d58742-4a01-43d4-a710-871304df9478', 'App\\Notifications\\NewChatMessageNotification', 'App\\Models\\User', 2, '{\"type\":\"new_chat_message\",\"consultation_id\":1,\"message_id\":10,\"sender_name\":\"Karen Angela Carullo\",\"sender_type\":\"patient\",\"message_type\":\"text\",\"preview\":\"Mostly itchy, especially at night. It\'s not really...\",\"message\":\"Karen Angela Carullo: Mostly itchy, especially at night. It\'s not really...\"}', NULL, '2026-09-23 01:13:04', '2026-09-23 01:13:04'),
('7acc3b00-3920-47d9-b556-6e2b8a5c1044', 'App\\Notifications\\NewChatMessageNotification', 'App\\Models\\User', 2, '{\"type\":\"new_chat_message\",\"consultation_id\":1,\"message_id\":12,\"sender_name\":\"Karen Angela Carullo\",\"sender_type\":\"patient\",\"message_type\":\"text\",\"preview\":\"More gradually, usually a few hours after. It does...\",\"message\":\"Karen Angela Carullo: More gradually, usually a few hours after. It does...\"}', NULL, '2026-09-23 01:13:43', '2026-09-23 01:13:43'),
('7ae77490-bacb-4959-a1a5-ecba2ae94852', 'App\\Notifications\\NewChatMessageNotification', 'App\\Models\\User', 3, '{\"type\":\"new_chat_message\",\"consultation_id\":1,\"message_id\":7,\"sender_name\":\"Ychicko Frian T Legaspi\",\"sender_type\":\"dermatologist\",\"message_type\":\"text\",\"preview\":\"Good morning, Karen! No problem at all. I\'ve revie...\",\"message\":\"Ychicko Frian T Legaspi: Good morning, Karen! No problem at all. I\'ve revie...\"}', '2026-09-23 01:33:47', '2026-09-23 01:12:10', '2026-09-23 01:33:47'),
('80e1e8cb-1c6b-43a6-b1bc-f9e5a226ffdc', 'App\\Notifications\\NewChatMessageNotification', 'App\\Models\\User', 3, '{\"type\":\"new_chat_message\",\"consultation_id\":1,\"message_id\":18,\"sender_name\":\"Ychicko Frian T Legaspi\",\"sender_type\":\"dermatologist\",\"message_type\":\"text\",\"preview\":\"Yes, if there\'s no improvement within 5-7 days, or...\",\"message\":\"Ychicko Frian T Legaspi: Yes, if there\'s no improvement within 5-7 days, or...\"}', '2026-09-23 01:33:47', '2026-09-23 01:15:29', '2026-09-23 01:33:47'),
('825d15d8-492e-43c5-91ac-3a675b1ba3bd', 'App\\Notifications\\NewChatMessageNotification', 'App\\Models\\User', 2, '{\"type\":\"new_chat_message\",\"consultation_id\":1,\"message_id\":15,\"sender_name\":\"Karen Angela Carullo\",\"sender_type\":\"patient\",\"message_type\":\"image\",\"preview\":\"\\ud83d\\udcf7 Sent an image\",\"message\":\"Karen Angela Carullo: \\ud83d\\udcf7 Sent an image\"}', NULL, '2026-09-23 01:14:40', '2026-09-23 01:14:40'),
('8e8a7d63-8be6-4141-80f1-1a2888841885', 'App\\Notifications\\CredentialApprovedNotification', 'App\\Models\\User', 2, '{\"submission_id\":2,\"message\":\"Your credentials have been approved!\"}', NULL, '2026-09-09 14:16:15', '2026-09-09 14:16:15'),
('a6f78b2e-623e-42af-91b9-12a53d3f7664', 'App\\Notifications\\CredentialApprovedNotification', 'App\\Models\\User', 2, '{\"submission_id\":1,\"message\":\"Your credentials have been approved!\"}', NULL, '2026-09-09 14:16:13', '2026-09-09 14:16:13'),
('aa6eae37-377f-4c3d-be92-c0c3b4df2f88', 'App\\Notifications\\NewChatMessageNotification', 'App\\Models\\User', 3, '{\"type\":\"new_chat_message\",\"consultation_id\":1,\"message_id\":11,\"sender_name\":\"Ychicko Frian T Legaspi\",\"sender_type\":\"dermatologist\",\"message_type\":\"text\",\"preview\":\"Understood. You mentioned it gets worse after usin...\",\"message\":\"Ychicko Frian T Legaspi: Understood. You mentioned it gets worse after usin...\"}', '2026-09-23 01:33:47', '2026-09-23 01:13:28', '2026-09-23 01:33:47'),
('b45c4182-d20d-4537-87a0-3d47c8775789', 'App\\Notifications\\ConsultationAcceptedNotification', 'App\\Models\\User', 3, '{\"type\":\"consultation_accepted\",\"consultation_id\":1,\"consultation_number\":\"CONS-20260922-AF6E46\",\"dermatologist_name\":\"Ychicko Frian T Legaspi\",\"scheduled_at\":\"2026-09-23T09:00:00+08:00\",\"message\":\"Your consultation has been accepted by Dr. Ychicko Frian T Legaspi\"}', '2026-09-21 17:07:37', '2026-09-21 17:07:05', '2026-09-21 17:07:37'),
('ba229cba-7647-488b-99f1-bcae605f1f92', 'App\\Notifications\\PaymentConfirmedNotification', 'App\\Models\\User', 2, '{\"type\":\"payment_confirmed\",\"consultation_id\":1,\"consultation_number\":\"CONS-20260922-AF6E46\",\"patient_name\":\"Karen Angela Carullo\",\"amount\":\"1200.00\",\"payment_reference\":\"PM-BCADF5E04AA1\",\"message\":\"Payment received for consultation CONS-20260922-AF6E46\"}', NULL, '2026-09-21 17:08:58', '2026-09-21 17:08:58'),
('be267d24-b571-459e-a754-23d7736f440d', 'App\\Notifications\\NewChatMessageNotification', 'App\\Models\\User', 3, '{\"type\":\"new_chat_message\",\"consultation_id\":1,\"message_id\":16,\"sender_name\":\"Ychicko Frian T Legaspi\",\"sender_type\":\"dermatologist\",\"message_type\":\"text\",\"preview\":\"Thank you, this confirms what I suspected. The red...\",\"message\":\"Ychicko Frian T Legaspi: Thank you, this confirms what I suspected. The red...\"}', '2026-09-23 01:33:47', '2026-09-23 01:14:58', '2026-09-23 01:33:47'),
('bec92d5e-db09-4efd-99fc-6c3609cc421e', 'App\\Notifications\\ConsultationBookedNotification', 'App\\Models\\User', 2, '{\"type\":\"consultation_booked\",\"consultation_id\":1,\"consultation_number\":\"CONS-20260922-AF6E46\",\"patient_name\":\"Karen Angela Carullo\",\"chief_complaint\":\"I noticed red, itchy rashes on the back of my right hand that started about 4 days ago. There\'s mild swelling and small bumps that feel warm to the touch. It gets itchier at night and slightly worse after I use dishwashing soap or hand sanitizer. No fever, but I\'m concerned it might be an allergic reaction.\",\"scheduled_at\":\"2026-09-23T09:00:00+08:00\",\"message\":\"New consultation request from Karen Angela Carullo\"}', NULL, '2026-09-21 17:02:18', '2026-09-21 17:02:18'),
('d8c136b7-9db5-4edb-89d8-fa21e5e41769', 'App\\Notifications\\CredentialApprovedNotification', 'App\\Models\\User', 7, '{\"submission_id\":4,\"message\":\"Your credentials have been approved!\"}', NULL, '2026-09-23 17:41:49', '2026-09-23 17:41:49'),
('ea10a11c-83c2-49b2-8203-840f72d4f967', 'App\\Notifications\\NewChatMessageNotification', 'App\\Models\\User', 2, '{\"type\":\"new_chat_message\",\"consultation_id\":1,\"message_id\":8,\"sender_name\":\"Karen Angela Carullo\",\"sender_type\":\"patient\",\"message_type\":\"text\",\"preview\":\"It\'s still red and slightly raised, with tiny bump...\",\"message\":\"Karen Angela Carullo: It\'s still red and slightly raised, with tiny bump...\"}', NULL, '2026-09-23 01:12:28', '2026-09-23 01:12:28');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `order_number` varchar(50) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `clinic_id` bigint(20) UNSIGNED NOT NULL,
  `cart_id` bigint(20) UNSIGNED DEFAULT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `discount_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `shipping_fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('pending','confirmed','processing','shipped','delivered','completed','cancelled','refunded') NOT NULL DEFAULT 'pending',
  `payment_status` enum('unpaid','paid','refunded','partial_refund') NOT NULL DEFAULT 'unpaid',
  `payment_method` varchar(50) DEFAULT NULL,
  `payment_reference` varchar(255) DEFAULT NULL,
  `shipping_method` enum('pickup','delivery') NOT NULL DEFAULT 'pickup',
  `shipping_address` text DEFAULT NULL,
  `shipping_city` varchar(100) DEFAULT NULL,
  `shipping_province` varchar(100) DEFAULT NULL,
  `shipping_postal_code` varchar(20) DEFAULT NULL,
  `shipping_phone` varchar(20) DEFAULT NULL,
  `tracking_number` varchar(100) DEFAULT NULL,
  `shipped_at` timestamp NULL DEFAULT NULL,
  `delivered_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `confirmed_at` timestamp NULL DEFAULT NULL,
  `processing_at` timestamp NULL DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `review_rating` tinyint(4) DEFAULT NULL,
  `review_comment` text DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `cancellation_reason` text DEFAULT NULL,
  `customer_notes` text DEFAULT NULL,
  `admin_notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `tenant_id`, `order_number`, `user_id`, `clinic_id`, `cart_id`, `subtotal`, `discount_amount`, `shipping_fee`, `total_amount`, `status`, `payment_status`, `payment_method`, `payment_reference`, `shipping_method`, `shipping_address`, `shipping_city`, `shipping_province`, `shipping_postal_code`, `shipping_phone`, `tracking_number`, `shipped_at`, `delivered_at`, `completed_at`, `cancelled_at`, `confirmed_at`, `processing_at`, `paid_at`, `review_rating`, `review_comment`, `reviewed_at`, `cancellation_reason`, `customer_notes`, `admin_notes`, `created_at`, `updated_at`) VALUES
(1, 1, 'ORD-2026-00001', 3, 1, 1, 1048.00, 0.00, 100.00, 1148.00, 'confirmed', 'paid', 'gcash', 'PM-165B03FC9E72', 'delivery', 'Blk 14 Lot 25 CyberVille', 'Dasma', 'Cavite', '4103', '09913796477', NULL, NULL, NULL, NULL, NULL, '2026-09-23 01:33:09', NULL, '2026-09-23 01:33:09', NULL, NULL, NULL, NULL, NULL, NULL, '2026-09-23 01:32:29', '2026-09-23 01:33:09');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `product_name` varchar(255) NOT NULL COMMENT 'Snapshot at time of order',
  `product_sku` varchar(100) NOT NULL,
  `product_image` varchar(255) DEFAULT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_name`, `product_sku`, `product_image`, `quantity`, `unit_price`, `total_price`, `created_at`) VALUES
(1, 1, 8, 'Neutrogena Deep Clean Acne Foaming Cleanser', 'NTG-ACF-040G', 'http://127.0.0.1:8000/storage/products/yTpjDVHBmwHuPZit9SiBntLJ5X5j0WYgAKlXrvLS.jpg', 1, 149.00, 149.00, '2026-09-23 01:32:29'),
(2, 1, 9, 'Neutrogena Hydro Boost Hyaluronic Acid Night Cream', 'NTG-HBN-050G', 'http://127.0.0.1:8000/storage/products/82Id09NsfEDo6nFpQM65tyNrCdaeYiFNX68ldBVb.jpg', 1, 899.00, 899.00, '2026-09-23 01:32:29');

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
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `blood_type` enum('A+','A-','B+','B-','AB+','AB-','O+','O-') DEFAULT NULL,
  `height` decimal(5,2) DEFAULT NULL COMMENT 'in cm',
  `weight` decimal(5,2) DEFAULT NULL COMMENT 'in kg',
  `skin_type` enum('type_1','type_2','type_3','type_4','type_5','type_6') DEFAULT NULL,
  `educational_attainment` varchar(50) DEFAULT NULL,
  `allergies` text DEFAULT NULL,
  `current_medications` text DEFAULT NULL,
  `medical_conditions` text DEFAULT NULL,
  `emergency_contact_name` varchar(255) DEFAULT NULL,
  `emergency_contact_phone` varchar(20) DEFAULT NULL,
  `emergency_contact_relationship` varchar(100) DEFAULT NULL,
  `consent_telemedicine` tinyint(1) NOT NULL DEFAULT 0,
  `consent_data_storage` tinyint(1) NOT NULL DEFAULT 0,
  `consent_image_storage` tinyint(1) NOT NULL DEFAULT 0,
  `consented_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`id`, `user_id`, `blood_type`, `height`, `weight`, `skin_type`, `educational_attainment`, `allergies`, `current_medications`, `medical_conditions`, `emergency_contact_name`, `emergency_contact_phone`, `emergency_contact_relationship`, `consent_telemedicine`, `consent_data_storage`, `consent_image_storage`, `consented_at`, `created_at`, `updated_at`) VALUES
(1, 3, NULL, NULL, NULL, 'type_2', 'college', 'Nickel', 'Tretinoin', 'Acne Vulgaris', NULL, NULL, NULL, 0, 0, 0, NULL, '2026-09-09 16:48:50', '2026-09-23 01:40:06'),
(2, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, '2026-09-21 16:25:09', '2026-09-21 16:25:09');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'view_users', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(2, 'manage_users', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(3, 'suspend_users', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(4, 'approve_dermatologists', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(5, 'view_system_reports', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(6, 'manage_system_settings', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(7, 'view_clinic', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(8, 'manage_clinic', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(9, 'manage_clinic_staff', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(10, 'manage_clinic_settings', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(11, 'view_all_clinics', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(12, 'create_consultation', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(13, 'view_own_consultations', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(14, 'view_assigned_consultations', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(15, 'view_all_consultations', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(16, 'view_consultation_analytics', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(17, 'conduct_consultation', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(18, 'close_consultation', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(19, 'create_diagnosis', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(20, 'view_diagnosis', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(21, 'create_treatment_plan', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(22, 'view_treatment_plan', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(23, 'use_dss', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(24, 'manage_products', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(25, 'view_products', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(26, 'browse_products', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(27, 'manage_services', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(28, 'view_services', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(29, 'browse_services', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(30, 'book_service', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(31, 'manage_appointments', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(32, 'view_clinic_appointments', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(33, 'view_own_appointments', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(34, 'book_appointment', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(35, 'manage_orders', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(36, 'view_clinic_orders', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(37, 'view_own_orders', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(38, 'process_payments', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(39, 'confirm_cash_payment', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(40, 'view_clinic_payments', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(41, 'view_own_payments', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(42, 'make_payment', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(43, 'view_all_payments', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(44, 'manage_own_schedule', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(45, 'manage_service_schedule', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(46, 'send_chat_message', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(47, 'send_recommendation', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(48, 'view_clinic_reports', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(49, 'view_audit_logs', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(50, 'view_own_medical_records', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(51, 'view_patient_medical_records', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(52, 'manage_own_profile', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(53, 'submit_review', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(54, 'view_reviews', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(55, 'view_dashboard_users', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(56, 'view_dashboard_clinics', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(57, 'view_dashboard_consultations', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(58, 'view_dashboard_credentials', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(59, 'view_dashboard_appointments', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(60, 'view_dashboard_orders', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(61, 'view_dashboard_products', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(62, 'view_dashboard_services', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(63, 'view_dashboard_revenue', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(64, 'view_dashboard_schedule', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(65, 'view_clinic_holidays', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(66, 'manage_clinic_holidays', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(67, 'view_hr_departments', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(68, 'manage_hr_departments', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(69, 'view_hr_positions', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(70, 'manage_hr_positions', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(71, 'view_hr_employees', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(72, 'manage_hr_employees', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(73, 'view_hr_schedules', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(74, 'manage_hr_schedules', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(75, 'manage_hr_payroll_config', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(76, 'view_hr_attendance', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(77, 'manage_hr_attendance', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(78, 'approve_hr_overtime', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(79, 'clock_in_out', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(80, 'view_hr_leave_types', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(81, 'manage_hr_leave_types', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(82, 'view_hr_leaves', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(83, 'manage_hr_leaves', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(84, 'request_leave', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(85, 'view_own_leaves', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(86, 'view_hr_salary_components', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(87, 'manage_hr_salary_components', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(88, 'view_hr_payroll', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(89, 'manage_hr_payroll', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(90, 'approve_hr_payroll', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(91, 'release_hr_payroll', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(92, 'view_hr_payslips', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(93, 'view_own_payslips', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(94, 'view_approval_hierarchy', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(95, 'manage_approval_hierarchy', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(96, 'view_support_tickets', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(97, 'manage_support_tickets', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(98, 'create_support_ticket', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(99, 'view_own_support_tickets', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(100, 'view_hr_job_postings', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(101, 'manage_hr_job_postings', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(102, 'view_hr_applications', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(103, 'manage_hr_applications', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(104, 'view_hr_interviews', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(105, 'manage_hr_interviews', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(106, 'view_platform_settings', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(107, 'manage_platform_settings', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(108, 'view_platform_finance', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(109, 'manage_platform_finance', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(110, 'view_platform_subscriptions', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(111, 'view_tenant_finance', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(112, 'view_tenant_commissions', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(113, 'manage_tenant_subscription', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(114, 'view_own_commissions', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(115, 'view_discovery_analytics', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(116, 'view_crm_customers', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(117, 'manage_crm_customers', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(118, 'view_crm_interactions', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(119, 'manage_crm_interactions', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(120, 'view_crm_tasks', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(121, 'manage_crm_tasks', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(122, 'manage_crm_tags', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(123, 'view_crm_reports', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(124, 'view_crm_conversations', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(125, 'manage_crm_conversations', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(126, 'view_scm_suppliers', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(127, 'manage_scm_suppliers', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(128, 'view_scm_purchase_orders', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(129, 'manage_scm_purchase_orders', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(130, 'approve_scm_purchase_orders', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(131, 'receive_scm_stock', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(132, 'view_scm_stock_movements', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(133, 'manage_scm_stock_adjustments', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26');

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
(1, 'App\\Models\\User', 1, 'mobile', 'd72cf9ebfc2c5bc4e9bf3b8eb152071f7b5015d09cccdf0d3a3c2b55332b8a96', '[\"*\"]', '2026-09-09 07:04:25', NULL, '2026-09-09 06:46:41', '2026-09-09 07:04:25'),
(12, 'App\\Models\\User', 1, 'mobile', 'b3bbea9ff96965543ad58bcc63d602733ae21574381b11fa6f5ecfb3e8159287', '[\"*\"]', '2026-09-10 14:03:48', NULL, '2026-09-10 13:29:30', '2026-09-10 14:03:48'),
(25, 'App\\Models\\User', 5, 'mobile', '3fda8abfddb02365905886a3d832c38e15612cc2aa027f8d2232f49dca49656a', '[\"*\"]', '2026-09-10 16:14:47', NULL, '2026-09-10 15:50:22', '2026-09-10 16:14:47'),
(28, 'App\\Models\\User', 2, 'mobile', '1554f3d265754df57f35935666c3d8186404e667d2afd3d9fd966e1712527427', '[\"*\"]', '2026-09-11 13:32:49', NULL, '2026-09-11 13:27:47', '2026-09-11 13:32:49'),
(30, 'App\\Models\\User', 2, 'mobile', '1f19a0ac1b271dd917323a34a4f169aaf8e2f1bf5a4828b699df3a5c3dee25e6', '[\"*\"]', '2026-09-21 17:46:54', NULL, '2026-09-21 16:26:54', '2026-09-21 17:46:54'),
(44, 'App\\Models\\User', 2, 'mobile', 'cee3060ee61a27ab17d19f4aa1d1a64d1b6028943f6513eece0432fee9b7a0d0', '[\"*\"]', '2026-09-23 17:14:34', NULL, '2026-09-23 15:32:50', '2026-09-23 17:14:34'),
(47, 'App\\Models\\User', 7, 'web', '20bf91e4cdd3f0736e49f6520459621d88d0be138c0aca40f86922e01864030c', '[\"*\"]', NULL, NULL, '2026-09-23 17:25:55', '2026-09-23 17:25:55'),
(56, 'App\\Models\\User', 2, 'mobile', '403979753e8eadf17772cc3df66846a4edfc29bad3a1665a067c97b76cebf4ed', '[\"*\"]', '2026-09-23 18:19:08', NULL, '2026-09-23 18:17:34', '2026-09-23 18:19:08');

-- --------------------------------------------------------

--
-- Table structure for table `platform_commissions`
--

CREATE TABLE `platform_commissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `source_type` varchar(255) NOT NULL,
  `source_id` bigint(20) UNSIGNED NOT NULL,
  `gross_amount` decimal(12,2) NOT NULL,
  `commission_rate` decimal(5,2) NOT NULL,
  `commission_amount` decimal(12,2) NOT NULL,
  `net_amount` decimal(12,2) NOT NULL,
  `status` enum('pending','collected','settled','refunded') NOT NULL DEFAULT 'pending',
  `settled_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `platform_commissions`
--

INSERT INTO `platform_commissions` (`id`, `tenant_id`, `source_type`, `source_id`, `gross_amount`, `commission_rate`, `commission_amount`, `net_amount`, `status`, `settled_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'consultation', 1, 1200.00, 8.00, 96.00, 1104.00, 'pending', NULL, '2026-09-21 17:08:54', '2026-09-21 17:08:54'),
(2, 1, 'order', 1, 1148.00, 5.00, 57.40, 1090.60, 'pending', NULL, '2026-09-23 01:33:09', '2026-09-23 01:33:09');

-- --------------------------------------------------------

--
-- Table structure for table `platform_settings`
--

CREATE TABLE `platform_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` text DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'string',
  `group` varchar(255) NOT NULL DEFAULT 'general',
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `platform_settings`
--

INSERT INTO `platform_settings` (`id`, `key`, `value`, `type`, `group`, `description`, `created_at`, `updated_at`) VALUES
(1, 'commission_rate_products', '5', 'float', 'commission', 'Commission rate (%) on product orders', '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(2, 'commission_rate_consultations', '8', 'float', 'commission', 'Commission rate (%) on consultations', '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(3, 'commission_rate_services', '5', 'float', 'commission', 'Commission rate (%) on services/appointments', '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(4, 'commission_enabled', 'true', 'boolean', 'commission', 'Enable/disable commission collection', '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(5, 'subscription_price_basic', '0', 'float', 'subscription', 'Monthly price for Basic plan (PHP)', '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(6, 'subscription_price_premium', '2999', 'float', 'subscription', 'Monthly price for Premium plan (PHP)', '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(7, 'subscription_price_enterprise', '9999', 'float', 'subscription', 'Monthly price for Enterprise plan (PHP)', '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(8, 'premium_discovery_boost', 'true', 'boolean', 'discovery', 'Boost premium tenant items in discovery', '2026-09-09 06:46:27', '2026-09-09 06:46:27'),
(9, 'premium_featured_limit', '10', 'integer', 'discovery', 'Max featured items for premium tenants', '2026-09-09 06:46:27', '2026-09-09 06:46:27');

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

CREATE TABLE `prescriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `diagnosis_id` bigint(20) UNSIGNED NOT NULL,
  `notes` text DEFAULT NULL,
  `valid_until` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prescriptions`
--

INSERT INTO `prescriptions` (`id`, `diagnosis_id`, `notes`, `valid_until`, `created_at`, `updated_at`) VALUES
(1, 1, 'Patient advised to avoid direct contact with dishwashing soap and alcohol-based hand sanitizers. Use protective gloves when handling household chemicals. Return for follow-up if no improvement within 5-7 days or if symptoms worsen.', '2026-10-01', '2026-09-23 01:18:53', '2026-09-23 01:18:53');

-- --------------------------------------------------------

--
-- Table structure for table `prescription_items`
--

CREATE TABLE `prescription_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `prescription_id` bigint(20) UNSIGNED NOT NULL,
  `medication_name` varchar(255) NOT NULL,
  `dosage` varchar(255) DEFAULT NULL,
  `frequency` varchar(255) DEFAULT NULL,
  `duration` varchar(255) DEFAULT NULL,
  `instructions` text DEFAULT NULL,
  `type` enum('oral','topical','injectable','other') NOT NULL DEFAULT 'topical',
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prescription_items`
--

INSERT INTO `prescription_items` (`id`, `prescription_id`, `medication_name`, `dosage`, `frequency`, `duration`, `instructions`, `type`, `product_id`, `quantity`, `order`, `created_at`, `updated_at`) VALUES
(1, 1, 'Hydrocortisone Cream', '1%', 'Twice Daily', '7 days', 'Apply a thin layer to the affected area on the back of the right hand after cleaning and drying the skin. Avoid contact with eyes. Do not apply to broken or open skin. Wash hands before and after application unless the hands are the treatment site.', 'topical', NULL, NULL, 0, '2026-09-23 01:18:53', '2026-09-23 01:18:53'),
(2, 1, 'Fragrance-Free Moisturizer (Emollient Cream)', 'N/A', '2-3 times daily, or as needed', 'Ongoing', 'Apply generously to affected and surrounding skin to restore moisture barrier. Can be used in between hydrocortisone applications.', 'topical', NULL, NULL, 1, '2026-09-23 01:18:53', '2026-09-23 01:18:53');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `clinic_id` bigint(20) UNSIGNED NOT NULL,
  `sku` varchar(100) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `ingredients` text DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `prescription_required` tinyint(1) NOT NULL DEFAULT 0,
  `price` decimal(10,2) NOT NULL,
  `discounted_price` decimal(10,2) DEFAULT NULL,
  `stock_quantity` int(11) NOT NULL DEFAULT 0,
  `low_stock_threshold` int(11) NOT NULL DEFAULT 10,
  `image_path` varchar(2048) DEFAULT NULL,
  `additional_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`additional_images`)),
  `usage_instructions` text DEFAULT NULL,
  `warnings` text DEFAULT NULL,
  `side_effects` text DEFAULT NULL,
  `benefits` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`benefits`)),
  `drawbacks` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`drawbacks`)),
  `skin_type_suitability` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`skin_type_suitability`)),
  `size_volume` varchar(50) DEFAULT NULL COMMENT 'e.g., 50ml, 100g',
  `unit_of_measure` varchar(50) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `tenant_id`, `clinic_id`, `sku`, `name`, `slug`, `description`, `ingredients`, `category`, `brand`, `prescription_required`, `price`, `discounted_price`, `stock_quantity`, `low_stock_threshold`, `image_path`, `additional_images`, `usage_instructions`, `warnings`, `side_effects`, `benefits`, `drawbacks`, `skin_type_suitability`, `size_volume`, `unit_of_measure`, `is_active`, `is_featured`, `sort_order`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 'CRV-ACN-005OZ', 'CeraVe Acne Foaming Cream Cleanser', 'cerave-acne-foaming-cream-cleanser', 'A cream-to-foam facial cleanser formulated with 4% benzoyl peroxide to treat and help prevent acne breakouts, while ceramides and hyaluronic acid help protect the skin barrier from over-drying.', 'Active: Benzoyl Peroxide 4% (acne treatment). Inactive: Water, Glycerin, Propylene Glycol, Cocamidopropyl Hydroxysultaine, Sodium C14-16 Olefin Sulfonate, Xanthan Gum, Ceramide NP/AP/EOP, Niacinamide, Glycolic Acid, Sodium Hyaluronate, Cholesterol, Phenoxyethanol, Phytosphingosine, Ethylhexylglycerin, and related stabilizers.', 'Cleansers', 'Cerave', 0, 999.00, 899.00, 0, 15, 'products/3zc6WWDmh6IbSZBNIrDRjedSv88wg0O0R05nwqt1.png', NULL, 'Apply a small amount to damp skin, gently massage onto affected areas, and rinse thoroughly. Start with once-daily use, then increase to twice daily if skin tolerates it well.', 'For external use only. Not recommended for very sensitive skin or for those sensitive to benzoyl peroxide. May cause increased dryness or irritation if combined with other topical acne treatments. Avoid contact with eyes, and discontinue use if irritation persists.', 'Mild redness, dryness, or peeling, especially during the first few weeks of use. Benzoyl peroxide can also bleach hair and colored fabrics on contact.', '[\"Treats and helps prevent acne breakouts\",\"Contains ceramides to help maintain the skin barrier\",\"Non-comedogenic and fragrance-free\"]', '[\"Can be drying for sensitive or already-compromised skin\",\"May bleach fabric, towels, and pillowcases\",\"Not suitable for use alongside other strong topical acne actives without spacing out application\"]', NULL, '5 oz (141 g)', 'g', 1, 0, 0, '2026-09-09 06:59:16', '2026-09-09 06:59:16', NULL),
(2, 1, 1, 'CRV-MOI-016OZ', 'CeraVe Moisturizing Cream', 'cerave-moisturizing-cream', 'A rich, fragrance-free face and body moisturizer with three essential ceramides and hyaluronic acid, designed to provide 24-hour hydration and help restore the skin\'s protective barrier for normal to very dry skin.', 'Water, Glycerin, Cetearyl Alcohol, Caprylic/Capric Triglyceride, Cetyl Alcohol, Ceteareth-20, Petrolatum, Potassium Phosphate, Ceramide NP/AP/EOP, Carbomer, Dimethicone, Sodium Hyaluronate, Cholesterol, Phenoxyethanol, Phytosphingosine, Xanthan Gum, Ethylhexylglycerin.', 'Moisturizers', 'Cerave', 0, 1795.00, NULL, 0, 15, 'products/8P57MduQuh7Tc0IuAziRYdF3cmQ8BakNhTa7QrU5.jpg', NULL, 'Apply liberally to the face and/or body as often as needed, or as directed by a physician. Suitable for daily use, including as a hand cream for very dry hands.', 'For external use only. Avoid direct contact with eyes; if contact occurs, rinse thoroughly with water. Discontinue use if signs of irritation appear.', 'Rare; may include mild irritation in individuals sensitive to any of the listed ingredients.', '[\"Provides long-lasting 24-hour hydration\",\"Contains 3 essential ceramides to support the skin barrier\",\"Non-comedogenic, fragrance-free, and suitable for sensitive skin\"]', '[\"Rich texture may feel heavy for oily or acne-prone skin\",\"Large jar format is less travel-friendly\",\"Contains petrolatum, which some users prefer to avoid\"]', NULL, '16 oz (453 g)', 'g', 1, 0, 0, '2026-09-09 07:01:31', '2026-09-09 07:01:31', NULL),
(3, 1, 1, 'CRV-SAC-473ML', 'CeraVe Renewing SA Cleanser', 'cerave-renewing-sa-cleanser', 'An exfoliating facial cleanser with salicylic acid (BHA) that gently removes dirt, oil, and dead skin cells while three essential ceramides and hyaluronic acid help maintain the skin\'s moisture barrier. Suitable for normal to oily, acne-prone skin.', 'Water, Cocamidopropyl Hydroxysultaine, Glycerin, Sodium Lauroyl Sarcosinate, Niacinamide, Gluconolactone, Ceramide NP/AP/EOP, Salicylic Acid, Cholecalciferol (Vitamin D), Hydrolyzed Hyaluronic Acid, Cholesterol, Phytosphingosine, Phenoxyethanol.', 'Cleansers', 'Cerave', 0, 1150.00, NULL, 0, 15, 'products/rH94oyQnwopcIk66ayx1lWAo7ubGcKHYS6UwcjER.jpg', NULL, 'Wet the skin with lukewarm water, massage the cleanser in using a gentle circular motion, then rinse thoroughly. Use once or twice daily.', 'For external use only. Avoid contact with eyes; rinse with water if contact occurs. Not recommended for use during pregnancy or breastfeeding without consulting a physician, due to the salicylic acid content.', 'Mild dryness, tightness, or peeling, particularly when first introduced into a skincare routine.', '[\"Gently exfoliates without harsh scrub beads\",\"Helps smooth rough, bumpy skin texture (including keratosis pilaris-prone skin)\",\"Contains ceramides to offset the drying effect of salicylic acid\"]', '[\"May be too exfoliating for very sensitive or already irritated skin\",\"Not advised during pregnancy or breastfeeding without medical advice\",\"Requires sun protection due to increased skin turnover\"]', NULL, '473 ml', 'ml', 1, 0, 0, '2026-09-09 07:03:41', '2026-09-11 13:29:47', NULL),
(4, 1, 1, 'CTP-SPF15-118ML', 'Cetaphil Daily Facial Moisturizer SPF 15', 'cetaphil-daily-facial-moisturizer-spf-15', 'A lightweight, fast-absorbing daily facial moisturizer with broad-spectrum SPF 15 sun protection, formulated with glycerin and emollients to hydrate dry to normal skin while shielding it from UVA/UVB rays.', 'Water, Diisopropyl Adipate, Cyclomethicone, Glycerin, Glyceryl Stearate, PEG-100 Stearate, Polymethyl Methacrylate, Phenoxyethanol, Benzyl Alcohol, Tocopheryl Acetate, Carbomer 940, Disodium EDTA, Triethanolamine. Active sunscreen agents include avobenzone and related UV filters.', 'Sunscreen', 'Cetaphil', 0, 750.00, NULL, 0, 15, 'products/ff7gIcJj6pQ8EdXkI9cw6dZhDtuGXLB2yf2G3nRl.jpg', NULL, 'Apply liberally to the face 15 minutes before sun exposure, as part of a morning skincare routine. Reapply at least every 2 hours with additional sun protection if swimming, sweating, or under prolonged sun exposure.', 'For external use only. Avoid contact with the eyes. For children under 6 months of age, consult a doctor before use. SPF 15 provides only moderate protection — a higher SPF is recommended for extended outdoor exposure.', 'Rare; may include mild irritation, especially for those sensitive to chemical sunscreen filters.', '[\"Combines daily moisturizing with sun protection in one step\",\"Lightweight, non-greasy, and fragrance-free\",\"Suitable for sensitive skin\"]', '[\"SPF 15 is lower than the SPF 30+ generally recommended for daily use\",\"Chemical sunscreen formula may not suit those who prefer mineral filters\",\"Not water-resistant; needs frequent reapplication with activity\"]', NULL, '118 ml (4 fl oz)', 'ml', 1, 0, 0, '2026-09-09 14:19:24', '2026-09-11 13:30:22', NULL),
(5, 1, 1, 'CTP-GSC-060ML', 'Cetaphil Gentle Skin Cleanser', 'cetaphil-gentle-skin-cleanser', 'A mild, soap-free cleansing lotion for normal to dry, sensitive skin. Formulated with glycerin, niacinamide, and panthenol to gently remove dirt, makeup, and impurities while helping preserve the skin\'s natural moisture barrier.', 'Water, Glycerin, Cetearyl Alcohol, Panthenol, Niacinamide, Pantolactone, Xanthan Gum, Sodium Cocoyl Isethionate, Sodium Benzoate, Citric Acid.', 'Cleansers', 'Cetaphil', 0, 250.00, NULL, 0, 15, 'products/wHLPXppIr0vG0jMJ0RsyWgmfLVVYVK7PKilv139W.jpg', NULL, 'With water: apply and gently massage into skin, then rinse. Without water: apply a liberal amount to the face, massage in, then wipe off excess with a soft cloth, leaving a thin film on the skin. Suitable for daily use on face and body.', 'For external use only. Avoid contact with eyes; rinse with water if contact occurs. Discontinue use if irritation develops.', 'Very mild; irritation is rare given its non-irritating, fragrance-free formulation.', '[\"Very gentle, suitable for sensitive skin including children\",\"Soap-free and pH-balanced\",\"Can be used with or without water\"]', '[\"Non-foaming formula may feel less \\\"cleansing\\\" to users used to lathering washes\",\"Small 60ml size means frequent repurchasing for daily use\",\"Does not treat acne or target specific skin concerns\"]', NULL, '60 ml', 'ml', 1, 0, 0, '2026-09-09 14:29:15', '2026-09-11 13:31:04', NULL),
(6, 1, 1, 'CTP-MOI-050G', 'Cetaphil Moisturizing Cream', 'cetaphil-moisturizing-cream', 'A rich moisturizing cream for dry to very dry, sensitive skin, formulated with sweet almond oil, vitamins E and B3, and pro-vitamin B5 to hydrate for up to 48 hours and help restore the skin\'s moisture barrier.', 'Water, Glycerin, Sweet Almond Oil, Niacinamide (Vitamin B3), Panthenol (Pro-Vitamin B5), Tocopheryl Acetate (Vitamin E), Cetearyl Alcohol, Dimethicone, and skin-conditioning emollients (based on Cetaphil\'s published formulation for this product line).', 'Moisturizers', 'Cetaphil', 0, 450.00, NULL, 0, 15, 'products/n2Bi5qeCn7tYhaFfM3HJRlmKHZ70U3YWUemyt9jB.jpg', NULL, 'Apply to the face and/or body as needed, especially after cleansing or bathing, and massage gently until fully absorbed. Can be used daily, morning and night.', 'For external use only. Avoid contact with eyes. Discontinue use if irritation or allergic reaction occurs.', 'Rare; formulated for sensitive skin, though individual sensitivities to specific ingredients (e.g., almond oil) are possible.', '[\"Long-lasting 48-hour hydration\",\"Dermatologist-tested for sensitive skin\",\"Rich, nourishing texture ideal for very dry skin\"]', '[\"Heavier texture may not suit oily or acne-prone skin\",\"Small 50g size runs out quickly with regular use\",\"Contains almond oil, a consideration for those with nut sensitivities\"]', NULL, '50 g (1.7 oz)', 'g', 1, 0, 0, '2026-09-09 14:35:18', '2026-09-09 14:35:18', NULL),
(7, 1, 1, 'NTG-BHE-100G', 'Neutrogena Deep Clean Blackhead Eliminating Scrub', 'neutrogena-deep-clean-blackhead-eliminating-scrub', 'A daily exfoliating facial scrub with salicylic acid and gentle micro-exfoliating beads that penetrate pores to help eliminate and prevent blackheads, formulated for oily and blackhead-prone skin.', 'Active: Salicylic Acid (BHA, acne treatment). Other ingredients: Water, Sodium C14-16 Olefin Sulfonate, Cocamidopropyl Betaine, Glycerin, Cellulose, Acrylates Copolymer, Glycol Distearate, Polysorbate 20, Agar, Fragrance, Disodium EDTA, and mica-based exfoliating particles.', 'Cleansers', 'Neutrogena', 0, 299.00, NULL, 20, 15, 'products/w3FLwdNOu3YlqSf3OGRuVenuaUwQgLfCqIBSssuM.jpg', NULL, 'Wet the face, apply the scrub, and gently massage in a circular motion, focusing on blackhead-prone areas (nose, chin, forehead). Rinse thoroughly. Use daily, or 2–3 times per week for sensitive skin.', 'For external use only. Keep out of reach of children. Avoid contact with eyes; rinse with water if contact occurs. Discontinue use and consult a doctor if irritation develops.', 'Mild tingling on application, temporary redness, or dryness with overuse.', '[\"Targets and helps prevent blackheads specifically\",\"Physical and chemical exfoliation in one step\",\"Non-comedogenic and dermatologist-tested\"]', '[\"Physical scrub particles may be too abrasive for sensitive or compromised skin\",\"Contains fragrance, which may not suit fragrance-sensitive users\",\"Overuse can lead to over-exfoliation and barrier damage\"]', NULL, '100 g', 'g', 1, 0, 0, '2026-09-09 14:41:25', '2026-09-21 16:49:32', NULL),
(8, 1, 1, 'NTG-ACF-040G', 'Neutrogena Deep Clean Acne Foaming Cleanser', 'neutrogena-deep-clean-acne-foaming-cleanser', 'A foaming facial cleanser with salicylic acid that uses Amino Micellar technology to remove excess dirt, oil, and micro-pollutants from pores while helping to fight acne-causing bacteria, without stripping the skin\'s natural moisture.', 'Water, Glycerin, Sodium Cocoyl Glycinate, Sodium Cocoyl Isethionate, Cocamidopropyl Betaine, Myristic Acid, Glycol Distearate, Acrylates Copolymer, Lauric Acid, Salicylic Acid, Phenoxyethanol, Caprylyl Glycol, Chlorphenesin, Fragrance, Disodium EDTA.', 'Cleansers', 'Neutrogena', 0, 149.00, NULL, 24, 15, 'products/yTpjDVHBmwHuPZit9SiBntLJ5X5j0WYgAKlXrvLS.jpg', NULL, 'Squeeze a small amount into hands and work into a rich lather. Massage gently onto wet face, avoiding the eye area, then rinse thoroughly. Use twice daily (morning and night).', 'For external use only. Avoid contact with eyes; rinse with water if contact occurs. Discontinue use and consult a doctor if irritation occurs', 'Mild dryness or tightness, particularly with frequent use in dry or sensitive skin types.', '[\"Compact 40g size is travel-friendly and budget-friendly\",\"Removes up to 99% of dirt and micro-pollutants while retaining skin moisture\",\"Helps reduce blackheads and pore congestion\"]', '[\"Small size means frequent repurchasing for daily use\",\"Contains fragrance, a potential irritant for sensitive skin\",\"Salicylic acid content may be drying with twice-daily use for some users\"]', NULL, '40 g', 'g', 1, 0, 0, '2026-09-09 14:43:52', '2026-09-23 01:32:29', NULL),
(9, 1, 1, 'NTG-HBN-050G', 'Neutrogena Hydro Boost Hyaluronic Acid Night Cream', 'neutrogena-hydro-boost-hyaluronic-acid-night-cream', 'An intensely hydrating and firming night cream formulated with hyaluronic acid, amino acids, electrolytes, and peptides to boost overnight hydration and support the skin\'s natural renewal process while sleeping.', 'Water, Glycerin, Isopropyl Palmitate, Cetyl Alcohol, Cetearyl Olivate, Sorbitan Olivate, Betaine, Dimethicone, Sodium PCA, Sodium Hyaluronate, Sodium Lactate, Urea, Amino acids (Serine, Alanine, Glycine, Arginine, Proline, and others), Allantoin, Fragrance.', 'Moisturizers', 'Neutrogena', 0, 899.00, NULL, 14, 15, 'products/82Id09NsfEDo6nFpQM65tyNrCdaeYiFNX68ldBVb.jpg', NULL, 'Apply to clean, dry skin at night, or whenever skin needs an extra moisture boost. Can be layered over serums as the final step of a nighttime routine.', 'For external use only. Avoid contact with eyes. Keep out of reach of children. Discontinue use if irritation occurs.', 'Rare; formulated for dry and sensitive skin, though contains fragrance which may cause mild reactions in fragrance-sensitive individuals.', '[\"Delivers intensive overnight hydration\",\"Contains peptides to support skin firmness and elasticity\",\"Suitable for all skin types, including dry and sensitive skin\"]', '[\"Contains fragrance, unlike some barrier-focused night creams\",\"Richer texture may feel heavy for oily\\/acne-prone users\",\"Higher price point relative to size (50g) compared to daytime moisturizers\"]', NULL, '50 g', 'g', 1, 0, 0, '2026-09-09 14:46:48', '2026-09-23 01:32:29', NULL),
(10, 2, 2, 'DCL-ADA-015G', 'DermaClear Adapalene Gel 0.1%', 'dermaclear-adapalene-gel-01', 'A prescription-strength topical retinoid gel containing 0.1% Adapalene, used to treat comedonal and inflammatory acne by normalizing skin cell turnover and preventing clogged pores. Labeled \"For Dermatologist Use Only\" — dispensed under clinical guidance.', 'Active: Adapalene 0.1%. Inactive: Carbomer 940, Edetate Disodium, Methylparaben, Poloxamer 182, Propylene Glycol, Purified Water, Sodium Hydroxide.', 'Topical Medications', 'DermaClear', 0, 650.00, NULL, 0, 10, 'products/0pnsNKboLQiMenfJWpkwLZsDjkyoIBYr6Dzdlotq.png', NULL, 'Apply a pea-sized amount to the entire affected area once daily in the evening, after cleansing, on dry skin. Avoid the eye, lip, and mucous membrane areas. Sunscreen use is required the following morning.', 'For external use only. Dispensed for use under dermatologist supervision. May cause initial purging, redness, or peeling in the first 2–4 weeks. Not recommended during pregnancy. Increases photosensitivity — daytime sunscreen is mandatory.', 'Dryness, peeling, redness, mild stinging, and temporary acne flare-up (\"purging\") during the adjustment period.', '[\"Clinically proven to reduce comedonal and inflammatory acne\",\"Helps improve skin texture and post-acne marks over time\",\"Once-daily use fits easily into a nighttime routine\"]', '[\"Requires several weeks of consistent use before visible results\",\"Can cause noticeable dryness and irritation initially\",\"Strict sun protection required due to increased photosensitivity\"]', NULL, '15 g', 'g', 1, 0, 0, '2026-09-11 09:29:40', '2026-09-11 09:29:40', NULL),
(11, 2, 2, 'SKR-CER-050G', 'SkinRestore Ceramide Barrier Repair Cream', 'skinrestore-ceramide-barrier-repair-cream', 'A restorative barrier cream formulated with ceramides and panthenol, designed to replenish lipids and soothe compromised skin. Positioned for dry and sensitive skin types, including post-procedure or reactive skin needing barrier support.', 'Water, Glycerin, Ceramide NP, Ceramide AP, Panthenol, Cetearyl Alcohol, Squalane, Shea Butter, Sodium Hyaluronate, Allantoin, Carbomer, Phenoxyethanol, Xanthan Gum.', 'Moisturizers', 'Skinrestore', 0, 780.00, 699.00, 0, 10, 'products/hxPLdFIhmaJP9tfFk1D3OXetW2H1yN0Snh1tiOXD.png', NULL, 'Apply a generous layer to clean skin, morning and night, or as needed for barrier support. Suitable as the final step of a skincare routine, or immediately after in-clinic procedures as advised by the dermatologist.', 'For external use only. Avoid contact with eyes. If irritation occurs, discontinue and consult your dermatologist. Suitable for use post-peel or post-procedure only when cleared by clinic staff.', 'Rare; formulated for sensitive and reactive skin, though individual ingredient sensitivities are possible.', '[\"Helps restore and reinforce a compromised skin barrier\",\"Fragrance-free formulation suitable for reactive\\/post-procedure skin\",\"Rich but non-greasy texture\"]', '[\"Richer formula may feel heavy for oily skin types\",\"50g size is modest for twice-daily, all-over use\",\"Best paired with dermatologist guidance for post-procedure timing\"]', NULL, '50 g', 'g', 1, 0, 0, '2026-09-11 09:54:10', '2026-09-11 09:54:10', NULL),
(12, 2, 2, 'RDD-EVT-030G', 'RadiantDerm Eventone Brightening Cream', 'radiantderm-eventone-brightening-cream', 'A brightening cream formulated with Niacinamide and Alpha-Arbutin to target uneven skin tone, post-inflammatory hyperpigmentation, and melasma-prone areas, helping achieve a more even-looking complexion with regular use.', 'Water, Niacinamide 5%, Alpha-Arbutin 2%, Glycerin, Butylene Glycol, Sodium Hyaluronate, Tranexamic Acid, Cetearyl Alcohol, Dimethicone, Tocopheryl Acetate, Phenoxyethanol, Disodium EDTA.', 'Topical Medications', 'RadientDerm', 0, 850.00, NULL, 0, 10, 'products/IX7Fhp2OLiXBYhwknhKbXMxXhv0p992GTCp1hTzg.png', NULL, 'Apply a thin layer to areas of concern once or twice daily, morning and/or night, after cleansing and toning. Daily sunscreen use is essential to prevent further pigmentation and support brightening results.', 'For external use only. Avoid contact with eyes. Sun protection is required during use, as treated areas may be more sensitive to UV exposure. Discontinue if irritation develops.', 'Mild tingling or dryness upon initial use; rare irritation in sensitive individuals.', '[\"Targets uneven skin tone and post-acne dark marks\",\"Combines niacinamide and alpha-arbutin for a multi-pathway brightening approach\",\"Lightweight texture suitable for daily use under makeup\"]', '[\"Visible results typically take 4\\u20138 weeks of consistent use\",\"Requires strict daily sunscreen use to be effective and safe\",\"Not intended as a substitute for stronger prescription depigmenting agents\"]', NULL, '30 g', 'g', 1, 0, 0, '2026-09-11 09:55:51', '2026-09-11 09:55:51', NULL),
(13, 2, 2, 'SNG-SPF50-050ML', 'SunGuard Daily Defense Sunscreen SPF 50 PA+++', 'sunguard-daily-defense-sunscreen-spf-50-pa', NULL, 'Water, Homosalate, Ethylhexyl Salicylate, Butyl Methoxydibenzoylmethane, Octocrylene, Glycerin, Dimethicone, Niacinamide, Tocopheryl Acetate, Carbomer, Phenoxyethanol, Disodium EDTA, Triethanolamine.', 'Sunscreen', NULL, 0, 690.00, NULL, 0, 10, 'products/RIVnNHdxv6omD6ev6HStGkvv33ypSYIN2WPhIkZE.png', NULL, 'Apply liberally to face and exposed skin as the last step of the morning skincare routine, at least 15 minutes before sun exposure. Reapply every 2 hours, or immediately after swimming, sweating, or toweling off.', 'For external use only. Avoid contact with eyes. Discontinue use if a rash or irritation develops. Not a substitute for protective clothing or shade during prolonged sun exposure.', 'Rare; may include mild stinging around the eye area or breakouts in acne-prone users sensitive to certain chemical filters.', '[\"High SPF 50 PA+++ rating for strong daily UVA\\/UVB protection\",\"Lightweight, non-greasy finish suitable for daily wear\",\"Contains niacinamide for added skin-soothing benefit\"]', '[\"Chemical filter formula may not suit users who prefer mineral sunscreens\",\"Requires frequent reapplication to maintain stated protection\",\"50ml size requires restocking with regular daily use\"]', NULL, '50 ml', 'ml', 1, 0, 0, '2026-09-11 09:58:03', '2026-09-11 09:58:03', NULL),
(14, 2, 2, 'CLD-BPO25-015G', 'ClearDerm Acne Spot Treatment Gel', 'clearderm-acne-spot-treatment-gel', 'A fast-acting, targeted spot treatment gel with 2.5% Benzoyl Peroxide, formulated to reduce active acne blemishes with lower irritation potential than higher-strength formulations, ideal for localized breakout treatment.', 'Active: Benzoyl Peroxide 2.5%. Inactive: Water, Glycerin, Carbomer, Propylene Glycol, Disodium EDTA, Sodium Hydroxide, Phenoxyethanol.', 'Topical Medications', 'ClearDerm', 0, 320.00, 0.00, 0, 10, 'products/jLV4E8NZzmmyU1NG3RUdvc4o8rg6lW1mbE9lAsE6.png', NULL, 'Apply a small amount directly onto individual blemishes using a clean fingertip or cotton swab, once or twice daily, after cleansing. Avoid applying to broken or irritated skin.', 'For external use only. Avoid contact with eyes, lips, and mucous membranes. May bleach hair and colored fabrics on contact. Discontinue use if excessive dryness or irritation occurs.', 'Localized dryness, peeling, or redness at the application site, especially with early or frequent use', '[\"Fast-acting for targeted, localized acne spots\",\"Lower 2.5% concentration reduces risk of excess irritation compared to 5\\u201310% formulas\",\"Compact 15g size ideal for spot-treatment use\"]', '[\"Not intended for full-face application\",\"Can still cause localized dryness or peeling with overuse\",\"Bleaching risk with fabrics\\/hair on contact, same as other benzoyl peroxide products\"]', NULL, NULL, NULL, 1, 0, 0, '2026-09-11 09:59:42', '2026-09-11 09:59:42', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `referrals`
--

CREATE TABLE `referrals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `referral_number` varchar(255) NOT NULL,
  `patient_id` bigint(20) UNSIGNED NOT NULL,
  `referring_dermatologist_id` bigint(20) UNSIGNED NOT NULL,
  `referred_dermatologist_id` bigint(20) UNSIGNED NOT NULL,
  `consultation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reason` text NOT NULL,
  `clinical_notes` text DEFAULT NULL,
  `status` enum('pending','accepted','declined','completed','cancelled') NOT NULL DEFAULT 'pending',
  `urgency` enum('routine','soon','urgent') NOT NULL DEFAULT 'routine',
  `accepted_at` timestamp NULL DEFAULT NULL,
  `declined_at` timestamp NULL DEFAULT NULL,
  `decline_reason` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `referrals`
--

INSERT INTO `referrals` (`id`, `referral_number`, `patient_id`, `referring_dermatologist_id`, `referred_dermatologist_id`, `consultation_id`, `tenant_id`, `reason`, `clinical_notes`, `status`, `urgency`, `accepted_at`, `declined_at`, `decline_reason`, `created_at`, `updated_at`) VALUES
(1, 'REF-20260924-9717', 3, 2, 7, NULL, 1, 'Other Speciality needed for patient', NULL, 'accepted', 'soon', '2026-09-23 18:17:15', NULL, NULL, '2026-09-23 18:15:41', '2026-09-23 18:17:15');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `is_system_role` tinyint(1) NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `tenant_id`, `name`, `is_system_role`, `description`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, NULL, 'platform_admin', 1, 'Platform owner/admin who manages the website and platform operations', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(2, NULL, 'owner', 1, 'The Owner - high-level authority, handles final approvals and finances', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(3, NULL, 'branch_manager', 1, 'Branch Manager who handles daily operations', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(4, NULL, 'dermatologist', 1, 'Licensed dermatologist for medical consultations', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(5, NULL, 'staff', 1, 'Staff defined by role name (Secretary, Nurse, etc.)', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(6, NULL, 'patient', 1, 'Patient user seeking dermatology services', 'web', '2026-09-09 06:46:26', '2026-09-09 06:46:26'),
(7, 1, 'Owner', 0, 'Full access to all tenant features. Auto-generated on tenant creation.', 'web', '2026-09-09 06:47:49', '2026-09-09 06:47:49'),
(8, 2, 'Owner', 0, 'Full access to all tenant features. Auto-generated on tenant creation.', 'web', '2026-09-10 13:03:04', '2026-09-10 13:03:04'),
(9, 2, 'Finance', 0, NULL, 'web', '2026-09-10 14:01:58', '2026-09-10 14:01:58');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(7, 2),
(7, 3),
(7, 5),
(7, 7),
(7, 8),
(8, 2),
(8, 3),
(8, 7),
(8, 8),
(9, 2),
(9, 3),
(9, 7),
(9, 8),
(10, 2),
(10, 3),
(10, 7),
(10, 8),
(11, 1),
(12, 6),
(13, 6),
(14, 4),
(15, 2),
(15, 3),
(15, 7),
(15, 8),
(16, 1),
(17, 4),
(18, 4),
(19, 4),
(20, 4),
(20, 6),
(21, 4),
(22, 4),
(22, 6),
(23, 4),
(24, 2),
(24, 3),
(24, 7),
(24, 8),
(25, 2),
(25, 3),
(25, 4),
(25, 5),
(25, 7),
(25, 8),
(26, 6),
(27, 2),
(27, 3),
(27, 7),
(27, 8),
(28, 2),
(28, 3),
(28, 4),
(28, 5),
(28, 7),
(28, 8),
(29, 6),
(30, 6),
(31, 2),
(31, 3),
(31, 5),
(31, 7),
(31, 8),
(32, 2),
(32, 3),
(32, 5),
(32, 7),
(32, 8),
(33, 6),
(34, 6),
(35, 2),
(35, 3),
(35, 7),
(35, 8),
(36, 1),
(36, 2),
(36, 3),
(36, 5),
(36, 7),
(36, 8),
(37, 6),
(38, 2),
(38, 3),
(38, 7),
(38, 8),
(38, 9),
(39, 2),
(39, 3),
(39, 5),
(39, 7),
(39, 8),
(39, 9),
(40, 2),
(40, 3),
(40, 5),
(40, 7),
(40, 8),
(40, 9),
(41, 6),
(42, 6),
(43, 1),
(44, 4),
(45, 2),
(45, 3),
(45, 7),
(45, 8),
(46, 2),
(46, 3),
(46, 4),
(46, 5),
(46, 6),
(46, 7),
(46, 8),
(47, 2),
(47, 4),
(47, 7),
(47, 8),
(48, 1),
(48, 2),
(48, 3),
(48, 7),
(48, 8),
(49, 2),
(49, 3),
(49, 7),
(49, 8),
(50, 6),
(51, 2),
(51, 4),
(51, 7),
(51, 8),
(52, 6),
(53, 6),
(54, 6),
(55, 1),
(56, 1),
(57, 1),
(57, 2),
(57, 3),
(57, 4),
(57, 7),
(57, 8),
(58, 1),
(59, 1),
(59, 2),
(59, 3),
(59, 7),
(59, 8),
(60, 1),
(60, 2),
(60, 3),
(60, 7),
(60, 8),
(61, 1),
(61, 2),
(61, 3),
(61, 7),
(61, 8),
(62, 1),
(62, 2),
(62, 3),
(62, 7),
(62, 8),
(63, 1),
(63, 2),
(63, 3),
(63, 7),
(63, 8),
(64, 4),
(65, 1),
(65, 2),
(65, 3),
(65, 7),
(65, 8),
(66, 1),
(66, 2),
(66, 3),
(66, 7),
(66, 8),
(67, 1),
(67, 2),
(67, 3),
(67, 7),
(67, 8),
(68, 1),
(68, 2),
(68, 3),
(68, 7),
(68, 8),
(69, 1),
(69, 2),
(69, 3),
(69, 7),
(69, 8),
(70, 1),
(70, 2),
(70, 3),
(70, 7),
(70, 8),
(71, 1),
(71, 2),
(71, 3),
(71, 7),
(71, 8),
(72, 1),
(72, 2),
(72, 3),
(72, 7),
(72, 8),
(73, 1),
(73, 2),
(73, 3),
(73, 4),
(73, 5),
(73, 7),
(73, 8),
(74, 1),
(74, 2),
(74, 3),
(74, 7),
(74, 8),
(75, 1),
(75, 2),
(75, 7),
(75, 8),
(75, 9),
(76, 1),
(76, 2),
(76, 3),
(76, 7),
(76, 8),
(77, 1),
(77, 2),
(77, 3),
(77, 7),
(77, 8),
(78, 1),
(78, 2),
(78, 3),
(78, 7),
(78, 8),
(79, 2),
(79, 3),
(79, 4),
(79, 5),
(79, 7),
(79, 8),
(80, 1),
(80, 2),
(80, 3),
(80, 5),
(80, 7),
(80, 8),
(81, 1),
(81, 2),
(81, 3),
(81, 7),
(81, 8),
(82, 1),
(82, 2),
(82, 3),
(82, 7),
(82, 8),
(83, 1),
(83, 2),
(83, 3),
(83, 7),
(83, 8),
(84, 2),
(84, 3),
(84, 4),
(84, 5),
(84, 7),
(84, 8),
(85, 2),
(85, 3),
(85, 4),
(85, 5),
(85, 7),
(85, 8),
(86, 1),
(86, 2),
(86, 3),
(86, 7),
(86, 8),
(86, 9),
(87, 1),
(87, 2),
(87, 3),
(87, 7),
(87, 8),
(87, 9),
(88, 1),
(88, 2),
(88, 3),
(88, 7),
(88, 8),
(88, 9),
(89, 1),
(89, 2),
(89, 3),
(89, 7),
(89, 8),
(89, 9),
(90, 1),
(90, 2),
(90, 7),
(90, 8),
(90, 9),
(91, 1),
(91, 2),
(91, 7),
(91, 8),
(91, 9),
(92, 1),
(92, 2),
(92, 3),
(92, 7),
(92, 8),
(92, 9),
(93, 2),
(93, 3),
(93, 4),
(93, 5),
(93, 7),
(93, 8),
(93, 9),
(94, 1),
(94, 2),
(94, 7),
(94, 8),
(95, 1),
(95, 2),
(95, 7),
(95, 8),
(96, 1),
(97, 1),
(98, 1),
(98, 2),
(98, 3),
(98, 4),
(98, 5),
(98, 7),
(98, 8),
(99, 1),
(99, 2),
(99, 3),
(99, 4),
(99, 5),
(99, 7),
(99, 8),
(100, 1),
(100, 2),
(100, 3),
(100, 7),
(100, 8),
(101, 1),
(101, 2),
(101, 3),
(101, 7),
(101, 8),
(102, 1),
(102, 2),
(102, 3),
(102, 7),
(102, 8),
(103, 1),
(103, 2),
(103, 3),
(103, 7),
(103, 8),
(104, 1),
(104, 2),
(104, 3),
(104, 7),
(104, 8),
(105, 1),
(105, 2),
(105, 3),
(105, 7),
(105, 8),
(106, 1),
(107, 1),
(108, 1),
(109, 1),
(110, 1),
(111, 2),
(111, 3),
(111, 7),
(111, 8),
(111, 9),
(112, 2),
(112, 3),
(112, 7),
(112, 8),
(112, 9),
(113, 2),
(113, 7),
(113, 8),
(113, 9),
(114, 2),
(114, 3),
(114, 7),
(114, 8),
(114, 9),
(115, 2),
(115, 7),
(115, 8),
(115, 9),
(116, 1),
(116, 2),
(116, 3),
(116, 4),
(116, 5),
(116, 7),
(116, 8),
(117, 1),
(117, 2),
(117, 3),
(117, 5),
(117, 7),
(117, 8),
(118, 1),
(118, 2),
(118, 3),
(118, 4),
(118, 5),
(118, 7),
(118, 8),
(119, 1),
(119, 2),
(119, 3),
(119, 7),
(119, 8),
(120, 1),
(120, 2),
(120, 3),
(120, 4),
(120, 5),
(120, 7),
(120, 8),
(121, 1),
(121, 2),
(121, 3),
(121, 5),
(121, 7),
(121, 8),
(122, 1),
(122, 2),
(122, 3),
(122, 7),
(122, 8),
(123, 1),
(123, 2),
(123, 3),
(123, 7),
(123, 8),
(124, 1),
(124, 2),
(124, 3),
(124, 5),
(124, 7),
(124, 8),
(125, 1),
(125, 2),
(125, 3),
(125, 5),
(125, 7),
(125, 8),
(126, 1),
(126, 2),
(126, 3),
(126, 7),
(126, 8),
(126, 9),
(127, 1),
(127, 2),
(127, 3),
(127, 7),
(127, 8),
(127, 9),
(128, 1),
(128, 2),
(128, 3),
(128, 7),
(128, 8),
(128, 9),
(129, 1),
(129, 2),
(129, 3),
(129, 7),
(129, 8),
(129, 9),
(130, 1),
(130, 2),
(130, 7),
(130, 8),
(130, 9),
(131, 1),
(131, 2),
(131, 3),
(131, 7),
(131, 8),
(131, 9),
(132, 1),
(132, 2),
(132, 3),
(132, 7),
(132, 8),
(132, 9),
(133, 1),
(133, 2),
(133, 3),
(133, 7),
(133, 8),
(133, 9);

-- --------------------------------------------------------

--
-- Table structure for table `scm_purchase_orders`
--

CREATE TABLE `scm_purchase_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `po_number` varchar(255) NOT NULL,
  `supplier_id` bigint(20) UNSIGNED NOT NULL,
  `clinic_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('draft','submitted','approved','partially_received','received','cancelled') NOT NULL DEFAULT 'draft',
  `current_approval_level` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `order_date` date NOT NULL,
  `expected_delivery_date` date DEFAULT NULL,
  `received_date` date DEFAULT NULL,
  `subtotal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `tax_type` enum('none','vat_12') NOT NULL DEFAULT 'none',
  `tax_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `shipping_cost` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `rejection_reason` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `scm_purchase_orders`
--

INSERT INTO `scm_purchase_orders` (`id`, `tenant_id`, `po_number`, `supplier_id`, `clinic_id`, `status`, `current_approval_level`, `order_date`, `expected_delivery_date`, `received_date`, `subtotal`, `tax_type`, `tax_amount`, `shipping_cost`, `total_amount`, `created_by`, `approved_by`, `approved_at`, `rejection_reason`, `notes`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'PO-2026-00001', 1, NULL, 'received', 0, '2026-09-21', '2026-09-28', '2026-09-22', 14975.00, 'vat_12', 1797.00, 250.00, 17022.00, 2, 2, '2026-09-22 00:49:25', NULL, 'Restocking order for Neutrogena product line — all three items currently at zero stock following initial product setup.', '2026-09-21 16:34:51', '2026-09-21 16:49:32', NULL),
(2, 1, 'PO-2026-00002', 2, NULL, 'draft', 0, '2026-09-21', '2026-09-24', NULL, 16750.00, 'none', 0.00, 150.00, 16900.00, 2, NULL, NULL, NULL, 'Restocking order for Cetaphil product line — all three items currently at zero stock. Payment via COD upon delivery', '2026-09-21 16:37:37', '2026-09-21 16:37:37', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `scm_purchase_order_items`
--

CREATE TABLE `scm_purchase_order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity_ordered` int(11) NOT NULL,
  `quantity_received` int(11) NOT NULL DEFAULT 0,
  `discrepancy_reason` varchar(500) DEFAULT NULL,
  `unit_cost` decimal(10,2) NOT NULL,
  `total_cost` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `scm_purchase_order_items`
--

INSERT INTO `scm_purchase_order_items` (`id`, `purchase_order_id`, `product_id`, `quantity_ordered`, `quantity_received`, `discrepancy_reason`, `unit_cost`, `total_cost`, `created_at`, `updated_at`) VALUES
(1, 1, 9, 15, 15, NULL, 580.00, 8700.00, '2026-09-21 16:34:51', '2026-09-21 16:49:32'),
(2, 1, 8, 25, 25, NULL, 95.00, 2375.00, '2026-09-21 16:34:51', '2026-09-21 16:49:32'),
(3, 1, 7, 20, 20, NULL, 195.00, 3900.00, '2026-09-21 16:34:51', '2026-09-21 16:49:32'),
(4, 2, 6, 20, 0, NULL, 290.00, 5800.00, '2026-09-21 16:37:37', '2026-09-21 16:37:37'),
(5, 2, 5, 25, 0, NULL, 150.00, 3750.00, '2026-09-21 16:37:37', '2026-09-21 16:37:37'),
(6, 2, 4, 15, 0, NULL, 480.00, 7200.00, '2026-09-21 16:37:37', '2026-09-21 16:37:37');

-- --------------------------------------------------------

--
-- Table structure for table `scm_stock_movements`
--

CREATE TABLE `scm_stock_movements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `clinic_id` bigint(20) UNSIGNED DEFAULT NULL,
  `movement_type` enum('received','sold','adjusted','returned','damaged','transferred') NOT NULL,
  `quantity` int(11) NOT NULL,
  `quantity_before` int(11) NOT NULL,
  `quantity_after` int(11) NOT NULL,
  `reference_type` varchar(255) DEFAULT NULL,
  `reference_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reason` text DEFAULT NULL,
  `performed_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `scm_stock_movements`
--

INSERT INTO `scm_stock_movements` (`id`, `tenant_id`, `product_id`, `clinic_id`, `movement_type`, `quantity`, `quantity_before`, `quantity_after`, `reference_type`, `reference_id`, `reason`, `performed_by`, `created_at`, `updated_at`) VALUES
(1, 1, 9, 1, 'received', 15, 0, 15, 'App\\Models\\ScmPurchaseOrder', 1, 'PO #PO-2026-00001', 2, '2026-09-21 16:49:32', '2026-09-21 16:49:32'),
(2, 1, 8, 1, 'received', 25, 0, 25, 'App\\Models\\ScmPurchaseOrder', 1, 'PO #PO-2026-00001', 2, '2026-09-21 16:49:32', '2026-09-21 16:49:32'),
(3, 1, 7, 1, 'received', 20, 0, 20, 'App\\Models\\ScmPurchaseOrder', 1, 'PO #PO-2026-00001', 2, '2026-09-21 16:49:32', '2026-09-21 16:49:32'),
(4, 1, 8, 1, 'sold', -1, 25, 24, 'App\\Models\\Order', 1, 'Order ORD-2026-00001', 3, '2026-09-23 01:32:29', '2026-09-23 01:32:29'),
(5, 1, 9, 1, 'sold', -1, 15, 14, 'App\\Models\\Order', 1, 'Order ORD-2026-00001', 3, '2026-09-23 01:32:29', '2026-09-23 01:32:29');

-- --------------------------------------------------------

--
-- Table structure for table `scm_suppliers`
--

CREATE TABLE `scm_suppliers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `contact_person` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `province` varchar(255) DEFAULT NULL,
  `payment_terms` varchar(255) DEFAULT NULL,
  `is_vat_registered` tinyint(1) NOT NULL DEFAULT 0,
  `lead_time_days` int(11) DEFAULT NULL,
  `rating` decimal(3,2) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `scm_suppliers`
--

INSERT INTO `scm_suppliers` (`id`, `tenant_id`, `name`, `code`, `contact_person`, `email`, `phone`, `address`, `city`, `province`, `payment_terms`, `is_vat_registered`, `lead_time_days`, `rating`, `is_active`, `notes`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'MediCare Derma Distributors, Inc.', 'SUP-001', 'Ma. Angela R. Fernandez (Key Account Manager)', 'angela.fernandez@medicarederma.ph', '09178234561', 'Unit 12B, Cavite Business Park, Governor\'s Drive, Dasmariñas, Cavite, 4114', NULL, NULL, 'Net 30', 0, 7, NULL, 1, NULL, '2026-09-09 17:13:41', '2026-09-09 17:13:41', NULL),
(2, 1, 'Cavite Pharma Trading Corporation', 'SUP-002', 'Dr. Liza P. Domingo (Accounts Manager)', 'liza.domingo@cavitepharma.ph', '09206718834', '78 Emilio Aguinaldo Highway, Imus, Cavite, 4103', NULL, NULL, 'COD (Cash on Delivery)', 0, 3, NULL, 1, NULL, '2026-09-09 17:15:03', '2026-09-09 17:15:03', NULL),
(3, 1, 'Luzon Aesthetic Equipment Supply Co.', 'SUP-003', 'Ronald M. Santos (Sales & Service Manager)', 'ronald.santos@luzonaesthetic.com.ph', '09184452290', '45 Aguinaldo Highway, Bacoor, Cavite, 4102', NULL, NULL, 'Net 15', 0, 14, NULL, 1, NULL, '2026-09-09 17:17:46', '2026-09-09 17:17:46', NULL),
(4, 2, 'Trias Cosmetic Manufacturing Corp.', 'SUP-001', 'Engr. Paolo B. Matias (Production & Accounts Manager)', 'paolo.matias@triascosmetic.com.ph', '09192567743', 'Block 5, Lot 12, Governor\'s Drive Industrial Complex, General Trias, Cavite, 4107', NULL, NULL, 'Net 45', 1, 21, NULL, 1, NULL, '2026-09-23 14:17:03', '2026-09-23 14:17:03', NULL),
(5, 2, 'GenTrias Packaging & Ingredients Supply', 'SUP-002', 'Anna Marie C. Villareal (Sales Coordinator)', 'anna.villareal@gentriaspackaging.com', '09178023356', '88 Tejero Road, Barangay Panungyanan, General Trias, Cavite, 4107', NULL, NULL, 'Net 30', 1, 10, NULL, 1, NULL, '2026-09-23 14:19:07', '2026-09-23 14:19:07', NULL),
(6, 2, 'Wellness Essentials Trading', 'SUP-003', 'Mark Anthony D. Cruz (Account Executive)', 'mark.cruz@wellnessessentials.ph', '09201148862', '33 Governor\'s Drive, Barangay Alingaro, General Trias, Cavite, 4107', NULL, NULL, 'COD', 0, 5, NULL, 1, NULL, '2026-09-23 14:25:15', '2026-09-23 14:25:15', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `clinic_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL COMMENT 'e.g., facial, laser, consultation',
  `specialty` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `discounted_price` decimal(10,2) DEFAULT NULL,
  `duration_minutes` int(11) NOT NULL,
  `preparation_instructions` text DEFAULT NULL,
  `aftercare_instructions` text DEFAULT NULL,
  `contraindications` text DEFAULT NULL,
  `skin_type_suitability` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`skin_type_suitability`)),
  `image_path` varchar(2048) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `average_rating` decimal(3,2) NOT NULL DEFAULT 0.00,
  `total_reviews` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `requires_consultation` tinyint(1) NOT NULL DEFAULT 0,
  `max_daily_slots` int(11) NOT NULL DEFAULT 10,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `tenant_id`, `clinic_id`, `name`, `slug`, `description`, `category`, `specialty`, `price`, `discounted_price`, `duration_minutes`, `preparation_instructions`, `aftercare_instructions`, `contraindications`, `skin_type_suitability`, `image_path`, `is_active`, `is_featured`, `average_rating`, `total_reviews`, `requires_consultation`, `max_daily_slots`, `sort_order`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 'General Dermatology Consultation', 'general-dermatology-consultation', 'A comprehensive skin consultation with a licensed dermatologist to\r\nevaluate skin, hair, and nail concerns. The consultation includes\r\nassessment, diagnosis, treatment recommendations, and prescription\r\nof medications when appropriate.', 'Consultation', 'General Dermatology', 800.00, 700.00, 30, '- Bring any previous medical records or laboratory results related\r\n    to your skin condition.\r\n  - Avoid applying heavy makeup or skincare products before your\r\n    appointment.\r\n  - Prepare a list of your current medications and allergies.', '- Follow the prescribed treatment plan and medications.\r\n  - Avoid scratching or irritating the affected area.\r\n  - Schedule a follow-up visit if symptoms persist or worsen.', '- This consultation is not intended for medical emergencies.\r\n  - Patients experiencing severe allergic reactions, difficulty\r\n    breathing, or extensive skin infections should seek immediate\r\n    emergency medical care.', NULL, 'services/P5bpGEnILeAPP0AdWp96sJe1ryhX2B1IPfZyqT0U.png', 1, 0, 0.00, 0, 0, 12, 0, '2026-09-09 15:12:36', '2026-09-09 15:12:36', NULL),
(2, 1, 1, 'Milia Removal (Manual Extraction)', 'milia-removal-manual-extraction', 'Sterile manual extraction of milia (small keratin-filled cysts)\r\nusing a fine needle or comedone extractor. Quick in-clinic procedure\r\nwith minimal downtime.', 'Procedure', 'General Dermatology', 800.00, NULL, 20, '- Avoid applying makeup or heavy skincare products on the day of\r\n    the procedure.', '- Keep the treated area clean and dry for 24 hours.\r\n  - Avoid touching or picking at the site.\r\n  - Mild redness may occur and should resolve within a day.', '- Not advised for patients with active cystic acne, keloid-prone\r\n    skin, or bleeding disorders.', NULL, 'services/02bUP7THeyNLIKgs8Ow8A7XMTlN96n0SRog8DtnQ.png', 1, 0, 0.00, 0, 0, 8, 0, '2026-09-09 15:28:58', '2026-09-09 15:28:58', NULL),
(3, 1, 1, 'Salicylic Acid Chemical Peel', 'salicylic-acid-chemical-peel', 'A superficial chemical peel using salicylic acid to treat acne,\r\nreduce oiliness, and improve skin texture. Recommended for patients\r\nwith mild to moderate acne or clogged pores.', 'Procedure', 'Acne Treatment', 1500.00, 1200.00, 45, '- Avoid sun exposure and retinol/exfoliating products for 3 days\r\n    before the session.\r\n  - Come with a clean face (no makeup).', '- Avoid direct sunlight and use sunscreen (SPF 30+) for at least\r\n    5 days.\r\n  - Mild peeling and redness are normal.\r\n  - Avoid harsh scrubs or active ingredients for 1 week.', '- Not recommended for patients who are pregnant/breastfeeding.\r\n  - Not recommended for patients with active skin infections, open\r\n    wounds, or a known salicylic acid allergy.', NULL, 'services/WfAn1ecRYsRlje9L3Wq8a2M9qSCp82N2g3fxPVte.png', 1, 0, 0.00, 0, 1, 6, 0, '2026-09-09 16:19:10', '2026-09-09 16:28:10', NULL),
(4, 1, 1, 'Skin Tag Removal (Cauterization)', 'skin-tag-removal-cauterization', 'Removal of benign skin tags using electrocauterization. Suitable for\r\ntags on the neck, underarms, or eyelids. Price may vary based on\r\nnumber and size of tags.', 'Procedure', 'Skin Surgery', 1000.00, NULL, 30, '- Inform the dermatologist of any anticoagulant medications\r\n    (e.g., aspirin) prior to the procedure.', '- Keep the area dry for 48 hours.\r\n  - A small scab may form and should not be picked.\r\n  - Avoid sun exposure on treated areas.', '- Not recommended for patients with active skin infections,\r\n    uncontrolled diabetes, or those on blood thinners without\r\n    medical clearance.', NULL, 'services/BXiEHvNBzAh5CIePHxW2RDJstH2qze9mLzHPPLFy.png', 1, 0, 0.00, 0, 1, 5, 0, '2026-09-09 16:33:03', '2026-09-09 16:33:25', NULL),
(5, 1, 1, 'Diode Laser Hair Reduction (Underarm)', 'diode-laser-hair-reduction-underarm', 'Laser hair reduction treatment targeting underarm hair follicles\r\nusing diode laser technology. Multiple sessions recommended for\r\noptimal results.', 'Treatment', 'Laser & Light Therapy', 2500.00, 2000.00, 60, '- Shave the treatment area 24 hours before the session.\r\n  - Avoid waxing, plucking, or sun exposure for 2 weeks prior.', '- Apply soothing gel or aloe vera if irritation occurs.\r\n  - Avoid hot showers, saunas, and sun exposure for 48 hours.\r\n  - Use sunscreen on treated areas going forward.', '- Not suitable for pregnant patients.\r\n  - Not suitable for patients with active skin infections in the\r\n    treatment area, or a history of keloid scarring.', NULL, 'services/GLXD3F1lFJWLfqBsClYImIGNfZan7QO2PgUZycL1.png', 1, 0, 0.00, 0, 1, 4, 0, '2026-09-09 16:39:15', '2026-09-09 16:39:15', NULL),
(6, 2, 2, 'Aesthetic Skin Consultation', 'aesthetic-skin-consultation', 'A dedicated consultation focused on cosmetic and aesthetic skin\r\nconcerns such as pigmentation, fine lines, acne scarring, and\r\nuneven skin tone. Includes skin assessment and a personalized\r\ntreatment plan recommendation.', 'Consultation', 'Cosmetic Dermatology', 750.00, 650.00, 30, '- Come with a clean face, free of makeup or heavy skincare\r\n    products.\r\n  - Bring a list of current skincare products and any known\r\n    allergies.\r\n  - Avoid sun exposure and exfoliating treatments 3 days prior.', '- Follow the recommended treatment plan and product\r\n    recommendations.\r\n  - Schedule follow-up sessions as advised by the dermatologist.', '- This consultation is not intended for medical emergencies.\r\n  - Patients with active severe infections or open wounds on the\r\n    face should seek appropriate medical treatment first.', NULL, 'services/XtqcyECzkXS59soMXEMAUQXy1BLjZm8LMAjr3xDB.png', 1, 0, 0.00, 0, 0, 10, 0, '2026-09-11 10:23:22', '2026-09-11 10:23:22', NULL),
(7, 2, 2, 'Wart Removal (Cryotherapy)', 'wart-removal-cryotherapy', 'Removal of common skin warts using liquid nitrogen cryotherapy,\r\nfreezing and destroying the affected tissue. A quick in-clinic\r\nprocedure typically requiring 1-3 sessions depending on wart size\r\nand location.', 'Procedure', 'Skin Surgery', 900.00, NULL, 20, '- Avoid applying lotion or oil to the affected area on the day\r\n    of the procedure.\r\n  - Inform the dermatologist if you are pregnant or have poor\r\n    circulation in the treatment area.', '- A blister may form at the treated site; do not pop or pick at\r\n    it.\r\n  - Keep the area clean and covered with a bandage for 24-48\r\n    hours.\r\n  - Avoid soaking the area (swimming, long baths) until fully\r\n    healed.', '- Not recommended for patients with poor circulation, diabetes\r\n    with neuropathy, or active skin infections at the site.\r\n  - Not recommended for patients with a known cold sensitivity\r\n    disorder (e.g., cryoglobulinemia).', NULL, 'services/b0ldfnbHGsiy9TPQlByV6LXH8b9MHuQopg2Hlx6A.png', 1, 0, 0.00, 0, 1, 8, 0, '2026-09-11 10:25:00', '2026-09-11 10:25:00', NULL),
(8, 2, 2, 'Melasma & Pigmentation Treatment', 'melasma-pigmentation-treatment', 'A targeted in-clinic treatment combining topical depigmenting\r\nagents and gentle exfoliation to address melasma, sun spots, and\r\npost-inflammatory hyperpigmentation. Recommended as a multi-session\r\ntreatment plan for best results.', 'Treatment', 'Facial Treatments', 1800.00, NULL, 45, '- Avoid sun exposure and retinol/exfoliating products for 5 days\r\n    before the session.\r\n  - Disclose current pregnancy status, as some depigmenting agents\r\n    are not recommended during pregnancy.', '- Strict daily sunscreen (SPF 50) use is required after\r\n    treatment.\r\n  - Avoid direct sun exposure for at least 1 week.\r\n  - Mild flaking or sensitivity is normal for the first few days', '- Not recommended for patients who are pregnant or breastfeeding.\r\n  - Not recommended for patients with active dermatitis or open\r\n    lesions in the treatment area.', NULL, 'services/uCDwd1w6g99RRrM3c9lNhoYoNAVpO0Aj2CBjJACt.png', 1, 0, 0.00, 0, 1, 5, 0, '2026-09-11 10:30:48', '2026-09-11 10:30:48', NULL),
(9, 2, 2, 'Scalp & Hair Loss Consultation', 'scalp-hair-loss-consultation', 'A focused consultation to assess hair thinning, hair loss patterns,\r\nand scalp conditions such as dandruff or folliculitis. Includes\r\nscalp examination and a personalized management plan, with\r\nreferral for further treatment sessions if needed.', 'Consultation', 'Hair & Scalp', 850.00, NULL, 30, '- Avoid washing hair with heavy styling products on the day of\r\n    the consultation.\r\n  - Bring any relevant photos showing progression of hair loss or\r\n    scalp concerns, if available.', '- Follow the prescribed scalp care routine or medications.\r\n  - Schedule a follow-up visit in 4-6 weeks to monitor progress.', '- This consultation is not intended for medical emergencies.\r\n  - Patients with signs of severe scalp infection or open wounds\r\n    should seek immediate treatme', NULL, 'services/5Jmi2aFOJyuSfZL5RoIiQKvlbmCK6IshsM6wPnY1.png', 1, 0, 0.00, 0, 0, 8, 0, '2026-09-11 10:32:41', '2026-09-11 10:32:41', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `service_blocked_dates`
--

CREATE TABLE `service_blocked_dates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `service_id` bigint(20) UNSIGNED NOT NULL,
  `blocked_date` date NOT NULL,
  `start_time` time DEFAULT NULL COMMENT 'Null = full day',
  `end_time` time DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `service_schedules`
--

CREATE TABLE `service_schedules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `service_id` bigint(20) UNSIGNED NOT NULL,
  `day_of_week` tinyint(4) NOT NULL COMMENT '0=Sunday, 1=Monday, ..., 6=Saturday',
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `slot_duration_minutes` int(11) NOT NULL DEFAULT 30,
  `max_appointments_per_slot` int(11) NOT NULL DEFAULT 1,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `service_schedules`
--

INSERT INTO `service_schedules` (`id`, `service_id`, `day_of_week`, `start_time`, `end_time`, `slot_duration_minutes`, `max_appointments_per_slot`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-09 15:26:59', '2026-09-09 15:26:59'),
(2, 1, 2, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-09 15:26:59', '2026-09-09 15:26:59'),
(3, 1, 3, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-09 15:26:59', '2026-09-09 15:26:59'),
(4, 1, 4, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-09 15:26:59', '2026-09-09 15:26:59'),
(5, 1, 5, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-09 15:26:59', '2026-09-09 15:26:59'),
(6, 1, 6, '09:00:00', '12:00:00', 30, 1, 1, '2026-09-09 15:26:59', '2026-09-09 15:26:59'),
(7, 2, 1, '09:00:00', '17:00:00', 20, 1, 1, '2026-09-09 15:29:44', '2026-09-09 15:38:50'),
(8, 2, 3, '13:00:00', '17:00:00', 20, 1, 1, '2026-09-09 15:29:44', '2026-09-09 15:38:50'),
(9, 2, 5, '09:00:00', '12:00:00', 20, 1, 1, '2026-09-09 15:29:44', '2026-09-09 15:38:50'),
(10, 2, 6, '09:00:00', '15:00:00', 20, 1, 1, '2026-09-09 15:29:44', '2026-09-09 15:38:50'),
(11, 3, 2, '09:00:00', '15:00:00', 45, 1, 1, '2026-09-09 16:30:07', '2026-09-09 16:30:07'),
(12, 3, 4, '09:00:00', '15:00:00', 45, 1, 1, '2026-09-09 16:30:07', '2026-09-09 16:30:07'),
(13, 3, 6, '09:00:00', '12:00:00', 45, 1, 1, '2026-09-09 16:30:07', '2026-09-09 16:30:07'),
(14, 4, 3, '13:00:00', '17:00:00', 30, 1, 1, '2026-09-09 16:34:20', '2026-09-09 16:34:20'),
(15, 4, 5, '09:00:00', '13:00:00', 30, 1, 1, '2026-09-09 16:34:20', '2026-09-09 16:34:20'),
(16, 5, 4, '13:00:00', '17:00:00', 60, 1, 1, '2026-09-09 16:39:44', '2026-09-09 16:39:44'),
(17, 5, 6, '09:00:00', '13:00:00', 60, 1, 1, '2026-09-09 16:39:44', '2026-09-09 16:39:44'),
(18, 6, 1, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-11 10:23:46', '2026-09-11 10:23:46'),
(19, 6, 2, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-11 10:23:46', '2026-09-11 10:23:46'),
(20, 6, 4, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-11 10:23:46', '2026-09-11 10:23:46'),
(21, 6, 5, '09:00:00', '13:00:00', 30, 1, 1, '2026-09-11 10:23:46', '2026-09-11 10:23:46'),
(22, 7, 2, '09:00:00', '15:00:00', 20, 1, 1, '2026-09-11 10:25:40', '2026-09-11 10:25:45'),
(23, 7, 4, '09:00:00', '15:00:00', 20, 1, 1, '2026-09-11 10:25:40', '2026-09-11 10:25:45'),
(24, 7, 6, '09:00:00', '12:00:00', 20, 1, 1, '2026-09-11 10:25:40', '2026-09-11 10:25:45'),
(25, 8, 3, '09:00:00', '17:00:00', 45, 1, 1, '2026-09-11 10:31:23', '2026-09-11 10:31:23'),
(26, 8, 5, '09:00:00', '17:00:00', 45, 1, 1, '2026-09-11 10:31:23', '2026-09-11 10:31:23'),
(27, 9, 1, '13:00:00', '17:00:00', 30, 1, 1, '2026-09-11 10:33:42', '2026-09-11 10:33:42'),
(28, 9, 3, '13:00:00', '17:00:00', 30, 1, 1, '2026-09-11 10:33:42', '2026-09-11 10:33:42'),
(29, 9, 5, '13:00:00', '17:00:00', 30, 1, 1, '2026-09-11 10:33:42', '2026-09-11 10:33:42'),
(30, 9, 6, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-11 10:33:42', '2026-09-11 10:33:42');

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
('02r2cdpm8V1wrEzWQ9Zb77jkzA5cD07zLEU7rdBX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia0lxSWV4dmJsV1JJV1dLNmFKR3NUNEtWa3pOazBranVaemhrVWNFMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790216846),
('04W8hF1klahI4DCge8IdEazAj4CBCeDeXSl4NnpM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDJKVEVibURrR3lnTElSNjRqU0ZWYVNkQlRxZnJHdVFtTHN4Zkg5QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2N1c3RvbWVycy8xL3RpbWVsaW5lP3BhZ2U9MSZwZXJfcGFnZT0yMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185466),
('0BWqKMnkc9RDqMXFnK152bOTa9LDzdJrRRQMY6p4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOHkwQ1RsTmJGVUg4VWtuQUgxV093QlNLYlgzdEJlS2k0ZmZpZUdDWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790216846),
('0BZPXBazcsHzpSyMQxa5Xn8cYTKYDRU7AtWsYUxs', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNDRXTU5FZmxMTm8yS1hnUjM2d2FWdWdoZDBUckJmRVI2N24xQUc5ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187798),
('0hu8LB7LHCtMyfipUCJhdsb5oZgh42pysG8TIt8k', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNU1BcWpOUnFSV21Sdkt6Tjk3SnV2YXVsREh2NmFmQTdaNng1RmVGeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182354),
('0ir85MNGs0eITfTtV18OmAFECYVRTlFBvXPU9MCJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiNHZQbmx3dFhtcHFNamVLTm5KMFlpOGxwM2dLSnNqQmFQVEV1TnFydyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790217352),
('0o7HmI14u87TQRTJ9N341E9iK41dyGzbMx8Fsv4e', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM1FFbkJsaHdyaFdHTXBsVzI1Z3J6ek9MR0VCVFhKYWFmaFFKbFRKRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187023),
('0pjEdwOSYXzaMUHwa0Kd5MuQALjmI9sR4dOXeIDP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmZEWk9zUE5PSElWUzZxcVZwcWJjQUxWN0ZucTlRQ1d2MU0zOTRRcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187224),
('0PXJMIHxTUg6UAZlRaAmWGEQxFS4rIIfSSktoX2b', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV29RdUFWS2xRZTFCWVFoQUJpT1JxRDNCUUt2dmZ1YXNQT2luRXZrYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184514),
('0QCA2i9UEXgsgayTnIZYYFy2AX4zWnU93oQjXDZX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZEJETEVvZ0tjeVR0WVM4MjJleDBnNUxFQTdUSGVTblE4dzJ4MnBWUCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187271),
('0QPh3hJBhkMUtUtfRn9Q3Vzl3e52HRCpZ6ehFibg', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibENmcHNDc3pRUEJ1VzZBTnU4RnpkMWlNaUt5cWJNZGxTYkpmQ3dsYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183193),
('0unASdRtuA82caFRUWeBDoXLtZBjVhU4sAAwi2Il', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVTNuSU1Vc2NjZDVYbHFrUWJuRk1jSlBHRm1CU0FyVDVScG13UWdVbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217386),
('0VJtNG9ACbQjfgovRf0rth3VYufSRF1nXym6bocQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVzRKaHhlbk82bHhyMnJZVVo1UDNjeWtqRmVUTXVjMDZrVW5zaVBEQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180854),
('0xjcjE26V1OVJXUHMSmgdC9V2hcVaPlDhWrqnTtT', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFRENkJ0VVRudUVWa3ppbmFFbG93V3pMMFpNbzByQWlUU3V5Z2JnbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790180854),
('1BCIJTEiElzMIIjR2ffFD6kourmCmkJt1ersBqjY', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3Z1S3Y1djlGOXlRUk9HQ1ZxMTEybVZyTHhTOTVybjFzR3ZSTXdrMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184301),
('1K2GQUfEtFfvuqBMW5hJWjCoCiEKNhqVcoTbIo5k', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVE96eWVMM1J2d3pGTEVUV0htd2NoYTdPN3ZEWGhmR1o3RkIwZ0lERyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187413),
('1KGmHxO2e6d0CnIdCO0AgoMhmK1rP7tUnkCqKaK4', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiUFJ3R2dJNGZnd0FUazNPaXhubVd3cDJlMkVHQlVMM0t4SnMxd0IyUCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187454),
('1LbIizbvyLDdjyw2ByMPsRUoQ9HAHuDlcF5xrDds', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjZzVDk5QnJraDdhQVZhbExLZEVzNEJFTkVSbWpwQ3B3R3M4eWFiTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182582),
('1ovWW4SFPaCktFm6JPumGufFiNt9Yb1RrXXwssba', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2ZTczVxQ0ZianJ1T0NMcERYTUFLcEZ5V29sWlgxeG5HNmJTRk5vciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187381),
('1pMIaMOKtxIQWR05ZD9jL2qQ7ID4eFHtlWhrPO5t', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSDZCa2dxRjE3QU9IUnJ2ZGtEaHdzeDNsTHQwaG1sWnF3U3JSUncybyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2NvbnZlcnNhdGlvbnMvc3RhdGlzdGljcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187883),
('1rdjJFornezJc0mbUav1CZkSAeAGjmom3D4mWoLP', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiM001Q0tSRGtzcFVGUFBSNFJMV1NFa3d1RnFrTkw5bGV1QUphbWx1YyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185434),
('1RK20jskqqQkcwrmTUZUPXXnDYAyQqdQsEp3gOO3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVmM3QVVGVHJxSGV4U1FVVkhaczhqU1BNZXZqQWhINXJ4ZUF5SnRmNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181214),
('1x7I7NrZt75rpxsr6f9LdOibtXmla3t55PJ2DGEP', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidVl6N091SkcyUjY1ZmNncWViYWhaZXkxQWRCbzh1YWdzcTBLWWx4RSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183698),
('1y3kbgBv1m8cwUayyWrI6GnOfvyOZLTiODbKnocJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGI5UVFGbjJBOTJhQlB0QWFwWGhXbW93RG5mdVpQekRWalhQUGNYWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790186962),
('24cWDCvmSC7HGFFZdzd2nqGYARvevfE1HZZ7ELtB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiajhpR1JLcHJaM1A4TENQeVFDY1RtdFFuVzk4VkxvWnFvQk1GQ2l4aCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvZW1wbG95ZWVzL3N1bW1hcnkiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188031),
('2aoNFSydWucGASjDFVFzhEsT0DjsliiIMDgz7yxr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicUpyNE5WcmQwMEtqSWVWbEFLa1dCR0swTUVSb2s2WTZqRVVBcUdDaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljLWhvbGlkYXlzP3llYXI9MjAyNiI7czo1OiJyb3V0ZSI7czoyMToiY2xpbmljLWhvbGlkYXlzLmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790188178),
('2c9WR09BCAcCTJAolgFy0AlUVVOT39HHW5tgDiGr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic2poYXhKUUZqcU1mbXNYOGVGNklXMjFnZXRlZDJyVlgyeGVZWFVmVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187140),
('2EecT4ux1p33CjIiJlgqpfA5NrFxqcrx8maQSrz6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOW1SU3g1R281OGh1aWlqN2dKaGVFZEd5RUJUWEtRWGE3clNaZGxzcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187485),
('2EYowECYiLwLSfkBI6VovDYME2J0iws0Y0DlfpeR', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWVwZVczUldFczJaZjFCVmlEd09YaWRsQjJ6ZkozeUF4WGgyWnhOOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184695),
('2HOPUXUusomn0RGKD2QfFMbTCkaOVlkT5baRA8iY', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSnJrT283U21hM1B5UVo3alhLWHFORFp0OTVuSkx6eXF1V0VJZ3FnSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180734),
('2iCGpxg5kfBvoqYIGGAZxUgwje9A0aCWktnXKqg1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYjVMbDZFU1l0aGU4R0s4bzdpMFU5YmZ5SUw4Y01ldVBKelZSWGVXcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217178),
('2kpxmRXQInFonSJDXr97YmT2Bc586xT5g3TwFTU1', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS0ozaWZSNGlzZkt0eUVLMEEwN2xwZEZRdzRiM2pLOFBwNGRreW05UCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184484),
('2LlRgcgOV8IzO2bt0xyZeeJ3g5rJNeQcZnZBTjb6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVRwa3AyVExqVGFjMUZRR0pGWXlTNDc3allvdE00ZUZWZFhiMUN4MyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvYXR0ZW5kYW5jZT9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188017),
('2Md9XHKGQrPujMWRq2gOmuW7PpjpmNk428NSPHGa', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiM05YZFZRU1l0RTlKbzR5RFlaZVpCdnVZb2ZLQkllWUdTcFRneDFCQiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790184180),
('2Ov507ieTJaOGz986kzKhDHi0FqQOpxnqxNieg8p', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3R3SmxvTHpXblZCSHRCc20xbVZzT0JyQzJGQVB1OHRvSVFYU2lXNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvc2FsYXJ5LWNvbXBvbmVudHM/cGVyX3BhZ2U9MTAwIjtzOjU6InJvdXRlIjtzOjIzOiJzYWxhcnktY29tcG9uZW50cy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188203),
('2xm4aJtvwWcLoXqo6VctfdemQowWbaAY0q040VH2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidnpaU0FGTzNKMVVXT2o5cVFzeldwV2ZLM0VZQnZZYkZVOW5iOE9NZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvZW1wbG95ZWVzL3N1bW1hcnkiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187999),
('32xzHSlQWPZReyqkdbT0K5SRG6bxksVJw68540ja', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVlBjMmtzQkZZV3RTdjA1Mk0xem9SUjRsdWhLcXpYd0hpRjlQQlRxdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181694),
('3AjY5WgkYJCbklXmNKLLJGM6WI4PSQIOoTmjMUu8', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQW5DOTE2dnc3TXRoUmNyQ3p4SmZxVmh5R2ZxRVIyYjI1MHNHN1hEWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187027),
('3BVXR6cUqgsDVjVCIaj5MIPez36IvB9yqN3wCEat', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRlFRbnVvRk9LWTlOUkdGVDNwNTVyY1BUWE5ES2RNMTRoVERjNFVZWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790180735),
('3cmeWx3hyXyf00HKqQaCFcBQGlApu3ZYPGNaB4Xb', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYVN3cVhoeUpIMHZsZmhJNXp5bVFDWXQ2NjNQaGhlMjlCSE1yMENTbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181274),
('3d2q9ahatfLBgfI1zS7svxPi11oegswXRinsxyCa', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMUxoSkxQYVYyaEVXUzNZWjRBQ0FENEhNTlpFSHl5R0s0WWFHN1dLRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180794),
('3HfuowxUjIMLeO7XotukesKJRZMfavUnuRY0QLdH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3poYktYWlBOVHNYaWtOVGRHU3BXQzcyczlLbjBkRzhnYjB4bDQxayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187209),
('3I0AzmyK9GMs8hcwqI0hDE36kKMEgB6u93inAn6c', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclczbHBRaE9Sc3gyVzVST09rMXBSams5YUIwRlkzZDBncTljYU5YZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187203),
('3K8qErEpD46VI5BcAyw5cH12CubueRtaz8dYKGfT', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOHpaU0dic0lhbjI3MGowT0draHpPV3JQckd3Z3lIZGpYYUVaYW5VYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181454),
('3L85CNNyes1CHydDDyvjfq7OEJi2AtEFKCVVE5fg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRDF6Nm1IamR6eXM4ZkNxSjVvWllxWndIYndzeTdJQnJFZWc3c3lOZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182948),
('3nxWpMlvrrwfHAd3dujumBTK8gS34hpKI7sE2IRU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3p3c2J0ZzR3andpR0JkZGNTejdWY1ZCSWl3RFJsZENmRGlVMVBKRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187514),
('3QmheCDYeH8T6c8JqI8vD9EcsJldg6r9a8IX0nNI', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFpNUHowNW1QTmpaZm9ZQkx2MHNrVTl6b3laVk14c1VJdXZKcjVCZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182222),
('412Q44t6ryqmpRIRKElvc5GYTl3kWeOw5pHIm0Ly', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOWxlRVJtSlBkMGJsc2pIUlhJVGlZMVo5U3V6WlREejQyZmZud3R4TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790186992),
('414VFfi6qRzdha678NmebNwL5mEM2iU18COZUAwf', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUNDVGZ3b0p3QnpMd0gwS3pzaVlsUG5QZjRka2tldzBiZDQ5VEdSdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187274),
('45jxMwWxiN7KjN2POaOL1CCzmGvsEK7NTEYS2Klh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQjUwOHFDY1NLZEt0eUJ2Rm0xY0loWmdZT0lIUEVlc3lUVHFJbU9JUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217266),
('47jAz1sAw29ajSUCEKsua9JPEbL5vocxrFGlZfis', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzJVR2txTWhiNnVPeTU1TnlWdnNYOXNXMERrWktib3d5VHpTSnlrYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180434),
('4abFN1OTkk6siBvdrAJHtBeklYstAlVCPBTKwQFJ', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzI4bFFWSVJHTlFsSHlBdlBnSFRBWU1vNGlPWjJkYVREMGtwdmp3WSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzL2F2YWlsYWJsZS1kZXJtYXRvbG9naXN0cyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185310),
('4CjeygrPYmQ0c82UJU9Xh14YdRrUNK1Zh18oF4Pe', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOTh4VzJqVnlITkhpWXJPVEhaZFB0UTJvSzF3b3RhNzkyOUtCamxxSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184665),
('4L7cPMoyG42Gcz9dDobhlj1RwN0J9oZmIcQcIdp0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDdFcEdUZDJKVGhBZjVZZDF0M0w0d1g0REFGNzhIbDZSZjQ1MnJTaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vb3JkZXJzP3BhZ2U9MSZwZXJfcGFnZT0xNSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187851),
('4NwR4qtnZrOtwY5WYffDzStHV2wssi7PqiPzAuLi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUV0QUJUUUxEMjd2S1BCYUpQRXlQMGFIaDB6MHY2ZWsxRlBoZVFpTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181454),
('4PFXfOBzqjp8KYzrbY2iFPVxR0bppd3kcCZ5oK1e', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1ZOeEpia1lwRWEwNTY2Y2tzRlpqRDNFbGQxMXl1dVBZMXdyejhJRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188068),
('4pI8dzziQnmk0ttV0fPoUUoH4GElfiHqhF8bxJZD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWmR3aGtUTURzUmN6R1RjUUwzVGJrU1FkV1k1eHNTZVg5WDRuajNUMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187678),
('4pjk9lBXSGueW4Ir0XnJvImq4RgOSdxDxhif3fms', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzE5U1ptdjRjOHZLSHBmOXZtdExhRThhUVRIOUhDTWVwTVRPNlprbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182703),
('4ve4PqU7BtZFRBPKbSWZKUT89WC8OM4oDBPamcOd', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2FIYjZZMjZrWWkzbzdyMkJ1V1JldTBCeG13bmYwYWc3bWdoV2RjUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187738),
('4WDMzdVMIvl8wgqmqOGbQOhJL1EPNxkszi6i9ZvJ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaTNZc0FKbkZjUnFrZ2xReWt5OW9URjhtamJaeVVrWkVUTUlKOTRrbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185114),
('4X9cFdH4j1a0RGGzJtbMgIvuR6xBsJNkb3XUvjKF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGIzdGl6eEdvczI5c2JMcUVPM1FRUEEyUzZadmk5dnVUQTAyWGxIUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187948),
('4zwHQRdL8sHrDfX6jE8bpKDl71rjlFELwN2NYG5V', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM1h3STVyeFhjdVRsN0x5S3ZYYm1EM3l1R01zeXFrZDY3aTNEbU5qWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvZW1wbG95ZWVzL3N1bW1hcnkiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188014),
('5cEyxJdz1WIjHBKrK4JQAKUu3QmNFJh3Lqr2h3ZJ', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiczFZZXBsSEFRT3R5QmRxc1RmMW5RNlIwRWVINE1BdHRqVWR0c295SSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185296),
('5egmsIj1Mz7jutrNehoI5NWSa7cANxNJHLvR3ild', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUGo3ZmtWbFB1UUppc1FmSEJLc3JiQUNyVnZmcXd2d2EwTGtxb25hWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182581),
('5HovHmHm8c1ixroxtg9Oks8g1674JGGBs0kIzTic', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSkJGV1NzSlROOW1seVZTRVVTdURVYXBhTU84bmxxam5pZk1HWUthYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187832),
('5JIyyZnwnCDIUboa6TX8ifboTsBhrz7UoTHHAXAS', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVnVldXdMWVpnMThSSm5oUW1qZXFwdnNiY0VnNnEzcm12WFRGNDFWRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790183374),
('5LrUsSME13WlWaRDyq3oVmJw2EtIkZZTP5HbCZN9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3J3YXY4UGNDQ3F4cUREQ3h1T09QaFZBMEoxb2JoY3RwR0RXRWZLeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvYXR0ZW5kYW5jZS9teS1zdGF0dXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188016),
('5Mj3ekiESZsEk5Io8dqsrYereTAsC6nCSrkrNRlq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicDUzUnJMN1dPb0ppZzBRamlFcFR1dW9qTzcyd3JycndQd3F1emtxMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187320),
('5OPT1ZufpkiY0wjBpGX6aAV6EmJNpHnkYVWsMXp2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidE52MkhEVHdBMzhiWmNtSmxLellMb1kxbGV2eXRyejJ2YXM3VHJ5WCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187888),
('5OZ2sVRPnaroHRijRUelJsOwucuddmCbUAFdkktJ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmRoQUJBQk9IMEc3QkQ1TjFEMUtSWDFKWHZ2alJyTm0wWUJoTmY2YSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcm9sZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184209),
('5qnFTaOWPbTebzR4QPXtFjTicUrG39mMHZpZICtx', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmpFc0hIWkloVGdqdlliaXFWN3JYSnBROG9vYnZsR2c1UmJ2RUpLZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183130),
('5WfCE5jedWCBISLognQAye3KZV2ngC9aznD9bKlD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiN0dmZGFJMWJIbWFGNFhSSUVQWnpFTE9ZOWV0ekRZRGc1NVNKUmRVeiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187341),
('5wMC2WOX7sT8rQJMck2yJ2wDOp7EonjiQYCdJlId', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM09QcEZzR21ObVFHcUFRQWhRU0w1dWFXUmRXT0Z3U1d0aXU2SkdsMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzP3N0YXR1cz1hY2NlcHRlZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187475),
('5x2eG6myjkTQohZSuC82rjAD9jI5LBzna8rGsX9q', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWE9Ka05sZVp4S2p4ZmFRQUp4amJmNE5kc0JOTGlzdzk3NklrSERRMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182765),
('5Xtrm01NuaG80cuuamKHy2nLRNgRnz9EiyBLSzAj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUd3ZzVwRzVTQXBnNWZNTE15RWpCY3E1VWY5eFdLUFJROVZ3WDAzWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181034),
('5yLBRWZLsQoD3xhBVqfTtNLc7nrtbYCWV99yV0VJ', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXBYSVU3SFI1QlFlRWRXUWVIRzZaWXJUU0p1QVB5V2Y1RzY0WE9RTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vY3JlZGVudGlhbHM/cGVyX3BhZ2U9MSZzdGF0dXM9cGVuZGluZyUyQ3VuZGVyX3JldmlldyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185275),
('62AWxjroNOSv8ygqdyyV0T62h93yP5fai6LElSEG', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNkFld0ZZYUNtd2hOb2M2d2ZQbnMycUVWaHFFclFkMDU0ZTd0WGZMYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185398),
('67jh51QLP4WNShUFdjXLeGlkSM5QoMwIdsclMVnd', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTThLZVRHd29SSEFNUWMySXZSa2YzVjc5Y2hSUlRnaUp4VDM0NE93TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181214),
('68dGxqUYjwn3ceL3Ywwxr2rLTgROQParCvs3SwzX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2ZNRGN5UUxMZ3ZNOGRqa0IxVm41THlWQ2tCQlZGenlkNk5aeWNaNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180374),
('68WHSkpVGRYr1mbReITA0H8IGOsJOVth9CKmkJ0x', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSDdTa2xqbDFxdkRlamhTTHhVQVVMNGNnNjJmRUhVU1Z4cWJlT25WRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185175),
('6aJED1RGEUVgfALWMLbGS0MMwBuCw5dpAVI2Lzx5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV2s3MlRCdVFUcTFJZ0tYVUVQcDlzaUdWaVFwb01UUHJiTElVT0h3ayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790186905),
('6auHBabhGdXYSM0zkTjPXjthgePT95NX96SEymtZ', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVmNLOU5HdUw3dG1uZUZLM1NzV0VYRWw3RGFwWlYzMHJzQkx1eERXRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187057),
('6fpihNmrrSLoptngUxC7v6voQhGUW7JI9OJ6vhaB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1F1ZW5oOFZMa2hrbTZjOUdHNzNRQnA3M2ZIUzJmSVlsdzZtckc1MSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvZW1wbG95ZWVzL3N1bW1hcnkiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188020),
('6FZ1aH2SFBIB9Kjgw0zUaXh9dQpNst0Xu1Ijdm1x', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3lMR1NuNTMzeWRWSDFhSWllMGFIb25FZTBjUlBOWG1RNGpuNGMwMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcz9wZXJfcGFnZT0xMDAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188130),
('6JnH3e8y9APEvDHCSCkyVhYgoNnUV20uIYkEfMDG', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic2laWDI5cjJJcUNhaW5OcTNoQjZWUkJETktTMGVvcm1IT2UyWmc4TCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185368),
('6lC9aQ8yFdph6txyObf7nl93t5BCivskcfV12BHP', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidG13S0xheHpPSHNiUWFmMFZRM1Jrcmp4bTBPQmx2bFFsMnpnaFFoNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182322),
('6NRVyLZpCtEaOkgVWhSkozTYSqEQGlK38Q1aOd5h', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieVY4d2dkR1ZQNG9QZENIdjRwRExBbjZrUEEzNmlVZUJpYzdEcVVPZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182174),
('6pmwCDlrV7c4EgayioxQawERzLRhzGkrfWiIpHZc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT0pHbnd2S3FuZlhsNkFxZDVIR2hpc3ZURlN4cXVaVjgzaWRjcnduQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183375),
('6PnfRcyxWgCxPE5Kj8pPUlGuAS46HkUoHWuA4x72', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDVTRXU4VVBUTk43STNHOFpCRjBBNm1DVHFyV2w0ZVZHRjZsc09xTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184272),
('6QCOizMTnM9BbDsWmKihcVcWi6SDS3YEsoJ07IDP', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaFB6bVIxSGFkU0NXVm1JdkpFeHQ3aVBtdmN0QnJCN1JIUEU2d2xPNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790183548),
('6tZCMsphI9lIcj6xLXtqAIxTPKkKw1LpuguvMzPq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3ZPUGZPS3VFZW1FV1UxUHV2Rm1hWkYwaThDY0FzaXpHNGVBWENaMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187303),
('6wO4SUaTTu6KPM9XjMRWe8KL4H9UiyQYOCTrNarz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiemVSNkNPZnlnTnJwY2FjSlcwYTZFc0k5ZGVvblhCbGtuNnVscUY1eiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185541),
('71oqr2TLOhJ2tfbbLjjQzbbffB2bo4z781HTjtAe', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1BSUjZkUkhsMzdyNGpUQThPTjVUejMxaU9QcVg3a1NyOWdrMldtTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdGVuYW50L2ZpbmFuY2Uvc3Vic2NyaXB0aW9uIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187988),
('72MTtgKz7fhtQhQjADhJoT6SGZ4XST7rq0xEqy46', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaE9VcEt3R2F6akV6VXFRVFJ6REdQQjl2UWdPbURyTHBadWpGOGpLZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187828),
('73Lsa9gwhHO2Et0G4nIFPZleUNEVnxOASvCRtBpi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUzRxMUxBUk01WjVGM2hCdTJYWDZ6djB3NXVwdDUyWVdncVdwOGxQdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187230),
('78h9bVSi3W2xUQEb9YXrghjpruQPCuT5OODbHuq5', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTXBQUFZkN1dhT1lJcnVVNHF6MFo4MHRySmF6RWNLQ29qMU5QTnRPaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187383),
('78VapQ5K79ZRtgiWXP8PFYp3L6ouet051iaIPFMt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidXd3aU03dXZ2SzBnYVZWREtrSG5KQTc1M2RCYTBGZUhJeFJiaVM4WCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188009),
('7A1rlehwRZsZNSEO4XyGRsHa6OdOw3LsuvomcQTS', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzNobnp1QkwzUU5WTU9XaUFmNUprTzJHc2hwNVpkU2F0bFozMEloNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182592),
('7GzoX5XI69Qj5kXmd0bzwKldlIDCuycXuB6tcl0l', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQjhwUTBxNmttSlh2VlBBVEYwZkVpYVRZNkVxeE1tcG1hRmRJOXZuYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvbGVhdmUtdHlwZXM/cGVyX3BhZ2U9MTAwIjtzOjU6InJvdXRlIjtzOjE3OiJsZWF2ZS10eXBlcy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188161),
('7hBMTWBbUjbSYaZKdh367TDSaAFOa8qS3fffpoHm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjIxMnVkbEZrTFdXdUlyR3UxaU9CTXRueWdtUzlnTjJVYW56aVJpbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185541),
('7k2kGEZGlJ3BughbKZi0KbTWPzLWMYLmNH2DqhAD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTkxWTkN4MGV1WWMzRDU0cjZOYVBUVnZySk9YWW50a3Jmck1UUU83eSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183494),
('7p7W0hViewGoTYe6z1Hw7otZDC8432IWczlZeGRI', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXlYaVFqRjF1cHQzSlRpOFIzMzlDVW0yckx5M3E4SXZrdjZyQ1VDZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYW5hbHl0aWNzL2NvbnN1bHRhdGlvbnMvdHJlbmRzP2RheXM9MzAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187159),
('7POuivIez60RuJVkQsjTYJ7A7ivDol0x34GCbfkn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNHJRTVNKQm9zZ3N4VVJLSjNFY3JGbkZWd3F6UmlCVU9MQWhLRE5wQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187858);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('7reK3puNsmmYgL6pOcu08ATiUZG069rKqrzNo88N', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS0VDd3d1dVd1MGhLbEx1SnJlZzRyZVlrTUE2VlQxZjBnWkxFZEZVOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187390),
('7sBK8kXrqW83XxuYnf5dQzibI1WxNUJMx1cbzret', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieng5Rk1NeDBySUQwR3RUeEVaRnBGbVdxM0dXQnhJRGhUSm1zOHloaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187708),
('7UfgKMLGglvwBDXh2bh7In4AG2igzJ8ZrTCr4dTT', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid2VzTFV6MGRvQ0diU1VWdjRqZkhTZDM3cUJDeEpYeWk4eEhRYmZOVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184994),
('7vFRhc6Ud9M2EllcSR6uV8alXn6crqR3YolbcDJH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRVVWZTJtRFZ1UnFJVmUxUWhGY1VEN1lYNDVHeGF4YTZKRDJHYm5wNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183131),
('7VsOhPdl4Gd5Uczp30YXcxkllmNTQQjOZLFbqR44', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMEhYR2FNTHFmT25vdEdNVFFkcU54Wm9FMTc5YUkxMHNueHg0Mks1TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217206),
('7WcXAzysc0QS9zJoGqm2H5l1oN63D4tqUBBnNLDA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY1NxN3ZISDJvV0RSbUxHdTF3ejdsUzJLREV3WFd1c0FJaDdtRWVNYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188248),
('802fOZar2iJCDnojvZaCmyIh8sxyWLVZx7FHJWwO', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQVRnTEs0bVJla3Q5Yk9lc2ZRTWM3SWZwTXBSTFAyWmdOQlVBUVRhMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187515),
('83DFC0qcjBKAWsyzbAUitcDCoCwx3VADl9ILZ8aX', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNkJIZ3NKUzhWcFVBRkVaMlM5OThNdHJSUEMxczA0QXRoUXJsSXJ5MSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185209),
('85sUAtIlICwiS0qdIpozYG7FlBcrRjKJTxfnyJfW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGFGandoN1AwS1JRcUxRSjM3U2xiWFNWWnE4OWhUNmJ5TVYwTGhUNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188038),
('8bbtMoPqnbUdRaVTfCwYqeSiAPNB4cJbQCYrJjhI', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXRUb0RtM3g0SDlCT3dPMUFPaXpYenNkdTRDZHB6WGJCUWh2b1lHaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187223),
('8bTUWLh7wyJMKgS43TcjDeWqLe8npsD0T0vWbSKw', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVHMzSktPem9mNmRYRDhLRnp5TE9HTmFLSHBPVXJXRTFCYUNBWk81RSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184634),
('8cXOAM96fhMgNHZF6gTvRqcVEOpv0yWehSbpwcIz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU2lBaHBIdXBrUmp1dlJDZzdoTVFRemF0eGJrSjhqNmJhNnRZRE5QWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180314),
('8EpZYap8P3NWD50VPf0XXuWvCbHLq1fZw2M9Whwc', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQlV1cmtVaDBZa1lkMENaWTd6N2ZkQUI5NEZHOGxUaW8wSkl6bVlONyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790180794),
('8h0sHbhL1Qw02yZ0LAJ0uX0Um8qiOSXSYsf178Ur', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidmY4VFdJUkF1aE5oejNoZXowb2FBQzhpS2dYMWNqTEVST0QwSU5zNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187413),
('8hBspx6SDioyiRw8USNpqN71bKXscR5VVzl2MN6u', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0dpbjJvV2N0OEJvdWFLWWRyNFFFeHJhaWtxREFpNlUwUGFHVmF0ZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL3Rhc2tzP2N1c3RvbWVyX2lkPTEmcGVyX3BhZ2U9NTAiO3M6NToicm91dGUiO3M6MTE6InRhc2tzLmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185457),
('8JwMsohpRH0fZLeAJFnwKoBzG1gcLiWkUj4aVEr5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNE0zVmxWRkhra2dlYUx0TVNOOEF1ZUF6MnNxSnRqMVZPSjZabWM5WSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187170),
('8ow0h6PjgaoE57r49lydcAVcjnsLPOAAkY69iyuX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZFZyMmhnQmd6SnpQN1ljeEVDekpjeTFJbTNLZ2E0VGVMOWtHa2RiZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187978),
('8sBlpJ90mrHbaK2TYaxs5Uc9iYF08pMo9EJL3D1R', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2V6OUYzM3JrQVhsTEg4U2lwUWhKZ3RvMmJSSXN2Nll1UTliUXZrMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vY3JlZGVudGlhbHMvNCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185241),
('8VTgzduNZYUdyxdKd42FQK3XfSWkoXnSskzpw2Iz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRFVjalNPdEZxQWV0TVpQSXdwSXFraHhzNThUb1ZTZzhNSUNqcnVLayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182474),
('91KO3zWC4JrB3dvJzOTqJ58D3h95JhQWXsm0gow1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGNvbkgxMU12WEtUYklXS3VJR2RpR1IzSHdiZGszSENNR2p5Sm1hbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790186872),
('9536BH73Z01IbcvsVMaiaJjGyiwKJSOKOlQEnvNp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVQzakJEemxmQ05NNHBKRUJaNlQweEw2TW5EZmREd2NRWjNLTUV0MSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182643),
('9C4ZZcoau4Nx1wEUizin6nzOYXKhx6q3NweQReji', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWkdIYW9Vbngxa3RQYnZHRFFLdm1FUFRtbnk0d3dsNld5NkdJbWhVUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181874),
('9FY8FYjJyZlfy5oufEoawlSdOrHsWY53V4R7bcvl', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmJBYVBjOTNTZmRhV09mQ0h2ZHlsQmVkMVJUZGRqU3pRaDdaWGduSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184814),
('9JkAgM97fY5FCVsxmheEXBAvJoxTFD8pmgdJLw7h', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicXZvcGRiU0h6amlkRDVnVm5MMkczb2dhcU9CQTc3eHNCR1BVMkNyciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzL2F2YWlsYWJsZS1kZXJtYXRvbG9naXN0cyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790186872),
('9lDGXiwCpRAUkyWhNAy9Z4jNogEAvHO0La6SA4sq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2ppdzZ2b2V0N3dXdldTWG9Eekl2b0FEcTdWUEJid3N1QnFyTG9ySSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzP3N0YXR1cz1wZW5kaW5nIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187351),
('9N3ttUT1JY6mRIPTnRN9IvS5WjrZXWLmGdF4XYi0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibHhkb0I2QnFHbkZXS2hnTUhzM3EydFp2MmxTc0NuSkJLRHZtbUJwNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N1cHBsaWVycz9wZXJfcGFnZT0xMDAiO3M6NToicm91dGUiO3M6MTU6InN1cHBsaWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187938),
('9OdXJ21GkMcwKdfmV2VTqwK1ZIABgi7AFXd2X95G', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1lEU016aXRBd0ZTeGYydVd4VXRrZDFTVDhXNk5jbHpCdks4S1M2VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9jaXRpZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187759),
('9PDEuDHbP0poYGtgK9T1yvDiHITo9Qo9uj9hTr0I', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibHpOYk5TbFN5WGRnY0xrWmF6Q2JHUGd3NTBUQWZ3ckNuZENXYVZtNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182774),
('9Q48JOArdnW2c73IfgmilkYylJ8FoWszw3iL96GP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYnRXRWc1NHBObnFIWTlmRUlDbDk0SnhDbnVnaXlCRm1vUVI5MzBQNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187813),
('9QCOlXweMcPSgKiaVk3jTDHdDURpCubyRRWAmslF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieU9ZeGlndmFLZWFEQ3F3VGxFYTJiaWZrUDU5YmR4RlhKNmJnSXZCQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188188),
('9rT0UQ0ha0ZeLpXa6WgPCFFcMNZnuFOplgmsKcl7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUZRaXJTNHhLR0IzR2ZGVUNFQTc1YnpWUndwcXpFR0pubHlLaFZXYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvbGVhdmUtdHlwZXM/cGVyX3BhZ2U9MTAwIjtzOjU6InJvdXRlIjtzOjE3OiJsZWF2ZS10eXBlcy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188022),
('9sYvObv0pfDvbvZcySuCGI0cJscDCskvBze7vhqA', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2tqdHRNanpRdDZSNEpMOG4yYzc1YTRSMjQ5UHNWa2xPZzE2YXNNbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187273),
('A3jyF46N0YghapJ9xwpBXGPFxAcFjwdn4nfNt7pZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZUdYb2dxeWhUZmg0WGhlVll4dnlZZFNUUTBud1g4S0RsejM4YmUzTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181454),
('a3VAGgaaI7yc3h4C3WQ3g6Tud87n8T4DLNvjBcmW', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaVFSMmtpTzllV09iQURjSWxEd1JMYnRIeVhXUnNOMlVoYnJzbzU2aSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181574),
('A6qGTIkaXPuk2FXs1kWRV7k6ryOLjnduOzlfaXZs', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1FOMldCTkEwQXUxSmJiajk1MVRJbmdtd25keG9DMnlqZGpnUURnaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185205),
('aAUP1mVUrnkvinPwzx1vWzk8dQDnOB7hM89PE4nc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRWtaVzQzaU9TQkhhUEwxSWVEbTFMR3dvODdJVkJBTXJGaHR3UUxITSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217118),
('ABvEheXFOsI7Ku6lOwjNXmecamU028fgtjlcj2Jo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOHAwSktZUzVIYW96aEVUejlQM1U0UURWSXU1T0dQb1k3dmRjb2pvciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790186891),
('AcFZ2WrIjsLquLqMa4fkox9IrMuggpr4VXHZ4Vg7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU1ZlblRHZ3J0eURLWFdxZ1pEQXcwWDFSY2dacU41d1lkTnBxQ0ZsdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvbGVhdmVzL2VtcGxveWVlLzEvYmFsYW5jZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188133),
('aGiB8YtrYKD3zD5GeMyVoQWJbc9meeKeNDWJo16L', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTkw5WTA0MFFtODZzUms3YW56UEszTmlQdVNmQUthWE5zZndkSzNjQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180554),
('ahnlGsGbDBqLJWQXIcR6frgt4NfxazmZT01PBl5d', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZmd2VlpJM2w5dkQ2MUNhUVRrREdTZzZvaVYyTzdYc3U3SEl1d3d2aCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185309),
('aiSF3M4TNQ1Mvk26G0P0xcc2ydrNfNP5GlPy7UiY', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVVViODlKTTdxT0YzeWNEenpxcEk4a2dNRFByamVJTFpacG9YWkJ0TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaW52aXRhdGlvbnMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184208),
('aK22hAMJDCL9PfCGx5mgui7kw5RpDKnSwsqhPQT2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXpEcXJqblpjbXFDaGcxcDZGOGtmUUZtQmY3c1UzUXYwYXczNnloMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcm9sZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188066),
('ALw187P0dMTzqupG20SInZRH8rIYmkOYY04Okhhk', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ09qaWFwR09xOWNHbHJqNEl3S0pZN0VHeVpmNlNEYnNSMmc1M3lYNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187367),
('AQ0hy9xS9INtersTwKuDKDRv8ecZ7KrPxeWPQgFt', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZGpMS0NCS0RXMnU4T0RUU3VzMEE4RGRPRHVIWXJ2Y2pJaHhiQ0h5ayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183639),
('AQzE5n4fsMidlVh1niYWFEJUDLruM4lZxypycist', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVWZpN1hrQlJqaFIwajE1WTl5NW8zd1lEenlwMnBSYzg5Y000ckppSyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187276),
('ArvNN0rfWwTLBfZS7F1sEVygZKXciv1EXKt6gEHF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmJ4YVc1WDd0SGZxaFRqSWYza3pldXVyN2hRRGdBQU1HMFVhMjBocSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vb3JkZXJzL3N0YXRpc3RpY3MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187838),
('AS3lIiJ0MFeSUuPf786oBbxDwE5XHq1ULMgSYPyw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0ZCQk5neE1mWWFzTUZrdU44ajNUaHBZblZaWHdjUWFabWYxTlY4UiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185525),
('aVPMXhcpj34D43CqrpUuVjVfp1VS69JhXAdabLG6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidzRIakI3eUdvUzF6V2dVS3Z5UEYzRldGUGhNSmljVWZiTWxJY0hJbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL3JlcG9ydHMvYWNxdWlzaXRpb24iO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187892),
('AVxU2eK6f8w6K2UxJuln40Ee613m96J3wpHYTiit', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmk1M2dXWlR3MElBT0hSQm9CU3VQcEtvQnlFY2ZKbm9wYjVlcHN0aCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181154),
('aWbEIJ6b9hGbVer1lFdMyrRScj6jEhQcqwqv10xk', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVhCeDJxaTlvR1dEZkFobWxDUU1NZmdMcDA4OHJVRXlicE5yY3pVcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181154),
('awidgp5bA0O6Ganb8XRQTtfXkJmKHzEQzzMvbPT7', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUUNhWGtDdHlKelB1VERSQkd1cWs4SUFmWDF1YTdQWDU5VU1Ha3ZzOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183434),
('axo6GiogKLDvPGr0YzOqBjjAgKbX673CEDU6cEzK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWR0OWpIVGNJMHVpZ1lvMjdlUmp2UzJUMFU1WE5acnZhWFBqZmFlYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NoZWR1bGUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790186893),
('AZQmeYoPx2uj41Yz1cAjYaYi1tC9pvJgmgw2yUo0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ3dDQ3JqU01oaTJoa1ZFbW5YOHZrSXNZU0l4cUVKd3RWRUNxYzBQVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvYXR0ZW5kYW5jZS9teS1zdGF0dXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188140),
('azSCSSqvoP5m2UlalUno7vovQQExKcCpRXRYc4vO', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2x5T3RIbUdjOFZlaE1adGNqWW9lVFRMa1hiQm1uVHFrd200WjJKSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790216819),
('B0in0OKjpfY7CXaZ0Dyywv1F3x2gJvMwmPh9cAIC', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRkdWVmN5aE9xZXNzT2lWa1A4TFljTmNPblJEY0xpUnBnWmdwdWpydiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182270),
('B2F3vbtExzDEK006FKHZye0Nr0wPl75H8ioRzLGK', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiOFhCYTk2TlZXbGVyVWNmZU1jcjZTQzRvM3Fjek1OM1hBRElHbEJVMSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187025),
('b5f5y3bJUb8f3lt1ztjuZeOuRXhUXk7NFBuspkOs', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidjcyamtTaGVIYVhKZVI0ZHhXSUIwTjQ4MG1pR3NRNm5td3dGckxQSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188218),
('BAtdp10VZR8u9DviZ3taq02oxKKPr9VmBLWSo1wn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWVpoTG9nTHRIOEVvSDRJYTl4V2hZTXlmUnpuNDMyYjNCY3duR2ViYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182887),
('bavKXbUAmxKTPjrPMKpK0LdPBQyU7V7HPRiLUAFP', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiMkl1RjVQaGQ5ZnJjVDZXU0xMNURsbDZ2b1oxNTZGYnoxZU4zdnQ3WSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187435),
('BaYaJZxCMvntRKxkuoJgpfgVbGO7jaCAfmUpHZFT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGtVR1JKYjNEa0w0TmlhamhLSmhHR2wzZHBpYjRJb2E1TTBPamQ4dSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181874),
('BbjD2h73XToJ1wSKZKx5axcg2oKLPIETwWqR9iLl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjk2VlQxNk5tVGVaOUNteENVclZIRkJybnROZ29qQ2lLYWpZcUxnTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217326),
('bbJTe9inhagveQ6cVtTSJyQZ2iKHb6pjeADkPzJV', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZEt1Q0tON1BkRURZZTE0ck1FQmRqUFZkZmtHS2FtRERTQVBsNVhqVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180554),
('BCD7j5VlbmG4DGNP71AqMVQw0DrQ3wIMVKKIXjld', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUHhrUGMwUTdqTVA4dkY3MEcxemlDMFpZV1BuSzk2NnIwdTY5THFQWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184874),
('BDEuXx8PuVXrfNmckibu33MJfp1T7vE7oDXlmm17', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaXdzeW1lMzd6TjNBTmxoaVFBVXVFdnJDaHpEOTB1MTdCdExpVVI5ayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JlZGVudGlhbHMvc3RhdHVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790184366),
('BehuahximnVRdvLEOD9tfNmDF70NTNUELJzY2YoS', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieGZyOVN0M2tJcG9nbTJtSTRRZDludzg0OU53OTlXSW9Wb3JzVG5aYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790180554),
('bEUnFWNAfF5eA7MEibZJGqDwk8iOs83h1wroEUqv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzkwMnduTE1vZUdTMXlMRE9RcGl6eUVORkJOdEoxM0JoYTJpVUN1USI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187548),
('BfqVeDvwnnj8TfokXAgdb82k4L9pcK0UkbYuSWI1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzFDQXp6blA0SnV2UDQwMFlZZVdKbGFRSFdZZDA0S3h6VkNzWndhciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182474),
('bG8zy0dj4O6WZy9BF4IvjbWrO9JkadL35JkVVZ9K', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQU5jbDdjNUdCOFdnUVhKenRJY3JTZTREQUxlcTd3MWNINUJldkg0UCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184455),
('bhBMHN1QvyYeMOg3e7ckED62UvJa945LyjvOTxuP', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ2FxQW1HR0I3QllacGFJZFgybXc5ZFRGbFFDaDVtUDhrYXI5TDFxZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182713),
('BhtCsdzKkfw7StljDksoHjG5zM8plElhHsp0FYTg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoienk0eEFDTlpkM2phamJYVHFnOFBvbTUxdG5nMUZ5TVg2R3VZOHNrTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvbGVhdmVzP3BhZ2U9MSZwZXJfcGFnZT0xNSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790188155),
('bICIUuNbc6qDbhVe3JTOazJYr0nItWtFTur1mfNF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVm9HQWFsSXgwcW51N0hIQmQ5blZHbGxhOWVYMmFNa2dvaXZCN1ZrZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvYXR0ZW5kYW5jZS9teS1zdGF0dXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188123),
('bIPGZkNnzvfMrxSYcKXnKHtDx241CBwF9suEwEMX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRDd4REs5VzhxcWNzMm5aUE0zOTd2OGlYbEcyaEFwSVJyOE41MFJZZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188339),
('BJvavAizsZwF547wE4F0A0j4tofL4VfjEKCGqxGs', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR1JBeGh3Zm9tMXNSbUs3dVN0Q2pLQm1wRmZObnNaNFE2cFF5M2F4UCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187229),
('Bk8FFpi3bKEhTXHi0Jz5Y2ERMTIO5OBnsm8o2ZOC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYUFIMG1vMkVYZk1wM2xEaW1vZ3kybW54aWVvdXJpeUtNWE5RR3lXVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187221),
('bkVkOjkNGusXOG0MF7T5dloWu2QEMA4yoGMcJrKf', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmRGekNLOGkwZHllTWIzUWxJWlZRdFZGaW5PU2ZrSmMzNmlQblc2NiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181934),
('bkzH937hzHCJAXaLzNRDiH2azuzhAm4wENjNN3yM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSlN3a2V5c2FGdlF0SVZ3UjQyVk45SmZ0eHhUMUZIcGhiUGtva2tiNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187381),
('bla6yFwiTLPBF7GYRmkHohHd8yJgPhJv0zflH8RG', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiako1MXNLdDQ5dVBpVzdSamVuSG1wWkVPRGtFM21HVUhhUG5QZ09ZTSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790183534),
('BMgbi4frk36QcyDt0odQqnMIjPvQm1lCLLCFbHOz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaE1Md1VWT3FMbFY2aVBNaDl4YUl2NXo4eHhVaU9xWjdVYTRFVTdGVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187239),
('BOModWpDttZX1fIozlKxcKab00EwzI61v0FsCNil', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibDh6TDdrckpFODVYaUtwT005SnByS20yeFZoNFF1UWJlMXB1TXhmViI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790184301),
('bpvz6IeMVVHdL26hRMsvfJStobrztHSCK7G1alQD', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2Q0NGZQOWF4bU5ob3k1Sk1ud1lpeDFkalEzNlFFS2oySjdRTzN3SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790183494),
('bpxuYHo6jveNdpLVI9W37GT60Um4ZcJbk3HLaJhY', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDNTY0xtU2pzMDZoVEtVNkpYa041YkNSRFBlY3h0VFBpWUsxNUtUWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184453),
('bqf7qKGepCKNBU1E0mzFPOgC9tfMpnPszXukVeWv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidlg0TWRBVUVzMGRNUU1mVXI5MVdsbTVlZkVIZm5aaUw5d09ZdzJ4eCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHMvZGlhZ25vc2VzP3BhZ2U9MSZwZXJfcGFnZT0xNSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187784),
('btsENbKrxKsmRwqcNT40zgVdA2zwkKN8HLU52qEy', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjRtYlZDdkhaVXd5aUZFQXJ0dzZ5R2NoMGFuQ2Y5dExTMkR1bUUwciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL3Byb2R1Y3RzP3Blcl9wYWdlPTgiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217449),
('BudaZbiJfTGiYdpWLq9BiSl5hmfy0mOpNnCu0sxP', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVk4WmZWb1BQVXVFNk5qdUVKVHNyTFV1YnpXWVRRU3hpeEsyU3Q4NSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184814),
('bV4DFLWOdI7VRvmooNzUcnGdlmfHOmCbMKIgmU13', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieElTUGlmVWxDakd4bU5KTncwenNUSHltMmVjWHd1bHlIN2ZRR0dKaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182354),
('BVf48upLy6RtYRt6E8T5IVswBcqaAEQF3qoWo1lz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzRmTFlFZ0luSXJBcUdpN0tJWkRHeTNaWmNtV3hwZUtUMFhoZktQMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvZW1wbG95ZWVzL3N1bW1hcnkiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188045),
('BX9MoSSCN3rvmER8vfDv22ue9wbq7acR6swlx2BA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUJZaDQ4eGpKZUtxOVd3UGE0RnJWc2lxeEk2TlJ5a1VubmpTNm91bSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187455),
('BZ8McoxklI2rEpLj7ki6qXf4W6aGrKLZhcNVWIPV', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkM2QlQ3Q0VlRDhQME0xQ055ZlR3ODBoSWwyUXh6SWVmVUF3czhTZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790180374),
('bZqZFG9sNq7MH2qTEeomlQG0uiUMR4uTpOsILdG2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmhtRjZhQVJjTUxjQnFBRG5XWXdZSUlkWndxMWV5M3lieGRCVTAwMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYW5hbHl0aWNzL3JldmVudWUvdHJlbmRzP2RheXM9MzAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187159),
('C0cBuw5pJUkoql22vAXGIoFX11xdCzByKE5vZMBV', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWmFmbEtickdtR1NvdGNJakFGV1JrbnJ6TXdhMVprblE5SEFOektsOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2N1c3RvbWVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MTU6ImN1c3RvbWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185478),
('C2StGTfyhQjl5hMTfIVr8nlNty5eFKfXDd3Vt9oZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGFWS2k1Mnp6TU12dGRzZFB1Y0NhSjc1bWFQcjlDRFhKd3ZrZDhmZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181514),
('C4uq9zYVGzg36idikh25X9eyO2drCUqjJa9g6jyB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicXBjVXBOSXJmcGxUYVNEWDhlekFrWHdTdzRvYlRzeUF1RkhvaE92eCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182354),
('c5jjcMqgzds39cfaWbCRwqZXOlAU23mTvI5yAKGm', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMjFNNm93Z09LRHpuUzZXZkNYdTc0U3FDdkg5c2FYYVIxWFpXUnRKMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184574),
('C6e29XbxXJSlaEtOGRchB4Hq9ZWwYrxJsGzXLVXL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibHdhbmZSZU8wS2RwTVRnM1VHMlN1M1VVcG9TamFONFZvU1dITnVKZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188278),
('C7cypMUnRSt1cm1IOyaFTxG4ft6WeU98qMYJWwR9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUUVrbUpSQ0YxcU15a1paMDNzUFg0VnIxc0p3Q05qTkptNGxhYW5CWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvaW50ZXJ2aWV3cz9wYWdlPTEmcGVyX3BhZ2U9MzAiO3M6NToicm91dGUiO3M6MTY6ImludGVydmlld3MuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790188113),
('C9oAgc7YrUyMFmep8cFqNGcMcpPL5PMHvoMJVsCz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ09weWhKY3h2bkFKcFFaQXJJdlpRNUdhN1QzWkJ0c2h5UU9raEdVSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183374),
('ca1w3uqZQ2WF2Z1oeHivMSIo0nFMy552FcF40X5x', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicG5SYUh6Q2JzNUNTQWEydkpDNlJEYk1LdE5BY2hPVjYyS216MzZzTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187232),
('CAEeYpmgqzqIHsDF841UuubvkaMix7TvKAVgkD6f', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid05TdFhnV3hoa1FnOFJsTVExRmVhandsSGFzOGZwRkZmeGtsV0o1aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3JlcG9ydHMvc3VwcGxpZXItc3VtbWFyeSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187949),
('CcjL3Ett6Q6vFJiYhFQRI1E2872G18aI2rJmu4NK', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibEVxNXRUaVdxVXZTVmdPSklld3BrdndWQW5MU0lacEwweEVIV0plSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182834),
('Cf7PDIb5X6aFTbqDbRYDlTKDVvSJf79UYd4ioMEI', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZVAzaXdCY1VFbkRsMk1WbVRlNHJMM1hxOVFYOEM4OWRNeDVxMEFHQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3B1cmNoYXNlLW9yZGVycz9wZXJfcGFnZT0xJnN0YXR1cz1zdWJtaXR0ZWQiO3M6NToicm91dGUiO3M6MjE6InB1cmNoYXNlLW9yZGVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187903),
('CFBgwOWeo76MqIQj4c0tWm5GTcBJpNcBHb4poANb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUd2b2h3dW5IZGlpMFdYOHpEYVYzRGlvVUtxeWlZQUJXSlBCY1BXMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181274),
('cH88ZKCV3b2Yva5WnCp3kxZMpONIF0D5qZiwoqy9', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiblpiRnM2QVBFcmRiWXV3YjdHNmJMZmxGNjEyekM5MXY3TjlEdmg1USI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185282),
('cHv03GDTSyPJ3FkuYFRlgBBPV0sbyHp18JN8sYx2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib0FIM1NsR3NMNEZWdXpROFRoZ2JHMFdsclFUQVhKZ21FdDlneUlMUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvbGVhdmUtYmFsYW5jZXM/eWVhcj0yMDI2IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790188173);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('cIcH0LcpCe2rHTo3ThEJNDe4aqGduKdmCLg4Hk7L', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSUR2RnMweHl5SUNkcE1pbkJKQ0RIU3RxbXB5U2NmSDVXN2dxYURWZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdGVhbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790188008),
('cjhglDLZ9uxwqqVA4CZewCsydqVPGNBXmBQMOGVW', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZG1WUnA1b1hDVkdPeTA2S3hXTlM5V05mcnRlbEoxcG9PZkwyeWFLdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181394),
('cklHcWKedDwi5JpUto63jdEHQ2Ck2RkcrIo3OpDT', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoidzUyUlBRZ1A5SFI1dDJBZWhaRmZiUkVkbzFYMVlxU010MUtYMWNkVCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185429),
('CkRlRZBwjEXOf2JoeiZ9JnSQSFQsn4rz96xAJ9ux', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiejlORm9kbGREczBJWnZDZm5Qb0ZIT0ptSzIwNU80enJxcWpSYldkbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187200),
('cl8zqbpFq9dg5UePfUsUqDePTNbWE6trSETrcaM8', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHc4R1RBblRBZXVDMnBsSEZsaGVGa2tXcmEwMnNLZWRKWkZGMTN0USI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185310),
('cLpYeSWE4FFFOh1JVsxMObXwpkG5R3bg6UTzJOk0', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZlplM21DVnNTb1BzT05LZVk2dG92RDRyRE83WnV0NHlIZEZDcVhpYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180314),
('cnz6U9GIWdUnnCVdXTbSi2IkWch19o8eOxabzher', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUG4yRndNZmVXMURLaHl2RFJ1UnhrSmZrcnEwdlBOTkJXRjM5dGh6cSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vY3JlZGVudGlhbHMvNCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185245),
('CQafcuAV9siioXmcGm4RLTNHQJ3hL466uej6wT3n', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibmd5Snk2NUROYU52V0JHZ3NxalliZVA3cXZMSlh0VUgyYVFrWmxVUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790184365),
('cRxaZuU78dFnsjKn2f4Mz2Llx0KnWowMXjPDe542', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOXJkQVVheVBLTmw3VHkwN21tWEdqOVc2UnM3ajU0NjQ3N1RuODF2TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182270),
('ct0jfLqcEj1mN1sIZDA8zgwwhKLHqQNONUeLKAFo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieTZzcW9LdTZuc21HaDg1em5RQ1VZWTJBWllBeHZxYWU4U2xrVlhFRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187918),
('cTznqZw8LHrxIYauJd0RzPl3mOrAIYVh5ztKeERP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWXhyNkNJajBZSFI4ZlFmYVAzZ2NEOHRTV0hLTkFqVWtRYmdMWWJhbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181154),
('cUubHEl2xixIDHVeEeBZ3TCucCtpvtgN9z9wqeFy', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ0o1dnNhZ0tPRVpsVzV6Y1JXNVVWTXZXd1ZoMkN5aXZhNlBKZGxMciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181634),
('cVVCXkIpBsz2j3fDbMZ0YEukHG5pUJzJuEQXGMv2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiejY1Q2dLcDVROHJtaHFSNkpDTWx1R1dGbDhUZTRIZkpiUElxanFPZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790186873),
('Cy2MQO8w47z6dCKbA0ouRSwai5PcnwDYsCuzKF8z', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiREI5VzhyNzRRbFBReHVTRWFPNVJ5Z0gyZlhqQmZlSUQxWlJTdDNuUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcm9sZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217328),
('CYV5gKlE0YXq08xgTItjnSPEBdn2guMw58DZ3i7L', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNldBOG5RNmZvNXhFbk5oSmdiNXhsa3B1SHh1dWhDOXNWUmRPU2lROSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzL2F2YWlsYWJsZS1kZXJtYXRvbG9naXN0cyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187303),
('Cyx1h3ErDheJXf9xMoXYLCsAtLuR4IUEZW1LQ9c6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOE5PY01VWExDV1N5OWFHQjh3MXRZY3hMSXpjUUhINjVSTGVKT01kRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187708),
('CYxcfEPV78LTEto8auBUfcX6Vy0kZA3lGAdPYzYY', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNzliMUJvY2poS3FDc0VZdWlpRERGMUxvZENmSG1TVzJ2R2RrUm9NQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182551),
('cZBwOX06BRVA6z3V7Cn2PJiUZ2rMp5uz4MY1NjCq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWEpJd3lJQ1l5anF1QTh0Uml5MWxjakpsQlE4R3ZUTWZndURkUEk1UCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217296),
('D0t2dkKcJckMCmvrfXp0nfgp7f0aW5M5FXSsRurk', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXNnQmpWSmRKWldsNnhiYnlhZXhOOTRpRlpGRm1GRWh1d25xbDVCRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182414),
('D4Txo89XBeGxxzVQ0K7JBuVGarmYdFhuuDyh4ce1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNVZYS0M1TkREZ1VGWUl4QjlRQ3p2Q1JNbExJa2VQZmk5bm5odFRiVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217056),
('dB5rbH6XtZS6BOOhXn5iNjpGE5dVvgsVW5aZm1xK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib0ZLcnZ6U3AxRUhrZTEwd1prOFJmcVZxSXZ1YmxHR1I5eFBCdTg2aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185435),
('DdYrI92x5JVKjuI2hNB7Dd9i8SidpAg9csB3aEym', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzJEdUFwR3dFRUxDa3ZDQ0VwRHBjbXFiQ1BRZEkxYzVhSExBT1FDciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183192),
('DemNXLhz130h5EolrVumZLD6KWul0eljFCH0ibkL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQlN5TUxjVHVRbmpONDQyZE14NktyeUY4WlF4SjVhbUFLQUJPdVZ1QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187350),
('Df2Vqaakxw32EnQrF9QekDi11YEp9khHwOclBEi6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSUV4RnhoblJmbFg1MWlxVnFUZjRBZ0lFb2ZQYUYyY0p6cVV0aE5VeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187738),
('DIhp0U29dA40l1P57hZUn0VTAogRyFoK2nGEG9Hi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSURPTWhNNDBxSWtLQk9kTUVET2dCa0RJVGNSWkl0SXA4RzVjRWtVTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182474),
('DK7ayVZ7Ull0QKuVqczsyvCgXlz8oFqrlifrEenx', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYU0zODZVOTBwQ1hiRzRNWXFnREN2T0ZFU2U1TEo4cTVldk0zOEE1VSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vY3JlZGVudGlhbHMvNCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185250),
('DKP6jIza2khFwD3EJgfGTHOZdTxqhzreK4ECSaox', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUllkbG16QU1CckVXZVZvODRoQXkzNnNVM1hZSXFlTGFTRkxlY01KRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183578),
('dORLu5Lq1TUj5YOQAepcsLIGrhiNnm4GqIWr6fJP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3MyRGFsOUNWdDl6ZHo5Vzgxc0FMU3NKMHlxcnA2SmpscUlQNHZwdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182054),
('DPluhxwja8uswubxxGrvM7THYjcUgvIYS0MDmv8i', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVW90dm5oTExxUld4MXFsTHgxaG90RGFIWExXZkNmUEhjV3hTaEV4aCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187022),
('DQiQrcFPittrsiDuxQcYDi9pTdCiFnM2Cw2P0uFR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM1JtY1M2RDlsOVNBaGlJcmExQXlVcVJBMWZRZ2VwWjQyM09kVlFuSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180854),
('DqP0ZRRZ1nBI9ReDilcJPVXnixPHjsDHCkWihVQR', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibTJSaUt1Y2x1dmF0aXdFNzFpbjRXSzBmNmY5YVM1MjNvdGZ0QWsxMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187380),
('DqWoZHMKYVJSREywIob2FktgrxED8WZDnTuwczS7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFkxQXdMZHBlNXBmdTE5NE9rWWZ5YXVjV3JFNkNCTlNHaWVPV2o5MCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvc2FsYXJ5LWNvbXBvbmVudHM/cGVyX3BhZ2U9MTAwIjtzOjU6InJvdXRlIjtzOjIzOiJzYWxhcnktY29tcG9uZW50cy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188046),
('DTnvBmj3gfZxCu2o36VN5hvaDKkNqnYLqTmzzOuq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNXdIaFlTM2xyUzU5NDRQTnhPdW5WMU9FWUNIRExiQXZSclM0dzRNOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181694),
('DVlbtV7xsJcAUU0NZVuWTbxdx47yx7KgK6xIwWwF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWXBqODRpMjVsb2FsanRLUXNqNXBBT3BYVTJ3WmIwRXhCQzdDOEJ4VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2N1c3RvbWVycz9wZXJfcGFnZT0xMDAiO3M6NToicm91dGUiO3M6MTU6ImN1c3RvbWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187878),
('DvZ1p5yAZXN7umYrBD8UN0pVdcTcV4TNKWgt66Mh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUDZ0em1XZTZNMVk1SzVWREl0NGZqcHJpVjdhZTlEam9FOXQ5Q3N6aCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217326),
('dWTZbE3os0gofaAjWlnRzBxMOfxZqisYOn0H4e8k', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVl0enhIeU0zbEQ4djdlZndXREJhU0xyMzRvNWFyMWo5S3dJOWRlMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184333),
('Dzbqezr3meSFmrOuejg4gHTDfgNbjbWdMSmPodm9', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGRpdlNZUTdWaUNmYjVNNGZUcGc2VTI4ZDBLSnBkMUhpd0gxV3hrcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183578),
('e4cN0L1j1RCHyFJ8g4ENnRnVfn3D5nLmBqLMhouy', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidElwMTRrVzl5UU45R3FJSWdqSUhoV253U0dDdGE0YzUzN3QwZm1MNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185495),
('ea73saldavRf8Idbf4240Iv22L8kt1oP4NyNoHR6', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZHJkWkd3QWtjR1Bjdk9QTXJlaWsydTBvTTE2Q05EbVZJU2xNMWszNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184575),
('eALRwALbsTQXMSF5tRwHY27GozESDsEEkTIou4mo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkhBQm5zdDMyS2dkRElxS3FtMDdpNllJbVZ4WFduRlZJdUJtOHp5SyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181874),
('EBnDEyD7cCxHe2J4f538MRYaxJnLk37qMcb6F5Fz', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3hyVk5TZFo0cHg0RVZNUlpHQUNQc1FobTFRWnplcWpxaVppRWhRcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185265),
('EdUayaJTJfCOBeYdVHeb9zeAFbHvd6ETXcsJnGFa', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicVdYYVBHaXV2MWs3S2FHbWt2SVExQnJBeURDUWlKdHp6a3pid0xaeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790216820),
('EEcJdfvMYryZsNNJevaWPclqKFeYLbpJyE8nhJPf', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY1hlN2pzQjRBcE1aY0ZsV2ppWTQ2cm92aUZFb2ZEREZpWlJwVGxiYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184875),
('EeqTiZQSQfYrG82jKMqfpXTUP0qzqldA6KbZydkt', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2IyN2lkUXFHdDZoTUNXdUtlUUxTaTJyc2pLbXR1TDY5Rjc4OWxZcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185420),
('EgBrAgR1x0lxtw7cjTyBJUXDFy4vlm7CgMbRAhjo', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWZKQklBT1Y4WWd5d3ZodkFMTzVhclU0T1JQR0p5bzFiSWZTaGl2diI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790180494),
('eh5THwseNA91n2RfQJ11OfAJVBQVDjoVImldqWdh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNnZjeEF3TmlvVW5ZbVJxcXJhbVduYzgwb1BadWVLR0xpdlRITWZRMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JlZGVudGlhbHMvc3RhdHVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187800),
('EHSvbD2Ykc9rvntv0LrioEjqOR7uo4WTizVykjft', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTTRseUM4blFpWlpkSW05MHpabjNoUFBkTTBxZFpCbWVJRjhheEU0QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183608),
('EHt5koJpa5fR6RWvmze3qLxtox6mgZtzuSJPXR5i', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3pKcERjZWVZRk9IaHpTMEdFdEVGcXEzZmtOQ3h3NzI1aTY3d3J0RSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187491),
('EhydwsrXi8itI3Hsx1Yk3TNBlFRfNshgVBRm4sNj', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVTBmTTRWOWIyRHhsb2l1bUx3SHltM3Y3OUFIQ1JXS2xlVUMybjBEcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181094),
('EiB5FYptUUJKfE0APsREpbPC8yyPCfiBHRAS5Apn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia095elVKYkNUbnhIc09kcHgzM01oYUgwR0Z2d3ZVVEFhUjEzQm1BeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzP3N0YXR1cz1kZWNsaW5lZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187472),
('EMITKm5e8HEMOaryEQQqpcyj0qo0baDIkevlla2L', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidjg3bjZzdHVvdkRudGJJdE1PSUZZUFE4QzRlblBUcFZtRDRSWFJkYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181334),
('EMThiqbLBoHTvonrGQhEa1MFfBUDYRMUZQkTU9AZ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3d1bTYzYjU1TlNmdXZ6V3Y3SjFmU3BhY1JXR0Y2U1hIcnlMVXNmUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217425),
('enjqO3yzS5gv8KynW3q0Fda41UW8UaVUbzeon0NI', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRTdhODdEbFE3VEU3VEJycjl4OWs2eUlGeEZOYVk3RTZWUzU3SmVmYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184574),
('Eo5jQ6XOdZZBsEMrETGPlKvKw89Jgl7XJWDFTgtV', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWFlRkRxT3ozT2JndWViWGhSclFCTWZLN2VYaEJqdTZUZkpHUzh2aSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187290),
('EO6NikHSmHWrjIWgG99Ve4vMqA7bAUvwyEaTsT2S', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlYwaXhhRm1xQ0RiMWNyTEx0R3lIV3gyb2FFR3hvSlZTM2twc3Z2SyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaW52aXRhdGlvbnMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217325),
('EOVc8eQvnpMsoZqTOg0A4MCjrF2gqKhHaSZkRxhx', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibFBSZWNxbnFac2U0cFVKcXhabjI2OWdkbmtXZUlrZG5LY2t3NVlKNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184755),
('EPlrk2dYzYweHNMtEEM2nFrtdHSLPGPDLiobGXtA', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicWR2Zk51RUxrMFdjQWxCbVhUTHJSbWZxaGdac2lva0VJRktYWnU3WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184813),
('ESgfDmxtDGXX3PNWrUI1ICYGJkWb1nATm802uqL8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibmtQSFlvYWx5b3JmSkFBSHRFMkRXRncxNVRIbE94cEJzUmJENXZ6ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187140),
('ESTY3Em5ni5ulmhpJ6RDvAlgDVdXrPmr34M0C17H', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNm1GQkZhOXg4UU15MHUwaDVZcG5ibTBDa1hDZWRXZDBaTkxqeVNoWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181934),
('esUxngtBE4372dak94tQDRMELWR7azmyYIuCyied', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2RheTNEOEpkYUt4QnFzZEFQNmdIQ1ZhRGFlQkVldjBjdGtodkxOciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183613),
('esUXXh6U3jgO4NBvuepsc1cua4vrnCJTnlNl476K', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiazMyZzVBUHZNYmdvaFRIdk9OMmxyb0huTWpkYXI3MUh3UEFCR0VYSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184210),
('eTHbNW9hW7h85yy9UPtjRf0y0s3nWxZQkGtyynrU', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOWpmNTM3ZnVhY1NiYWkzV2VDRGUxbTRlaGNHZ1RJcFB2c1NkQ1ZzdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185084),
('EvA4FbS0u2ySxVfSVcpGQ9x2xNenoTZfVjnnXXc3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicG9nYnhFUVpIb29HNzlmNEVrWjlJZ2RIbXlFbHRLejg3MVVQZWVDcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGVyX3BhZ2U9MjAwIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187932),
('EVNfMqkbOXk0apxdO01imcyO49TnqeglxwoOGf46', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidldvNTJ5aEVHbWhYaWVpNndCR3dIQkpJdUtPSkNCRW1sM3phSGlMNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184754),
('ews7eLGblHDVqiRUj7L9GKMn86cakEjZtemTkE4i', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQTlRd0hacTMyQTRIcmtVS3o0T0Z4aUE2U1lQcFFQS2FlWm5sTUFJRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184784),
('EWzpZ0KBwg1yaD6nlx3klk38m1p5G8uUzoLmeY8C', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXdlSzl0cmRlc1c0UHFmakkzOXNTNHRHYTU5QkY2SnkwY1p2SnBaMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187237),
('f0exHcmXc8VUoHNPguYvyHgapkADsIgnDcGVqKkQ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0ZTS042bWoyQTVLRmhRSldwd3gyaHZ0UTBlbFpId1F2TWIxZVZKUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790180974),
('F1PcBA2IMCBu1V5wzJQAGPbyzwkppEloeFPssItr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWWpETXJxVVk2bWlWRWRGTjhmaVNCRGhZNlA0QjNNZGxsSnBSZXNDMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvcG9zaXRpb25zP3BhZ2U9MSZwZXJfcGFnZT0xNSI7czo1OiJyb3V0ZSI7czoxNToicG9zaXRpb25zLmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790188072),
('f2PRwaPuAwH3mZkCbAX3snRxCtj1xH2fF7lRq6A4', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWEQzajNZT05hU05kRXlVWUxoNlpNQ1RnZlFEMHpSNFFDem1xNVlITiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL3RhZ3MiO3M6NToicm91dGUiO3M6MTA6InRhZ3MuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790184193),
('F38CsxMsGPu5IgDXu6xWd15sST1gygyPGgb8BKqo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMTUxUWdLOEdVcXhPa2dQTHViUmdtYXg4MElXWkZCdFQ3djN5NFhMaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187233),
('fbH4eLTD1nwgdBT4rOj9GgOZNTznmnqfBi3MtVnQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZ0JRbUxMano2UDVtT2xyTXBDN093QVhQM2RNbGttOEpiV2lLUEJBRiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187286),
('FbZRj0jWAObIDowv23nbSel6KkR7JtvfLSkVYZ8P', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWGJWNGZaUFVWUklWUDJHRXpDSjNNekl3aklwcUE2MWhkeHljYjZvRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvd29yay1zY2hlZHVsZXM/cGVyX3BhZ2U9MTAwIjtzOjU6InJvdXRlIjtzOjIwOiJ3b3JrLXNjaGVkdWxlcy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217267),
('fD9LWWVebO8pVAltXbMklDAdTVlboH97CjQ9I2Us', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGdNS0piRGpCSHp1Q1RaekF0MUQ0aEdQV2E4dGlPQW5QSGM5dDh2aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdGVhbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790188211),
('fDokUB7ODLU4tx1EsjQQ9yUSpBNuKthz4pvLs3M3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3lDaVBnNUU2RzhCMFJMT1NyM1pVTDI3WndRb0Qzajd4YmNHNFprdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGVyX3BhZ2U9MTAwIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187902),
('FEch7HNMbO6qN0m4QBzYmhItUPbDnT1f7TJV6fSw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWFlNQ2JPZDdtNXB0QXJNOTZPWWJFR0RTWUFmY3BtbFlwSkR2bk1ocCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185435),
('FfWx20aCK71t6ueevwuhBHeRCxj3M2GFiPywVxhE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGt6b21nVWRkNE9xQmJvMnpyRGgwZFlicXA4d3BSQm1CRDNqcWhsTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180674),
('FGeOtEmyOIXW0MMsqquoD1qObx4InrSxTkUTiXoj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUszam1RR0VCQTNxdGpBOUUxSlU3UTFLQk1Kd0FhY0ZyTk10cjVYWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187410),
('fIdFPMPVFW2xTCDIiuCk3HHm45rLCdvWE9RNpWTF', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVdUdzNTbE14d29qUzdTdndoV2ZTWW5xQUlJOTVEZFRJb1ZvZnNiWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217425),
('fJF1oCuDMbC5iyXNCbxWJJCkZGVRufQbrJa7QXgh', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS29RZTNYNTNTeUZtdENFRXg5QUo4Y3R0NWVtM0toWWU1VUFuZ3loQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183374),
('fMAGwDaJ1VaVmC683kB26oprGcuAtQpqjDCUf6Rb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0Q2M2oyQ1E2d0Z0ekdNRUNBQnVERVl5dWwyTGl5d1h4bzRDR1MzdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180974),
('fmcG7EQM53MDYX8yEs8Vei5VOm7mtE51r2Y8UIVF', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU09RanloVGkyQ2lITkQ0dEdhVVdzWmZBSFNpa2pkZkZTbE1VSzRzTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vY3JlZGVudGlhbHM/cGVyX3BhZ2U9MSZzdGF0dXM9cGVuZGluZyUyQ3VuZGVyX3JldmlldyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185235),
('FmGihuUwT0jYgLqg11K4Vqp4GRbWV6dEBscf83Xt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHhCTVFKMFpXQjlLZW42Z0xaM0ZuNkxIRDRpU0NXdXJBcm5EREJCQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187243),
('fMKEMrmOVDsi1MC9OjtjHUDieOYDlpBSWwaAzDA3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVjJ2ZmFMcEZCSmZuRmR0cTdVNDhGRFY4QUp4eUlPUjRnTEM1aEtjOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzL2F2YWlsYWJsZS1kZXJtYXRvbG9naXN0cyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187797),
('FnIds56xqA11w5e3o8VM8Vu8PiQVrtxQis5zJ6BK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiTjM5aHgxQkdvSGd2eGtQSDc1UTFvWUhYdTZSQW1zaEpaUW9oYk05dyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187491),
('fO2ec8uUF7XTmZIo63fypXuPlhWIuUoviu1nZpz8', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOXR1RXV4SlFLNnlyM0JvZVpjY1VvdFc1clZQeTA5VTF1OG50bm1OYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184515),
('Frja1VIcd32FaV4PtZ5o2hzwmkUEUQpUUucxxrka', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzZyV2FrczdNWWtCSFBXdW9vRGhtanRKd25YOW5kd252ZHBERXhSUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvcG9zaXRpb25zP3Blcl9wYWdlPTEwMCI7czo1OiJyb3V0ZSI7czoxNToicG9zaXRpb25zLmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790217266),
('FSkVoYyicHIint4KDQDhhaF8T79oztGQhpHw3yrd', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUTQ1Q2hObUJDd1BMa1ltaHR0UGZQYkY4QzZmSU5MVmNpeXhGamdpayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187768),
('fTjxKRNq1Elw3b6XE0IBRDIZYFxUBkNPVgXK3Px6', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRDJCaUxMbm9EcHpQVjhLOU1oalZaVWJsUEg5d2xQa2pTZHJHaTJCbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187176),
('fUxetdBj37ZMVfv9TpL8bHTXjOLfQTgGqF32dnkk', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidFlCNDVpclpONks4aDJjT2lGNzZoeXVxSXpMMXZwMTNVWDlld3YwViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182174),
('fVlQKIjQ6CLeW5Px0ZESqmXxe3tLqFBDKTZUhH8L', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZlh0cW5SclJZNGFOZGFGUzdKYjhYQWpWbDdrcEJldkFZRUtzdURSTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183252),
('FxCpggLB7Q9of0LhJ5EWD4IhpVFBfT0xB2YZOuAN', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0FMelB3RXBuZVN4a1dNUG1RN3N1YndmS2hWTFZJNU9lbUpRN1U4NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHMvZGlhZ25vc2VzP3BhZ2U9MSZwZXJfcGFnZT0xNSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187190),
('fXRiCoJ36InOFOUAPqt2nbHrK60YxWwvMYR1BakD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmp3VWVQSkIwc3A3dXRGS2VvMjRHUERKdG9VaHlZeUIyUUdNWXF4ZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvYXR0ZW5kYW5jZT9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188130),
('FZ3alPj50gu55Giz8Sf46S4mL8PbHihJPLw2ruio', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN1lKVlVESTlHdGIyNW83ZExSY1RUalRKeHVSMWluYUh6THpkcWpueCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185053),
('FZItFI2G0jY4MDCkDhCaSM3hQFiQ5uBrSFtlE3K3', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidEdEeHhCbmdWTVppWVVwS3lhaVdqQVFUeTh0RkxyQ0Q2NllyYWRreSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vY3JlZGVudGlhbHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185248),
('FZlf4sSKHeEm6hVtDxdtXTiTvMc83K9AZiChagNK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiam5BV2pOTUtFWVR4aUhOU0NZU2RTVzZXc0x5dW0wU21qSWFMdXo1SCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183673),
('g0uNt0YFXAV9zKUWVxXy1Fn0KZgqFokjndRFYPs2', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVll4aTVUQnUxZUFKTGpaUm1Edml1RzBxSmFuS3R0V0txRk95MEh5NiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL3RhZ3MiO3M6NToicm91dGUiO3M6MTA6InRhZ3MuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790184196),
('g5crSulfa8M74Zoz7OgLVf9sSLzynf1eVCuz4ZDJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOHp1aVE1MGFKcGJLcHl0c3o1NFRidVJvNXQxTU81anZEYXR2RXJ3NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185525),
('G5UdJVQyzM6SPjeqnqfzaJR411vMQipvRBdcgTfL', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOTN5RXFqSnFPYjA5UlR5SlM4ZUxUYk55UDh0N0E1VUtFNGp3VXpBVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184241),
('g7pYLeLReY0yBkrl2FXlLLzyFRgXBECHIENTAx5c', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1NzN0haM1BUUEYzSzFzRnh3eHdSRG9kVW5VUllWVXpyQ21IRERiNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzL2F2YWlsYWJsZS1kZXJtYXRvbG9naXN0cyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790182210),
('gakuh7QSd7JcuxTChVeWevgavojoMMRO0aBksZrI', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNWl0OWtwaEhLbmRHSDVRTFNGVEFTVHBzaDdoRkdlekZNUWY4N0tKdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184544),
('GBMFTAoXNxElN5p3QIPkwCNL4YEkrkWZhZ4T1ypn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM1Z1RjVUVjgyWVhRU04zd2VsWnFwWExLQ0NLVURjdHhXclVCOGdlOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182825),
('GDXKVMZLXp2lgLJX3YZCijPJ3qMUclgKBIuOk9K3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSElFRkdncUt4S2o1UDVESjFzRXdzcERPdTE5QVJRMjZFRnI4eXVmdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183253);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('gDz0h3Gozrxv6W3WkVLQHce1u87Um3vjyHfJXe5b', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZGFYVU5zajZvaUVwNWJJT3QwSHRrVDVmSjV5alc5VGtwMlp6bXNraSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181994),
('Gepj6eEYCzt3RYHthD847dahsRHXjW0BblOfTcFr', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjJySDFIMlNCUmpSaUR6NXJHZ0o3dlBuRmd6dUtWUmk4VWpTU25aQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181154),
('gfN6ydbreUs3HR2rckQySghP9F10J6sAMl7zjyCm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWldYQkt0YmoyajdoTTZ0SnRNNkcwVXRCNm9QVFQ4UDhuYzMxTnJCUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187233),
('gHadwvsBoQzStD9zhemtHKZ1fQbsCPSay93VEkfL', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUtteDBUSzFqMjdzMW1VTm1vRTVEOFN3ZlZNYkJxcEFFQ2Rwd1I1QSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181514),
('gHmbCebo6Ue9qhftigrToYDyaiMmRhmetCG8buS9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOWFjRnQyelNUbEZuQVNXck1zc3dRWXZ1OFJyZkoyQ05yM24yeWE1ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217057),
('giEcJvx5tuGL3YnY0yrn9XbJPJlu2b33vA8E3WSH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoickVveDJBSHNJYVRyclZHa1JiV2dpelp4YXlDMmRMWUc5MFRUZUcxcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181754),
('GiSfy62jjPTQQgyXCQNT5EuHxQqbYMuZznvhsmaR', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0NxdWlBcUhvelROR3lMYk9EODJYVGpqTmJKNW80WGRxVkpScllkYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187056),
('GjKh5Vl7MbibeeWfRc2gMYh6oXIs7HaTL8U75qxq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVNlSm10RUEyYVREVzdiemZmcndQMnUzUVAwdWVIUEdRaDBVaU9kYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181814),
('GmGIsTLGOKxDEIAik0W08fAuhH2hlYP8FdQdCfYP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicm5hWlBGRER1UEhock9ZSEh2aW9NeGNCT1JxT1k4QjRYRURoZ05hYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181034),
('GmLjiSJDBJR23h97dtbjumc7JVooQiV7OsYizFqd', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVkJHQXluUFNYbk5iWFVyTEltck5PTzJFcjJnSGliYm9VY3E4ekdSRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187918),
('gMmz5H4VGGIhOTLaalKc4BHZouOHhme0OdBzmUmO', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHJFakR6c0NCSzBWd2FEa0p6YUQwalpGQ0ljUHZTa0RjQVNGd2VmZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183638),
('GoQF9aK7avueZ43QXpAIc30jT7MDDQqlj66XoLGe', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicVBJblFJa2VsaHltWm95ODdNN2QwNzBySlhSUFh4NGd6eWZ1cm9wQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184605),
('gqPPtVbmiDLuJTDoc2xradRN8SJXjW1QNc9Lz96r', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzlTQkhWejU2YUhtT090YThBZEZ3RmtqWVRIOE0wbVpiUUZVVEQ3cCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188309),
('gRp5LmHXZUENkkt3jE5QbWfOxgETd8mWG4QZOOwc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZkU5WEFXV2dDTFU2dTBxS3RDTEhUNmt5M1h4RlV1cW9Zc2tFS2MyMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180434),
('Gs33rwpP0uYPdrOL6wT6X8qvFMaE7EMgURuJVfAQ', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXdyWXFTVk50dlA2NmExZWF3cXh1UGRVcmNFUUVWalBlY3RFUDRuOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184964),
('gSYSkNUOhD4iwvaVjomkdsKLiykwFNWIaIOyz3CI', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0ZBUlFBUXUyWEFncHRqMW5uMkVBMmRaSW81RVRKVFFjdzltRXoySCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184933),
('gtlwADK9iNuiClEgX4Gf8HFPJtqlQUYymEXpIyd1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQlF3Mm1BaUZScE5xMDhEemw3NTlIRzR0TTJYaWxrUXIzR3RlZXFwdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183434),
('gTPqcWnKjFnFBBi6JyRQh9tXlgm5kJ8avtAKn6Fv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidkp5NXZjYUJpTXdZSVRtTXFVYmNJNWNyV0l3S1k1Mjh3TEFsRVRtNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187201),
('GUqleFq45Q1ZpAqTdSTFFf3uOU35wBGxMTJx83Wo', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVm91S2ZXMGRUZ3JyQlJ3dXJFMlpHUU96enM3MWl0M1N6WjdnQXVZciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JlZGVudGlhbHMvc3RhdHVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185298),
('gUTrI4FHBhrJtIn49dGridfvYBaEB5ZkOkbtUaDr', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmh6UmN1VnZwdmhrRWthQXJBakhTR2I2dlhJN3B1dlZDZFpLYXZtQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187146),
('GwMsaLQtDpnd2MZeo95r7Kuw6Ui1qSW6TZyCQAMv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWZBMGw3enJSZHgyb21SWU1ZT2xMcDNRWHdmaWlkZ2JqUDdnR0FGSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180614),
('gWXFEfhf2dis55Zau4wGLppjvB4f2rAvjPkBLVS7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZFhBelFiUjEyTTVjeUtxWThIRmR6N0liejBOcHF6OExXNFZaY0t4ZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182414),
('gWZn26ncLqPMXbkNN4Enwx2GkzFtUCd5KAmXDDB6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOWRtZnF3anJLaUpJSm1sR3lmd0NwbGQ4UFNXWmRCN0MxcTJ3OUtnYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790216876),
('Gzxg0MDpWDkLMYLofMVNUmLhPhSftr4IgZF8UWtk', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0lpNnVIQW5XT3NvWk5IT0tlQVAxTTNCVWpVNW1MWVFsOWV2Q0tPRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185234),
('H1ywmfN7e4XfdIDcxrFn9Gqe829rO1Rd0aA5Orxf', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM01jY24xWll3VkJnUVZ0SFhkbGhhblpDeEdWdVNoVFFSNDRxMXhiSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180914),
('h3EgAID02tZ8Xnxe88JdfVBW74zdg8Dsfr8RcyV3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3RBZVFVSmxqOU5CbmRSaGl2VktKSmw3aHRxRmtveUJjZmtYUGZXcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181634),
('hBbXDfTiwSZamS80qG5zwO6noN5bgaqhrwmraHLv', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3gzMkVFelZaVWJkdXFjbEc0S2JWTmxMVkpXUk45b2E2RE5rMzI5QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184724),
('HC1RcLgxzuJPb8o7lFMkmekVgkSJztcXm93CozMu', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUhpMzUyUE1OV3BTbGNtQ3liOVJSUHRTbHY2dk9ubHZqUk0xZDd6eSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185339),
('HCaV45Mu1og0dgiPg5YdRXdw2EEillaNWdGRy8SR', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT20wZXV3dWIyc3JyaFBZYWZQdGdzQjZsMnlKS3BpRzVaQ2dBa0xsdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vdGVuYW50cz9wYWdlPTEmcGVyX3BhZ2U9MTUmc2VhcmNoPSZ3aXRoX2NvdW50cz10cnVlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185227),
('hDJ3X3oIgPw4RYshVQhf7qVIEYZjUYb3qw8D44mN', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSXpobkJMQkV0TnVTaG9WcHk2dVlWeTB2Z1lwaGpRNHpaYzJBWW4zNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182190),
('hdKn6QabV8fQCzwwHJD3VwyQKSpam6rqpHo7d94f', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieEJOWG5sMXBuR1k3WlpmWHBZTnhXN09sbk1ZTmFKYnl0YkF1TTZJQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184425),
('hF0j5kI1ZC4l21AhetRAvwnOoD7vysXpfOUyhbaC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXBGcHl1U21LUEtzTUtuNzF2M2xFZDFaMGpDaXpnd2xWYWFMRzc3WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187241),
('hF3yhWD4R16wmQdw5BGKPMj2uuZ0MxeoRbl7Ww6X', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMklUOGNROG41NUJVanR0eXFqeXlqbkQxRUtYeHV6TkNNaWY2Q1Z3VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184454),
('HGbthtVcPQuSsBlvl2tEhbf1WCUrNUiNqVskmjfM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMFFvd3BkR2lQQ3JqWFZ3QlNhZEpOSkZvMUd4dmpVZ0RvRmQyWE1FbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvbGVhdmUtdHlwZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9MTAwIjtzOjU6InJvdXRlIjtzOjE3OiJsZWF2ZS10eXBlcy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188132),
('HiGAotUEt1gt6TjzSymc95zzfDW0Hu4RP1Yw47qm', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidFFydTZ0bmRhcXo2VlMzS3dCeG5weWU3MDBST0w5dXFKUHExZDhlcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790180614),
('Hk573GW36otTe0oH2qnfi305gOfo13nswLpvyFWM', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN1hlWEdDMTNoRUx4RWVFczV6cDkyRWpnTkNWeEI4c3VsTUdab2d3SSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790183134),
('HlLRhZ7IbSrGA6QJHZcBcDO0hkkCrNvEGqV7LpCt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0hMYjloeGowaUFJcFVOc3dNc0pVQ1FnNExEbklSWFo3ZjREQkJBTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Nzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcz9jaXR5PSZpc19hY3RpdmU9JnBhZ2U9MSZwZXJfcGFnZT0xNSZzZWFyY2g9IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187758),
('HLt2QGRwYM83jBFnWhRRiemZlXWbTkjBV34NqNsb', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiemFuVEJZVGFPVnM2SFBpeDBldzJEb29KQVZkQnJnbHkwV1JWSXNxUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180734),
('HOHc9fkZL9E1HH9dDeu7to88sTGSGjpPzu2oWeUm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZ2lxVnlIV1I0TDFTZ01nVGlGWjBOZU5MSGpCMmF5SVJRc0hENW5waCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790217394),
('hotVyD2w6VGVBMPFYOw8tc3u7y2KfzlNp3WAE3YE', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidVl5cHoyRzBldVpnNjJQNkp5VFp5TU1MV3hlVVE1aFEyYklPUnFHeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185054),
('HpZpNzgn9IXZaPeAbRLpSjw1a7VdrZhzJ5wQetBf', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUU03TjNhMndyQlM1ckEzbXlIaGN4VnpVQzlGWGlvemNhc0x5MXNSSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187425),
('hrcsRGntSjX4hWeURbRqwlhVv6qNnT6G1MCMONXv', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia0lEWkRlaXFnT2Z0clpNRDJkeEFDRjN3dkUxdGh4bmw4MjJDeXZXRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187334),
('HruWgQBtotKia1b9qcr5vmapKeDFItGtEQsVRZdS', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidGs3dGQxbXVLMFowckM0YzVZZGpuVnNmRm9CTUFFNUNWSWg0c3k3ZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183013),
('HuOON9xxYKbnDKqjdaGZDZivP2Ohma48oMHJi7EZ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTHlpZ3JCM2FMMzdYYWJ4N0xtQlA5NVlsdEVmTjRIT01sRUtIbVBEYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181214),
('HYmRwdXWmKNe1YWdnYjtqgImIOPjUcw3F8GRQQ7O', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVDdzNGUzZnJxU3o2dHR0T0N3UkxEUHJXQTVPeTZqRDN0aXpydEZvayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180614),
('hYzsrgYEu0xQ7tSfUIAbncSXl5KZHKecr9TcRcQh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiazlOR2tiTFF6dXNXRmJQVjUzbWhxWWtsenQ2VmhQdXVCY3k2VGxYRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187545),
('I4hWmbSST8KeRAQF5cf5yYqliLjjDeU4zmum2cmK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVpScjN1N094NDU2UUtsRDBZZjhxc1NXdVlsdzdjaXhEU1RheDViNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181994),
('I67mKoORPBw3BA3HrTORDGhdeUOfRjSWT8Ya6nv4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0E4cWJFdTk5ZE8wbDFXOU9PWjU0ZlF2STY3YlZiTEZqWjUyMjh0SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL3RhZ3MiO3M6NToicm91dGUiO3M6MTA6InRhZ3MuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185478),
('I9JX5vZRdVb2z8cieyyNn1NKdgO4TuSWTLl78JAM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlZhYmhkQlhrWVF5T0lzV2M1STR5ZzZQOUQ0VjZWbEtaUndjY0ZDTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217237),
('iAfBffDna9evjRnJFTQhO0ODzrxhqneZP4Wt1bHD', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2lkOTd5VFZhT2s3eWE4T2RYV2hrQ2E3dXhJaU5FSTB3OElYdjF4eCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184273),
('iEmxAe1JS1WquvFWQ07bYicTBcvkjNm21NeFNlq1', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRFhHakx4YXNUemNmakVzV2hNelFxb2s0eVJYd254UllzVlNtNFhPZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184300),
('IfC6aXvPSAUNs88F4341ielzY44awtn3ygnrMlYp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVnRXT1duR29QUlZIQ1F4b0JMNXBkNnlxdHhTbVRGZTFFN3Y2TDZYZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N1cHBsaWVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MTU6InN1cHBsaWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187916),
('ifrfP3iOL3goxRVdVXUxRTtrbyKdj2FqsgR5fARF', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUhrR2drMFBUZWx4bnlqNXJvQTZOMlRmS2luNDBkOGlsRHhqWm1wcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vdGVuYW50cz9wYWdlPTEmcGVyX3BhZ2U9MTUmc2VhcmNoPSZ3aXRoX2NvdW50cz10cnVlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185237),
('igIQx4Y7mqfd2pajyvICyuddkkWQH0RuZYcY8pkz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMk5qZDIzWmM0MngzWXJzdUREcHkwRmhBemVVYWtVeVpqZmxObXp1MiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdGVhbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790217352),
('iIHqU8Bv0LXQoeKUnMbOPFHq0stTEdRoOiYeSeqo', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWExhYndUM0VLaUdQUmRHczVBMDN3bjUyU0VSQ1BFQVJheVpqejcxSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182534),
('iJ6YLxZxnt7pHdAbFNoo2qD80KJZykWereirttkU', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieVcwd0t0MFhuanFQRW1FSmR6NDR1cVBSTlVIbzRkODdxTllROHJUcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182054),
('Ijf239t2UX70Tr45qXM1fvh7KvHi5ztrrudL34oI', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibE1OdGVFekRwS1VCU0diTHd1b3dNRjdtREI4TUNRWmlxQ3oxQlRpMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183532),
('ik69Y59Wh7b50WH1zxNZr5698gDg8CDG716v20eB', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM29hU1NJNnRnZ3R1aHBqendKUXBXaUdFY2RydTVPZ2FFa0hONFBrSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181514),
('ilB4O87080YjNxEN9KdHxQFkbjTtdgy0ieffVuQo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU29NUDBndms4eFYzRkFvU2FYODZzcjJ6Q21HTzFHN2REMVpycXNXTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL3JlcG9ydHMvc2VnbWVudHMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187891),
('immLf2MznHgHgN5KnQcKg0vQhjvxVo5TmTTRoD3t', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoicTg2YzJ5T2RMQ1BHbjdRU2x0T2d2bU1uZ1hQaDgycHZ4cWRCU09LRSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187446),
('IncU4a4BSTqLMbwdgiVnH0Q8P7hPqztcDQSdAfLY', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidmpLMWxZaUZmU2VWWU9jZGVLR25jdHBqM1hEZHRoZldZTkFqbEV1WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182893),
('inz1Ue5ZSRc5LP6VFnDNao3XCgLYgbgMTTChJWzs', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnE2S1VvR2JjWUNBQnFKRWIwSDY1Rlh2Y1ZTdUtYVHhyQ3Q5NFVWYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvbGVhdmUtdHlwZXM/cGVyX3BhZ2U9MTAwIjtzOjU6InJvdXRlIjtzOjE3OiJsZWF2ZS10eXBlcy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188154),
('IoTJYaJMD88UYvizN0ol9ugAeR4v5dWdiApM51iL', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicWpua2hsR3dGcXhseHZnRWF3TUFMY3NCRmFucHh2YVN0RkdWVEhISCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2N1c3RvbWVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MTU6ImN1c3RvbWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184204),
('isBEfcaXXwBgkfIRZNItmd9mzrAMThPQRRutShDe', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidXZBZUdzbHFFajA1MXVIaWpzRmxBZ21BMHpVN01GODdWdTZ5aG9ENiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2N1c3RvbWVycy8xL21lZGljYWwtcmVjb3JkcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185466),
('IvD0ZtEnbDrChjF5ffMjs4wkvhakaB5r3x6hywJA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNW1PcWk4bUhwdk9LRUdmSzByYnRVUjVrd3V6ZGpjM0VjRU5BT2dPcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181334),
('iVH4Harjw0HYRpDxIQH9mWMGZ5ST1pl8co9CNcF0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2Y5VlFOODZ3Yk5xUFA3cVlxTExpUlU0ZFh6S3pWSnlZNndkVzNNZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217267),
('IVKKU20WP2F504pWslb8RGB6hcTUg7uDVCGo5w9U', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXpJck5tNUJ4dVE3Uno3THRRQlZKeUtzWUROMzZqOXBLZGdOMGc2WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183611),
('IWH1dLDgM5APdUF93qLpMtrwLGhPeoRvZ7myMgCe', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTXNxQmFQN1gyUDY5Y21aRzRQSllIcjY0clc2NzR4V1FxaVRPM05hQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183494),
('IxbxwaNxQxF3X4s3Knj8tcqzci7XaXU8F42bWgWO', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidzVHTEVYVlE0c3FUYzhlamlEUWNpSzZldlB5T016R21sUWt2Y2ExVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187027),
('Iy5HhieNQu20HtXvSbwsXi93R9rBsaGhrx94MhiW', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZHZ5OXR6WEhjOTdQUVRrdkhWM1AzRWowa0l0Tm1SeVJPSGhPNVFkaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181094),
('iyAaqBfjM4XETaL1UXDcXhM6bBNkoHZjA8rgTWke', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMUlxdWQ4VXl0d1F1NXlqVFpiS1N6NmM3YzNNS2dVSllycFRQZ0ZabSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184904),
('IyBlXdiWrgs3Y7W8qHHRbwk2kG6vDbyj47RxuuEi', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOUF5SUZzT0YwRzZSdzRNUEZTTTNYUEpsWE1pYTZwcWQzR3RFWTkyWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdGVhbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790183556),
('j1XLWzmAZCsJA1iEQhuaNSdrIvbBZMOgcTI1ueau', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiak50Q2tOOWpEWEt6U1hLbXlpc1Vrb1FEdWRjUkVlajdsdzBjczVDVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182251),
('j3nHRq8knrJO5IVyAQThJJ1uwa2mrNYcGr2AblIP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYmxhUFVlZ2NMOW9OOEkzQ0pSNFhpOTRzRDZoRHFWSGZSWFFLWDFaWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYW5hbHl0aWNzL2NvbnN1bHRhdGlvbnMvZGlzdHJpYnV0aW9uIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187159),
('J3zplt48zaKVJLpAS8oXSZCeYbYUDRUUfDNvMdpM', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMUhocjVSNmtzYVhKbUtPOWVHRWpwSlpIVmE2bFFlckRmemxUbjJleCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182773),
('J71QOIJRrHbOKzfRekqhfP1oQCDgdIOztlbyso2P', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2dJb2xLb2FrQVdEUXBtZkNHTzEwalpxcDloeTVRTGFhODNhSHR6eCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790180674),
('j9kHtBvBEkeYsKViRMEjssrkkL2TJQk2Dmrwkdle', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFpPV2ZhNjZYaUhscFdQS1ZGSFRWZjF3ODU3aDVEcEg4WU5UZ09UdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184664),
('jcEhCiPObprBgI0PGrRRsv8O2YBcjJRzrbCOxWAa', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVHBuemNVeGY5OHUzN255VTRwdVVkeDcwWWVuTkJINTRUNFdEdzFnMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790183254),
('jCq6fllbNVv2xpUfUw8e3gvIbR3C23a44j0LRYxm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTEVIaU9OWHdocDhYNmFweUNoWEFLMEhDQ1RoajNQbG5QdVFJdDZTZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180794),
('JDBN8DfAf4YNriBuLaCuXzPFzTcBm7B1i7PIyAaw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOElRSW5NMEl2VXZ5c3JJUGZhUGpkYTdYbzBsTlY3c0NrSDBsc1VjZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187226),
('jfa1RL0w6mkKlVLg3zHGCRaSH42HuK63uG5niT65', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1ZOV0FOMmV2Y0hobVltSW14aUVyYnpXVG5YOXd0SXRSUk9jNEtaNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217357),
('JgINRphtSnvt1gEC7SEB6cFsc2Mgnz1Wb4q7ecv1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieGtyWVgxNTRMUzB1OUcyWDFRWXZTcVQ5ZGN5RjduUTlrbkM3Uk9tcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvcGF5cm9sbD9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188183),
('Jh5nUV6AjqJpITHm0SpNbiqc3x1QcTsVMTtwmBfr', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWTA5NUtGRTBvR3hGRXNiNGh2OWh6QnlaaWVvVDN5UkIyNGxaZkFxWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180854),
('jHc55n5ejabSdj4l60Gm5G7HyXx6pVnS8yagZQzu', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDFkRk1HQzdNbGlGZ282ZnI2NUxzMDNXeGFTa3hSQ0o1SG9LMFFqeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184242),
('JiDdmNrwQ6lwzSDfGDnCCBz0Bj5RjJUu1xPxw34P', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVEtPdm42QzR4RWtTVTh4cHIxU0VaakZlWG9Sa2JnZDc1NWt5dzF5WSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790184364),
('JIqpbtiEiVug3wS4fZK3o3VTfDyVrZz6M64eFrTE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzZvOUtSdjZYTVZxVXpzNWxKcDJ0c05scEVzcXRabGJoZ1NFYWZJdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvcGF5cm9sbC1jb25maWciO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188196),
('JIZviSmdTLGoqE0j9AWRBRyedct8HLJXOb0b1SDz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOG9wR3pTSHNuMlFDWVIxSE81T1ZOaGQ2dzc4OFNiMVdTNFZseDNLSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187453),
('jJaiVoSdx28zVE4aGwTVQ5teJdcYz6JSedUuKcko', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWpkdXowbjRQcHl0QVMyQ1o3UVNCMnF6VTFvQlRHTGlyMzFDaWExWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188158),
('JJxN5OBxivj5GrVVHvOrGWiAfee1fnXqdvjJQFNS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOTVZbHAzY1g1UDlYcGYxMmFKYWFVOXJYM0pzT2d0aU9aNnZmVG9tayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvbGVhdmVzL2VtcGxveWVlLzEvYmFsYW5jZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188140),
('jmwawyaFzGtpECtHH4nBwSBz9K8R0n56OzhxfiHG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieEdIbEtnYTVyUmh4MnREOG9ORVVlcHdmb1JBUDMxRGs0WTdIZG00MyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790186932),
('JnfmmKvOhQkK3tu6C3uUwFSmoQeneZe83h1yL16U', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibmdxNGZYSHREcUlUT1M5eUdEbVNTeEE0Y2pNNlo2ZFBoczU3MXViYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187211),
('jpazIh2wKo4mjm7HAhc218GYOHA7rgwoz47d90MF', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOE95UFBtYjFidFZzVHZUUWFwWExHZ2ExSjdpTFd6cktCdTliNzJ5RCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187443),
('jPKxJtLn6hgtk2jUGdKaQLZjgGd1M0XJg3QRCAZz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWFlIdDkzUFJaRjZkVEVnU1Z2TldCY3hJMWNTSDJDc1lzZHU5NWVjMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187215),
('jRwoopXUvxgTTuMcTZao5Fj0IYPjjfJhgJjnhb81', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTzhxVVR5MFluelJONEthWVJiS0JhdWdjTjBTV1hnRTFMV3p1eGg5dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185338),
('Jt3Fhh2il2uXTvCHDTWfCRNaglBui3tCQTq28LMZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVNkckFqRU9yd1NpZ2ZSVWNUM3cyOTRYUFB2NVhsVndYcU5hUzVLRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYW5hbHl0aWNzL3N1bW1hcnk/ZGF5cz0zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187158),
('jtHjCkWO6RJ80cEIlxASDgQXcvqNclzOr00HCLOF', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiekRBdXJQN0JPNXkzTHRPYXo3czhJbUJ5S3JoM3BjMFFWR3dsdmN0MyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181574),
('Jv9MxvoBflQVzvfFNnKGEcWq2ADyleCcjgUkM5LM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoialZJaElOTXVsVHpMdzZCdTlycGpZa2RkQ09ZcDk0U1FOR3RmbGNnbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790186902),
('JVA531qiQ0Col1t7sixznPnwLQILC3FE5W8PP16i', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmZ0NzFOa1pZeWF5aTllaGZONU5WRElvWDluSmlkQXhsMElOOWhjViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2NvbnZlcnNhdGlvbnM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790184187),
('jVC4ut5ChYVjKjZrhDjnxZWcArM398t2E7Xf9QtJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWVpa2FjbEVmdk9zc3U4Q1NNaG5hUDJuSzBlU1RzVmh4aXJJcWNQViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdGVhbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790217262),
('JWXj8esrpKymVNkcLvSwNu6oi98SBSHTHGjZplpb', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWExIMU80T3FJTUtHNzNRS3k1ek5TRW1VdFZ5a0ltbmV4TlRJVTNabSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187026),
('jyMYylaRhtgjz3qW7FxEJf5KiVjilEzvSXeWXW18', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2RXbjd2Ym5EZ25ObW83SDBnZnVYT3R3TTJ2OWMzcVNaZ1dNWlVUMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187242),
('JYUfHUMJnBdnMGZB8mS2u4mRxjb2qkQWDfn6YeOg', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidW5QSlFVeXJieHlPMlZtRzhyMW04MVptVHFpcjlFT3lobWlObHhqZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181394);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('k1un1xn7dIEs1hJ0F2sPK4UQeOftzbS3XtJUsS9K', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3FadXM2ZlcwWHVOWWw1YWV4NnVnQXdsVjQ5bmFCNm9tVWJiaG9HViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3B1cmNoYXNlLW9yZGVycz9wZXJfcGFnZT0xJnN0YXR1cz1hcHByb3ZlZCI7czo1OiJyb3V0ZSI7czoyMToicHVyY2hhc2Utb3JkZXJzLmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187903),
('K2bVUoyOI8gccwT5chcjlJggYfn0FuN6Xbc9USPs', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRTFRd0dzelMybmNWUWF2blptZnZGSUdCc2dCcFlOeHpmWWJ1UWRFOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaW52aXRhdGlvbnMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183556),
('K2Hk9nD0YnOYaUrHGihEi04c9X1gU2LWDYKACDdw', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTzBETEE1Q2pXRFc5b1c4Z3Vjdmt4ZkkxZDNmbkJ1ZFZPckxDMmFwcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181754),
('k3zk7fMyfE0lKCFNDE5BZhj4vqub0PHPXTKqUbTH', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiUndIOVJhNktLaGZPeEZHNW1UTGdLa0ozY0pIVE1qY2FFbFFPMk1vdiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187412),
('K4uwB4qLj43Vit0b2pNYOHd709C5xoZCql8iV8mw', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZURUVndFMnpwd3ltUGlBbUVPbjBHdzQzbDM0cVlQTndqM0N1UXlEdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182233),
('k5rDTYMyMp0jInxEoagPz9bmxrZqiMFZujTYmHHm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibERHc0N0ZmFIejJwVzFpNHFIVndQQVRGOHhFVVlTblR5c2Z5STJ5ViI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187778),
('kCbFj8LDivH2RyydLSGupQaCsN2lMHnlAPzLvLTg', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSThGYzY5TEtER0o5WFJIblMzd2tYSk1mQjYwOW82cTFlb0dmUHFCbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182652),
('kDEwm19sA06QaYQUPJRsC0xnEGAiC6wTI2hra9vU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGg0aFBaaXV0NURzVm13UnB5NExXV0RJbDUyaDl6S0tEeW9pMzExWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180914),
('keLhVmmCYAo6rsq7yJRxtbdXHs0WT4LeRKFKmaDN', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQW94a2VnbUNKdHlDQzl6bUZvY29GYlZlNkJkUDlZdFc0RFE1bFZVNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187227),
('kF5MVSdvgUoC70he9xc2P4O8VhqdN81s3hOEpskx', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQlRpUm1YMGVJQ1RjR21nUW9tZGZEZjVZc1VtRkFNVHJUeFZMUmU0TCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790183314),
('KgsrHt6hnfjsFaqK88H5lPfSBVPOh0iujheu56Lo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiejV4T0FSRHN1RmpYSE5iZUkwaUlienFId1l2d3lQWWppN2lGVGtnOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187485),
('kji01nSiHEqrJhbFNjW1jXUhrPY6sCoAbC3XDs1m', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTXQ1TFNsR21nMnBYU0s2bU5TaFFJdzh2Q0xKUHZTSm1ZN2IxMkw5TyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217026),
('KjNA20ts2BT08rddPGjaDCIBRKe3OAqu4Hjz3aVp', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieDdEZzRURVJDaDBsbTZRMUsxOXFrQklFREdCOHNNdjF5SEo2R0tEVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184635),
('kKjIbpxumWKDL1e28Nt5KAFtqWT9i91H8umvg7OU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZkpVQVVkdHd2S1BDSGVxQlhvelg5T29NbnNZRDNVdmJGNExCZUJaUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217117),
('km3pupjwMAYJxZBBYlMfqhWr976R6aUdJWmG92nU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUFub3MwejM5SndhOUFFMWNVR3R2a3MxajhveWRUQ3JQMXFzZzNtQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187207),
('kmgr8LIkr97w8S5HSY9pV2zGeov9gaYpTM4326T1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoienUwUDd4S2piTnRzN0NXVlZLc09xTTNpYndSRlBNZzNzdGtab0pIRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187454),
('kMvgeGserRNl0jNeC7d01YIloJw1UbcdqPmqVxo1', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU09hMkFDM2ljSVBGQWs5b0w3a2dBT1F4VlNMa1ptVkxXelRKczRSdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181034),
('KOgN5W5ACkZjNMx00TNi3FSTUSD3sqCsxpDrjV0L', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaXFndnlPV2hrNVlwaUhZejd1emZEVjVRelJiYmhHNzRQaFFCVkk5NCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182947),
('KP8k6SPHMO7roY3sGxRFRxxGGSfM3EBfY0bjmPPh', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUGxGNnJGZHJLbFJXSkEySjBCS1BsQld3bTBwOWZLdU1LT3RNalV2byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790183074),
('KPxEJFgYiQ7eLqcgdtTbNMxoGh8yCFZAyG2aG1dN', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib3YzN2FzVVBwZkxTa1hHV3JkYkI0M1c5UWo1TVowTXVxaWcxY1AxbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183669),
('KqcV0jQXXwOt5z840YtE8IC8A12hkK0rPYSMBWzq', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVmFYTFgxd1VoY3NqTE5jRmlDcVo3bjRaVlFnNmFJMzEwQlNNaEYwYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184211),
('Kw1FlrRH09wbnuRI9dHMOkNXt0zNvlds5UKfwgkF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmJKTjN2bXJwY3oyZ3JXSkVRMzF2RHpJa2s0UW5wSUxOV1dTbXJJYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaW52aXRhdGlvbnMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188008),
('kwFbK2mfuThMEM06qEVYMOn1M2KKvByGELIwPVVZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicDlKS3F2WDVRSnlzOVZDQW1MRm9SdHNZYmhvZTIxRDcxVnU5ZUVHSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188008),
('kZMrggJxr5EtxClLijGSIVVvLQpSzOv7ISxajPyP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWmdFbFg4UllPaG52bjNYVUg2VXdEZnUzNjJ6dWNrYUVwY3AwMFdOeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvZW1wbG95ZWVzLzEiO3M6NToicm91dGUiO3M6MTQ6ImVtcGxveWVlcy5zaG93Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790217268),
('KznQjhwrMYe6kxfe4gQOtAztUwbKqDwFyOLAu98q', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRUZZRlRuQlhmZVlEcDd3M21mUkUzQ3A1ZnkwWEtCRnBVbXJiaE9RayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182054),
('KzY7F5CUsHi0KyGxEs3GrGRq3HN5sHXDIXPP0AqK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGRiNm8wT2tYZnNGMzdFaEJaQ0F5cmJHbWlZSnpjalYxcUl1UTZXayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790186962),
('L0rZDxcu1Kn4TVu3taugpJ0moCJhqxoVcBvRZ3Y4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibExZbXFaTTZTYnBVTTJTRkprM2lwVTBhdU1wNE80bWN1d3lPcmRTVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217236),
('l2587j2nzpf0ZM9g6B7Fdx9pbGOSeyGv6ERqIBh6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFF0R3lGbDlxMzRVZk9welV5bGlQRHdzNXFWd0RIbkI3R0JhS0swMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187220),
('L4diK38SDDwEMj8yyFFsPJOLfQLs492UAsJ2pH5y', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVDBwSnFrYTNKZU9wcjRlbE9SOXFXbGU4MlJndFdBVlc0YXZZWERTUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180674),
('L5Vnw0WnuunsPdeibTHRCDLqhRfFTIcnoL3m88ua', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQk53bHo3cE5IOHNmeklqdlRDbXNySHlWSFRMWjVtY0U4R1lLN2RkViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2NvbnZlcnNhdGlvbnM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187883),
('L6ALoUiM0nHQnaqfOySWRxLN2ihsyJxNU2vz3Y85', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaDFlVXRZZVBlNnMwQjJ0WTc3cVh5MWRDWHpodFkzN1FuSTFxUjJPOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185174),
('L6Scj0nnyGzIsSzBoO5zcr26mNea3QBGETqYVjdT', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidXBNS0t2VDlJMXgzWFJYeXNCSnZDWERWS2o1ZHhCQktkdjdyUHdOZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vdGVuYW50cy9zdGF0aXN0aWNzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185237),
('L9iPPtQVvIKfd203KE6PY1i0eods6FABWIK8Whb4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSm9RMnByWU4wYXVLd1RwNm1LamU5WUpRVWdMVnNXREI2d0t3a1d1UyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187234),
('l9ZyhdhC7J7aVFTad4ukRbda2V2cqGAU68EgIYYw', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicE43blNUZ2FDUjJkSHVSd3JSTGYzV1IyZFRoMFBXUE83OUZvc1JtWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182894),
('LBPBQafI2E1Fp8g9rPcA40HGP4Irlky3dpgOFpGg', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOEJ5QlhIOXlBWDdmZXRwWGxDWk9HaGJRWEFTa0F1ZDN3RldqUlNXSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184213),
('LcC4roz2gFZ1oNu11VT4K9WOJfJ3dN86UGaO8d3r', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYzNKeEk0SzlCS0d4UTlLaEpHdUNZMkZXbGJZUTBQRHc4UGtsYjRpTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184815),
('LDmbkizWapqrWWh3jZNfQFMCKhtORYlyvbrf01Hm', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVjdGakMyRGtrYnlHZWZSTG5lODJVTlhlTUJtYXdYNmVQbHE2NGZDWSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185288),
('LFAODuXaZWkuHQz9DiRAQYnsKoXNxOoLWgxDN1Nj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMnFTcVA3cUFTaHhoZTJkWXB3YjM2RDY2Z0w4RWJqNG9zYk9iS0R4NiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183191),
('LGarq5TTArNkiSzEAP0SiwH8sr0TYt9ZNeh3M9a8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic1Vja1I1dE5XcWMxdXVNVmZXaU9NWXJPcEpBelFiRWI1YXA0YjA2YSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187778),
('lhEGWRuBGWyi7pG9DRewkMk6ZVu5nzeJycR1zHfE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiazlpMGxmUVNPSFFxVDJBT2dpeXU1UkRWSTVEbmdidkNxblFQWDRNYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2N1c3RvbWVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MTU6ImN1c3RvbWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187872),
('LhfmyGb4JoQIbjeL0UIiRab3DtGa9sRocYoHh8v7', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVjRQaldjc24ydE9PYnVYMmdVU1ByM1NlNTRWSnh3RG9sSnVhVWJ2MiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184694),
('LJmE1GedQ6Cox1WnSpdW5bqEffHWhljEEMWqlIGE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaHFKRmhZWHJVUHA0aVp5QWZkbDluWHZYdFNDa0FLZlBlZjBmMDdHeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdGVuYW50L2ZpbmFuY2UvY29tbWlzc2lvbnMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187976),
('LKfMxI5VCfSa7IVVYFckBopDHYraIZZLNBhMQhhr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWGpZTTNVWGFhSWxRbDR2aVRoaXA5RXhFbEhKMG45SVQybFRVWTNHWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187320),
('lo2Mlczd10Px7rAO6BKnshD02Kg4pMSksvdSjqUo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzNaNzhjNHVxYm1ydTdYeGFwd2ZGVzFLa2F5elBtaEtxQUhOMDBWRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182552),
('LQRVLWc2vJGfEqVsJ7DUHsnSkiXRUkj9sZnT4GBj', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieDVyYU1qVmFyWDFOQ2NxVWRGS3l2d1BLUFF5cGYwd3NQZ2pjdEtZVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184395),
('Lt8sbp61vT2sQ94FXlYqOpnXTex2dVjBYkchivRH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSW1tUjZaTmE4bTVvT1hpazEyWGdPd2t2VXY1aGR4d0xZeFFyRUZLaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790216997),
('LTpY945SiIoWEaWrC2adHjNqEnhzJnaDOjI7hRdr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibnFEeU40SWxzeDdRdEdQS214c3h5alRzblZ6QmFRSzNRS0ZWT2NnTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcz9wZXJfcGFnZT0xMDAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188183),
('LVVCgasY3mdSY070phYKuo7r2IgaVLWgCeYEwSNf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUpOcEdKYnpjVHdaRmU4T2FBcGloeFE1VmZyUEFKUXZsMHNsa3dsYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187678),
('lW1Y3mAtE1RhfZvNtPexR6OoHSHPPGqqWxwjs0HK', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjFScHlvTm1XRUloa2c0R0VYeEZLUFhncTd3WDJRemc1VHpGaEd3bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185030),
('LWWJj73PNymB6l5KnUyCU2xgw3B5g2f6ZGZpUGZn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieU95dHRFaDFGWXFJM3BRQXZObDRjMUU1SVdjbnZ3eGFTaXNpRnEydiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182294),
('LX4I5kYYNZLS3vxBaEyjzy0u5jAD7UBBZrfKQuoE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQk14UWdIZTliS1R0d1FyeFJRN0RwQ0VsQ0FTaVhCU3FYY1dwanlNQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187768),
('ly35ZYQvxVtqESypmnIU5BnUUgYiGw5wRrE2BcnB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3FRYVhOTVhwaU54V2NiVkFsbW5ZRmowMzNIMjFBQ0RUcUdzbW81aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187210),
('LY54iwYy6W0XkKzP62zwtDBNBN7Q4bficWJPGJE3', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1NETjVpMkpqQ283THkwdWRyTWdqVFZDazh6cER1UVRGVUQ5UkQ2VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA5OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL2ludml0YXRpb25zL3ZlcmlmeS9aSnVFNVNtemtsdzJwQzZsN1dBcnBFYTBIbGJHZzM3M2RQeG1SNXhZUnVSOHpjZVI1bENUVGtUODVpajlKR2JnIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790184307),
('LyPkq9qIVwryQauFslijY1UfLqR4lvC8quOJ9ZaM', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic1BENm54dWk3ZE9GYnFEWXpPenN0NXI1RmJuTElTbU00Y2x4cFY2dyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187147),
('M1NVBFl4asyJy6GxMK3vwoL9JGhvXWMwqZQ96tkm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjM0RmVlSTZjTlNyZzVGRFpmeDJ6d0NSU3JsMWo0ZVhiRUI5QmpMWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdGVhbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790217325),
('M45BVTebozdTFcbzTEmo1bNK1xA8Lxnhi4zWWLSi', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYjB0NDVlZTNCWlJ4QnpPaHdrb2lIemdJQkNKbHRTRjF1M2M3clQzNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaW52aXRhdGlvbnMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184233),
('mbf8X8YfGPa2JD1eGB8FFVBUhjPbE1KsRDmX3iCD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRnZZb3BLU1NPeWl1WUxWcXZYZFNjZTEwVTMzRm1ZMGtSZTNOTm1lZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187222),
('mCnAwmQ3JfnWOBFJIukEDVGyc8QeVafW2o8E481T', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRmtscEhlTERYcjMxSzM2M3h1c0ZIbzZ5TDg5Q3pnNjhFMllUVEwydSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTAyOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL2FkbWluL2FwcG9pbnRtZW50cz9kYXRlX2Zyb209JmRhdGVfdG89JnBhZ2U9MSZwZXJfcGFnZT0xNSZzZWFyY2g9JnN0YXR1cz1hbGwiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187789),
('mdMvjoo3Bqz0MnCCnvJ7HPClREkEc0dVNH9CSd7T', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTW5uendLVUlQZ0dveG53OTBreFhidnUzYmRBVTcwTXNkSWE0alY4VSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184181),
('MdTDiWTVIAcHS062T0kks5SKgTAB3VktphjJ7cWx', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUk1lRlVHV1RET2R0bnVRR0tEYVZmajhwdkNPQVJVb3hKM3Zyc21BdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183668),
('MEz7yjkwFSJWcBLi5Iad3MNAwORTal2VEbZ6nnnh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclVmc0JMSzg0cHJVVWFZRWdVQWNMQ1JiSGVrZERaOGs1bWV0MFJLTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182293),
('mFkntT6lcVZNMEQ5goBLYMpwqG6iZ4ecjH3gvXfV', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWc5UE9Bd2VPUnJVNFlSdzhVYmp1Wk1keVhIYmRoUE1vc3ZUZDVGayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183314),
('mfoieMqwZ6hTX2KXzBuyrG0YvvYogJqBzronPJya', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaHV4Z2RlVkJKVFZMYzZmb3pHa1lCbUo5N1JEdFgxRm9ZTHBISlk4aCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790217392),
('MG6aQ9XL3eqaHsDa1iTv9pnQwW0PdgM45TTgy6I3', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRWpDV1ZlRUtIUmhzS3BlRnZNWGtHeWpTejBJWlRRRzQ2R1pKaXIyRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JlZGVudGlhbHMvc3RhdHVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790184894),
('mGfz4xkJmOdz6y1heZh1BiHZBHDln6FbAUa2uxzD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN0NkSWtSUThZSU5EUXg0blY4Q25hd0ZPTXByRzExc1pGVXpyeHY1VSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188038),
('miDSl1VVd97zTxtpCfm4ifPT5yzcatIPXud8DvLD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWlliUmVON2oyMDVxWGwzQkhmcGhyWjlFWVNETGNEeXR5eGQwc0VUZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790186932),
('MJhq1VIhA0lpNeE48l9hQgplFXwN9SianZVJLJMK', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3h0SVpaS1hvSkhMck10enlZUEpUcU0wWlRaZ1NsSmZHMXF2RG9hcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185419),
('mkmS3NLRVKTaNsFltZ6Wgg0RncDnelcSUTDTa7vR', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkZVVldONXpBUXhKTFBRRjVwMURNbFJ2OHFFd2FxUUpIRXU5Q21pYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187117),
('MLGcyqDmBPoazwNivxL4gH03ERxKMYfzFHQE8iI3', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2s1d05JdUM3eGNTajhXYkoyM1hZNWZrN1lEeVFxczFzRkszRVpRcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184274),
('MLgd48S27Ne2rmU12335ue4E90xmwCV37I8Ku4sH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidjdTZHI3cVNqR3RsWjZCQmhDelZpTFdlY3FhemVMcU83cWtwVUR0aCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzL2F2YWlsYWJsZS1kZXJtYXRvbG9naXN0cyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187459),
('mlqIerp5CRjVOSB58roL4ls6BloYdogiPXr4LxpS', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVEFyUVlqVE5qRWdFanowVWNYV1d3ZUJ4ZUVYQ0owbG5VakdDNnFRVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2N1c3RvbWVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MTU6ImN1c3RvbWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184193),
('mmhRGfz0HxlVdU0nG84fYbgcRhz04JQvRAQTmL6R', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0draFVDdHR4S3RRS0Q1bTZDRzdjdUFteWRZN2RUdHZ6dFAwc3ZERSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187207),
('mmiR6jK8yV4Cg8E92ZWfsYkFIpxhELexexuUkgn6', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoidG0xZVhWUWcxVHlCcjNiTHRMVEpZclN4N211UE5zaVZWN05zTndmVCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185415),
('mNbQQDVWMfGt510IHthoYsL3ELRIWFzLulKCRN7V', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVh0eFVZVGVDSWRURXM5SzJjSWNkd0RKYlYzQkRaQ1FNWHdmY0hndiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184181),
('MoAT8IM6kFy60tjqaKvVikwSQOSQi2T5p0m9bn8p', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRWZ0Y3kzSTNVVWNrZVpUNEdXMXF3VkxKTU0wOU9jckwxNExhSmNNTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9jaXRpZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185451),
('mS6KUlqTgXiPBAKkOKGlGrowVPPQOmPkUhpiddPF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWhkV1hxa0ZUNlFiM1B4RjZYb1lLMW9mSWdaVVNYMEhWSjBlNXk1ZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182642),
('MSbbcZuzZ4idFWttXrF9eDBYuT39hTRSo8b7BMCB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2pvN1RBVWlIWHpOdjlRaEdFeXV3RHYxOUJKelZKUXZrd1VMbGRwMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL3RhZ3MiO3M6NToicm91dGUiO3M6MTA6InRhZ3MuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187872),
('mSCrtLIrQ8OadsnQYTnQASVqOhxUICCr5z4mqF9Z', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNDVwZlM3ZXJreVhHUkdjMHR5cWNLRGZ0RWtZRlBlcVN3c2JYcGtZbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188308),
('mSgJ9k1iVgxpFOFDbOhZcku6MYkHKiQcZhQPYE5L', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ29zTmozQ2t6UzNXbkV5ak1Oak5sTEJONEdXdjFEMEVuTWdpc0J4RiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL3Rhc2tzP292ZXJkdWU9dHJ1ZSZwZXJfcGFnZT01IjtzOjU6InJvdXRlIjtzOjExOiJ0YXNrcy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187853),
('mSspuk7Zyb6hSanUNvUeIrv9K7l8lpYTvE2KhdE8', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWlhaTXdjYWo1aWk0NnIxalA5cGdXVzVob29yR1hYVXllZUx5MU5FaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181334),
('MsXibzsdyNitA56HmHK6V8SFWnbXlhaV2TAGSmd4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiWDNGdGdFeUtxYzZ3N1JCYXlhWG5UYzJ0R1Rud1ZLa1VDSkE2eDdIbiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187178),
('mtYYZqg3JXy18BU7xYVSN1OKxZgXdjjCR5clIE39', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZlBNb09ualF5aFA3TFZVN0R5bkw2RVF2TEdEUHU0ckplRFY2U0lYQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzL2F2YWlsYWJsZS1kZXJtYXRvbG9naXN0cyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790186893),
('mujKURl5h1Ej7mAyaqCa0UdZHbRCrO8HmR4mvbn0', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia08wWlpDQU1ZbEFZeG5Lc1RsZmRlbVpNUURnbUVzUFplcjFNOWVSWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185029),
('mv5imdjUtXf50vwUTMwpiOSWOHwNTNFIGddHPGWd', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUplMnlCTFAyQTJVU0N5YW5QN053NnhyN0pyTlVobHFISkdyY3AyaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180494),
('mvxnMoFqLKS1Crh4e7Fnwq6lNbxZgIzeudYVwRXO', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUNTU25PQkpLWUZuRm1ER3pHWUFtbk5kMGgwNk9PY2pnU3lERXNsdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182534),
('n0Xy4WdXU1rSSL2N7VCXAGwvrX7GuzxitWwBCRou', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidU5SMmFmWGNjblFpbkdLT3BBcVg2dFl1cVZJTGVZZ05lOHFNVFA4WSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187828),
('N3YQoqcXDVNSrKgUlrVzXO0ZzJWFZPNNy5mwOfY5', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWdWR05uZ1BucnFLZnVRTGQ0d2hiNGF0Z1RjUHhQbU9rY0RZUXBCRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185236),
('n5dBkFhsJRMU3qdpH32gvDAUwl0EuzNAwutmRV1f', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicVlBU25ZZDBMaEsyczFYdHJHU3JyWGVqc3NCdVJjRlFOclp5d0lONSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185275),
('n6eHkOxLgmA92g4Fhzmyib2L3UMv6JnPBxvueb0m', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidEdtbklLR2hmTnFxSEJrV0hmZGFKUGt5WkRzMGlCb2hHT3Ryclc2ZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182174),
('NBclLKTpowG8cC2fZ76crPQ8MSlbjKsbXrDNOZ41', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUp2MjdqdG03bUN1Rlk2dmdKMTcxZnF3RHJMRHlrbHJKaVRIMTdvcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185296),
('NBYUKMQRp5mBVgoLbHNc9xwQAkYbRkRV7zm6rrnP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2Vob3FhZFpGZUloRDVIbDdLalhlZEhIdkJhdkJuTURSZXN3endBTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182252),
('ncZqBg3jtlVwPAOaCQrOs4Xy1ByxPTZ2hRBZMgms', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmUxQWlWQW16YW5vbVVHajRFbk5udlh2Tml4czNsZVNzQXF1WUV3cyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187116),
('nDT7osiEjVep9CfEOCgprQnTrqsLXK2ByniR4ZZo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0d3VUhGMWtiaWxYdjV3SndSUDU2WlV2aUdubUdUdzdXSDgzV3Q0ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187231),
('Ne6P6gKZhGAjOPys7U2LDF8jHEpZkCRW1WpdUAM4', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ1g0SXZUQ1Vydmw0M0Y4RktNVW9ZRmNXaWVybTZXcGNoNlViaW9jNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790183014),
('nEmvt63MkOvBKlvjzp7x6ewLzuUKB3Jr9QtHdyV0', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieVljMWdkdHJ5TFgyeWF2Q3lIZkpuMmUxeHFnWDVta0lWYWp2RUI1aSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184633),
('NfeY6wyCz673dFO0aerC5XPkTC2G3e1HejWKUbMR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUTZsVTEwOGFIM3I2ZG9GMUFETVVGUERDWFRmNkl6dXo0NXNlSkhCbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181394),
('nFOHMbDQZ13IQoMwpYKPYZ8XvHAre0QQby7mQ7WE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicEtLTGpwV2JkQXNZY0FFS20wNW1pUU9XMnhNQkhVYjJsRG04WFYxRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187202),
('NG0wQlg0O3I5QHprz9ibMi4heiqG4PAgEa1dANKa', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT25qUEc5QnZySXU0ek1xRzlFd3Y5VTZ2OUtRdGRJTFJZS0M5alBsUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181334),
('NIGUPQfM5sTBWCnQ71nEmXKdlga5mx2zaUVkP08k', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidFZxRHZZYm9IVHREUmU5bVNKcDlMUnI4aWhYQUNRSTZuWGNPWmFZRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183253),
('NjFm3C8kbLvAua3HcbS1BT8IKNvET8IHwbPvlN1y', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0xjTjNyV1JMTU9BQzQwc01GUTBVbzFnc2xYd0ZVcDY1djMwRjlyRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187212),
('NjimSs1clffq0wMfm98ovehZFOFsYmbr3kpz4zwZ', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRGlJZGl6YWRMczV6OGNvUUdKZ2MzSEdLTjFNNXBTUzZkbXpGQ1dvdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185368),
('nKQLBCbrkolC3iH0TFptxJsxORAmZhtQu5fQcKkh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2lycnA4a2NDUmtLRjJoRmJ4d2JzY29vMHlTajN6TGFlRHNHa1FlRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183611);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('Noo2CN3D28Z1uKTjEMJS9sL3Dk33aMNiXnypIzGL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNjhhT0Q2bnJobkR6Qkp6UHY5ZHdwaEp5VTBYSE13eUVKbk5MSTFtUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183554),
('Npyn4wiA9TRwJnIyVyvTzPdsZsDxcDoukFNCRmQu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGk2QlRNSnFJNDVkMTZiSlRNdE5wSlBucUhiTGRxaDA4RHBpMldkUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaW52aXRhdGlvbnMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217353),
('nqc2GBvujVTeo0In6y1U6yru1lvTnmBd6fVs5MFt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidmI0QUM4M09QYkowM0FTOElJeTViSElXeXMxUHF1MkFoOWhJeElxciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N0b2NrLW1vdmVtZW50cz9wZXJfcGFnZT0xMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187903),
('nqh7PgBAJZGjsgwgFKjsWx2NXYefSS2jC9v67zZd', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoianFkamxoSkpKd0xYeDdIVDJRU3VpbnRqTGlKejczZGg1bGtIQVkzaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185055),
('nRYMYPiDPl9aKvq89mmOhbqrpp3VFlmjGtSY9db0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmROMUhxM29MTUxBSDhOd0FVbzdnWExZVXQxRVJDMEJNaEFESEdPNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187225),
('Nu8EBSUZz3S1ob98eAdyUECVceaqfCb3GQ9ndNKv', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNm1FSURiVEtvY0ZoTDFQaGV4OGd1VDVVZU1tbnNvaldNSFpxdEZHeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185054),
('Nuaf7uSBsUo43aOdCDxmw9olBhna20mHO0dw8fG5', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiQXVYOEt5dzB6MFg0N09RWjNUb3J4NFJ4WFJDcVVEYUhaMW91aXRDcSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790184355),
('NV3c16APMX1YShfLbKWMYCjf6DEgxz2FHwnuLgYq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWk2ZnFob1d4YVRaM2kyd2FMYVNQWjJvZTZ3R0prU2x3T2F1dmFKUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdGVhbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790188061),
('NVvfukU1xwrkXAJDtp61ux0PluuBIX6iGT3N9CRw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMUR4OHNteW1aeFROWUtNVTJhUkI4aVlIRGlEcVBRNHZIVWhZSnF0TSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187236),
('nWhKrgXtQ7I8OKa3CGCwyjSwtZGML1PRpvVEXfsj', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaFlXU1dqSHNRMzhkTExzVjhvTHgyS1pBNHFLaVc5SlZ0dUxyWmhpQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183548),
('nYDlUJ1P5uakhQ3iz3UXR0PJfzMfVsgF31ykeWdx', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYmhmSm11THJPaXRwdTNMUnpyTlNPWGRGMWFBbGpjUmtPT1BNOEVDSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vb3JkZXJzP3BhZ2U9MSZwZXJfcGFnZT0xNSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187839),
('NYfgrgAdVx7GfTQG4zWAl539n8hAJFrMH4FkkhGb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM1NsaFRIYzZLVTg1WlZmWGZPc1dwaVlxTDBnSVlvQkh2VHJKblo4eiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180674),
('Nyfv4V124HUa8cNYHcVaHfvwoSeYWYKa2aqhzDJc', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieWpBWEZBc1hDTmtjZmxHdXI1cHVVNXNIVGpNVTJnOGhVc0R4dkdpQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185115),
('O1UhEQme8bHVBNwThzL2aSBZTmNcoTlYcJEyemEG', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRDRaVllTUklqSzRUcG53M0NXb0V6R093VkJYb0RUb0xZSzhJUklLViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790183194),
('o41HxaguIVOpe6RiMwPdM5ib1E9FsgyyeSXYU7Vr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGc3czhiZzh0clQzNGFiSFVUQ2dQNWtkTjlqNFU3ZFZXbFkyaWNuWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187858),
('o4RROFcI7elhwfqhLME7fuE3wzXNusMosDKk26Vv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiajZIdXQ5MXFpaWw0c2ppbmFmUEREc1VEZmZka291VmxJYUFpdDFqNyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187291),
('O90FVNfttHoGcDaKhubom0vyC42yWRvRgodPB7rF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzhhUVVRWWtQTHAyNXJiTnhseEZDakFzZlZJVmQ2WUEyQ3FBTkREOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzP3N0YXR1cz1wZW5kaW5nIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187469),
('oaUfqG1V0FmlzZa0ryXtFOtZQYXiNygSrZqnfWf6', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic1g1RUdXT3U0Qm9BbXRmeHNEOFBLa0NKb1RiUDE3bTNWcmpINmRqQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184545),
('odJ9saOfsX0q7ywdJzB4NPswumZNpmfzjqkJWHOx', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVndRNXQ1cVBVeGQydGtmNEZFYlJiVGFMakprYXBUbjByTVVmNXdvWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184298),
('ody1X0M5zSS7YW4Xrmg0eXUVN2XgxaFw2JyA3BZS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0hpT3RCdGFNWVBnYnRKMlpEQW5DQjlFOEx4QVVDUEc3bENpZDEySiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217387),
('oExl0Tqcuo12xIYzAAqYi4FhatpjzF9UALsP5Z5k', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGZlbXZLOFVwUlNWYWg5dGtPNXlWWDZiOTFpdE15WjVYYzlybFFVWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182714),
('ofXvC5X7uTqIGcQUI3U9mlLe8uor4vHP4tds2YOQ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVg0QmdtMmlFMmFXaVZEOFNjMlY3QU5CbzZRZVFMdU9tODVjRXJLMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182954),
('OhdncaWjDhlaG2tuit9bpfzd5IbBtA5yLSOFvbOt', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib0laWWxpQ0hYZXZSQ09UQ2ZSbXVBY2xjcXN6cU9qT2N1TFZ2alkzbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3B1cmNoYXNlLW9yZGVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MjE6InB1cmNoYXNlLW9yZGVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184205),
('oHGEHPseVcxxhsx4j4M1e4rfrI3vifbKw9MksO5n', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSnFTUE9OM1V0R0JkM0tLVXM2ZEtHNEZ6Mnl0WmpKY1BXem81eGhTeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187213),
('OHSk7eq8bnb60kWB474yEzxB0PPkUIXBu6SotMlt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTXVkVVkwTldhcEUzT29ick1jTnFWZ2ZaNTgwMkdXYTFSSXRLYVhlNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183315),
('OiWV2SPfzKEBGE9HGuPKcvngebYtPkv0eoyTDug4', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmRtM3hwR2NBbnpqWDhGSHJPR0dza0lqMzZqZzJrZ3ZIZkpnV1BCSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184604),
('oKp9fL4Yo3yPpBLBiAr7ys4AUCT5pfgDwrKv14tM', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMjQ5VmJoUXIxc1Y1SnNEbFhDRHIyb2VuVHFabmVQMXAydkRVNGpXZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185174),
('OM7T3aVcMF68gXCz8Cx5Ezo1jhG8NuJk0bmpxFLo', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibU1lOGtsTWJ2RkExcGZ1bldmaWh3UURnOWsxQTVObUM5NDQwQUJGUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180374),
('ontQ1DwgP045KBMXBprmMBAwh7BZr7EtMUVbmuww', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYzdlU1VSdlFnN08zMko0NHZxN2o0VVFCSklFTU9tN0xKS1NmR1d2YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180374),
('ooULFqfNVLWKErJcp89m9qE5n09PuGrDeCqVcnJ4', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjNrOTh0Q3pPc1dNclQwYjNITERPVGI1dXVEV25yNmNKU3VkSzhxQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183073),
('OpWy4n47w0ISMMgyzOyxuwzl7gLi3Zp6cmpSwPAw', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaE9xNjdaQ0g1SkVqbDY5TWxLdmY0VmJmRzhMenF4UzB2OVNCb0doYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184485),
('oQWYlbGE4lbKPyxCzJLA6BLuGfzsgBVGIMwQQlgx', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaXNjM2dmdkxqN2QyT3A5YVJDVndVeGhNc1hWdDBFOWZ1ZTNQdnZ4NSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185420),
('OtdFGgaYlYfW8y7WJBdHNMZfPgTPhGDWGUlnumXb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQjByWUdHd3prQ2hxbGlHcDlsY0NHc1RPWjdiZEVjUlpKVGhtdFNYTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187177),
('OuLFqXpstSiKtB162Bhoi5URGs800tinXDDtA84U', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUU1JOXZxRVdkR2h2R1NCQVhHVERMVldYOTd0VEhYUm5zdlhZcjl4WCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790216936),
('OWl07ELqQBKcmweHfbJuk8358EoOWau2kQF26VNQ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0tKSDdQVEVlYTNrN2hWSlJKaE1CQktaUDhOTXRlcFJhbGZZVlNXOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdGVhbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790184233),
('owTlUF33iXZh5L8DkFM2oSJh2femTrbwcgECyddN', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibmN6dHNNWFVQeFRoVGNaSFVpZmpoQmtVc1BjdXR0TXJndG1EUzZmUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182833),
('oWzVjpRlE6AERdpIfa8QfgbQaD1mhaANAuNuKSct', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiek5ReEJIN1hDRGhMWko5OEdzZTczck00T2dQSGtMSndTS0tyVTlNVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185246),
('OxBKRPlBqUIMAtUd6Ti37SVgbqRMMTwmkwm8cXcf', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHZHUzZtQmJDTTZjSXd1TXV2VFlnbWN0ZE4wcHptbVltY1lQVFA1cSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187443),
('Oyc9GyLPbmAKJfWQdaFUyJJCd85u1hcduZrk2OD5', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2t5YmNTek1vR3BGRzBQUktFaGlseVBZTlJhbTRuMGFoUnNBNGhUbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182562),
('oZ4laUfzTyFiGqX9geubyxu9RzsXyMSlGjHC1013', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUw5S2pVdW1QR1FWWE15VlJsRUtpQW1BOU1TMUM5Zk9mOG0ybzNSeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vY3JlZGVudGlhbHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185226),
('Oz6w0mhszlNVjl6xvmbJbdjuBe87CcjfXNJSYTZn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN1Vma1FQRWhabVBaVFNkRWZJV2lwZjJ3cjdVWDhMR1VlRHhzamtadCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187948),
('ozRV6FBAU6zR72ahiXz5k1PdC8P2EAo2M2Fad9ia', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0ZlT1RZTmZ0TUtNdTZsVHA5aktIcGhzS3JSWWgwVkhnTzR5cEhQUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185235),
('P0mViRxDwfoMM4CS5zcQ9h1eUhrSvRsZANJ96qOM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGxSWUV5MHdJTnpkQWNFNWMzbTV6cVBBT0Y4RXZtcGVFV2EzUkRTSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182191),
('p0RBUnEUz0dWqiztxbpX0DlWWJx7weoI1Q0ToBP6', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic2xpMHRHRXVkcDlNTFZKU3N1QkRlQVVyTFVRMXdNWG9EOGZKRmtjQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184934),
('P2aQJn6mdCDOvWqBHP7ETvQdMbOc9au3MSNZGM5I', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDFIZzU5eTgza0lMZ3BocUJRcjg3c2FqYVZhOFhUYWdwc1ZCR2J5MyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188188),
('P2EufHUwkPjez2e4bB9g9d02BogTiTM1JEtsvfHj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT0p6YnBoMG5ERXVTcGdnZDJVak42U1MzeHY1M1NKSFdDbVI2QmxMayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187170),
('P2SqqXmLYpH8mZoZlDlr8fGjamr8uCWDQQJebIgi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidk1EQURmVFhMSVJWWTlURllpM05lcXNBczNXUzRTQk5hS2p6Q0RFMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vb3JkZXJzL3N0YXRpc3RpY3MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187851),
('p50xEGdV26Zx2hbbAl6AZUoECNzev6i0wZeFG7YG', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGRDS0FCT2tFRno2SW5OTVRYaWU2WlBlb0xkVU0yRGxtVW1rMlpWRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182234),
('pAs1S3TUzPNnhA0BgjDAL1eTR7aAJvFOClizWWl8', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN0s0RjRUWk5CNjQ4bUYyWDRaNTd2M05xTkhzV2t3RFdodkc2OXJBQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL2Rlcm1hdG9sb2dpc3RzP3Blcl9wYWdlPTYmc29ydD1yYXRpbmciO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217449),
('PcCrDaMhG9hZ0fc83vSgIsg9g6IHXYfoS27SFcjZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiajRGcnVKZFprNEdLUjR3dVVLM1NJOGFYSklnbVZrWDVNVXJHNU9WTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NoZWR1bGUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187244),
('PhuG7AmPXnDEZpangt4uGPiEM0lS3jwpfcyXUOFA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUm5nMXFJWE9nc1BZOXhvNWlORW8xbTZkOGJtTUNlQUtoYlUydzhxOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL3Rhc2tzP3BhZ2U9MSZwZXJfcGFnZT0xNSI7czo1OiJyb3V0ZSI7czoxMToidGFza3MuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187878),
('pJvAhkGljsz8XqJ9Ee0vPpW90wtXoUlbEqFt1VJm', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTEtnQTVpWGZCbzJDSUJiWGlvS20yN2V5N2hsMEtQaVBieW9GVEhDdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181994),
('PK1kLXedKSE7EOK8hjtTInAMj4JqcXkTiduBjxka', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUFPeDNxYlhidW1pT29Ca0Q4bmFJTVRUVVVweFoxZEs1N2ZaMHlRVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180554),
('PkBTZyF38Hcd8zqEEShr9LoeutM0qei2oxTCiSEY', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWDFNTzA0U0hqZFpXMHUzV1BJcnY3NjZndFFXZXNqcVlhaHp6SDByRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vb3JkZXJzL09SRC0yMDI2LTAwMDAxIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187843),
('PLJ2gcdUavUln51gatzQlsg6Yd9D2qlg0f10kBhE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieWlPS2JreXdtUTVOMVpqWUJORFpPc2s0bFFFRFFKTHJLbWFWMks0QSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182114),
('plTEo2V0S3HBX3qpkWkHEiUif4n6QmmW6vuKS3rQ', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidVZSQ2xsWks5c0diT1lqSUZTajB2M3VxY2hNT3dTYnlVcTZMMnpQMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzL2F2YWlsYWJsZS1kZXJtYXRvbG9naXN0cyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187384),
('plWLMYFI5rNPfmUBpzj96rdwnybaS6GyV2zdxmag', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDRTVk14WjRTOWNVaktuZk1Sb215T2hrUzhKT2s0QllGTTNZR2ExNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vYXBwb2ludG1lbnRzL3N0YXRpc3RpY3MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187789),
('pMdEFp0HcHU9odHpOjjNjaw6y7eoFPTNoV0NeZ2E', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSTQ0RmJCbEFRQW9WMHk0WEVmRjdSRVVHUTF6WXVzcjZVNmtWZUQ2cCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184993),
('pnvzXIHPW62rloiG2u62lD6BxrhGrfT5Yrand0as', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2N4SDdyTXE0dmRBc2tRVGpUdTBsS0U0RkJGRjUwRExGbFg1UGw1ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3JlcG9ydHMvc3RvY2stdmFsdWF0aW9uIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187949),
('PpsQBZB0s5DXcqrmW9biSYJka8IfhSO0gXzObLzF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieEZJSXhJU2NwMGg0WUt0R1NtWUppd1VobkFhMEE3N3p0YlhtV1EwNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790188229),
('PqryycbGqRCMRWsBEVyUKTUXfxm1zk18RCowlKBP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia1lCUjRzZEVwMW5TRUJza2xUaEdpdWU3SloxZThXRGk1WjFNMkY2byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187813),
('pS3EfpBksJtQQJYZ11j0y4IYYgJLss3zeSKAtAMb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQlJKSkl6MkdNdWtuWnJvb2ZEUkF1c045TjF5MFVEc3VRUFE3cmI2QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188098),
('psea3sHT5VDa2blztiLRsbZpN7t2rRpIQEzHgSvt', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicXIxYkl5WURyTVVidnVOTms1Q3ZzT3VVSVBtUHExRkRIUUtaQ1BFOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180494),
('PSlDu8CmgHifUG6SBaKpHw73jifH7zB0Sx1oTXT3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRWNNY1dyT2w4ZmNDNnFFQmVUSzF2TlRXWVpGaU1GV0ZxdlRQSEU5cSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzP3N0YXR1cz1hY2NlcHRlZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187470),
('PTC7ehlBmhBnZ7sEF0ECfSYinOvesOUQPp4vO16d', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1c0TFlMZWJRSFVDd1Zzb3B1MUtQY3gzVmdONmJHUDI4aEZKdVNPOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184514),
('pU9vZkcvR8Q50619FryAGakWJOdqAgtLN7KvkRnL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid21uRmgyc0U4Wnd3WHhucDZ5azJkRWFsTVhQcUVRN1VRb1FFYXFBSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181214),
('pWoUVZ6VgVuAWq7FvaXRCE2wTZAq9hIUaRGNEj5A', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZVZWSlZOM2pMVU5vRG56MlJrMUg0cm5yaUtXQmhKa09TY1pxWG8xaCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790184232),
('PxgA1nA4glZXhpBaVejjr9Ti616giUj1ykoDK0X0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiak5UMGpDU3Z3S0ZkQTVjV1FpOTkyM3gwb2d5MUR5OUZaS0J3bHY5YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182886),
('Q2F3Lso2jUEYx19eZnM7240RjDBznBFPYOaFs0Dc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0xhRjVJMHE0bmJ6SGZ1RWRiM2FEaHltaGJnb3Q4NHV4a002QkNYTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181634),
('Q40lfYx9jjLuf2Tem2s5cK8c5NpOolMrMfo4MAx5', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUDdxYTVud2RMeFkwWFZzT09ibnh5RnJKNkZZNG52dWVzZ2doRjE3USI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184754),
('Q7JKPZ8j37utDTydJWYTEinhYiHLrwhIcfjEM9XI', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNW1CNzk4d3lJSVM5RFN5WWRicHdZUThRVm1PUEtBdVhscnJQZzc3bSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183069),
('q7Xqah2pBdWyHjyQuQovNlEq3wVtEFFzklhjNyhb', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0M5ZXFmQUhNQ25tbGZJMHZZNmZEQ1Y2cFV4MnBDVUNnUE91NEhvaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185309),
('QD54jPXpP5bvJLHmheXJDHZhAwy5Sk9zsMtdzAXj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUHM3dVNLQkRqOHY2SkpRT2xXTnJjaGhVTVRwVW1Bd0FiQ09JOURtcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187290),
('qF8fz7Z6VOL3xZ6ZnNAq7fooCaVywBvQyvwPkhoO', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRkpYYTZPelJhNmxHTUZhWUpKVWdWU2E4V0REWEJHSlBnM21kbFdsdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185435),
('Qi8FQqJUVPTkznyXX64FA5bmR65dyli6wCDWmMps', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieGxuZW5TNGwxNzNOWmI0UHhuQ1Y5d2tsZE4zSlY3R092Nkg5NzNNVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184573),
('qkiYF7gHr6iQxNijvFGFso2UqaP7bwvz9KqMiXKW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjNsdlNKWk11Ymp2OXZWOTY4UUVTOEhmemRKcUZZRkhCUnJWR0FFWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790216996),
('qLaw24WVH6yMSK3MpRShKiP1KXTU0fo5IuLysFy3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2lDUWd6eXNFakZyYU9QSlRaNzZaREREV3BPbVFZaUpOZ1JrYkdQSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187228),
('qnA5lRNIdq1XdUj6rAN8kw5YeZ5de1OoSYtNvUbU', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUV1amIwSkNPMkhabG9XUWZ4YUk5Wks5MmNRb0xDaXVtcm1YYlFSNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187380),
('QO5ylQeEsttdEMe0oRHjLSiE73zeCsCApK7vlnTh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZmgzYVF4U3dMQmF3NEFMQ2NEdlJMeDNMSWxFTlhKblU0ZTBhdmRNSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217356),
('QqEuXYCyGail5UMoDAeG9fSKNnmkXVbH63J5g2t7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiam1uRjdENlZhSGk3SVZKcFNwY2JCYWhPZ21aS1JVSUcwWTRCTUhXSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187411),
('QQIhj6bY2YZmBdi3TEzrK8dsrZwZZHxaolYJx7k6', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidklzdEVBTXU4dm5FVklNVGNYV2l4NVJEck9USU9jNUV0UW9sWkNlNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184905),
('QrKDat8TVHmdlJQvvyoPNKLLTFF4mr5HEWPNMYIx', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicEJwenA4Y2QxUW81VEZUMG5QV2tqRDNETzBkVVRIaUxhNXJHVWl2diI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183608),
('qsWefhZQgsO55zbi3aTHGf4SbvCFgRFJzYjmJYpq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZnhXMm01VmgzQnNmQXFXcHp0T2NtYkZsSTRxZXpkY3QwY3BzME9YRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182354),
('QtdTBpRRYBMS8rmZOWfIqX7bPq51zderzEB7Jnq7', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU2hsY0dWZzUzT1g4Nlg4WVN2M3NQRmlvdEQ3ZmMwNGIwcFlFN2pjdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182114),
('qV1pP0RPL1QZM0R34B2zm0z2zfdX8YtB87jsj0q5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWE4ySWFRV0thRmJxYTdNaGNQVWFhMjlLb3VzaTRXTzNRaHFPOVBuQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188278),
('QVu4iqOxRLfc1Z6j0JESxIwxk29kfCj60Hzhul5j', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUFETnBpbG5RSjhyTGJDbnVBM0Fad3ZScXZMV3BINm9OMkg4d2FyZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvYXR0ZW5kYW5jZS9teS1zdGF0dXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188116),
('QwmIocFKI7MnCXck6pBnGd8UkpOecUenlWAf7J9I', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUUgzS2RkQlVVbW1NcFM2UDlTVFhsWFFqMklUZEVCMjgwcVRJSE9qSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187207),
('QWqAJk1E6hAQFY0gKyv2u6oAE3FVr9qhhxVrB3TZ', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib3Q3RVdqa1R0MVlaN0FENllKaWIwTjVUYkxaNHRkc2U0UVJ6bkVPdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187414),
('qyJVl9EsExJmUiNi0eh8sOM6mc9YiissJffOo7WH', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNTRMR092N25rOFkyVGNMZktXWU9lNWxxZG13Rzk2d3loV0tid3dXZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184454),
('QymXfg9LZZATZEjG67WMd4gYqRC34EJnOIauSyIm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiajEyUTVEMzRVMkRjU0lJOTcwbEc0eGFLNzNmeHZRNEh1Vk1WR2VpdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvd29yay1zY2hlZHVsZXM/cGVyX3BhZ2U9MTAwIjtzOjU6InJvdXRlIjtzOjIwOiJ3b3JrLXNjaGVkdWxlcy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188016),
('QZmrl7nNYIxgloiQEO20Q0sG7hXWmVcs3gGe0cow', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieWpsWVBQREZqd29KNU54a2VRNzVwODRSY1l0MDFrSkFTdmpyWUJiMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181034),
('qZzqlaCbVPgxhQ25xsT3f62pk4EvIcmDWqoNBsjG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDgxeDJnNGJpUVVvZU1FUXpuWFhVVmUycndvdVFHelN6SzQwVnRFbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvbGVhdmVzP3BhZ2U9MSZwZXJfcGFnZT0xNSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790188023),
('r0qBb5mqO5h8umeep4OCQ4BdcHYLwaueZ9HWgqBC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOHlLUWJIcVFNUXA4UG1Ud3NyaGJYbHNlWmE1aWZ6dkF5QmlNNG9kNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217027),
('r36gOCWqqHkbu5wSiY7E0AdLYchTRgt6nIBqbgeH', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiWDlmM1c2ZDhpTDBsa0x5a3JUZEd3dVplRXVPWG1Zd1o3Smdjd0VnaCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185306),
('R5gr6DWC7F8tn3IVtBsodsqlQTssIu55ez7Mcew3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZmtyMWJwdkpkRTZUdGtTWHR4b0lXMG9iR0Y1b1hHWXdySjBBR0dqTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187238),
('r6pL0LbunHGxSJXph3Mm6Jcqc2BpX7Gw5rZhVfG7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlJHaFlSa0NuNHhBdlYzbWE0VHhzTU9sYWhGOVdvdUFNdDBzakdZVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180314),
('R7BJMKkYE8w4id2b0H5nxeCrcaA1OZADX9QQdUfK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiamxtWGRRZHY4RGxGOFYzWkJPdmRoMGtaNFU1b3hpd1F3dWtCWlJYeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187235),
('R7qnuOCr94Ev6vOCLCBaA3OkBZsB07rPKWnEECxO', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicXhuVkFFazBNdjdhTmo0UUlNN1NyYURKV1hNcGoweHBMbU9DU2dRdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790180434),
('R7uSSarLZdrb218mhkrG3A2R6qbNy422E1YtGlq4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmFrSkl0ZHNRaWU1eGNHaHhVZ3pqMUs0eU8ybWpIbndqYnBGSExLdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Nzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcz9jaXR5PSZpc19hY3RpdmU9JnBhZ2U9MSZwZXJfcGFnZT0xNSZzZWFyY2g9IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185451),
('r8zMrrWvYdJ1vqMnJwxZXaeLNOFIMR8g8EZhDJ7P', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDR2a0xXVFVQYjBvOWhHMGVwN2N2TExENW5FVktWMlFQdUFpemV1diI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183314),
('r9ft0ZtYGAINhJW2xqen0Dn6EdAt9Wr5rp4aq97i', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ3R0czBDdW9TZzFQR3JUYVdkdlZxams0eGd3cUhLUkRxbGN0S2ZWOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTAwOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL2hyL2F0dGVuZGFuY2UvZW1wbG95ZWUvMS9zdW1tYXJ5P2VuZF9kYXRlPTIwMjYtMDktMzAmc3RhcnRfZGF0ZT0yMDI2LTA5LTAxIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790188123),
('raC7oPqW9oDuAhWNTDKCjrrHVdrPA7HgahOEbNws', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNU1hd2VwZWRQSTByVWl1cG9FV2d3VmZxS25lYTV5bnoxTlJqN1ZLSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184334);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('rAvVvuxvG8qMJDZqIcwrqwlGwb1L5Pp2XWSP2BNs', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnVrNkw0RnBRQ2NUQXFzS3h6ank0cjZnQm9EMzZXRDNFZXhVMEtlWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187208),
('RbumVQIDE0TJsuoWM4LgQHEK78MXJb5q4hrlOYWq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2RHcTlRYjQ4NkFaOVNyejB0Sm1JbVhKSGNuVDhmeUU2Zm9TUlZxYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181994),
('RCbcpLoSlJkqcYnNlqSFd3Vsjp24caSYTAO5H3I9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWjJ0NnhEQ1l4ZzVKOXg1RUF1NkZhQzRUczRFZDhKc3JIY2VmeEcxUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187350),
('rfq0qseYoyLp7XqXrNCSz9tHCu8JWkeLlctBMmzj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoialNvQkZMT0hJek5xeThySzhERUxMcFI4V3RMcVYyQzRtM1N6eFl4UyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183614),
('RgupNVN72SiJgBjP2Bas6CJd8hXQVXdPMM1kegFq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNHhXM2N0ZVl5WXZXOUJJcWpDbUtXNTJvSWVaaXcxMmxCSng5c3RUSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187381),
('RJ1NYPVa6g0048kMbD8wOaXmTG8yeUmNbW8GOsZp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiellzZ1VlVGFUU05ESHdIRWVuamNBZkZVMVZIaFdhdUJ6b3Vxb0tFdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JlZGVudGlhbHMvc3RhdHVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187481),
('rJhc3oGwe2WIWhY3I08MtQ67tvJIDgAGlFXwpQD1', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicU5YejVNcXRDeERqVkx6SGlISGdTcmRPV2xkbkFXaVNIdzE5S2pJOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184873),
('rKk1OPf2mTPlxXjkJvqLqn5VVJihWab9Bg7wtJgd', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZkpqUnl6cW9ETjJPRERWSUYzakJ1NEVPZ25ZODl2SXFRV2FFeFg4MCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185419),
('RnRaYrtxPbapLBkNJ0Yq1Ih3dypHgyc13krj0QBP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibURXZkhkSlpZMkVSMllMMklhMlZVTmdhWVVZR2puN01USWZtWmdmTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Nzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcz9jaXR5PSZpc19hY3RpdmU9JnBhZ2U9MSZwZXJfcGFnZT0xNSZzZWFyY2g9IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187777),
('rOdhRNJnEpBjEWibLH78aAjKD1srsCH9gkwNqZOt', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFA1Q1BqR05vTFllTDIySktSMno0Q0tjOFJHY1J2RUJVMEhsQVdZeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184394),
('ROn8roJv1rM4sH8e6Z5z4nES8YgQcvkgfViLGtYE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUUwRGl0UWtRWUV6VGxHSlpoWVpSUklBMWhmbmFaaFJrSGpuNTVtQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188248),
('rQyJ0nE97faisyjVDfvQJVpWiG6ptJZ1ITv347u9', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUGRFZFluWG9CZ0VWZG5EUGNJWlk0dWk2aUhyZE5NQ2JaSDRTYzRiZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL3RhZ3MiO3M6NToicm91dGUiO3M6MTA6InRhZ3MuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790184204),
('rs7zF7X4rfsoSmK7RpQFlKV18auWY7jGf05oXaWN', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXJxNDBZZm5aajI0eVozenpLTjM2bTNUZFpTYkxYdVllNnFBQlV2dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvam9iLXBvc3RpbmdzP3BhZ2U9MSZwZXJfcGFnZT0xNSI7czo1OiJyb3V0ZSI7czoxODoiam9iLXBvc3RpbmdzLmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790188107),
('rTDK98AVuBj8LLZSHq24gEKTjIUbJ5rJNW6mfgy0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSDdUNkhraGN1eDBYMldnaE5NMG43dnBMbTFwTUJSUnZmMTY1T3A0ZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187230),
('RTl0N9ZKqisI9KMRbfZfsHeafW9EmkfY8qJ5tQgA', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieGxhaHJvdDNoMXB3VlRGQWNER3VFVlJDYzRCMlFnZXp5Z2NhSlhoViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181454),
('ruvXKMQJnjTUc9S8Gs960KjZgyfCGQ69zpudZIje', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQjB3d3FObjZXcWFJNWp1SEt3V2ZqUUYyQmVSZkxGTjBBTHVoQ3VwVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182221),
('RVGVRdNfgrqj8iHgpLn2pwZGQ2q7H2k4EtSQptgP', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNU9pbzdaOUdGbUVFTzJYSjczWEFGZlU1cFJQYkk3Nkx6MXlsa2dCWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185221),
('RVV2trtx5paYouLn2uy4tQXPU1FmmOoZzz7SFQLE', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3NuN1FxdngxUXllMXU2TlJSTzk2YnU1TGxwdjNBVmJSUHVZS3dIZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182321),
('RWygX3UhzUWUNEE1WBppSVW8ePuujrKCEnpbSLFp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3VqVmxxOTBIVkRtOGx6TVc2a2hlbjBseDNCNGdDN1E1VW5YbFk0NiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2N1c3RvbWVycy9zdGF0aXN0aWNzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187853),
('ryw6MXG41HXgMLmNzHP2Pxit74HxGsKsXaC8LukT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOW5sNzM2WmJENFd4RmI3SEhMaFUwQWVEcHU4RU5NS1pxeDdwQnVvYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188338),
('s497iwBTVXqsby1CRLdETmpGsafHhmrnyIrCvJan', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTEJTV3poWXl4aEFxaktpRGdCZ3FIMnltd1JEb3Y2Z05NUVcxblhhUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcz9wZXJfcGFnZT0xMDAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188034),
('Sa6qBY2fABzpbOE7GxHsb5JZ5zCsYAt0mIDTphS7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibnBBYVdIOThlazBaZ2VzSndGQTdUSXAydHNEd09hWWNzbkd5d3BmbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187342),
('SaWu7ySqSN8gCnfgX7HsRXbp3g62QkpUFapVBu7L', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiNmJ5R21UaUJwUDI1em94RFpZck9aS052S3J4RUFxeDRxV0pkbjZISiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790183547),
('SBRr55ShSTOwr7Ve7FgGJGCSOCJUfFpRh6ExGwg5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRmNhQ3RrcVJ2bjJGZW1LNUw3ZzhXMjlicnEyV3dQUkNqVkhVbzh2MiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790216937),
('SCgjQ4FJuDEfSNgUPOs15erbz2sRBXtCVp9dJXc6', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUFUMFd5SkVuMWt2ZWU3TWpucVlNeWx4RWczSTU1WjJrSzVWQjZvRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184298),
('scmfJuQWVjjcqvB9gvs0KoHgiqL3FoARHfqC8YDb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1hya1NlR0dVZUVWQXFJV2EwZWFnaHhqaU1jc1pQck41NnFjQWFkSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdGVuYW50L2ZpbmFuY2UvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187976),
('SDSnO7tUqvTvMQYVzVxAKVA7YhQ4j8jXtemqOIYH', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGhKS0k2cXFFRnBVOXI3a0E1bnZSaXo4TzR3QktlclgwRzhWY3pRZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182114),
('SFDQEy8yw5fGE1bWfROrjPUSLD8kk1LhXUXQb1az', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieTFXSVBlYzlubjR4N2VvSTZQSWJUSzJzcHluZmJkREZkcDRQb3FvOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181094),
('sfFLWUlXTlkgGc0a9cH6Mjgysw7fRvKK9FKVFGDe', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQm5Ka0hVNXo4b0pySWJvczBra2g2b29ORWgxc202SlBMVWRwOG1CQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187204),
('sFj0oLAs4GtNGTUbzxIav5EWSWZ4Xo14h7ZIsZEZ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS3Ayc0ZzeUdSN1ZjZGM5MjMxWk9maFVsb3loaVp0V1d3Y1M5MkRvRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182534),
('sgxmZ7RlandLLGWC1kda9fGRHdIFxu10vQ4s1IXl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWklrejdsN3AwVzhoNW9PR2dHWUFGZm5HSDgzdk9BWk5aNXVOc3lsRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcz9wZXJfcGFnZT0xMDAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188023),
('sJiN0yHnssOuQdTunrLuOBSWEeTu1zE3XoiR4X2q', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYUF5eVZrcW5NOEtCZ0lrZGZudnU0Wjl6QzdIVFloamNHenh1ME9lWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187218),
('SJLMyiBShK3EeXwRS3NdliUnmSWSxWN2JffvZAUB', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoidVJHWFFLejhmVlZkY0kzUUlmN2ZIdGNCUlJqRTh0TUdWMzVKWDZxYyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185219),
('SKgSs0mj66mxuTAo0krFlGSxB7vomj8a8RwFBUdT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUFKdlBQcFZOUEtFWlo4WVhpUGxKOFFNZDUzRXkwQkZCQnV5ZjJEeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvcGF5cm9sbD9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188033),
('Sl5KrfhUeRhsMK5dmt8HIiCU1bHrSFagtObhzEui', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2pDeGtRZkQ0SFhpMFFma0dkZU5OUzdzVmNWZW53VDRmb0pGQ01WUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790180314),
('SoTDF7IFrm9OcsCSnAlyYWIxnK8rT1S61fYhCvBF', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibHEzWVBhV0cwaGo4WVNZOVFlMThkdFBGa3R1azRQaXFmRmlxTDdMZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182953),
('Sp0dtVBTVy3PDJIZSoxG14QObRZXlOF1yqI8L5Ml', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVlMxd0pBakV1V2U5UUlXZVA4d3o0S1l4MEZIY2dFTm44d2FCeXlvTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vY3JlZGVudGlhbHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185283),
('sQmmJZIxp5xhEPzrc4I7dSdFSv7bq252qppQ0y2v', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGZpQkZMM3pwR1NwVUVoeG1DRzAzTkVZSmVIMVJjWW9aSTYyOE1xSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184365),
('SqNhxp9EIRC2CTN1Eb6hLnTt8z9f4xSieXtk1kEY', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWY1RGdnbmxTTG5zR0R3SkVlemxOM2pMUllqdGVDdlc2b3c1TmtXNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790186893),
('Suq4YCncn0WvWZt1eF6c3qpqRVLqiFVDz0qQeP6V', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieVpVU01BZ1BoZXM2d0xWS0M0cUVEQmR6Nm9SUWhNZEZzNWhlQXoxSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790186873),
('surHJXiVResjFZIm9bcbrkS04NTEgyNoXbECz0Am', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRFlpMlBWT1pST1RHU0lBc21UdThEMU1qZjY5d3YxT2dBcG9WSFQ5SSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2NvbnZlcnNhdGlvbnMvc3RhdGlzdGljcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790184188),
('sut2TBQzJXbHpEf3hyKuVtFLCJcWv9jPki4QvyOS', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWjU5WGNnZWtaMGJPMFlZWGZQeGt4MWVqYTJMSWUwaGpMWDlabXJQNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA5OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL2ludml0YXRpb25zL3ZlcmlmeS9hRWtwUnRoczc0Y2xIbTFKbDVLNTZsbWRNYnIzUkROUWJsZ0RFajJwSFdXdEZEU1NPVWE1OVZOVjBnbDNqYmJVIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790217400),
('sv60gvdo2Qs9MEu1gsNMjOw7IQMfA3wDJDkiErbm', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaU9QdVVKYWtDTWV4QXdIdUNXandPeTJtOW5qN2YyQVE4d0hyTHlsaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182474),
('SwUdYrmjHSTVLij3ms8m9ub1SMwnNUrJNVB991w5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR25sV2dRaE9UeW95MkhUdkxNSXQ4Wkl2M2FCeXdmOUd4bW9LOEdIcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180914),
('sxfhqmfsiK7UnoHF0zMGTMElKhqIEEcwbdkhtQeu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidXczcERoRk9kQWtJNmYyNE9ZZU85MXZGS1lxd3BvcjU3bE9sb1R2ayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3JlcG9ydHMvbG93LXN0b2NrLXN1bW1hcnkiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187938),
('SyyqyZkj5P5QHR0pzFJleeYjSRuYaJ7mO9EgxlLs', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSlNFNDNlcFRxZmIzQ2dUNVZEZkVmSjZYZ1ZJa1B3ckU0Q2J0TFl1VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL3NlcnZpY2VzP3Blcl9wYWdlPTYiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217449),
('T1abjEpCpZzmwdUQBnQFP1CajjGiQHltUcUJe5oe', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicnJuWXFrMXJwYkpNUEdtM0Z6anBneGs3bHlmcmxOSnZlN3Y1Y0tRZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790216907),
('T1asWq64q5Zlt2VLJcnT1ejUsAKE4HqdmEFcYUHA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiamF2cnExcDRYU0pPVnZqMU1OODZ0a0lkSUNhNjg4M1dyNmptZnhQdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2N1c3RvbWVycy8xIjtzOjU6InJvdXRlIjtzOjE0OiJjdXN0b21lcnMuc2hvdyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185457),
('t1SW8v0cG7b4A525b3Cwo9FSZsXxbhTJS2nwHI1l', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiYkxBaEtCRVFBa0I2c1BwWVM2OUI4NDE4MnlHMWF3SXlLdGNkWjFyaiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187139),
('T2g1LGhc2wmhDrRhob9CIbof4DyxoQ8H9gXf3GbT', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVEZVZUw4RXBhamFhTjVUSGFnWlRpVHRUWGd0Vm41c1JpdUl1Nlk1cSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183699),
('t3ivU09MD2EZyE1HTsfUlYO8y8dzmF0n0Vpm256t', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0haRkNhZFp3YjV1UzhhSEh4SHJCMUhibmI0anM1T09YUUx2Y0p3ZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181934),
('t4JR3WZjVxmqMgYThFTERyf0BL2shWnIjt93wC0d', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiam1sRUQxamxJb3FSOXlwNXoyeXZ4MU1JbE5ZSk9KSm1Ha2sycmxEUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187435),
('T8bVz1XkiPwKa2qZCI28GEjdoDIEV6GwgDztY0ht', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR1Q1a3BZakYzZDBBa3B5VUROZXBxRW5rWWFlRjY0a2tRb2pYNTJjMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYW5hbHl0aWNzL29yZGVycy9kaXN0cmlidXRpb24iO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187159),
('t8hPhpxIxe8YTqoPMlbaTbwr1ipxibJqdGxMvWmw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieUVaYktreXVGekpTazV1OG1lN2lBNkM2a1p5dnkwRU8yNlMyYzJ0TCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183009),
('t8SCtFrVsyCUtRw4xZFMX7XcNsa8SrwQGYyOcUDQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaEhTcUMwcEJudEduQkRVWDR1eXpiWXlDbkg5Tlh6VnZjb05iMkJicCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182114),
('t9O2DmcjX8NosqfElU29WsISlHN78d5FY9ULoojL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVlSbmxnaVhzSXZvMERIVTduZHRKWjFxaXVxNmJSSW8xQzlNY0Z5eiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187798),
('tajtM0wfnpysgArZcdgWHAfTm4Qc9970xHydudvb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidVFKZlJadE1NVWg5NnpVS0RORXJPRVFsdmU5UFI0WXd6YzNyY2tJWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcz9wZXJfcGFnZT0xMDAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188155),
('TAL27zJik65N1zPdLef85DQQUhHu4bjSFHO8GVaR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTXV2UzBMUEEwMGlMSzl6S3RVRTdhS29kWkJYOHltemU5TVcxQmlvNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217392),
('TapOVLiAr1cdEw7lf5cgc5bnFmQUmYhCMy4ER5i4', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnQ0UDFZWXNkbTk3MmFjMlMwVnk2cFBRVzczY3NZSWhJUDNTOHBVTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790184181),
('tBsr13P89YkJMK6GcH0186DrqzwkSjmG2dyPuVik', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM1FteU45NEF6M1lhZldIbjVuWXJmTEJ4SVpCZXAzM3RheUxreTNabiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182292),
('td1VbwZAiJev7lfSFb84JfRlMp7jKhA2PB10GWF8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNjFTeDBkMVJ0RzBSaXRJUkZhOUhKM3ByaWtSNWlySlBjU2JnMU1oWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187888),
('TDVcgH0BhVSOXAJkE3mSf4XViraZIESTVqDQaQmH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS0JHU2F3REZsbGJPQXRodWZSSGtJZ0xadG55QnY0cnZESHFvQ01veiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182704),
('tFPhr7D5vIL6iHJBL2x4dnm5NvfX0xAjqy3jdnjq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWk9sVExhSEhFVXVhTWlBclZabmpEdzQ5ejMwUHo3cmdtVXZ1ZW9MZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187352),
('TfUNtGgJMbf0LPyRGz6YoUe8MbrPS6ilLIRASQt6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTlpaa3ZleW9DV0RNOW9YMDNobFNtbURmSlhhcm5WSTEyQjJ0QlIyeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzP3N0YXR1cz1jb21wbGV0ZWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187473),
('tj5B2IkdfSI4mCLJOrhuZ9HeIgPwLeK2kvrcE2r2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjk0bWhrSHBMZVNzR3VERWVuWG9Vd1ZFVTdKdnJYR2laVHdLbnMxMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790216876),
('TKufqIFNPdI31Q5UM2fyVFZoFLXCN8EhfwmOeJIT', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR21MVnozQzZ3OGNNc20zOG11RFpnY2xUSFQ4VnNVaUZjUFJxTmRrYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180434),
('tLOjt93Z0dmqI6tSO19CLQxj314PcGnbCTww6SKU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN0w2a2FhRU8yRlBnSzdaUExyeDZXZGdDWUNCeDFwWTcybUFadVhRViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvd29yay1zY2hlZHVsZXMiO3M6NToicm91dGUiO3M6MjA6Indvcmstc2NoZWR1bGVzLmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790188080),
('tneAXV1UpXUV3iLgJMHJPTcuX2C4zqr1jqs2TJ4L', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiSEZSWDNHaWtxTVVvY1J6aU9RY2dIQThBSkFzd1BOZE9qRmxkZHRsVyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790186903),
('ToskFPdTjRxyqwxpMl91Id2Hs7phD1h23sB93Lxn', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUlyOXVCUVV4ZjdndVdib2VLdlpnU0o1cGR5Y0VrUTVvektxU1UxdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180794),
('tp0kffnI54ImosLF8JrMqTYOTQ5fDeL76tMGKRnE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZUVJbnVsN1cwSEdBN1c2Y1dwT3BFTHpUaGs0R3Yza2tiQzBpSEhtUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790216967),
('tpnrF8V6k8m9YdcVqaslWdH060ukykpa1Q21tryE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2ZaZGhnWW1LNHp3a0xlMDVzaGZ0bGc3amxJNzdsMmw3dnlXbjVtYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzL2F2YWlsYWJsZS1kZXJtYXRvbG9naXN0cyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185448),
('TpQbwaJ5slwLv2cPuTXeGkNiGF1ekrHUaYjSnjxV', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3pKTXNBZUJVMXhTWW51bUJUN0M4VGtqWHNwQ0dGZDNpZHdvSmdWSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcz9wZXJfcGFnZT0xMDAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188017),
('TPQXG2XStfhkPRXDL1SQCwEYo6SA7yCsgDb6mUNP', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibVdUY1phckcwNlB1c3E4dW5sZllOdGdUaUxRRXNOSWQ1ZUcwNUNzRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184513),
('tpsX0QJZGPxe5YHY3bWgoDn0KxQ8QSAEkcmarfcI', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid1B5VjI0SG03T29hWXNmdFdjdWVmbkZSRmxTVFFRNlk0dVY4ZXNHdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL3JlcG9ydHMvdG9wLWN1c3RvbWVycz9saW1pdD0xMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187892),
('trfXOLJHsTwnvO5aK619FhPPvhbwHYRMNoDYqT1p', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYnFtdlRVWno5NmtlZThXWDlmS1BOSDZzQ2lmcUdlTUR1dEJCOGJnNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187978),
('TroEqTCQV6YqxD9xUItxjJi58cGVsO17yRaBiN2S', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQktaNU10dUFhbENkcnRNeEFUUTZzUmdTR2NZOEVKamMyMTVsbk82RiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183434),
('tRP9uHwJoz42PyfuCdbiVPEyOQAxKSn6VfiNJcg6', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVlncHY5ZUtlQnEySWZEZTVhTTMxODU3YXVVc21jSTkwbG5HeEF6YyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790180914),
('TVcc1ymmfUnF0O6hdYuSKjucO01jLbPPWYhxIJwm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiejZqUGVKd3ZpS3ZldmlOU0UxRmdVRjFiMmtFclVKSlpmYjlhb3dyRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvYXR0ZW5kYW5jZS9teS1zdGF0dXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188129),
('TVF1ovuZU55UV9P0jyvkcU1Exh1hO6wViFhnj2Je', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRVBUcVFscmJ4WXVjOHY1NjNiZ2hKMWdYMXQ1cGVxYjJYSG1BQmZiYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vdGVuYW50cy9zdGF0aXN0aWNzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185228),
('tvlfQEDnudOK7PrcQFPGtiJbRarQdkWi7nCbEnbt', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYThiR1hOa1hxQ3M0T0Vpcmc3TFdJUlV0b1VVdmZITURZVk94dk1IUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182291),
('tVtOIVmt9pj6YoJwCUR5iqgXu8nlKDbaNakpQkVG', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicU04S00yOFJnUHNHU1NGN29Iczh0cXloZ3Y5WFowQXFlNDhFNDl0MiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184634),
('u5PAAGspREfuIanQgpJLMqNb4zDbYqLTiPtTGNLW', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRTdnTTNHZ2xTZ2xXWWxKQnRiUHEwa2thQzZSYjZDUHlPRG5jRWdKVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185174),
('u90rxWqJrwUheKUe3XxD2F9Hj2SlCDqgKyRMrooX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM09VOTJ6cTNKOHk0UUtmcHd3THo2MlhLUEo5a096TnpoTG9uaXZnRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181574),
('U9NXM0rdbKbGKrmGkvWI08xgzXdjCzlhRF6vQxiA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiNFRIOExUQ2hnYk0xTEhSaDRpTGJJRFNQN3RhVWVtbkNoN0ZvV1dMRiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187048),
('UAuTZl9CLqTIiu3eIm7OANeDChI1e5i5ebeul2tp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRGdSdDN2ZDBrd3RrS3VFdHlSZ0M1SWVBWVE2S0ZoZ3IzT0k3Nno4VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcz9wZXJfcGFnZT0xMDAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217267),
('UAWPzyoHxvY4Z5qU4LcjSirywt1jltSlwfvjcJ5W', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZmpRbk5mUWRaWTV0Wm5Pa0NKSk9QcTBOMjY1ckpVVEF1WjdkU201SCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2N1c3RvbWVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MTU6ImN1c3RvbWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185452),
('uc3yFe0mRMqVgtstdIMEbXhOSgPDEbGBt42i76Ur', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0JaMkxrV2lTUzNDa2ozWFRKUVp0N2NZSW40YzcwZDlCaW10ZXE1TyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzL2F2YWlsYWJsZS1kZXJtYXRvbG9naXN0cyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185420),
('uCgrYnQlXbfrWGsuUi9fZcn6aQGy9angBf10pHLX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQm1nWnpmeWhrTE51OGZHZjgxZnlNeUFaNjgwczg1ODNiNEJOT2g5aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187260),
('ucYP8QWNWPdHxMW6gKFqYQZ0mNTEd2CT19BYIlOg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3lrNXQxS1pIN3FST3NOUko2dkxNUlFudXdnZ2xXamhlMzN1N2lmdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL3RhZ3MiO3M6NToicm91dGUiO3M6MTA6InRhZ3MuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185452),
('UE1IJ6YVPCU5V02rQkHSmFasGkFQEBKkyaKzJDyZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMjBtSHhBRHdPcjhFa0ZkWXFrY3VTY3B3bW9pVWIzVHlnUjlmRzJZbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181514),
('UgBtxdqrL73U2ENELQxCcU7VG5LU4SXUg8Ek2xrB', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVEFsSUwxOTZMUTlldWxYSUhISUIxajlLbkhEVFZmOWU4SzNEcUJrNCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187398),
('UgdIsHqxJHo6vZ7ZwVTstMcdCKe75T99QTOJLUgX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibTJUVm1FU0RVemRzeUNGWnJXRk4zQmRVT2VEcjJCR0pDbnFSUnRLZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NoZWR1bGUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187794),
('uGDTm5Pyxj597YbxOKjHsIzBUBtFDvwJ1ON7XTtS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSWtiamdUZDd6VE5GejByc3pxNU9hblVxTFpVOHN2ZkVoTVdnUDZhQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187513),
('UGv4yWx1OuCmxD2DvONwh5dReTfEfuK6UCYYqavV', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWEMyR3RYRmZtOHlzb0c1T1hVc0sxMm9lWVFFYUw4TWdMTVl1ekJBSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790184298),
('UHUWqXSeMG9wQUuV2q951VXWH8lc86EkHOBPTOfN', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidHRCOE1EZ2VWM2swOTRNWXhsUDNGRFJMdFNQT3JoVDFFRUZ4MGxITyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185114),
('UkdGaPKitwERbCQmuxRlomLKY56XcV9Fyh3eUO4A', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUdGWmpoa3paSEFpRkZrYmxuNjFaZ2NMTVBiZDRVRkFLbGtkcURrOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcm9sZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183559),
('UkJA5uYOZMY2ZjdPgt3lBege4KiYFLF7RblaUqj2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZVl4QmxvSUZHS1d5eTY1TjBDMUlYZW1VTVhRUHAwTTNleG0xWEJWRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvcGF5c2xpcHMvbXktcGF5c2xpcHM/cGFnZT0xJnBlcl9wYWdlPTEwIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790188208),
('uLwrs4fc4iGdSNe6l7pD2VZNIkXk1hafBZNkHNNF', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoid08zNlR3NzZqaTVwSzhObDZ2RXdnUUliTzVxM2tpa2tvSWxueUduOSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185212),
('umavyEOVioLe8zOkcKGFCj0KQ6qRRfVxdCMphu9K', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiSUx3U21NOGFiMXhoZlFUVTNYdjh4U2pYVU53WFBVWGkzbkJ6eHNVRSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187293),
('UNboB1UPkcnpOxYzyAY1jR39OdWZGJhdaSCVqN5j', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRTBhUDJIaGFyVjZFd1NJUmRrSjJ2Z2ZucTNRUW9adm5NbENiZ3U4RyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182414),
('UNej2RSUKOzcuK0qp6cms1Wk7IBipKg9yDoDqA5t', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVFheHpWNGVSbXFLRWJhUXFycDhvdHhhQjUxclFMSjVqS0lZaWE2QSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187240),
('UNGsJWHKvKjnW1pDIxwtvfopQuB3eySTY3Rb2OYE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkxIUFlDcWJnS0FSUUREOW9wY0RybzZJZ0NKcERZTDMzMm54T3dUNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187214),
('UodTDPowbHlbpt2Ooa7YVrzocald91zmS2Yp8Xbm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT2I0WDJ0aE5SZ0RQd3BRWUJnZUNnclUyTXphR09QNG81cXNNRVhyZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvd29yay1zY2hlZHVsZXM/cGVyX3BhZ2U9MTAwIjtzOjU6InJvdXRlIjtzOjIwOiJ3b3JrLXNjaGVkdWxlcy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188130);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('UtC7b3DftEvP8wMYcBqwf737fI2eKZ9seBdRMBgP', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibFNURmVyVmRUdlhaY1VIYlpVTGxQY2JGQzZLRE1yTThrVThkbU9OVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vY3JlZGVudGlhbHM/cGVyX3BhZ2U9MSZzdGF0dXM9cGVuZGluZyUyQ3VuZGVyX3JldmlldyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185221),
('UTen4alU2krufF2sZoXeKFkZ9jPyr2jeksPJcePW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGdsS21XekJOb09rc2kzSXFudmNDRDlDUWdjY2VXU2V4djdaWWhHVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187797),
('utgaegCBTUnikbfV1544wK8FB7tZg6zOOknkD5VM', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZVBvMDlDYml0b3pRU0M1R3U3WUhWbXVyUGFaaUMxVTlId0I3eTNpYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185221),
('uu7KrDddUhLRrS7khagilu7fZDmQUNuRjSPPbEwO', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibnhvb2F5YVMxY2JuREc5NnBXYUt0QU8wM0JxWEJLaThrTEZJdUhNeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181694),
('uwK9FlyiehXZzapl3afAxl2mduJAw2wKl7HbAfrT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSWhUMktkMzBLRVZLTGtYR0QzbnNtMHE1cnQySW5kRldudTdqTlVWNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9jaXRpZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187777),
('uYNFOelxUFHNEDEm5DDd6CtBz13KRLdFMCNcSiwK', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVm5XcW9GZVBRUHBFbDRtYnBGZnRScFhzWUpwdW5pVGo2S3o3cWtKNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187333),
('UYqxXLPZyzXaSknnLpf6oP6xo38uBQ0oaBRzePoH', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQjJnZmlxWkR5Zk1mbFVib3U3YVRGNDBSYWx5M0ZVRmlNbDRDVEFVSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL3Rhc2tzP292ZXJkdWU9dHJ1ZSZwZXJfcGFnZT01IjtzOjU6InJvdXRlIjtzOjExOiJ0YXNrcy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184187),
('UzIK5sEKZ8iBIdxifww24ROssu0UrYGZbuKrnyEW', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicVFBZUtuUzZXRFZHcXBhZE1scXY0NXI1cGV5WkFWQUNFbFNDUkN3ayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184214),
('V3M3ULTPs8vI4xHwKTCzxGwBQ4H4FazkOaJiCgUn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1N1TFFQd2hBWmFFbWpJWTVVaWdxV2xCYWwyNkRLdXJCWllhMldRbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzP3N0YXR1cz1wZW5kaW5nIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185449),
('v603XPRhfsBXn36NIPE5zVJDD633mzUgJEBX4LAj', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNVhhVERpNmd1d2tYUEpzMW8zSnFvN0g1MVhHeEVTb1BLcXRiUDJtYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182561),
('va50Jk3gcpuStG0sXDdGMWLMfajjXn2AkG2v12YH', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiRDd4SDd5b1ZuUFJvaDUxZkRMNXVZYUFpR2tWdU5OS2s5akxickN3OCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790184893),
('VAHG1dHL1hY5Udoc2lboffiPpH6iNWHzB1isXgwk', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXJFWXM5d1Nid3psUFFCQVh1ZnJDOGYzQlpLc1hTWmt3Z0djdmJFZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188128),
('VCdHHcuBc5bjlzBh9xntst2v0c6u31RHRj22b0f8', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaks5M0gyM1dtWTRHb1BSWUJzc1ZWM0ZzZ0R2eFVteUlGR2hSbDE3RyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185209),
('VdfLKuJU4GVaZTrytswMuh2AmPhOhbAk6l9guQ6k', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUTZma2lCV0FJRmxBcDIxRjA4VmN1Y05LR2hlQlN2ajc1bHdpN083VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184365),
('VEI6UiVsdUNPt6CaFpnvscVnGSMLGcbjWkbLlDR3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2JkSWVVOTJEMlhCNzdiVWJwRzlSYmxnc0J2ODEyejlBSjhQaTM5ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187515),
('VEu0luIV3E9kgpY8uxj6VPJbVsOZ0jD8lFK0S6Da', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoieDM4Mm4zMm1UT2t3VkpSTDdyZ3pKcFRpaWl4SncwbEE1WFdWa0YyZiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187548),
('VeZVaoTUCBJabJQphrjVvbH7tHjdmmsVhh7kJDQ6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUERibElNdnh5U3pmYnJmVXAya0YxWnhkNE9hTVg1Z21BVUdRUVpWRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187216),
('vGDSlU6MAmIHkK3qRF31Ezey2aBLQwn9PDUaH2SX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibnllS2ludGdxNVR3UVhTU1FWMHU5VTlTbHFQbzdSeFp2MkxxcWk4OSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181394),
('vgzLr4TZzAx91Fky8w0jdEqRinalvY4EoRPM17Nh', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSlk0RVgydjdWcEZ5T3VxOUVWSXg4enpubjZmTUdlVDdxaFNYRjQxZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185236),
('VIuOuYfyEyweKbOXmQBhEivPVOpjfhkZABQcRCXR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVDFrbjJyczd1emtwUFpuQXVHTHM4R29xTnhmRDA0THNQckxvdHVYYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaW52aXRhdGlvbnMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217263),
('VL1bpZOkgOz7P0KaSTMoNVIVRLM9yI8xamSfgdrf', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWxPV21jak12QW1zcnJJWGdva1ZRSVJnajNHazBBQzdGOXRNUEJJNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185275),
('VL7yfhIi6w4W46oirnhA44nq4pGkC4CepVfw5sJC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiemNiRDRldUpVQldMRXZ0SWZyeHpMcmNLR1lxa3ppZTNvVVNidEZMVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180494),
('VLcCAsCB5ZAT14lpJzge2jZO37JkJKbYudQjpGDL', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0tHUmlTdFBkRVZzSnFua0hmRU0yS2FiQmNYWFhWbTkyWVlLamRFTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdGVhbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790184207),
('VM1QX9EfW9x1GRmsdZK8ynQ9VBvrTz3p0GVuUcpp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkp4NTFibDF0R2VpUEZiNGFjWHMxOHBpU0RhUjBhTmtrM3NtU2p1QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182764),
('vMOPMOJZLV7jfyBpEwMV228kcfg6lLfGjCcHEHUe', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGs0V1hqNlBRanFDZmw2N2RyU3BLZ1RtZGluQVZRbmZTelBLN1hWYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185221),
('vow6EdaQwhvHSURL19bFmwU8RUB7soLkQ5r59H3l', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXo3bFpkRWRuWG9CMzdITXFyY2t2SjBabTZnTGVweHNRWmFSVDAweiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790181754),
('vpTy7kbcytuYvC7WeopUgW6DRZxMVsbKzyvzVSUf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTnZXeFBOSHkzR0hvS29qNmJlTE1USVRUS3hHZ2VnZ2RZZTRwMWhzRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187459),
('vRqEZqhxL44yjdMjyugHxVman3KJZ1f1xWeJL72N', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnkydWlJa2UxeGR1czV2V0FoTGhpSjlJcDNwR3BQZVpCbkpSUDBIVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185299),
('vvDnRq9b6xMteUWeWSLltAgGgehuT9DNhZ9nRP2v', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibHRoQXZ3Y01XV2IwRkFyY2thMGd6SkNLMXBKWm9HYWpBZmE3TWhsMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217179),
('vWAhdXgC4A4Ap1Qxn0PspThvhKuywYb9inoqgbfc', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieDl4dkNMNEJaQWdtMmh5VTdMSVJERElrbXp4VVpTMFFzZnlLaVBRViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182591),
('VwBJs2yEJDcque4pmF1V96aK4i38GV3XUULxAzxD', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUnFTY0NIMkxtcmlHTXBRUURVb1VsdDlPYTVWZGRCbE9kUWVlSVpIOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184725),
('vWISTqRW4Vfsmxuzy24JyLCgNs0mDrKRYaLRq6CP', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM2tCbGpvd254c3NpT0NFVjlFamw4RmJvVjVSRk1mdmF0YzhqRmxEeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184965),
('vWoGuSGllgR6szcgw3zkYMAC4rWFLLaQHdT9zSiD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiblJETjRHSlpqVXM2RHM0NHJYWGRFdlpRcmNtV2xUSHlvSzFSZFRMayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185465),
('vx8Ph4DZs5aBSPCQc3CCOjk4x2K7Fn3wk9Vuqbzi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVJ5dGlSSlVxSkhBWWlZYUxpaDhCbk14MGI5Nk5TTVNwWTlFdENhcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3JlcG9ydHMvbW92ZW1lbnQtc3VtbWFyeSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187949),
('vyC3sBb2rGagRVKioZ2jV8x1wzpwtnN8FfJBsl7N', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnFqWXA2dHl5eEZRamhDTmlDcFo4Tkh0dURpNTdkQ1NpeDVoRGZYcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790186992),
('VycOnVmCqN9FbY8RfNRcsXFjBlEXCU7Sp7qpSQt8', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieUNtREJQczdTNTdJUWRycFFwZkdkOWprWXdBeXBmekJOeVJvMXRLRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184860),
('W2mLXSlQg9ZKrsZDaKDXfzUb1oseeKeFWE2Dbuuq', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRFZuRWU5cW5jOWhTUm5YQ1NjQ1J0Qm1WdzN1QldDRGxva1VlOVNSbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185204),
('W8thQDlDESa66w1S1WvKha3uhIJlx7vzzp3CM2ip', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUnROdGRKOVNqbnQyUVpyTVRMdmtGbmYxNEFCdVZjM0RBZ1VVNTYzMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL2RpYWdub3NpcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187202),
('wAYUwHaAD2sp4AzFouJDkA5bwms47N8oGRIR0xvo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWZIdEt5VVdNOEV0UGNLeUJKOHZWdHRYY1hHVHA5THZwblZYYURLaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvYXR0ZW5kYW5jZS9teS1zdGF0dXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188132),
('WBE4gqvbIWVNzQmNmV3rs9KhDk01aA0TaK18iTUD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieUJWbFpITTJSYnk1TnVvcXJsbm9FMjlJdEFRZkV5ZmJmVWlVZFhkZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187141),
('wcabzQtej2XO5dWlh81zUTIFjaBOXCy1pMpSo8F0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicWNOWUxaY3ZZS1dBSEdwZ3REa2hvYWlONkQwZDNUZjZvS0x5eGRTVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182534),
('wD1hHW386WTeYRAoK14aEpdeFT0hungZd8WNdOG1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVd4akF5MVFqdlFqb1J1Unh4NXFFNXUzczlDdGpncUpFejU0c3dmWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217207),
('wE8yozyCGJ8fXEXVoGX9CLWjMHaevYIaOrRMvPWI', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXg5S2F1VlNpemJTS2s4ajNsZjF5bFlGQ3RpU29IUnBPUHJXYzJqTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzL2F2YWlsYWJsZS1kZXJtYXRvbG9naXN0cyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187426),
('WEb4VDXM06sxf9knPrDYhqkql5wfsScxm2IHoe07', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUFoR3lnN1hBNlRIVjlQWjVUZDQ2T2xOY3B6WUhnaEpNcEpOT1VzQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188068),
('wEFtHlr9cG9cJGfzvisZZVgTpMKwSsGM3mAulQf6', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNjZNeXZoSE5xaWRLdFhYRGszYmdnaXFlOWIyUHlBUHZUSkRkUEV3OCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184424),
('wfqLmuPPdTM2EeLgRNuIfX4fzohJHRSnDnReYGwJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiYzdSQzE5R2tDNVJ2QXB4SHU3eElzdmxrQllLNmpQVXpsUHlYMVZ5QyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790188104),
('WG81MQnbz2VR3HVF71AFDZqnFrx9PlkfxjINbXU4', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiNXBHcEZLVVlyNzVIZ0lyV3kxVHhuODF1dmJQbHFmdVBDSFZkUzhMVSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185418),
('Wg8y12kv3wE4uQe8Qpb6g4fX3hTBC2tcU7v50HtK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnJQbDFpY2gybWVmOVFDcnpFb2NSbGxicHF4QTBuU3BCbU5RNGU1eSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvd29yay1zY2hlZHVsZXMiO3M6NToicm91dGUiO3M6MjA6Indvcmstc2NoZWR1bGVzLmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790188104),
('wGnaKxpMK7XlnXRYd03HpqxOg7N6yA1sT6QtRj2d', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWVuWkZ3TFJWZU1GQmdKb1BQYjJRU1ByRDMxOUxrbEJDUVo2YVBieiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185465),
('wI2mCxY1cGekUMe9YO472hlbR0RDAvlGS2PCQ0Vu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieWpLbkpSNmpxbXNYWWZyQlpxbWUxQVRaOGRCQWdvaXVMSVpCWXFqZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181754),
('WjCVVp0IH5MtvfpwYjDscJe1cb6x2IdvOjWEPArT', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSUwwa3VtZFdoMWpFa016U0dIaVdvaVJWY1pLeVRzZWFRMVo4ZVJSYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790183532),
('WJGnYJRZ1QuwC3SSivIXgvrXTfFO1jiPOj59NuTl', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUl0WUQ0R215b3BkcUxVZVlYY2tBQVdvTUozbzlXTWo1OTR1QU1UYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184935),
('wkafzpQ7Hq0Vus5xF9jwPdnYjj6ikguj6YZYc0HK', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWs0ajZyU3lPSEdoaWp3ODZzNVR1N09pbXBud0ZCVlZyWlltbUl6YSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184934),
('WlqLS3hZrf09XEze8jTA4V3FTqperqTCLQzaDzjU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ1Bhc2g0c1JRblhYdUxpU245SUJrQlZXaVBjYk9RdHpGV0VvM2N1TCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187206),
('WNrRo9AqdtNdJ7tPvBUpxDCentbfA0UA7xbKqdpw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicnpmb1JQcVFFS2Y3cFVxTG5yMUs4aUZyUWUxOWV5SVcybmh0ajE2ZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N0b2NrLW1vdmVtZW50cz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187932),
('WNYt0yw0NbjcmRPreqmXRFxZ0Lzqzb0l4EhVrrYA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQVFBVkViOTF3bTBkUXA1bVkyR0dVa2piRTVaUnMzQkkxajZFakFMTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182826),
('wO4KtYMRSU4W6H494l7oek9NeMfRqEpSEN61YAh3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieTlMaGdWakJCdlBRb1MxdHIxaTJiSUd3MVlweGJwRllEY3p2NEZLWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187260),
('wOqMNWhplvOumFt7Xx7YyPO5Ve50KcINxJO6eNU4', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibllaRDZPZDZKaW9SNTdVU052NjNxcmUza01GSWF2aW1reUs1UDBBSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181274),
('WPk7ydRUDGp042BkhozgJGEF0Sb8ppWg7MXASy9H', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiRktIYkUwclpseUhVSDBOVWFjOUVDYlJUeWh2QzJtcjJ6NmM4SDJJYyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185307),
('wQF1tAIOmqFJtOBZbpWvIN3IT74dFjoPleG1OXVw', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGpITnc0ZkF3eTF2Nk1JejlMNXgxT0hCTTNrWHZHM3N5RkZwNHI3aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187086),
('WqoYMB77N04hzqKTsXhvVUTOdyLUXbxMVnm1AfhY', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGFKMEhYQ1FqV2VSaVRBUmJpeUdsQnVBZ0EzS0lFUXFUZ1FDYzBpSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185236),
('wQRtpsfo1ghgQIt7Jek0usTfhCoBeJq2kXRUg9PL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN2dTNGNpZ24zUUtmUzZMNEJxVFN5eGV3eE56NjZJaUtQcThpNFRJayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182174),
('wRFetbDCL7SZb71MaTczzv4WhEMSt7dWxtnvMBbU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVJTdjhEZEMwOHRCcGpYc3ppU3VtTkIzdEI5Y3F2S0s3YXljTmh5WSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3B1cmNoYXNlLW9yZGVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MjE6InB1cmNoYXNlLW9yZGVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187922),
('WVH732pfzy6hvedLjaE5WFYZzhgUtuI8GN8ZhoJe', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWFcyVHBXdTdCSm9SYVBrMVpDbXBteWNXc1YzemRXTXBvQzFuOFNvYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187456),
('wXlHg7ES0noFovXfXPO6ffXlP8ro0zhq7csy9T5O', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUJMM1dsR3pJNHRlZFhoang3NWZyeEpndUc4dGtWd3JaelN6Z0hWTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181814),
('wxnqgYFgnadwHVdAreITwDbxlqvl8LtaHpD1ZF5h', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOU5Ea0ZoTXJpZW43NWJQRjZxdGViR2hXRkNCTXZrellXeGdONFJ4RSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790186902),
('wXPahV9SqLiJpAWC1djpbwkSY0qt5UWsalZcmOb0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0Q5cmpyZzcyM3JzU040QXpaODJ1Mk1UQlVoa2RHazZoWFBsYm9FOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183553),
('x0SPrjd0CJYSwi763jDlLYP0Ze5LmZ6lJoXUv83x', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTXdGcUdKZkJHR3JTd0RsOGpXVWdib1ZPNXZCa2wxd0NQcTVqQVRTaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184394),
('x3yRTO2ZQGCPYKMtSKixbrTUiA0rz79lgUXkmVAJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNW1RUDhhUUZpR2t6MzlZWXFROEVndFZrUmMyOWZSTENzQ2FMcTR1RiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180734),
('x6haxZbkpRyb9jLoVNRD1WSNTqvC0oOczRB2BZY3', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR1lLMmIybHNZVWhVc0hKYkZ5YkNBTXNLOEVOckNTeHF3dkRtakFBWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184860),
('XBfdlVyhYH8TflFy3c1eBUGLNij3B4QLLZN5pQhc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUEZFTEpwVnQySEdEYTFOeldEdVhjajhSUVQ1R2lxeEtwcG9sa213YyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181694),
('xBSm11n8Nr01z1qch7aAZ1oGmFPQpd53gXVEOJPR', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWpNZHpSbXBCczF4VUt0NXpjeHVHOHpQcUE3QUVKbTk1UHo2Ynk2dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187367),
('XdcNZtV0c93PrID33hqVOHNvZDmnbwn2U5nb6x8Q', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2hnUU4zUmQzQm1sY014NEZST2g2aHpvWE1pRVNSWjRKaTFlUGtpZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181814),
('XedWPiOJrGnfeaNuFXKKik10fPXOfPi7eQnCOVaj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSEd2am9GOVVMTGhqeWJwN09pbXpDTEtYYzBQRXJoME5pMXFCRlZmayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187219),
('xfHpoZI56WjM08bgDJC6YFcwRUaGLaA87bdeumVE', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicDBmZjBUT2JtRlJwcUhyWFpaMUhka0NCMk5DWGpxeDRRR25aenNtSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185246),
('XGloGashQx1KTkR521VimVIPL2IspNKO2JkDvth9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib0tNWEdrOUNPR2FSb0doSTkwR2cxd2QzSkhsRFBKN0FkazQyVWVFTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217392),
('Xh5N8sijAX1PxnIAwIzMuOwLajDYPIbbguZQxarg', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTkZXdEJpc2NRMmJXbHoweTBtUUJBalU1QzBjQm1MUjVnZ0VEZU1vUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180974),
('XJQ2WJzs3P0XzbkstnfHFVseXhpbOMigVeAo3Jdl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS01ubmk0RUFJZEs2emdCcFMwRG44Y3dNQ2dzQ01nek1jR08zbkpDWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188098),
('XKTBE02Uz3PvngFM19vTIX54dYCTlh1TJbDBjKoT', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnNSVndUdktnOG1wVlhqUmVJSHpSMnk1NTNvTFlmTlR5aWNzOWMyMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vY3JlZGVudGlhbHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185239),
('xLvfBuOlLsmwc89BnhQQPMy26Y4M9dAecyyHBixq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicTN2WVNRY0RoRFI0Mnd4dEZUdDB2Y3R0b0VISlBYUmNrTGZabEQxcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2N1c3RvbWVycy8xL3RpbWVsaW5lP3BhZ2U9MSZwZXJfcGFnZT0yMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185474),
('xQf4MZGKQGncqtLtrFU20vKeug49ymjt1jzEbz7n', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibW4yZ1k4NnhrQ2ZBaG00ZGRWVUQ5MDBZNVhVVkFteldDUFNWbnl1dSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180974),
('XRCBhnbohXcvPJi9kOdZJT9RE469eglHu7r6H4PG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMUhkNklzdDNoalhRTVJxd1FKc004WVNwYkJvVjJTR1FWMENoQkY1MCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188128),
('xRNj7ZFwJ5L7KksSkdqMi2rF0XKklMMzQkDnJPAS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkNnQVBNZXQzRDdqellBZFdKZmIyZ2UwdkZJRGlRMDdnYll6OHVpNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183008),
('xSRl6yx83XgqWxQyMcL18w17SnKkR2aSg5NP0vRh', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiYkFEMXVvUEh5bDU1UlZta0hxV3VTdU1UUWNLNGhBS0c3QTVRVGU4ayI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790217436),
('xtdV3nVIHZ3Y4D98aQli40NOYpMO5nMATofBGL1Y', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2libFlzRkZieVpTOWt4UnFNWlI0OXVKellNTjBPdEU1RTl3VEpicyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2N1c3RvbWVycy8xL3RpbWVsaW5lP3BhZ2U9MSZwZXJfcGFnZT0yMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185458),
('XToTvNAXHluTLIbwXiaNgI6uI7MSiCs8gqSJmq5O', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaDM2R2ptN3E3TnAzNVVmd3NGQ3Bkd2NvS29ibFkwUUFhWHg1Q3ZVMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187678),
('xtVu7QmE9pOgGAv6xuLAT7YziQUQfbQrBUB1MO8x', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWjU1aHFRdDJObFBTa3JzV2ExdWNrbmdKdm5WVkNaZ3NuZUNUSzR6SCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183133),
('xUijnZIQLtVWq8QYhkV5WG81O9pajYfrintyQMQL', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRmZjcnp3MUZjY2pyUVRKOUlkUERvajA3TEluZHZYMDM2d2t6dldYayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185113),
('xxv2sr2SyiU12ZQ1AAfwmcZvVrFP8J23uLzhfcCX', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieDZOQ0w4SGJiQjV0Y3FiUGF2V2FlcThaSE5KM3JZVHFQT1lITkJicCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185308),
('XYJMilla2Q0DPIBjHAMX7l0H0BvFke3KugfPVYRC', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0NpS3FON3lBUUw0QWdUTzNrbTZnRUxaWkc2aGJrSWJGTHRrRXNVWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185085),
('xZUA2wRY65UQy89bFuZR30U0FLrcxIrDGljTzukT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiemhoZzJIVjBhUW9pTlZLVUdRZ0NmcFIwWnNRS1pMZjV4ZUx4YzFldCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188177),
('Y0npW7V7gwDOOB6c2FW33RuYIT3y7RUxVugYwQm6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzhlekdkWTBjYXpwSVVVMnlxYlZZVnJIOElObHlkM2ZiRjRlWUZSZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181934),
('Y14w91aRFjYOx7mJ0NSx6hJiz8ZfD0VcW5ugD88b', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM2NJZXhYUmJVQ3dUeTFhNjV3ZUJTVFpib2tSbEl0SzZlY1o0V3pLWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184874),
('Y2r12J8P0dqdht7OkdLGBcfNE2RocgstXyKhdhHO', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHdqNzVTVTdLTWJ4VDFlRXBrOXB6MzJJdlJFS3FVRFdDSGdhc3lMZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183549),
('y30eCAyuFHlb7CwAqrWWHqUxCPhCKqc0MMrT5ZMu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicE1LZ0w2Y3l3MUVJcVRNZGxtRzd0cHVibUdUSHdaV1doc2dLOVJ1YyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182210),
('Y4mQxmd1C4V3WnzLM7LfDBvqHrnRI64aL61Np6PN', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTHc2Mk55TEo1YThBQ2pMUVZtUFVyN0V4UzAweFh3QmFkUHlMSU9XTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185299),
('y8CvgPDWY6Vj0HZtC0WTx9Qu1B5donmnaIxEp0ln', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidG10RjZQWHdXa1lua2xydWtRbjkxekFzWENveVhXYlQ3eDhPNHdmQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181634),
('y8qo2gbtIqCn58PjoFgjbNn70xLPXgKc6OD4PL8x', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGdBazE0MW84OEIycVIxTEY2TVVLWkNpV0tLbHM0b014cUpMVEVBYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790182414),
('Y9XFbbkjwHx9mXMWCZrc1CHXBKCmM7Eoh1dxFDbZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0RoNEF1d2ZaWjlYOGZxU3gzUW5NbW83eFFPZ3JWbWp1T3BxOVhaTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790216906),
('YcX2TJal8tP54QhJlF3Rc6QMUxqlLbybIIgqNRgS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWXFVWlkxbW5Rd3BaWjhkTWJWWjROaVVpMUo4SEc2ZTFLdEY5aHREViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvbGVhdmVzL215LWxlYXZlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790188140),
('yD5Yp6CherZeHZGGYKnMvhJSFfNDMhwNmLqP5ePV', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieVZmR3l5VkFaM2RKYmEzRk1hSFgwaVZxa1oyYThkZG1ES3JTMHByMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2N1c3RvbWVycy9zdGF0aXN0aWNzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790184186),
('yf0fnyLvJylVB5COHqOTnyAzCxIDMOO6uJPKVoNN', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicTZsWDBXejFtQXNjTkZkaGR4WWp5YWNiVW5hNkRzNWJ2dHNzbFdKMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184271),
('yFXLmq34G7sOLBKcgsDXPm5meqhGcJEWVJAwzQOb', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2F1aUhzekJCYXpSQnVFdkZ1UkZwa0IydFNuRzZhMUpQRDNmaElaVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187177);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('ygzOZyK38bZ420hvUDeQt0SEoH6wEyXoEVMD8nam', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoick1UOWZzWFlpZzRZanc4cE5JdzdLMW1qZVFkUEtkNDRnSDM0UHhkZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188218),
('YHZSyIR43s54upsJp2QqENydOKp3i3jWHAi8p5jC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZVlyVVVrVHhuM2VWVU1vZVh6UjhMZG5XRWhoZU9Jdm54eGZjNjMzZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181574),
('ykjKRAnDUMdPMMhImnjpSAvuq4Ye4zfzhXjrjoC2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRTdnNkM2RHVHM3Znbnhva3NiRjBWQXVrbmNDWFhabEZKOTgwQnJOOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790183611),
('YkWSczSx6UY3G3b2kAHiV7vMuHfSeHcpMohIAsdj', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoielp0MGNPVnV6SU1Ka0VpWXowaVcwYkNRenA4NW5XU3hqVVhOZlliUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182054),
('YL4QZGXJ296ZD9pLNYgYYePrK3CiZhNiVpRG8fSQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieGlTemtZTFplY2NRdzlWNm5kQ3ZQbnRYZ1M5eTlSMkVqZTJlZDNyTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183674),
('YpbQr8QdTGtPTa3XCGjSsKkPK4yyWdHXXjQlPxmR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieE1UMWNDWlFDZWNzWlhaUFk1U2gwQ0hOUGJENTZsYkRkdGhkMmRBRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvbGVhdmUtYmFsYW5jZXM/eWVhcj0yMDI2IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790188160),
('ypreV8UxYAwV0uJI5hlbygEZTuQRp8AoQb3zvueA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUnVaS3podXl3a21MY2dqbmdhWmNmUHRIOVFucEFXRjd6aEZhdmQ1ZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185495),
('YPVlBw8j0BRqKkBpDCrEUjax6FLZtfsJMhrKsBcB', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzdncllEMG1iS2pUYk13ZGFzdzVsMlVwcXI5MWN0MFZBSGhHT3RucyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185398),
('YtHZbFWuoDsBHtXEkV9MbftH58C7d3bk4ADMKgZq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ29DZXdlTFZzTHhBcjNuOEpYdk1aanN4Y0NpVGNSQjJoS1AyeVEyWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187545),
('YuwrKrcXgf3yXNMCxdtsfAvEPzMSUDoPPZGZUF8L', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaDFQdHB0UlR2VVlEUVdsR2VLakJ0MUJmUXB5Tm5jaWRram5BY21qQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183494),
('YWaJ9Am2wiQU0WpXokhlPySMn9BLfwzDTElEj6uZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjVOaWFPTHB3MWN3OW93VEkxOHdoWmdiMzViQ0REVzJuV1A1azN2RCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181094),
('YWDdRXycJJY9HRX92ebHCf7RXqKfjmrSK0H0XLLS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNE9nSlpCZ0tKN3c5Wk00MUc2TFAzRW1TMG1TdTBKbXZjWjZFSU4xSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187217),
('ywF0fHC1hva8HCRmWkSx0zqzsjqCCQZskXh752Em', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQXFKcVVjUjRLQUtjUEcxWFd3cHBpeE0wYWZNNEgyRFlwR2VCVVp6ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184693),
('yZQxPwzlCZZtjzq6lugvWDo49QiezkSCe4OwXpO3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoienJRTWlQV3lGcFdsSFBubHV4cDREbFlhM3RBektjckJ3SlN1TUN3bSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790185447),
('Z05jxoKN6ujgswoZwJ2SqyHs1OcHIexxxFqGm3rX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVE9CWkdZZzBHVENEU05PWnFkQ3pTZFhkNnI4dzZyazFqTUljNUc4OSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790217296),
('Z28ZVhGjBrZGx5nBWGAchu1qIaEGwYROVWDCkawM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNjRub004NXpQUTljenFOTVpxb2hPWEZ4WGxCVG1RdzhuU0VtZk9SYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181814),
('z3LicOjdqPAW8G9gFGameReeT4edHeipU10q7JMa', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaFl1S1VlZEZhbE1QQWpxTEh4OVF5RlNzMUFQenpId0J1aHJyTzl2ZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181874),
('Z4AAffnnHA3zdHyDTwmk05wwdrH0zl0Q2wiBLHif', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmFLYjladE1FM0hpRnpobDFJM3hoZkR1M3lvQW96a0Y2YkRJNEM1VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184694),
('Z4dCOFAGgcvlIzfFIFG2cVgYVtnd1GDneCVgFj3m', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoianpMeUN5aTQ0WUtCWTlwZE9lbFI1bVdtZ0k2bEhxbE03MTcwNHUwYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188158),
('Z4rk2k7TpQgj9bhRxV8AbUXF4UmxZ3Ru6DxkMEd4', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2ROTmtIT005aUxsUjhwRjBuclpzRlRxVVhZZ21GYm1PcTNIQVZYSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vY3JlZGVudGlhbHM/cGVyX3BhZ2U9MSZzdGF0dXM9cGVuZGluZyUyQ3VuZGVyX3JldmlldyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790185245),
('Z4YoE72LyDOmevHr6MuZZiGfTaqOG7gS33DsdBDp', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzhnTm01N1B4NWFlSzh0QnpOWmtpYTZtQkQxMWFpZk54ZjhNZ1lpOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790183434),
('Z7LUcvZVhXtzWHHklX8mD4lROLMG7L3fnUTSyVR0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2NjcWhUZm04WlBnckdhTFg0NFkyR0ptVjY2eVVUdE5yRDdFakZ3diI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790183070),
('Z8GpZFxPnC8VeoF1dz9trtfundCE9z3PM2clGYeU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibTh5NzRHczRxUDU0c2g4dkoxbXM5bVhGWkpBbFE0YXlKRHZHWXNuRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187455),
('Zaw2WjRq5ZW2YHA1et8BzbmuUnEcHkLL6oQuPZOc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzQydFgyZVlLTlFMQXFkWm1HVjJ3VUJZMmdhODQ2ZVJ6N2x5NEJoWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790181274),
('ZbjlKxWnzLDdo9YbbhidGj6fAod4gqj6hdDTmtKi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWNNUndYMEFUQmxYRFpuRTdDVkJiVTVHeUcwWG1oNnNNdnBHa3VySyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvYXBwcm92YWwtaGllcmFyY2h5IjtzOjU6InJvdXRlIjtzOjI0OiJhcHByb3ZhbC1oaWVyYXJjaHkuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790188211),
('zbwNdF38vQnsqN8H8A02cNAHcVwmgBV2DRdcLR93', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOFpKWjNtb0RadGVjc3p0TEU3Sm1CWjRIaVdWcHQzeW1zSmgzczZLTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184393),
('zCvhKbKRIDaQvYVGxwssJMKlvWEbTYtFmyNzD4Wv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieFpLOE9idWVrNHJJY0xkUno1UUFQbkxOSE9VREloalBBZ3VSeEU2eCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvZW1wbG95ZWVzL3N1bW1hcnkiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188059),
('ZD1fibvLeIh0Tt1jlnEK01fMds5bBfV8jOMTZWOM', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWFROZFhaOFVnYXpNRThMTlE2S2VwaG5BSnFFQWg3WDczYnp0QTFkciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790182653),
('ZE95rlMyOCJVeHpodYTXJQR6Nj6bvI08saAWThN0', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNXJHT1NRMldVVGhjem9KRkxSdm5FaW1PQU90bnBuM3J4eTM2Rk9qZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184785),
('zgFmwMYaV9Edf66VCWmJBwvYnFRmejYH8uCGAfO0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidzFvUHA2Zmc5NzFLNzlDTUlZaWhndk15Q01KbEVyOUpGSmI3aWFVUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790216819),
('zhp6I4IbcdF9zh9Gr1X0zgUpbOPbMwLU8CoK8rsa', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWEY2ZkRxTHlkdWxaTVMwd3RxaG5lQ2lqN05Vc3k1WkdjZHFvdzhiTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790187832),
('zjcCjNxDUNyMotfz7SwNNCkQFqDXzDykF3NnIm0y', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibTdrdVVpdm9Md0VsUnkxNGNTcHRlWmFvRktidTFPbGFVN0NMT0FDRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790184753),
('zJVsGgpZhkeyJlh8kBs3o6KgMaPVXax0dshcGn6o', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXlzT1B1S1NMMWt3bXRaN0dFZGRZOVc2TnRVdTlyd2RhQ2xnQWdYWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790185264),
('zKa179AeRUtu2Z8zfSNZ1S0QOyMNcCOg8lk5OcqT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTzZFdlZzVU1tRldDY3VnT2t5WGZkaFFQVkk4eUtlMHY5NTk2bHlOaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790187205),
('ZKPGOj1DlmfuAJ1LmevVStbueZD6ceezPzES4lPl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib0VhQXhjQjBSeW16OWVFS2tUb1Z6OU1TR29nd3Y2SHlpbHk3NWFGOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaW52aXRhdGlvbnMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790188061),
('ZP83MKMlrud3bn718Io8kd0y9duy1E8FXNJoDlhN', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGtwTEVhUm9nakZFdDRIUVppVm5xald2Z1JyVFo4VXh6TWFHUHlDYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790216966),
('ZRGz5bOVNh3uBdSFAIeySDCgdz4JfTAEDwKn1U8a', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOFNKbFhXSnFaS1N5VXhmZ2ZFS0ZBQXJrNUhDanVWeUtGaWlkZXJ3aSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790180614),
('zRhDpfsg5FMd7IpxJ1Q74mCOakaf8Bt0VuzyNJlB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ2s5V2o4Y2VoMklKUFFpMXBKS0VScERDaWpxOURoaDZPN3hoTEVZUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187200),
('ZYwBKYwsAVeSr73ydFl1XmvKbhAyprE1uNiYLvLw', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUUpsTFBpVklDZWtTZUtGYXJTUkViRDgwTmxWcjNMODlwamRqR3BZTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790187086);

-- --------------------------------------------------------

--
-- Table structure for table `tenants`
--

CREATE TABLE `tenants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `billing_email` varchar(255) DEFAULT NULL,
  `subscription_plan` enum('free','basic','premium','enterprise') NOT NULL DEFAULT 'free',
  `subscription_expires_at` timestamp NULL DEFAULT NULL,
  `trial_ends_at` timestamp NULL DEFAULT NULL,
  `settings` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`settings`)),
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tenants`
--

INSERT INTO `tenants` (`id`, `name`, `slug`, `billing_email`, `subscription_plan`, `subscription_expires_at`, `trial_ends_at`, `settings`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'DermaCare Clinic', 'dermacare-clinic-oqeygl', 'Ychickolegaspi+DermaCare@gmail.com', 'free', NULL, NULL, NULL, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL),
(2, 'Cavite Skin & Wellness Clinic', 'cavite-skin-wellness-clinic-qh28nx', 'lta.yftlegaspi@gmail.com', 'free', NULL, NULL, NULL, 1, '2026-09-10 13:03:04', '2026-09-10 13:03:04', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tenant_subscriptions`
--

CREATE TABLE `tenant_subscriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `plan` enum('basic','premium','enterprise') NOT NULL,
  `price_at_purchase` decimal(10,2) NOT NULL,
  `starts_at` timestamp NULL DEFAULT NULL,
  `ends_at` timestamp NULL DEFAULT NULL,
  `status` enum('active','expired','cancelled') NOT NULL DEFAULT 'active',
  `payment_reference` varchar(255) DEFAULT NULL,
  `auto_renew` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `user_type` enum('platform_admin','super_admin','owner','branch_manager','clinic_admin','clinic_manager','dermatologist','staff','patient') NOT NULL,
  `access_level` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0 = super admin (no RBAC), 1 = normal (RBAC required)',
  `is_approved` tinyint(1) NOT NULL DEFAULT 0,
  `approval_status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `rejection_reason` text DEFAULT NULL,
  `profile_photo_path` varchar(2048) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` enum('male','female','other','prefer_not_to_say') DEFAULT NULL,
  `status` enum('active','suspended','inactive') NOT NULL DEFAULT 'active',
  `invited_by_clinic_id` bigint(20) UNSIGNED DEFAULT NULL,
  `invited_by_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_also_dermatologist` tinyint(1) NOT NULL DEFAULT 0,
  `dermatologist_status` enum('none','pending','approved','rejected') NOT NULL DEFAULT 'none',
  `last_login_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `tenant_id`, `name`, `email`, `email_verified_at`, `password`, `user_type`, `access_level`, `is_approved`, `approval_status`, `rejection_reason`, `profile_photo_path`, `phone_number`, `date_of_birth`, `gender`, `status`, `invited_by_clinic_id`, `invited_by_user_id`, `is_also_dermatologist`, `dermatologist_status`, `last_login_at`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, NULL, 'Platform Admin', 'admin@dermaapp.com', '2026-09-09 06:46:27', '$2y$12$DzT/WoE/L6qujzUTlkUvV.PEIwhnniSq9UiaWW0UNxEM/iOj/27xy', 'platform_admin', 0, 1, 'approved', NULL, NULL, '09123456789', NULL, NULL, 'active', NULL, NULL, 0, 'none', '2026-09-23 17:40:19', NULL, '2026-09-09 06:46:27', '2026-09-23 17:40:19', NULL),
(2, 1, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', '2026-09-09 14:16:33', '$2y$12$Sbs4QRUihfjPoY3CtogRheeyuPsvvgrxKLxJzKnfqF3gWKXGBAIEG', 'owner', 1, 1, 'approved', NULL, NULL, '09179677648', NULL, NULL, 'active', NULL, NULL, 1, 'approved', '2026-09-23 18:17:34', NULL, '2026-09-09 06:47:01', '2026-09-23 18:17:34', NULL),
(3, NULL, 'Karen Angela Carullo', 'karencarullo00@gmail.com', '2026-09-09 16:49:10', '$2y$12$HMrZ6XpJ/Ygkz2UVsiRqAO.G6lgyvJOAHTJUSm4Oys6VCDgoSBoxK', 'patient', 1, 0, 'pending', NULL, NULL, '09913796477', '2005-04-28', 'female', 'active', NULL, NULL, 0, 'none', '2026-09-23 15:32:30', NULL, '2026-09-09 16:48:50', '2026-09-23 15:32:30', NULL),
(4, 2, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', NULL, '$2y$12$6H5KMveWrJ8sTwaoxvf1dOPGnZn6YMx7WNrYdGzJI7V5gp71wc4/W', 'owner', 1, 0, 'pending', NULL, NULL, '09695908385', NULL, NULL, 'active', NULL, NULL, 0, 'none', '2026-09-23 17:23:00', NULL, '2026-09-10 12:59:54', '2026-09-23 17:23:00', NULL),
(5, 2, 'Cristal Villanueva', 'dermaapp.staff@gmail.com', '2026-09-10 13:34:57', '$2y$12$y/js3nuZCo5qC3BslThwLuYQq8tvFMrRXiiyTGgDsbGrrtw.bAsp6', 'staff', 1, 1, 'approved', NULL, NULL, '09171234567', NULL, NULL, 'active', 2, 4, 0, 'none', '2026-09-23 14:12:51', NULL, '2026-09-10 13:34:57', '2026-09-23 14:12:51', NULL),
(6, NULL, 'Renee Louise Urbano', 'louiseurbano0@gmail.com', '2026-09-21 16:26:04', '$2y$12$M5zbuzJrZz5HukcEhCvzhupJJRCYTGpnnouD/DoUT8QFhhqtSZhRy', 'patient', 1, 0, 'pending', NULL, NULL, '09396759501', NULL, NULL, 'active', NULL, NULL, 0, 'none', '2026-09-21 16:49:15', NULL, '2026-09-21 16:25:09', '2026-09-21 16:49:15', NULL),
(7, 2, 'Dr. Maria Elena Santos', 'legaspi.ychicko090604@gmail.com', '2026-09-23 17:25:55', '$2y$12$h2X3LY/4mO8U6KeKvrQhS./wEKAjcjgQIje4PSivkIt/C1O4.dSr2', 'dermatologist', 1, 1, 'approved', NULL, NULL, '09179677648', NULL, NULL, 'active', 2, 4, 0, 'approved', '2026-09-23 18:16:52', NULL, '2026-09-23 17:25:55', '2026-09-23 18:16:52', NULL),
(8, 1, 'Aleyah Laureles', 'aleyahderma@gmail.com', '2026-09-24 02:37:16', '$2y$12$pjsyroeLVGiiujjtUxD6vuaZTihv94oIT4lE9uo/PutOWrqSwIpXu', 'staff', 1, 1, 'approved', NULL, NULL, '09695908385', NULL, NULL, 'active', 1, 2, 0, 'none', NULL, NULL, '2026-09-24 02:37:16', '2026-09-24 02:37:16', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `addresses_user_id_is_default_index` (`user_id`,`is_default`);

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `appointments_appointment_number_unique` (`appointment_number`),
  ADD KEY `appointments_service_id_foreign` (`service_id`),
  ADD KEY `appointments_consultation_id_foreign` (`consultation_id`),
  ADD KEY `appointments_cancelled_by_foreign` (`cancelled_by`),
  ADD KEY `appointments_patient_id_status_index` (`patient_id`,`status`),
  ADD KEY `appointments_clinic_id_appointment_date_index` (`clinic_id`,`appointment_date`),
  ADD KEY `appointments_dermatologist_id_appointment_date_index` (`dermatologist_id`,`appointment_date`),
  ADD KEY `appointments_appointment_date_index` (`appointment_date`),
  ADD KEY `appointments_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `audit_logs_tenant_id_created_at_index` (`tenant_id`,`created_at`),
  ADD KEY `audit_logs_user_id_created_at_index` (`user_id`,`created_at`),
  ADD KEY `audit_logs_action_created_at_index` (`action`,`created_at`),
  ADD KEY `audit_logs_action_category_created_at_index` (`action_category`,`created_at`),
  ADD KEY `audit_logs_auditable_type_auditable_id_index` (`auditable_type`,`auditable_id`),
  ADD KEY `audit_logs_created_at_index` (`created_at`);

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
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_clinic_id_foreign` (`clinic_id`),
  ADD KEY `carts_user_id_index` (`user_id`),
  ADD KEY `carts_status_index` (`status`),
  ADD KEY `carts_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cart_items_cart_id_product_id_unique` (`cart_id`,`product_id`),
  ADD KEY `cart_items_product_id_foreign` (`product_id`),
  ADD KEY `cart_items_cart_id_index` (`cart_id`);

--
-- Indexes for table `clinics`
--
ALTER TABLE `clinics`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `clinics_slug_unique` (`slug`),
  ADD KEY `clinics_slug_index` (`slug`),
  ADD KEY `clinics_is_active_index` (`is_active`),
  ADD KEY `clinics_approved_by_foreign` (`approved_by`),
  ADD KEY `clinics_owner_id_index` (`owner_id`),
  ADD KEY `clinics_setup_status_index` (`setup_status`),
  ADD KEY `clinics_tenant_id_index` (`tenant_id`);
ALTER TABLE `clinics` ADD FULLTEXT KEY `clinics_name_description_fulltext` (`name`,`description`);

--
-- Indexes for table `clinic_holidays`
--
ALTER TABLE `clinic_holidays`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `clinic_holidays_clinic_id_date_unique` (`clinic_id`,`date`),
  ADD KEY `clinic_holidays_tenant_id_foreign` (`tenant_id`),
  ADD KEY `clinic_holidays_date_index` (`date`);

--
-- Indexes for table `clinic_invitations`
--
ALTER TABLE `clinic_invitations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `clinic_invitations_token_unique` (`token`),
  ADD KEY `clinic_invitations_invited_by_foreign` (`invited_by`),
  ADD KEY `clinic_invitations_email_status_index` (`email`,`status`),
  ADD KEY `clinic_invitations_clinic_id_status_index` (`clinic_id`,`status`);

--
-- Indexes for table `clinic_users`
--
ALTER TABLE `clinic_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `clinic_users_clinic_id_user_id_unique` (`clinic_id`,`user_id`),
  ADD KEY `clinic_users_clinic_id_index` (`clinic_id`),
  ADD KEY `clinic_users_user_id_index` (`user_id`);

--
-- Indexes for table `consultations`
--
ALTER TABLE `consultations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `consultations_consultation_number_unique` (`consultation_number`),
  ADD KEY `consultations_clinic_id_foreign` (`clinic_id`),
  ADD KEY `consultations_consultation_number_index` (`consultation_number`),
  ADD KEY `consultations_patient_id_index` (`patient_id`),
  ADD KEY `consultations_dermatologist_id_index` (`dermatologist_id`),
  ADD KEY `consultations_status_index` (`status`),
  ADD KEY `consultations_requested_at_index` (`requested_at`),
  ADD KEY `consultations_scheduled_at_index` (`scheduled_at`),
  ADD KEY `consultations_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `consultation_images`
--
ALTER TABLE `consultation_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `consultation_images_consultation_id_index` (`consultation_id`),
  ADD KEY `consultation_images_image_type_index` (`image_type`);

--
-- Indexes for table `consultation_messages`
--
ALTER TABLE `consultation_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `consultation_messages_consultation_id_index` (`consultation_id`),
  ADD KEY `consultation_messages_sender_id_index` (`sender_id`),
  ADD KEY `consultation_messages_is_read_index` (`is_read`),
  ADD KEY `consultation_messages_created_at_index` (`created_at`),
  ADD KEY `consultation_messages_product_id_index` (`product_id`),
  ADD KEY `consultation_messages_service_id_index` (`service_id`);

--
-- Indexes for table `credential_submissions`
--
ALTER TABLE `credential_submissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `credential_submissions_reviewed_by_foreign` (`reviewed_by`),
  ADD KEY `credential_submissions_user_id_index` (`user_id`),
  ADD KEY `credential_submissions_status_index` (`status`),
  ADD KEY `credential_submissions_credential_type_index` (`credential_type`),
  ADD KEY `credential_submissions_clinic_id_index` (`clinic_id`);

--
-- Indexes for table `crm_conversations`
--
ALTER TABLE `crm_conversations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `crm_conversations_user_id_foreign` (`user_id`),
  ADD KEY `crm_conversations_assigned_to_foreign` (`assigned_to`),
  ADD KEY `crm_conversations_related_type_related_id_index` (`related_type`,`related_id`),
  ADD KEY `crm_conversations_tenant_id_status_index` (`tenant_id`,`status`),
  ADD KEY `crm_conversations_tenant_id_user_id_index` (`tenant_id`,`user_id`),
  ADD KEY `crm_conversations_tenant_id_assigned_to_index` (`tenant_id`,`assigned_to`),
  ADD KEY `crm_conversations_customer_id_foreign` (`customer_id`);

--
-- Indexes for table `crm_customers`
--
ALTER TABLE `crm_customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `crm_customers_tenant_id_user_id_unique` (`tenant_id`,`user_id`),
  ADD KEY `crm_customers_user_id_foreign` (`user_id`),
  ADD KEY `crm_customers_tenant_id_status_index` (`tenant_id`,`status`),
  ADD KEY `crm_customers_tenant_id_segment_index` (`tenant_id`,`segment`);

--
-- Indexes for table `crm_customer_tag`
--
ALTER TABLE `crm_customer_tag`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `crm_customer_tag_customer_id_tag_id_unique` (`customer_id`,`tag_id`),
  ADD KEY `crm_customer_tag_tag_id_foreign` (`tag_id`);

--
-- Indexes for table `crm_interactions`
--
ALTER TABLE `crm_interactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `crm_interactions_user_id_foreign` (`user_id`),
  ADD KEY `crm_interactions_related_type_related_id_index` (`related_type`,`related_id`),
  ADD KEY `crm_interactions_tenant_id_customer_id_index` (`tenant_id`,`customer_id`),
  ADD KEY `crm_interactions_customer_id_type_index` (`customer_id`,`type`);

--
-- Indexes for table `crm_messages`
--
ALTER TABLE `crm_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `crm_messages_conversation_id_index` (`conversation_id`),
  ADD KEY `crm_messages_sender_id_index` (`sender_id`),
  ADD KEY `crm_messages_is_read_index` (`is_read`),
  ADD KEY `crm_messages_created_at_index` (`created_at`);

--
-- Indexes for table `crm_tags`
--
ALTER TABLE `crm_tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `crm_tags_tenant_id_name_unique` (`tenant_id`,`name`);

--
-- Indexes for table `crm_tasks`
--
ALTER TABLE `crm_tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `crm_tasks_customer_id_foreign` (`customer_id`),
  ADD KEY `crm_tasks_tenant_id_status_index` (`tenant_id`,`status`),
  ADD KEY `crm_tasks_assigned_to_status_index` (`assigned_to`,`status`),
  ADD KEY `crm_tasks_tenant_id_due_date_index` (`tenant_id`,`due_date`);

--
-- Indexes for table `dermatologist_blocked_dates`
--
ALTER TABLE `dermatologist_blocked_dates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `derm_blocked_unique` (`dermatologist_id`,`blocked_date`,`start_time`),
  ADD KEY `dermatologist_blocked_dates_dermatologist_id_index` (`dermatologist_id`),
  ADD KEY `dermatologist_blocked_dates_blocked_date_index` (`blocked_date`);

--
-- Indexes for table `dermatologist_break_times`
--
ALTER TABLE `dermatologist_break_times`
  ADD PRIMARY KEY (`id`),
  ADD KEY `dermatologist_break_times_dermatologist_id_day_of_week_index` (`dermatologist_id`,`day_of_week`);

--
-- Indexes for table `dermatologist_profiles`
--
ALTER TABLE `dermatologist_profiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `dermatologist_profiles_user_id_index` (`user_id`),
  ADD KEY `dermatologist_profiles_average_rating_index` (`average_rating`),
  ADD KEY `dermatologist_profiles_is_accepting_patients_index` (`is_accepting_patients`);

--
-- Indexes for table `dermatologist_schedules`
--
ALTER TABLE `dermatologist_schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `dermatologist_schedules_dermatologist_id_index` (`dermatologist_id`),
  ADD KEY `dermatologist_schedules_dermatologist_id_day_of_week_index` (`dermatologist_id`,`day_of_week`),
  ADD KEY `dermatologist_schedules_is_active_index` (`is_active`);

--
-- Indexes for table `diagnoses`
--
ALTER TABLE `diagnoses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `diagnoses_consultation_id_index` (`consultation_id`),
  ADD KEY `diagnoses_dermatologist_id_index` (`dermatologist_id`);

--
-- Indexes for table `dss_product_conditions`
--
ALTER TABLE `dss_product_conditions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dss_product_conditions_product_id_condition_id_unique` (`product_id`,`condition_id`),
  ADD KEY `dss_product_conditions_condition_id_foreign` (`condition_id`);

--
-- Indexes for table `dss_service_conditions`
--
ALTER TABLE `dss_service_conditions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dss_service_conditions_service_id_condition_id_unique` (`service_id`,`condition_id`),
  ADD KEY `dss_service_conditions_condition_id_foreign` (`condition_id`);

--
-- Indexes for table `dss_skin_conditions`
--
ALTER TABLE `dss_skin_conditions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dss_skin_conditions_name_unique` (`name`),
  ADD UNIQUE KEY `dss_skin_conditions_slug_unique` (`slug`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `hr_applications`
--
ALTER TABLE `hr_applications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hr_applications_reviewer_id_foreign` (`reviewer_id`),
  ADD KEY `hr_applications_tenant_id_status_index` (`tenant_id`,`status`),
  ADD KEY `hr_applications_job_posting_id_status_index` (`job_posting_id`,`status`),
  ADD KEY `hr_applications_applicant_email_index` (`applicant_email`);

--
-- Indexes for table `hr_approval_hierarchies`
--
ALTER TABLE `hr_approval_hierarchies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hr_approvals_unique` (`tenant_id`,`approval_type`,`level`,`approver_id`),
  ADD KEY `hr_approval_hierarchies_approver_id_foreign` (`approver_id`),
  ADD KEY `hr_approval_hierarchies_tenant_id_approval_type_is_active_index` (`tenant_id`,`approval_type`,`is_active`);

--
-- Indexes for table `hr_departments`
--
ALTER TABLE `hr_departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hr_departments_tenant_id_code_unique` (`tenant_id`,`code`),
  ADD KEY `hr_departments_clinic_id_foreign` (`clinic_id`),
  ADD KEY `hr_departments_tenant_id_is_active_index` (`tenant_id`,`is_active`),
  ADD KEY `hr_departments_head_employee_id_foreign` (`head_employee_id`);

--
-- Indexes for table `hr_employees`
--
ALTER TABLE `hr_employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hr_employees_user_id_unique` (`user_id`),
  ADD UNIQUE KEY `hr_employees_tenant_id_employee_number_unique` (`tenant_id`,`employee_number`),
  ADD KEY `hr_employees_department_id_foreign` (`department_id`),
  ADD KEY `hr_employees_position_id_foreign` (`position_id`),
  ADD KEY `hr_employees_tenant_id_employment_status_index` (`tenant_id`,`employment_status`),
  ADD KEY `hr_employees_tenant_id_department_id_index` (`tenant_id`,`department_id`),
  ADD KEY `hr_employees_work_schedule_id_foreign` (`work_schedule_id`),
  ADD KEY `hr_employees_clinic_id_foreign` (`clinic_id`);

--
-- Indexes for table `hr_interviews`
--
ALTER TABLE `hr_interviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hr_interviews_interviewer_id_foreign` (`interviewer_id`),
  ADD KEY `hr_interviews_tenant_id_status_index` (`tenant_id`,`status`),
  ADD KEY `hr_interviews_application_id_status_index` (`application_id`,`status`);

--
-- Indexes for table `hr_job_postings`
--
ALTER TABLE `hr_job_postings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hr_job_postings_position_id_foreign` (`position_id`),
  ADD KEY `hr_job_postings_tenant_id_status_index` (`tenant_id`,`status`),
  ADD KEY `hr_job_postings_clinic_id_status_index` (`clinic_id`,`status`);

--
-- Indexes for table `hr_leave_balances`
--
ALTER TABLE `hr_leave_balances`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hr_leave_balances_employee_id_leave_type_id_year_unique` (`employee_id`,`leave_type_id`,`year`),
  ADD KEY `hr_leave_balances_leave_type_id_foreign` (`leave_type_id`),
  ADD KEY `hr_leave_balances_tenant_id_year_index` (`tenant_id`,`year`);

--
-- Indexes for table `hr_leave_requests`
--
ALTER TABLE `hr_leave_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hr_leave_requests_employee_id_foreign` (`employee_id`),
  ADD KEY `hr_leave_requests_leave_type_id_foreign` (`leave_type_id`),
  ADD KEY `hr_leave_requests_reviewed_by_foreign` (`reviewed_by`),
  ADD KEY `hr_leave_requests_tenant_id_employee_id_status_index` (`tenant_id`,`employee_id`,`status`),
  ADD KEY `hr_leave_requests_tenant_id_start_date_end_date_index` (`tenant_id`,`start_date`,`end_date`),
  ADD KEY `hr_leave_requests_clinic_id_foreign` (`clinic_id`);

--
-- Indexes for table `hr_leave_types`
--
ALTER TABLE `hr_leave_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hr_leave_types_tenant_id_code_unique` (`tenant_id`,`code`),
  ADD KEY `hr_leave_types_tenant_id_is_active_index` (`tenant_id`,`is_active`);

--
-- Indexes for table `hr_payroll_approvals`
--
ALTER TABLE `hr_payroll_approvals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hr_payroll_approvals_tenant_id_foreign` (`tenant_id`),
  ADD KEY `hr_payroll_approvals_payroll_run_id_approval_level_index` (`payroll_run_id`,`approval_level`),
  ADD KEY `hr_payroll_approvals_approver_id_status_index` (`approver_id`,`status`);

--
-- Indexes for table `hr_payroll_configs`
--
ALTER TABLE `hr_payroll_configs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hr_payroll_configs_tenant_id_unique` (`tenant_id`);

--
-- Indexes for table `hr_payroll_items`
--
ALTER TABLE `hr_payroll_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hr_payroll_items_payroll_run_id_employee_id_unique` (`payroll_run_id`,`employee_id`),
  ADD KEY `hr_payroll_items_employee_id_foreign` (`employee_id`),
  ADD KEY `hr_payroll_items_tenant_id_employee_id_index` (`tenant_id`,`employee_id`);

--
-- Indexes for table `hr_payroll_runs`
--
ALTER TABLE `hr_payroll_runs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hr_payroll_runs_department_id_foreign` (`department_id`),
  ADD KEY `hr_payroll_runs_created_by_foreign` (`created_by`),
  ADD KEY `hr_payroll_runs_approved_by_foreign` (`approved_by`),
  ADD KEY `hr_payroll_runs_released_by_foreign` (`released_by`),
  ADD KEY `hr_payroll_runs_payroll_number_index` (`payroll_number`),
  ADD KEY `hr_payroll_runs_tenant_id_status_index` (`tenant_id`,`status`),
  ADD KEY `hr_payroll_runs_tenant_id_period_start_period_end_index` (`tenant_id`,`period_start`,`period_end`),
  ADD KEY `hr_payroll_runs_clinic_id_foreign` (`clinic_id`);

--
-- Indexes for table `hr_payslips`
--
ALTER TABLE `hr_payslips`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hr_payslips_payslip_number_unique` (`payslip_number`),
  ADD KEY `hr_payslips_tenant_id_foreign` (`tenant_id`),
  ADD KEY `hr_payslips_payroll_item_id_foreign` (`payroll_item_id`),
  ADD KEY `hr_payslips_employee_id_tenant_id_index` (`employee_id`,`tenant_id`);

--
-- Indexes for table `hr_positions`
--
ALTER TABLE `hr_positions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hr_positions_tenant_id_code_unique` (`tenant_id`,`code`),
  ADD KEY `hr_positions_department_id_foreign` (`department_id`),
  ADD KEY `hr_positions_tenant_id_department_id_index` (`tenant_id`,`department_id`);

--
-- Indexes for table `hr_salary_components`
--
ALTER TABLE `hr_salary_components`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hr_salary_components_tenant_id_code_unique` (`tenant_id`,`code`),
  ADD KEY `hr_salary_components_tenant_id_type_is_active_index` (`tenant_id`,`type`,`is_active`);

--
-- Indexes for table `hr_tickets`
--
ALTER TABLE `hr_tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hr_tickets_user_id_foreign` (`user_id`),
  ADD KEY `hr_tickets_assigned_to_foreign` (`assigned_to`),
  ADD KEY `hr_tickets_tenant_id_status_index` (`tenant_id`,`status`),
  ADD KEY `hr_tickets_tenant_id_user_id_index` (`tenant_id`,`user_id`),
  ADD KEY `hr_tickets_tenant_id_assigned_to_index` (`tenant_id`,`assigned_to`);

--
-- Indexes for table `hr_ticket_messages`
--
ALTER TABLE `hr_ticket_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hr_ticket_messages_hr_ticket_id_index` (`hr_ticket_id`),
  ADD KEY `hr_ticket_messages_sender_id_index` (`sender_id`),
  ADD KEY `hr_ticket_messages_is_read_index` (`is_read`),
  ADD KEY `hr_ticket_messages_created_at_index` (`created_at`);

--
-- Indexes for table `hr_time_entries`
--
ALTER TABLE `hr_time_entries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hr_time_entries_employee_id_date_unique` (`employee_id`,`date`),
  ADD KEY `hr_time_entries_adjusted_by_foreign` (`adjusted_by`),
  ADD KEY `hr_time_entries_tenant_id_employee_id_date_index` (`tenant_id`,`employee_id`,`date`),
  ADD KEY `hr_time_entries_employee_id_status_index` (`employee_id`,`status`),
  ADD KEY `hr_time_entries_clinic_id_foreign` (`clinic_id`),
  ADD KEY `hr_time_entries_overtime_approved_by_foreign` (`overtime_approved_by`),
  ADD KEY `hr_time_entries_overtime_status_is_overtime_legacy_index` (`overtime_status`,`is_overtime_legacy`);

--
-- Indexes for table `hr_work_schedules`
--
ALTER TABLE `hr_work_schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hr_work_schedules_tenant_id_is_active_index` (`tenant_id`,`is_active`);

--
-- Indexes for table `hr_work_schedule_days`
--
ALTER TABLE `hr_work_schedule_days`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hr_work_schedule_days_work_schedule_id_day_of_week_unique` (`work_schedule_id`,`day_of_week`);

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
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_order_number_unique` (`order_number`),
  ADD KEY `orders_cart_id_foreign` (`cart_id`),
  ADD KEY `orders_order_number_index` (`order_number`),
  ADD KEY `orders_user_id_index` (`user_id`),
  ADD KEY `orders_clinic_id_index` (`clinic_id`),
  ADD KEY `orders_status_index` (`status`),
  ADD KEY `orders_payment_status_index` (`payment_status`),
  ADD KEY `orders_created_at_index` (`created_at`),
  ADD KEY `orders_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`),
  ADD KEY `order_items_order_id_index` (`order_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `patients_user_id_unique` (`user_id`),
  ADD KEY `patients_user_id_index` (`user_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `platform_commissions`
--
ALTER TABLE `platform_commissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `platform_commissions_source_type_source_id_index` (`source_type`,`source_id`),
  ADD KEY `platform_commissions_tenant_id_index` (`tenant_id`),
  ADD KEY `platform_commissions_status_index` (`status`),
  ADD KEY `platform_commissions_created_at_index` (`created_at`);

--
-- Indexes for table `platform_settings`
--
ALTER TABLE `platform_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `platform_settings_key_unique` (`key`),
  ADD KEY `platform_settings_group_index` (`group`);

--
-- Indexes for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `prescriptions_diagnosis_id_index` (`diagnosis_id`);

--
-- Indexes for table `prescription_items`
--
ALTER TABLE `prescription_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `prescription_items_prescription_id_index` (`prescription_id`),
  ADD KEY `prescription_items_product_id_index` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_sku_unique` (`sku`),
  ADD KEY `products_clinic_id_index` (`clinic_id`),
  ADD KEY `products_slug_index` (`slug`),
  ADD KEY `products_category_index` (`category`),
  ADD KEY `products_is_active_index` (`is_active`),
  ADD KEY `products_tenant_id_index` (`tenant_id`);
ALTER TABLE `products` ADD FULLTEXT KEY `products_name_description_brand_fulltext` (`name`,`description`,`brand`);

--
-- Indexes for table `referrals`
--
ALTER TABLE `referrals`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `referrals_referral_number_unique` (`referral_number`),
  ADD KEY `referrals_consultation_id_foreign` (`consultation_id`),
  ADD KEY `referrals_tenant_id_foreign` (`tenant_id`),
  ADD KEY `referrals_patient_id_index` (`patient_id`),
  ADD KEY `referrals_referring_dermatologist_id_index` (`referring_dermatologist_id`),
  ADD KEY `referrals_referred_dermatologist_id_index` (`referred_dermatologist_id`),
  ADD KEY `referrals_status_index` (`status`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_tenant_unique` (`name`,`guard_name`,`tenant_id`),
  ADD KEY `roles_tenant_id_name_index` (`tenant_id`,`name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `scm_purchase_orders`
--
ALTER TABLE `scm_purchase_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `scm_purchase_orders_po_number_unique` (`po_number`),
  ADD KEY `scm_purchase_orders_supplier_id_foreign` (`supplier_id`),
  ADD KEY `scm_purchase_orders_clinic_id_foreign` (`clinic_id`),
  ADD KEY `scm_purchase_orders_created_by_foreign` (`created_by`),
  ADD KEY `scm_purchase_orders_approved_by_foreign` (`approved_by`),
  ADD KEY `scm_purchase_orders_tenant_id_status_index` (`tenant_id`,`status`),
  ADD KEY `scm_purchase_orders_tenant_id_supplier_id_index` (`tenant_id`,`supplier_id`),
  ADD KEY `scm_purchase_orders_tenant_id_order_date_index` (`tenant_id`,`order_date`);

--
-- Indexes for table `scm_purchase_order_items`
--
ALTER TABLE `scm_purchase_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `scm_purchase_order_items_purchase_order_id_index` (`purchase_order_id`),
  ADD KEY `scm_purchase_order_items_product_id_index` (`product_id`);

--
-- Indexes for table `scm_stock_movements`
--
ALTER TABLE `scm_stock_movements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `scm_stock_movements_clinic_id_foreign` (`clinic_id`),
  ADD KEY `scm_stock_movements_reference_type_reference_id_index` (`reference_type`,`reference_id`),
  ADD KEY `scm_stock_movements_performed_by_foreign` (`performed_by`),
  ADD KEY `scm_stock_movements_tenant_id_product_id_index` (`tenant_id`,`product_id`),
  ADD KEY `scm_stock_movements_product_id_movement_type_index` (`product_id`,`movement_type`),
  ADD KEY `scm_stock_movements_tenant_id_created_at_index` (`tenant_id`,`created_at`);

--
-- Indexes for table `scm_suppliers`
--
ALTER TABLE `scm_suppliers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `scm_suppliers_tenant_id_code_unique` (`tenant_id`,`code`),
  ADD KEY `scm_suppliers_tenant_id_is_active_index` (`tenant_id`,`is_active`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `services_clinic_id_index` (`clinic_id`),
  ADD KEY `services_slug_index` (`slug`),
  ADD KEY `services_category_index` (`category`),
  ADD KEY `services_is_active_index` (`is_active`),
  ADD KEY `services_tenant_id_index` (`tenant_id`),
  ADD KEY `services_specialty_index` (`specialty`);
ALTER TABLE `services` ADD FULLTEXT KEY `services_name_description_fulltext` (`name`,`description`);

--
-- Indexes for table `service_blocked_dates`
--
ALTER TABLE `service_blocked_dates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `service_blocked_dates_service_id_index` (`service_id`),
  ADD KEY `service_blocked_dates_service_id_blocked_date_index` (`service_id`,`blocked_date`);

--
-- Indexes for table `service_schedules`
--
ALTER TABLE `service_schedules`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `service_schedules_service_id_day_of_week_unique` (`service_id`,`day_of_week`),
  ADD KEY `service_schedules_service_id_index` (`service_id`),
  ADD KEY `service_schedules_service_id_day_of_week_index` (`service_id`,`day_of_week`),
  ADD KEY `service_schedules_is_active_index` (`is_active`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `tenants`
--
ALTER TABLE `tenants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tenants_slug_unique` (`slug`),
  ADD KEY `tenants_slug_index` (`slug`),
  ADD KEY `tenants_subscription_plan_index` (`subscription_plan`),
  ADD KEY `tenants_is_active_index` (`is_active`);

--
-- Indexes for table `tenant_subscriptions`
--
ALTER TABLE `tenant_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tenant_subscriptions_tenant_id_index` (`tenant_id`),
  ADD KEY `tenant_subscriptions_status_index` (`status`),
  ADD KEY `tenant_subscriptions_ends_at_index` (`ends_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_user_type_index` (`user_type`),
  ADD KEY `users_approval_status_index` (`approval_status`),
  ADD KEY `users_status_index` (`status`),
  ADD KEY `users_invited_by_clinic_id_foreign` (`invited_by_clinic_id`),
  ADD KEY `users_invited_by_user_id_foreign` (`invited_by_user_id`),
  ADD KEY `users_tenant_id_index` (`tenant_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=122;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `clinics`
--
ALTER TABLE `clinics`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `clinic_holidays`
--
ALTER TABLE `clinic_holidays`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `clinic_invitations`
--
ALTER TABLE `clinic_invitations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `clinic_users`
--
ALTER TABLE `clinic_users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `consultations`
--
ALTER TABLE `consultations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `consultation_images`
--
ALTER TABLE `consultation_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `consultation_messages`
--
ALTER TABLE `consultation_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `credential_submissions`
--
ALTER TABLE `credential_submissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `crm_conversations`
--
ALTER TABLE `crm_conversations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `crm_customers`
--
ALTER TABLE `crm_customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `crm_customer_tag`
--
ALTER TABLE `crm_customer_tag`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `crm_interactions`
--
ALTER TABLE `crm_interactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `crm_messages`
--
ALTER TABLE `crm_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `crm_tags`
--
ALTER TABLE `crm_tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `crm_tasks`
--
ALTER TABLE `crm_tasks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dermatologist_blocked_dates`
--
ALTER TABLE `dermatologist_blocked_dates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dermatologist_break_times`
--
ALTER TABLE `dermatologist_break_times`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `dermatologist_profiles`
--
ALTER TABLE `dermatologist_profiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `dermatologist_schedules`
--
ALTER TABLE `dermatologist_schedules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `diagnoses`
--
ALTER TABLE `diagnoses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `dss_product_conditions`
--
ALTER TABLE `dss_product_conditions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dss_service_conditions`
--
ALTER TABLE `dss_service_conditions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dss_skin_conditions`
--
ALTER TABLE `dss_skin_conditions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_applications`
--
ALTER TABLE `hr_applications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_approval_hierarchies`
--
ALTER TABLE `hr_approval_hierarchies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hr_departments`
--
ALTER TABLE `hr_departments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `hr_employees`
--
ALTER TABLE `hr_employees`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `hr_interviews`
--
ALTER TABLE `hr_interviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_job_postings`
--
ALTER TABLE `hr_job_postings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_leave_balances`
--
ALTER TABLE `hr_leave_balances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `hr_leave_requests`
--
ALTER TABLE `hr_leave_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_leave_types`
--
ALTER TABLE `hr_leave_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `hr_payroll_approvals`
--
ALTER TABLE `hr_payroll_approvals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_payroll_configs`
--
ALTER TABLE `hr_payroll_configs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `hr_payroll_items`
--
ALTER TABLE `hr_payroll_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_payroll_runs`
--
ALTER TABLE `hr_payroll_runs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_payslips`
--
ALTER TABLE `hr_payslips`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_positions`
--
ALTER TABLE `hr_positions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `hr_salary_components`
--
ALTER TABLE `hr_salary_components`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `hr_tickets`
--
ALTER TABLE `hr_tickets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_ticket_messages`
--
ALTER TABLE `hr_ticket_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_time_entries`
--
ALTER TABLE `hr_time_entries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_work_schedules`
--
ALTER TABLE `hr_work_schedules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `hr_work_schedule_days`
--
ALTER TABLE `hr_work_schedule_days`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=134;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `platform_commissions`
--
ALTER TABLE `platform_commissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `platform_settings`
--
ALTER TABLE `platform_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `prescriptions`
--
ALTER TABLE `prescriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `prescription_items`
--
ALTER TABLE `prescription_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `referrals`
--
ALTER TABLE `referrals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `scm_purchase_orders`
--
ALTER TABLE `scm_purchase_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `scm_purchase_order_items`
--
ALTER TABLE `scm_purchase_order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `scm_stock_movements`
--
ALTER TABLE `scm_stock_movements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `scm_suppliers`
--
ALTER TABLE `scm_suppliers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `service_blocked_dates`
--
ALTER TABLE `service_blocked_dates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `service_schedules`
--
ALTER TABLE `service_schedules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `tenants`
--
ALTER TABLE `tenants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tenant_subscriptions`
--
ALTER TABLE `tenant_subscriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `addresses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_cancelled_by_foreign` FOREIGN KEY (`cancelled_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `appointments_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `appointments_consultation_id_foreign` FOREIGN KEY (`consultation_id`) REFERENCES `consultations` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `appointments_dermatologist_id_foreign` FOREIGN KEY (`dermatologist_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `appointments_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `appointments_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `appointments_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `audit_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `carts_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `clinics`
--
ALTER TABLE `clinics`
  ADD CONSTRAINT `clinics_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `clinics_owner_id_foreign` FOREIGN KEY (`owner_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `clinics_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `clinic_holidays`
--
ALTER TABLE `clinic_holidays`
  ADD CONSTRAINT `clinic_holidays_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `clinic_holidays_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `clinic_invitations`
--
ALTER TABLE `clinic_invitations`
  ADD CONSTRAINT `clinic_invitations_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `clinic_invitations_invited_by_foreign` FOREIGN KEY (`invited_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `clinic_users`
--
ALTER TABLE `clinic_users`
  ADD CONSTRAINT `clinic_users_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `clinic_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `consultations`
--
ALTER TABLE `consultations`
  ADD CONSTRAINT `consultations_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `consultations_dermatologist_id_foreign` FOREIGN KEY (`dermatologist_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `consultations_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `consultations_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `consultation_images`
--
ALTER TABLE `consultation_images`
  ADD CONSTRAINT `consultation_images_consultation_id_foreign` FOREIGN KEY (`consultation_id`) REFERENCES `consultations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `consultation_messages`
--
ALTER TABLE `consultation_messages`
  ADD CONSTRAINT `consultation_messages_consultation_id_foreign` FOREIGN KEY (`consultation_id`) REFERENCES `consultations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `consultation_messages_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `consultation_messages_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `consultation_messages_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `credential_submissions`
--
ALTER TABLE `credential_submissions`
  ADD CONSTRAINT `credential_submissions_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `credential_submissions_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `credential_submissions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `crm_conversations`
--
ALTER TABLE `crm_conversations`
  ADD CONSTRAINT `crm_conversations_assigned_to_foreign` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `crm_conversations_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `crm_customers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `crm_conversations_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `crm_conversations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `crm_customers`
--
ALTER TABLE `crm_customers`
  ADD CONSTRAINT `crm_customers_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `crm_customers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `crm_customer_tag`
--
ALTER TABLE `crm_customer_tag`
  ADD CONSTRAINT `crm_customer_tag_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `crm_customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `crm_customer_tag_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `crm_tags` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `crm_interactions`
--
ALTER TABLE `crm_interactions`
  ADD CONSTRAINT `crm_interactions_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `crm_customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `crm_interactions_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `crm_interactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `crm_messages`
--
ALTER TABLE `crm_messages`
  ADD CONSTRAINT `crm_messages_conversation_id_foreign` FOREIGN KEY (`conversation_id`) REFERENCES `crm_conversations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `crm_messages_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `crm_tags`
--
ALTER TABLE `crm_tags`
  ADD CONSTRAINT `crm_tags_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `crm_tasks`
--
ALTER TABLE `crm_tasks`
  ADD CONSTRAINT `crm_tasks_assigned_to_foreign` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `crm_tasks_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `crm_customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `crm_tasks_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `dermatologist_blocked_dates`
--
ALTER TABLE `dermatologist_blocked_dates`
  ADD CONSTRAINT `dermatologist_blocked_dates_dermatologist_id_foreign` FOREIGN KEY (`dermatologist_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `dermatologist_break_times`
--
ALTER TABLE `dermatologist_break_times`
  ADD CONSTRAINT `dermatologist_break_times_dermatologist_id_foreign` FOREIGN KEY (`dermatologist_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `dermatologist_profiles`
--
ALTER TABLE `dermatologist_profiles`
  ADD CONSTRAINT `dermatologist_profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `dermatologist_schedules`
--
ALTER TABLE `dermatologist_schedules`
  ADD CONSTRAINT `dermatologist_schedules_dermatologist_id_foreign` FOREIGN KEY (`dermatologist_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `diagnoses`
--
ALTER TABLE `diagnoses`
  ADD CONSTRAINT `diagnoses_consultation_id_foreign` FOREIGN KEY (`consultation_id`) REFERENCES `consultations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `diagnoses_dermatologist_id_foreign` FOREIGN KEY (`dermatologist_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `dss_product_conditions`
--
ALTER TABLE `dss_product_conditions`
  ADD CONSTRAINT `dss_product_conditions_condition_id_foreign` FOREIGN KEY (`condition_id`) REFERENCES `dss_skin_conditions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `dss_product_conditions_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `dss_service_conditions`
--
ALTER TABLE `dss_service_conditions`
  ADD CONSTRAINT `dss_service_conditions_condition_id_foreign` FOREIGN KEY (`condition_id`) REFERENCES `dss_skin_conditions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `dss_service_conditions_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_applications`
--
ALTER TABLE `hr_applications`
  ADD CONSTRAINT `hr_applications_job_posting_id_foreign` FOREIGN KEY (`job_posting_id`) REFERENCES `hr_job_postings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_applications_reviewer_id_foreign` FOREIGN KEY (`reviewer_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_applications_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_approval_hierarchies`
--
ALTER TABLE `hr_approval_hierarchies`
  ADD CONSTRAINT `hr_approval_hierarchies_approver_id_foreign` FOREIGN KEY (`approver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_approval_hierarchies_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_departments`
--
ALTER TABLE `hr_departments`
  ADD CONSTRAINT `hr_departments_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_departments_head_employee_id_foreign` FOREIGN KEY (`head_employee_id`) REFERENCES `hr_employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_departments_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_employees`
--
ALTER TABLE `hr_employees`
  ADD CONSTRAINT `hr_employees_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_employees_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `hr_departments` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_employees_position_id_foreign` FOREIGN KEY (`position_id`) REFERENCES `hr_positions` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_employees_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_employees_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_employees_work_schedule_id_foreign` FOREIGN KEY (`work_schedule_id`) REFERENCES `hr_work_schedules` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `hr_interviews`
--
ALTER TABLE `hr_interviews`
  ADD CONSTRAINT `hr_interviews_application_id_foreign` FOREIGN KEY (`application_id`) REFERENCES `hr_applications` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_interviews_interviewer_id_foreign` FOREIGN KEY (`interviewer_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_interviews_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_job_postings`
--
ALTER TABLE `hr_job_postings`
  ADD CONSTRAINT `hr_job_postings_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_job_postings_position_id_foreign` FOREIGN KEY (`position_id`) REFERENCES `hr_positions` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_job_postings_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_leave_balances`
--
ALTER TABLE `hr_leave_balances`
  ADD CONSTRAINT `hr_leave_balances_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `hr_employees` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_leave_balances_leave_type_id_foreign` FOREIGN KEY (`leave_type_id`) REFERENCES `hr_leave_types` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_leave_balances_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_leave_requests`
--
ALTER TABLE `hr_leave_requests`
  ADD CONSTRAINT `hr_leave_requests_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_leave_requests_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `hr_employees` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_leave_requests_leave_type_id_foreign` FOREIGN KEY (`leave_type_id`) REFERENCES `hr_leave_types` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_leave_requests_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_leave_requests_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_leave_types`
--
ALTER TABLE `hr_leave_types`
  ADD CONSTRAINT `hr_leave_types_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_payroll_approvals`
--
ALTER TABLE `hr_payroll_approvals`
  ADD CONSTRAINT `hr_payroll_approvals_approver_id_foreign` FOREIGN KEY (`approver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_payroll_approvals_payroll_run_id_foreign` FOREIGN KEY (`payroll_run_id`) REFERENCES `hr_payroll_runs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_payroll_approvals_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_payroll_configs`
--
ALTER TABLE `hr_payroll_configs`
  ADD CONSTRAINT `hr_payroll_configs_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_payroll_items`
--
ALTER TABLE `hr_payroll_items`
  ADD CONSTRAINT `hr_payroll_items_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `hr_employees` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_payroll_items_payroll_run_id_foreign` FOREIGN KEY (`payroll_run_id`) REFERENCES `hr_payroll_runs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_payroll_items_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_payroll_runs`
--
ALTER TABLE `hr_payroll_runs`
  ADD CONSTRAINT `hr_payroll_runs_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_payroll_runs_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_payroll_runs_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_payroll_runs_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `hr_departments` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_payroll_runs_released_by_foreign` FOREIGN KEY (`released_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_payroll_runs_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_payslips`
--
ALTER TABLE `hr_payslips`
  ADD CONSTRAINT `hr_payslips_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `hr_employees` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_payslips_payroll_item_id_foreign` FOREIGN KEY (`payroll_item_id`) REFERENCES `hr_payroll_items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_payslips_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_positions`
--
ALTER TABLE `hr_positions`
  ADD CONSTRAINT `hr_positions_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `hr_departments` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_positions_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_salary_components`
--
ALTER TABLE `hr_salary_components`
  ADD CONSTRAINT `hr_salary_components_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_tickets`
--
ALTER TABLE `hr_tickets`
  ADD CONSTRAINT `hr_tickets_assigned_to_foreign` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_tickets_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_tickets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_ticket_messages`
--
ALTER TABLE `hr_ticket_messages`
  ADD CONSTRAINT `hr_ticket_messages_hr_ticket_id_foreign` FOREIGN KEY (`hr_ticket_id`) REFERENCES `hr_tickets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_ticket_messages_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_time_entries`
--
ALTER TABLE `hr_time_entries`
  ADD CONSTRAINT `hr_time_entries_adjusted_by_foreign` FOREIGN KEY (`adjusted_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_time_entries_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_time_entries_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `hr_employees` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hr_time_entries_overtime_approved_by_foreign` FOREIGN KEY (`overtime_approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hr_time_entries_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hr_work_schedules`
--
ALTER TABLE `hr_work_schedules`
  ADD CONSTRAINT `hr_work_schedules_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `hr_work_schedule_days`
--
ALTER TABLE `hr_work_schedule_days`
  ADD CONSTRAINT `hr_work_schedule_days_work_schedule_id_foreign` FOREIGN KEY (`work_schedule_id`) REFERENCES `hr_work_schedules` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `patients`
--
ALTER TABLE `patients`
  ADD CONSTRAINT `patients_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `platform_commissions`
--
ALTER TABLE `platform_commissions`
  ADD CONSTRAINT `platform_commissions_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD CONSTRAINT `prescriptions_diagnosis_id_foreign` FOREIGN KEY (`diagnosis_id`) REFERENCES `diagnoses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prescription_items`
--
ALTER TABLE `prescription_items`
  ADD CONSTRAINT `prescription_items_prescription_id_foreign` FOREIGN KEY (`prescription_id`) REFERENCES `prescriptions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `prescription_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `referrals`
--
ALTER TABLE `referrals`
  ADD CONSTRAINT `referrals_consultation_id_foreign` FOREIGN KEY (`consultation_id`) REFERENCES `consultations` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `referrals_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `referrals_referred_dermatologist_id_foreign` FOREIGN KEY (`referred_dermatologist_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `referrals_referring_dermatologist_id_foreign` FOREIGN KEY (`referring_dermatologist_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `referrals_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `roles`
--
ALTER TABLE `roles`
  ADD CONSTRAINT `roles_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `scm_purchase_orders`
--
ALTER TABLE `scm_purchase_orders`
  ADD CONSTRAINT `scm_purchase_orders_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `scm_purchase_orders_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `scm_purchase_orders_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `scm_purchase_orders_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `scm_suppliers` (`id`),
  ADD CONSTRAINT `scm_purchase_orders_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `scm_purchase_order_items`
--
ALTER TABLE `scm_purchase_order_items`
  ADD CONSTRAINT `scm_purchase_order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `scm_purchase_order_items_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `scm_purchase_orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `scm_stock_movements`
--
ALTER TABLE `scm_stock_movements`
  ADD CONSTRAINT `scm_stock_movements_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `scm_stock_movements_performed_by_foreign` FOREIGN KEY (`performed_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `scm_stock_movements_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `scm_stock_movements_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `scm_suppliers`
--
ALTER TABLE `scm_suppliers`
  ADD CONSTRAINT `scm_suppliers_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `services`
--
ALTER TABLE `services`
  ADD CONSTRAINT `services_clinic_id_foreign` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `services_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `service_blocked_dates`
--
ALTER TABLE `service_blocked_dates`
  ADD CONSTRAINT `service_blocked_dates_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `service_schedules`
--
ALTER TABLE `service_schedules`
  ADD CONSTRAINT `service_schedules_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tenant_subscriptions`
--
ALTER TABLE `tenant_subscriptions`
  ADD CONSTRAINT `tenant_subscriptions_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_invited_by_clinic_id_foreign` FOREIGN KEY (`invited_by_clinic_id`) REFERENCES `clinics` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `users_invited_by_user_id_foreign` FOREIGN KEY (`invited_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `users_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
