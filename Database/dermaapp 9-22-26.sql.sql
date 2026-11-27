-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Sep 21, 2026 at 07:43 PM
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
(115, NULL, 3, 'Karen Angela Carullo', 'karencarullo00@gmail.com', 'created', 'system', 'App\\Models\\CrmInteraction', 3, 'CrmInteraction #3', NULL, '{\"tenant_id\":1,\"customer_id\":1,\"user_id\":3,\"type\":\"support_chat\",\"subject\":\"I would like to ask about your services\",\"notes\":\"Support conversation initiated by patient.\",\"related_type\":\"App\\\\Models\\\\CrmConversation\",\"related_id\":1,\"updated_at\":\"2026-09-23T01:38:02.000000Z\",\"created_at\":\"2026-09-23T01:38:02.000000Z\",\"id\":3}', 'CrmInteraction #3 was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/patient/support/conversations', NULL, '2026-09-23 01:38:02', '2026-09-23 01:38:02');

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
('dermaappspatie.permission.cache', 'a:3:{s:5:\"alias\";a:7:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";s:1:\"j\";s:9:\"tenant_id\";s:1:\"k\";s:14:\"is_system_role\";s:1:\"l\";s:11:\"description\";}s:11:\"permissions\";a:133:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:10:\"view_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:12:\"manage_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:13:\"suspend_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:22:\"approve_dermatologists\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:19:\"view_system_reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:22:\"manage_system_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:11:\"view_clinic\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:13:\"manage_clinic\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:8;a:4:{s:1:\"a\";i:9;s:1:\"b\";s:19:\"manage_clinic_staff\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:22:\"manage_clinic_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:16:\"view_all_clinics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:19:\"create_consultation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:22:\"view_own_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:27:\"view_assigned_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:22:\"view_all_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:27:\"view_consultation_analytics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:16;a:4:{s:1:\"a\";i:17;s:1:\"b\";s:20:\"conduct_consultation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:18:\"close_consultation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:16:\"create_diagnosis\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:14:\"view_diagnosis\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:6;}}i:20;a:4:{s:1:\"a\";i:21;s:1:\"b\";s:21:\"create_treatment_plan\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:21;a:4:{s:1:\"a\";i:22;s:1:\"b\";s:19:\"view_treatment_plan\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:6;}}i:22;a:4:{s:1:\"a\";i:23;s:1:\"b\";s:7:\"use_dss\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:23;a:4:{s:1:\"a\";i:24;s:1:\"b\";s:15:\"manage_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:24;a:4:{s:1:\"a\";i:25;s:1:\"b\";s:13:\"view_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;}}i:25;a:4:{s:1:\"a\";i:26;s:1:\"b\";s:15:\"browse_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:26;a:4:{s:1:\"a\";i:27;s:1:\"b\";s:15:\"manage_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:27;a:4:{s:1:\"a\";i:28;s:1:\"b\";s:13:\"view_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;}}i:28;a:4:{s:1:\"a\";i:29;s:1:\"b\";s:15:\"browse_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:29;a:4:{s:1:\"a\";i:30;s:1:\"b\";s:12:\"book_service\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:30;a:4:{s:1:\"a\";i:31;s:1:\"b\";s:19:\"manage_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;i:4;i:8;}}i:31;a:4:{s:1:\"a\";i:32;s:1:\"b\";s:24:\"view_clinic_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;i:4;i:8;}}i:32;a:4:{s:1:\"a\";i:33;s:1:\"b\";s:21:\"view_own_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:33;a:4:{s:1:\"a\";i:34;s:1:\"b\";s:16:\"book_appointment\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:34;a:4:{s:1:\"a\";i:35;s:1:\"b\";s:13:\"manage_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:35;a:4:{s:1:\"a\";i:36;s:1:\"b\";s:18:\"view_clinic_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:36;a:4:{s:1:\"a\";i:37;s:1:\"b\";s:15:\"view_own_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:37;a:4:{s:1:\"a\";i:38;s:1:\"b\";s:16:\"process_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;i:4;i:9;}}i:38;a:4:{s:1:\"a\";i:39;s:1:\"b\";s:20:\"confirm_cash_payment\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;i:4;i:8;i:5;i:9;}}i:39;a:4:{s:1:\"a\";i:40;s:1:\"b\";s:20:\"view_clinic_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;i:4;i:8;i:5;i:9;}}i:40;a:4:{s:1:\"a\";i:41;s:1:\"b\";s:17:\"view_own_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:41;a:4:{s:1:\"a\";i:42;s:1:\"b\";s:12:\"make_payment\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:42;a:4:{s:1:\"a\";i:43;s:1:\"b\";s:17:\"view_all_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:43;a:4:{s:1:\"a\";i:44;s:1:\"b\";s:19:\"manage_own_schedule\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:44;a:4:{s:1:\"a\";i:45;s:1:\"b\";s:23:\"manage_service_schedule\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:45;a:4:{s:1:\"a\";i:46;s:1:\"b\";s:17:\"send_chat_message\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:6;i:5;i:7;i:6;i:8;}}i:46;a:4:{s:1:\"a\";i:47;s:1:\"b\";s:19:\"send_recommendation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:4;i:2;i:7;i:3;i:8;}}i:47;a:4:{s:1:\"a\";i:48;s:1:\"b\";s:19:\"view_clinic_reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:48;a:4:{s:1:\"a\";i:49;s:1:\"b\";s:15:\"view_audit_logs\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:49;a:4:{s:1:\"a\";i:50;s:1:\"b\";s:24:\"view_own_medical_records\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:50;a:4:{s:1:\"a\";i:51;s:1:\"b\";s:28:\"view_patient_medical_records\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:4;i:2;i:7;i:3;i:8;}}i:51;a:4:{s:1:\"a\";i:52;s:1:\"b\";s:18:\"manage_own_profile\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:52;a:4:{s:1:\"a\";i:53;s:1:\"b\";s:13:\"submit_review\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:53;a:4:{s:1:\"a\";i:54;s:1:\"b\";s:12:\"view_reviews\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:54;a:4:{s:1:\"a\";i:55;s:1:\"b\";s:20:\"view_dashboard_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:55;a:4:{s:1:\"a\";i:56;s:1:\"b\";s:22:\"view_dashboard_clinics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:56;a:4:{s:1:\"a\";i:57;s:1:\"b\";s:28:\"view_dashboard_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:7;i:5;i:8;}}i:57;a:4:{s:1:\"a\";i:58;s:1:\"b\";s:26:\"view_dashboard_credentials\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:58;a:4:{s:1:\"a\";i:59;s:1:\"b\";s:27:\"view_dashboard_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:59;a:4:{s:1:\"a\";i:60;s:1:\"b\";s:21:\"view_dashboard_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:60;a:4:{s:1:\"a\";i:61;s:1:\"b\";s:23:\"view_dashboard_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:61;a:4:{s:1:\"a\";i:62;s:1:\"b\";s:23:\"view_dashboard_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:62;a:4:{s:1:\"a\";i:63;s:1:\"b\";s:22:\"view_dashboard_revenue\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:63;a:4:{s:1:\"a\";i:64;s:1:\"b\";s:23:\"view_dashboard_schedule\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:64;a:4:{s:1:\"a\";i:65;s:1:\"b\";s:20:\"view_clinic_holidays\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:65;a:4:{s:1:\"a\";i:66;s:1:\"b\";s:22:\"manage_clinic_holidays\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:66;a:4:{s:1:\"a\";i:67;s:1:\"b\";s:19:\"view_hr_departments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:67;a:4:{s:1:\"a\";i:68;s:1:\"b\";s:21:\"manage_hr_departments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:68;a:4:{s:1:\"a\";i:69;s:1:\"b\";s:17:\"view_hr_positions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:69;a:4:{s:1:\"a\";i:70;s:1:\"b\";s:19:\"manage_hr_positions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:70;a:4:{s:1:\"a\";i:71;s:1:\"b\";s:17:\"view_hr_employees\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:71;a:4:{s:1:\"a\";i:72;s:1:\"b\";s:19:\"manage_hr_employees\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:72;a:4:{s:1:\"a\";i:73;s:1:\"b\";s:17:\"view_hr_schedules\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:73;a:4:{s:1:\"a\";i:74;s:1:\"b\";s:19:\"manage_hr_schedules\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:74;a:4:{s:1:\"a\";i:75;s:1:\"b\";s:24:\"manage_hr_payroll_config\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;i:4;i:9;}}i:75;a:4:{s:1:\"a\";i:76;s:1:\"b\";s:18:\"view_hr_attendance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:76;a:4:{s:1:\"a\";i:77;s:1:\"b\";s:20:\"manage_hr_attendance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:77;a:4:{s:1:\"a\";i:78;s:1:\"b\";s:19:\"approve_hr_overtime\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:78;a:4:{s:1:\"a\";i:79;s:1:\"b\";s:12:\"clock_in_out\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;}}i:79;a:4:{s:1:\"a\";i:80;s:1:\"b\";s:19:\"view_hr_leave_types\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:80;a:4:{s:1:\"a\";i:81;s:1:\"b\";s:21:\"manage_hr_leave_types\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:81;a:4:{s:1:\"a\";i:82;s:1:\"b\";s:14:\"view_hr_leaves\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:82;a:4:{s:1:\"a\";i:83;s:1:\"b\";s:16:\"manage_hr_leaves\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:83;a:4:{s:1:\"a\";i:84;s:1:\"b\";s:13:\"request_leave\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;}}i:84;a:4:{s:1:\"a\";i:85;s:1:\"b\";s:15:\"view_own_leaves\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;}}i:85;a:4:{s:1:\"a\";i:86;s:1:\"b\";s:25:\"view_hr_salary_components\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:86;a:4:{s:1:\"a\";i:87;s:1:\"b\";s:27:\"manage_hr_salary_components\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:87;a:4:{s:1:\"a\";i:88;s:1:\"b\";s:15:\"view_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:88;a:4:{s:1:\"a\";i:89;s:1:\"b\";s:17:\"manage_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:89;a:4:{s:1:\"a\";i:90;s:1:\"b\";s:18:\"approve_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;i:4;i:9;}}i:90;a:4:{s:1:\"a\";i:91;s:1:\"b\";s:18:\"release_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;i:4;i:9;}}i:91;a:4:{s:1:\"a\";i:92;s:1:\"b\";s:16:\"view_hr_payslips\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:92;a:4:{s:1:\"a\";i:93;s:1:\"b\";s:17:\"view_own_payslips\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;i:6;i:9;}}i:93;a:4:{s:1:\"a\";i:94;s:1:\"b\";s:23:\"view_approval_hierarchy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;}}i:94;a:4:{s:1:\"a\";i:95;s:1:\"b\";s:25:\"manage_approval_hierarchy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;}}i:95;a:4:{s:1:\"a\";i:96;s:1:\"b\";s:20:\"view_support_tickets\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:96;a:4:{s:1:\"a\";i:97;s:1:\"b\";s:22:\"manage_support_tickets\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:97;a:4:{s:1:\"a\";i:98;s:1:\"b\";s:21:\"create_support_ticket\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:98;a:4:{s:1:\"a\";i:99;s:1:\"b\";s:24:\"view_own_support_tickets\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:99;a:4:{s:1:\"a\";i:100;s:1:\"b\";s:20:\"view_hr_job_postings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:100;a:4:{s:1:\"a\";i:101;s:1:\"b\";s:22:\"manage_hr_job_postings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:101;a:4:{s:1:\"a\";i:102;s:1:\"b\";s:20:\"view_hr_applications\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:102;a:4:{s:1:\"a\";i:103;s:1:\"b\";s:22:\"manage_hr_applications\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:103;a:4:{s:1:\"a\";i:104;s:1:\"b\";s:18:\"view_hr_interviews\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:104;a:4:{s:1:\"a\";i:105;s:1:\"b\";s:20:\"manage_hr_interviews\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:105;a:4:{s:1:\"a\";i:106;s:1:\"b\";s:22:\"view_platform_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:106;a:4:{s:1:\"a\";i:107;s:1:\"b\";s:24:\"manage_platform_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:107;a:4:{s:1:\"a\";i:108;s:1:\"b\";s:21:\"view_platform_finance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:108;a:4:{s:1:\"a\";i:109;s:1:\"b\";s:23:\"manage_platform_finance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:109;a:4:{s:1:\"a\";i:110;s:1:\"b\";s:27:\"view_platform_subscriptions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:110;a:4:{s:1:\"a\";i:111;s:1:\"b\";s:19:\"view_tenant_finance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:111;a:4:{s:1:\"a\";i:112;s:1:\"b\";s:23:\"view_tenant_commissions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:112;a:4:{s:1:\"a\";i:113;s:1:\"b\";s:26:\"manage_tenant_subscription\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:7;i:2;i:8;}}i:113;a:4:{s:1:\"a\";i:114;s:1:\"b\";s:20:\"view_own_commissions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:114;a:4:{s:1:\"a\";i:115;s:1:\"b\";s:24:\"view_discovery_analytics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:7;i:2;i:8;}}i:115;a:4:{s:1:\"a\";i:116;s:1:\"b\";s:18:\"view_crm_customers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:116;a:4:{s:1:\"a\";i:117;s:1:\"b\";s:20:\"manage_crm_customers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:117;a:4:{s:1:\"a\";i:118;s:1:\"b\";s:21:\"view_crm_interactions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:118;a:4:{s:1:\"a\";i:119;s:1:\"b\";s:23:\"manage_crm_interactions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:119;a:4:{s:1:\"a\";i:120;s:1:\"b\";s:14:\"view_crm_tasks\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:120;a:4:{s:1:\"a\";i:121;s:1:\"b\";s:16:\"manage_crm_tasks\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:121;a:4:{s:1:\"a\";i:122;s:1:\"b\";s:15:\"manage_crm_tags\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:122;a:4:{s:1:\"a\";i:123;s:1:\"b\";s:16:\"view_crm_reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:123;a:4:{s:1:\"a\";i:124;s:1:\"b\";s:22:\"view_crm_conversations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:124;a:4:{s:1:\"a\";i:125;s:1:\"b\";s:24:\"manage_crm_conversations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:125;a:4:{s:1:\"a\";i:126;s:1:\"b\";s:18:\"view_scm_suppliers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:126;a:4:{s:1:\"a\";i:127;s:1:\"b\";s:20:\"manage_scm_suppliers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:127;a:4:{s:1:\"a\";i:128;s:1:\"b\";s:24:\"view_scm_purchase_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:128;a:4:{s:1:\"a\";i:129;s:1:\"b\";s:26:\"manage_scm_purchase_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:129;a:4:{s:1:\"a\";i:130;s:1:\"b\";s:27:\"approve_scm_purchase_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;i:4;i:9;}}i:130;a:4:{s:1:\"a\";i:131;s:1:\"b\";s:17:\"receive_scm_stock\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:131;a:4:{s:1:\"a\";i:132;s:1:\"b\";s:24:\"view_scm_stock_movements\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:132;a:4:{s:1:\"a\";i:133;s:1:\"b\";s:28:\"manage_scm_stock_adjustments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}}s:5:\"roles\";a:9:{i:0;a:6:{s:1:\"a\";i:1;s:1:\"j\";N;s:1:\"b\";s:14:\"platform_admin\";s:1:\"k\";i:1;s:1:\"l\";s:68:\"Platform owner/admin who manages the website and platform operations\";s:1:\"c\";s:3:\"web\";}i:1;a:6:{s:1:\"a\";i:2;s:1:\"j\";N;s:1:\"b\";s:5:\"owner\";s:1:\"k\";i:1;s:1:\"l\";s:70:\"The Owner - high-level authority, handles final approvals and finances\";s:1:\"c\";s:3:\"web\";}i:2;a:6:{s:1:\"a\";i:3;s:1:\"j\";N;s:1:\"b\";s:14:\"branch_manager\";s:1:\"k\";i:1;s:1:\"l\";s:43:\"Branch Manager who handles daily operations\";s:1:\"c\";s:3:\"web\";}i:3;a:6:{s:1:\"a\";i:5;s:1:\"j\";N;s:1:\"b\";s:5:\"staff\";s:1:\"k\";i:1;s:1:\"l\";s:51:\"Staff defined by role name (Secretary, Nurse, etc.)\";s:1:\"c\";s:3:\"web\";}i:4;a:6:{s:1:\"a\";i:7;s:1:\"j\";i:1;s:1:\"b\";s:5:\"Owner\";s:1:\"k\";i:0;s:1:\"l\";s:70:\"Full access to all tenant features. Auto-generated on tenant creation.\";s:1:\"c\";s:3:\"web\";}i:5;a:6:{s:1:\"a\";i:8;s:1:\"j\";i:2;s:1:\"b\";s:5:\"Owner\";s:1:\"k\";i:0;s:1:\"l\";s:70:\"Full access to all tenant features. Auto-generated on tenant creation.\";s:1:\"c\";s:3:\"web\";}i:6;a:6:{s:1:\"a\";i:6;s:1:\"j\";N;s:1:\"b\";s:7:\"patient\";s:1:\"k\";i:1;s:1:\"l\";s:41:\"Patient user seeking dermatology services\";s:1:\"c\";s:3:\"web\";}i:7;a:6:{s:1:\"a\";i:4;s:1:\"j\";N;s:1:\"b\";s:13:\"dermatologist\";s:1:\"k\";i:1;s:1:\"l\";s:48:\"Licensed dermatologist for medical consultations\";s:1:\"c\";s:3:\"web\";}i:8;a:6:{s:1:\"a\";i:9;s:1:\"j\";i:2;s:1:\"b\";s:7:\"Finance\";s:1:\"k\";i:0;s:1:\"l\";N;s:1:\"c\";s:3:\"web\";}}}', 1790213170),
('dermaappuser:2:consultations_last_seen_at', 's:19:\"2026-09-22 01:06:43\";', 1797786403);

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
(1, 2, 'dermaapp.staff@gmail.com', 4, 'staff', 'OkhWXzJkXEZYAjohzSwxzmPrpfbvVuHdVDyqC8WmYl6cKgWtX4lntltceUp3xunn', 'accepted', '2026-09-10 13:34:57', '2026-09-10 13:34:57', NULL, NULL, NULL, '2026-09-10 13:28:40', '2026-09-10 13:34:57');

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
(3, 2, 5, 'Finance', 0, '2026-09-10 13:34:57', 'active', NULL, NULL);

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
(3, 4, 'clinic', 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'credentials/clinic/2/YgHd6ugZ9JETQTKGdtHngRpLhZc3oyobMNQGEX6I.png', NULL, 'credentials/clinic/2/WH7xO9PsnbeG8oTbrml4HyVuNPzXWJutgL5MmjEd.jpg', NULL, 'credentials/clinic/2/kwC7FBf5zbRHCK33DR0xTJlM6SEW1MqDc6cEKlCu.png', 'credentials/clinic/2/eZi5zWGFViiow87Y2oGvzWs3QnZHPeb4Sda3OnNT.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-09-10 13:20:24', '2026-09-10 13:21:30', 1, 'approved', NULL, '2026-09-10 13:20:19', '2026-09-10 13:21:30');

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
(1, 2, '[\"General Dermatology\",\"Cosmetic\\/Aesthetic Dermatology\",\"Clinical Dermatology\",\"Laser & Light Therapy\"]', 8, 1200.00, 'Dr. Ychicko Legaspi is a board-certified dermatologist dedicated to helping patients achieve healthy, radiant skin through personalized and evidence-based treatments. With years of experience in medical and cosmetic dermatology, he specializes in acne management, skin rejuvenation, laser procedures, and preventive skin care. Dr. Legaspi is committed to providing compassionate, professional, and patient-centered care in a comfortable clinical environment.', '[{\"degree\":\"Bachelor of Science in Medical Technology\",\"institution\":\"De La Salle Medical and Health Sciences Institute Dasmari\\u00f1as City, Cavite\",\"year\":\"2012\"},{\"degree\":\"Doctor of Medicine (M.D.)\",\"institution\":\"University of Santo Tomas Faculty of Medicine and Surgery Manila, Philippines\",\"year\":\"2016\"}]', '[{\"name\":\"Diplomate, Philippine Dermatological Society (PDS)\",\"year\":\"2021\"},{\"name\":\"Advanced Certificate in Cosmetic Dermatology and Laser Medicine\",\"year\":\"2026\"}]', 1, 0.00, 0, '2026-09-09 06:51:00', '2026-09-09 06:51:00');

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
(1, 2, 0, '09:00:00', '17:00:00', 30, 1, 0, '2026-09-09 06:53:51', '2026-09-09 14:16:46'),
(2, 2, 1, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-09 06:53:51', '2026-09-09 14:16:46'),
(3, 2, 2, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-09 06:53:51', '2026-09-09 14:16:46'),
(4, 2, 3, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-09 06:53:51', '2026-09-09 14:16:46'),
(5, 2, 4, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-09 06:53:51', '2026-09-09 14:16:46'),
(6, 2, 5, '09:00:00', '17:00:00', 30, 1, 1, '2026-09-09 06:53:51', '2026-09-09 14:16:46'),
(7, 2, 6, '09:00:00', '17:00:00', 30, 1, 0, '2026-09-09 06:53:51', '2026-09-09 14:16:46');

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

--
-- Dumping data for table `hr_approval_hierarchies`
--

INSERT INTO `hr_approval_hierarchies` (`id`, `tenant_id`, `approval_type`, `level`, `approver_id`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 2, 'purchase_order', 1, 5, 1, '2026-09-10 13:39:42', '2026-09-10 13:39:42');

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
(2, 2, 2, 4, 'EMP-2026-0001', NULL, 33, NULL, 'full_time', 'active', '2026-09-08', NULL, NULL, 65000.00, 'semi_monthly', 'BPI (Bank of the Philippine Islands)', 'eyJpdiI6ImpnYmlicmY3SG9CaWRMWDFCTkpmUkE9PSIsInZhbHVlIjoiRERtVlh5OVFIVS9xb09zNGJBTDU1UT09IiwibWFjIjoiNTFhMzk1MjdjYzUzY2E0ZjdkNTQ2MWIyZTUzNzhlZDFhYTYxNjgxYjhlYTBkMzg1NWQ1MTlkZTQ5ZDljMGMxNCIsInRhZyI6IiJ9', 'Frian Legaspi', '987-654-321-000', '04-9876543-2', '09-876543210-1', '9876-5432-1098', 'Ychicko Frian Legaspi', '09695908385', 'Brother', NULL, '2026-09-10 13:03:05', '2026-09-10 13:56:53', NULL),
(3, 2, 2, 5, 'EMP-2026-0002', NULL, 26, 1, 'full_time', 'active', '2026-09-09', NULL, NULL, 18500.00, 'semi_monthly', 'BDO Unibank', 'eyJpdiI6InE0c21TZnUzRUVHQ1ZseWs2anY1RUE9PSIsInZhbHVlIjoibWRVcjNJRWFCb2FPYmlKSHlReUltZz09IiwibWFjIjoiNDkyNmE4NGE0ZGY3MTYyY2Y2MDI3ODQwNjEwZTljOWNlNTBmOGJiZTJmMGM1ZmYzNDIyODMwNTA2NjJjYTU2MCIsInRhZyI6IiJ9', 'Cristal Villanueva', '123-456-789-000', '34-1234567-8', '12-345678901-2', '1234-5678-9012', 'Marife Villanueva', '0917-234-5678', 'Mother', NULL, '2026-09-10 13:34:57', '2026-09-10 13:50:39', NULL);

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
(20, 2, 2, 11, '2026', 15.00, 0.00, 0.00, 15.00, 0.00, '2026-09-10 13:57:07', '2026-09-10 13:57:07');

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
(1, 2, 'Regular Clinic Shift', 'REG-CSW', 'Standard weekly working schedule for full-time staff at Cavite Skin & Wellness Clinic, General Trias.', 1, 1, '2026-09-10 13:46:16', '2026-09-10 13:46:16', NULL);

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
(7, 1, 6, 0, '08:00:00', '12:00:00', '12:00:00', '13:00:00', 3.00, '2026-09-10 13:46:16', '2026-09-10 13:46:16');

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
(30, 'App\\Models\\User', 2, 'mobile', '1f19a0ac1b271dd917323a34a4f169aaf8e2f1bf5a4828b699df3a5c3dee25e6', '[\"*\"]', '2026-09-21 17:42:54', NULL, '2026-09-21 16:26:54', '2026-09-21 17:42:54'),
(35, 'App\\Models\\User', 3, 'mobile', 'c25b92138ec337079fbf4743024108812695960d4751cfeb9eb9342bdf3183d0', '[\"*\"]', '2026-09-21 17:43:37', NULL, '2026-09-21 17:05:29', '2026-09-21 17:43:37');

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
(112, 2),
(112, 3),
(112, 7),
(112, 8),
(113, 2),
(113, 7),
(113, 8),
(114, 2),
(114, 3),
(114, 7),
(114, 8),
(115, 2),
(115, 7),
(115, 8),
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
(3, 1, 'Luzon Aesthetic Equipment Supply Co.', 'SUP-003', 'Ronald M. Santos (Sales & Service Manager)', 'ronald.santos@luzonaesthetic.com.ph', '09184452290', '45 Aguinaldo Highway, Bacoor, Cavite, 4102', NULL, NULL, 'Net 15', 0, 14, NULL, 1, NULL, '2026-09-09 17:17:46', '2026-09-09 17:17:46', NULL);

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
('03rKSKK0ByQuxYovFcRr5AOlaNfZnxHuKyIPOsJv', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZHNENlJUcURpTUdhYXl5OVcxS1NDZnY5SXVDTWZlbWtYdlIzVll6WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125919),
('0FT3wf9VHOl3R9zO59IFOOl7c7LMN79gZVhbmEI5', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWhZSkdYcUVWTWFVMzR6V0dPa1Zza2RMa3BxeE1YMVZudHRSV3hxNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126042),
('0ifSiiu71NahYQO1sBnhCKG0NGOQOAV5ypYnlESm', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYVlOMVdnR0VOTXZheHhLdjVYUWo2d3BQbzNtWldrN0JmcUExNWhCMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125984),
('0NhEZpxQtkO39HiwCup4Rmuh6hRxr1ZGpIqACPIv', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGR2YXZJdGlLYVRUYUJoVDk3UlRTSWg3YXZld1c0R2IyaTZqRUw3YyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126630),
('0PSWZ6ECWtbqDAGcLtjlW5mJMbF1VscrXetV5CGq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid1d0OERiTkZpazBlZlBiVkFoYnFYNGpjVUVtcFY0eXFFODVlVHFBTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126166),
('0pzitskiZX05oMar6rnR0WAYXv3gKJXWbeGhOVZK', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiSFZlNm9oUmFKYnp5anlzRGhiRDFIVDVXYXo5TmhqY0RrS2RGNlVlaiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127150),
('0rLvCY6vM7NihqFEb7FyQmlboF52Qol7GOh57kFh', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiUGM3UTNpVUFhTDNhZzdXNGdGNURubXFkcVdnMzQ1QU0xeUNMM1ZhRyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127227),
('0sj0fE2XRvhJ3gKg0Xd4rmi61HVBwru1zC0sqmV4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWXZTSEpNMFRUalNzbEtoRFVPSnNCTlhvbE9nNDZEdUZXU0ZIcE1rNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126117),
('0uCJxf96eUKjx20stxPnNDcL4LuEBdT0YvqxjchM', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieGcyMXFtVjRiQlhTZjdENkNoS0RjQlgxYWxyUUFHbDVwTVRHYk8yWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790012587),
('0VkginhQYTSiYUel9Og3ajCFNTiPGW49EZi1vIXl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUDdDUWZxVkRpdEhpdktjRXZmdGEyZWNqbk9EOWdldm43SDNyRTB3RCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126033),
('118QjOLYudC2AxK55olHDxnCgi3jPoaWXX2fjaUV', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGROTkx6RzQzVzlpelVwUmk1NUpaNFBiUm0zZWhmQmoyTjBLQndRMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126337),
('14KrRzInduW0LG7KVkcefm1WBjbPMNW0VHqsl7Mh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid1k1Wlg2NkNNeUZPODJyd0RraFl2OHN5WGRMSU56QUhQYUREeXlJaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126035),
('19mZuqzb8UIa9RWSdP9wgWfLYMvvxPLe0ZpJUqYA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2VNWEdnRHdzWlM0Y2V2Um5vSmRsVHB1RE02NUh5aHkxMFA3dWFNOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126151),
('1EPNX3jEcddcAlUI7KWBtXuC4NmNGxNecxAYT60s', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQVU2Z2tkTjZjaElFMVlSelZWUmpMNjdGaEZZNnNqVjZXMVhlYXpEMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126547),
('1F1GoVbzhmnf5SY9OqLccLXu4F6CMn5j5jMHatOb', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidnluVEVuWjRiVUs2UlpkWnhVRHJqNmxwZzlxckpSdE8zTGVmSFlTWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126138),
('1Fqb9XzCXcciceFVliba8Qd5jX8voN3eCB98vQUq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2hPSDl1WjN2V2J5VEdyd0VybVVMNnlBVmxKWUVWQVpGYVVHdUFRRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125980),
('1hkRyQmfnAQmCVUwiXY0Ucm8wCb36Nm0vbgrBPs7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZE9tbTREYXZKWnRqeGVsMnVNTU1hb1ozdXZaejByNTZJVUhlRGx0SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126305),
('1jdPhifj18sdAF6zWjmmI8JkEyp9c8zZCHM5e4Um', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQmEzb0plNmtpQ1kxSWFPbWRRR0l3U0MzdDR0aXN5SWNMU2pSUm1ydyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127059),
('1KnlHAvPG9k98S3YAbL72urQy0ifXw4tSJ3Npez2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWR1Z1pwV1Bnbmd2OFhNUkYzOUNta1ZhaERHOWRkMXJIcTJnVnAzTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125925),
('1llC3apHRpqTN4cuZo1CSpe8Ev2TCxg3gFDtBJuH', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiblJYOVBXdUJEVUVmYnFaZUtUdzBDd1BjMmxxNVV3VUx6cUdES2FoSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126456),
('1lQfHdE8cC06dQnxlZ8jPUilLnrciPtucjDQ1tTy', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnpzcVhDaXB6RHhMbzJIelN5U2pwd3gwS2hESE1GTTJHWkFkS3ZQQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126048),
('1oU3STJ5YKMSzSB1uSoeuV0dtEoYuFb24QfagdmY', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieTJEdXlkcFBab201clNBWHNUTzh5alQyNnY4bnk5ZU1wV3NSa2E4ayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126153),
('1rav1QDMew9CpuBUWc9rsZUZXXUNihjqi7QxOmUb', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibEZBa1RrSkdyOXFoWjZhRXR0UHRXZnlkYmVCdkg0SVM4N2QzWTQyaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126967),
('1UpCL3nPjY7M1SHdzzyF8q1UOZvz3s0hyb4fujfe', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkZEY085cWM0UnBKREpjc1F4WEs5N3I3NDZzTzJlUmUxckpRWWFtVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126202),
('1Vej3LNJ6KFy0JszMI0pnuKgiLu3aBAb3HYjLgbW', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUEFOcnhvTHNSWFBoTXdKZkN2TUNwNU5qVGRVVVNPaVFXanZWTDBxeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126371),
('1VxuQMX4B9RJI5df1158Sl5X3P2Usxm4flaGNqIP', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGtzSGZLeXFiWmNNSnRtOVNOR3ZHZjJsZjdjMjI0cmdPbHlqbWdLbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126077),
('1Wzjfl5ve9rowuh97Jg711RRVMK7myGKzxlG8nbR', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWVhvSmFoTU94cFgyNGh4aThNZkpINDRrMVcyTHVOOHJRN01jaWs4cyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126537),
('1yR1AHxamfZossTkHFy2mpXtTIKVcwIZtiG6AjaK', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSTJpa0ZubWNHZUVNVTA2Q0FSdnQwd09PYktTR3htRzlwdXBYVjRTUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126177),
('1Z6oLbEjpM8dzRrOTYC80XCe4IbaTK87LUc8LWYA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVV6Z0o4NERNZWxXdVdmOEEzTk5Hc3MxTUxHaTk1dmFWZ25PSDRENiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126293),
('1zh2sNH6qMQx6QbWw7Tpr4MZNgrbxqPcPyHeSKVf', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV251ZkxJTlFLbVdpR1RZcEtnM3B4VU03Nk1jaEFneHR2ZVAxNEZUViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126188),
('1zZr4dpCxHN2G5LeZ7oIUOFDxCAlZ3WRme3WTPyB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSUhjYVlDaVFtMEhDUUp5Zng0UG1NSGdWemRJREVDOHdaUGV3QU1LMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126274),
('24c6tcCgM7sw2QZ0DXZzrEm91fJ9KKJygcmCggLU', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWkpuNElkTnJ0ZUR3dng4eEdNSUVVV2RTTW5UQzFQa0hLYTB0SE9FMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127641),
('24pu3aiw9XwIFRLNW8bUi6JEMlJ1qLu6ZudBxSgL', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRnhTWVhrVkdTTHVBUXBhVGRaa2U2VVZsWTRWdnJGVm9RMGpQVlpucyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudHMvZGlhZ25vc2VzP3BhZ2U9MSZwZXJfcGFnZT0xMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126980),
('25aoyhSGWI8Z1GcOQ1mVhZcqJe3o7y74L4kqJIyc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZmw5YjFzaEl0QTVuRnZIR2RKa0RTekhTcExkNUNmSmRuV0VRUURGRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126318),
('26jcxOFonIo9hSF7RV7wZpvagRXfuOhWHVXcdCxD', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3BVaVR5bm16d2J2WWNIOTlqNGFIbDNBZDBKWXpnWFkyQmF2OGQ4cCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127592),
('295RvZPZVA7sKmzr4uxKNvavwrX3P6lBbwqPgOnM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmExbFl1SG5wQXcxZlN5NU8xQjhKbGlwZzNlbWlvWmpmYlpLUjNPdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126191),
('2BnuwKphSwIWAYmNL1ns1lnvJkoeCC4rgQGUtKSh', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQW1GY0JlVlA4YXk1dGJkbVdsdE82SDlIM2Y1blViMXV5a3dWem1aRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126220),
('2DfoXJBJRKRtiMvjB7CwH5EGDhZ9JzwOAkIMrp9e', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2JMMGE1blpuTDRhdGhoV0V2S1ZMRzJWRGxvYmVKTURobWlJT2JWSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126229),
('2eclhTHy7cmlTssXfvBYhEd7epQEfAdZMqzs76Og', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOFFSb2VLaXZXZDZFTjBZdWhBZ3V0YTlPaVdxNXZ0UDNHa2ZIaXBHMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126202),
('2grGACcLm4JtalrdIlZPIhZ8tCHbCnFqNVKMVHWL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUNXR095UkRKT3JueEk5S0RKTjNXUFFXbERiclVXNGhFUGtGUWk2WCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126241),
('2GweEAeXneUlkfABNA0sGZIJmDtUSVdpnznY9ert', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibFI4ZTkzQmtUVFpNd2hwelZpWWpicEllTEZQVGFMaWZZTGwwNzF0ZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126621),
('2h1xfbAF6cHLDLofErRFHuqTXsdVj802i9hCFHNz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnhPWmV0dzhrQWZqdko0cXhZcVMyYWNHZU5qd1p0b0xHY0ZmT2M4ZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125972),
('2HsZzncezZFXYmmXZJ5SrHDiy423Ss6vwffeS4nm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUEdKUmN1dTlUWnBvaHAwQUJnTFQ2Vnd5NTNJU25hS1pudlp6SWtiWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126321),
('2jcieaciRuEhJTZfSTNAW8WFWMv68QKlA4surBPP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1dTRGtNMHRJRjBwamFRMVBheHl5eUZtdmJBUVdXYVVGNzB4RHh1eSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125936),
('2Jm6cd0uef3GLjHXbWED7b2w4bBEjRFX7wvvkFzE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0ZSVFdkSGt0NlRjS2FFQkN0eUt0bGdrUkNSeUhNQ2F2Tnd1dmttMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126251),
('2L5PqhPRREVnoPK5O6rZH5st4VFmBWKZ32GEnXwC', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUtVVk5XV0lBWmQyZlp6b0JKSUFENm9DOXV4SVdPV1RXQ05YRklRcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126119),
('2OX09bjeA3EFezuJZyE9pjiOXK9y49vogRhIgqNs', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWgwSmQ1TlVBRTJFbXR4QVZ0ZDg5VUhUTG5xdkFDM1c2SjB2VDVuWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125943),
('2PhmoxuQcNvO1IkBfsgEh1TGmPikk1KfxoZptOBv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibEkweWU2VUNJbEpuUWJHNEdINUF1M2VGdXVCTzNJcDhsUld0OEk4QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126050),
('2rPJbqRAU3EhdKEfxunY8lVyd5weJUF4w0nJRX6B', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3c3R1BSbjVwM1VyTDNidndtQTVPUkRRMTd0V0NXV215WlBCb1d1ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126507),
('2SspcABFt09tjo2CFKAJ33XaeHtulUwZlpBHiCEj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiREl6c3ZaUWFLVlNENUh1S09NTVFDTXpOeGRSZWdGTU4yTTh6M1dqayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126352),
('2VogB3rrdTZTa3eOMespQDM4zjAGFhpz0VyFehKu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTW5oUUNiczdPaVdPWmFZZzFWWmJwS0tQQzJHMGt2aW5KZnJaY2tCSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126519),
('2W1lu52W9HyMrfCmLFOlgCjFBc2jH5wCtHX3tvIg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid1I4eDhOekhLTEFPSTdrZVhXSmtyTEJUazkwampVV2toWFNreXBVRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125999),
('2wEQ66Qe9bOFbaAhnQ7R4yIt2I33GxsgioW1s4Y4', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQVBtOUl0SDVsY2FqWWpGZUZYT3Myb0k4ME96UWF5OEwwUGR2ZUJiYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126531),
('2xw1PgT2fF4XrKVrHX7RsEp245hhYwQO8IrE3K0G', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWW5HOThwZTZiS0laaWxVWENGNjJ4dVZ2ejJJMU4yemNOcTdpUUNJNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125956),
('2ZdxoRNe03pTFvrrJ9Cnf57krJRWY7eqzJWKdJ5g', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS25hQldGOUdVRzV0QkNVZ1V4UGdDQmxrVW9VOEFlVXNHMTVvWExROCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126587),
('3b6Q2K49FTiJ5EHujOWyDcmv4j6TLZ5LT5PwDI7s', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmR4QUFYZ3puTmtBOWdITm41RnJKUXNKYWdxdWpSclpQMlZyaGNKSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125867),
('3ElnaSQAPcKNLyEkrrM1lxG2YctW3JIOPUgSErL7', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibVd1NzZ2d2tlTndLZ1U4d3VXT1dPeGZYVGFtU1BOcFU3MEFIb3FpYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9wcm9maWxlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127594),
('3EWsN2QPs5qYpFBQY6kwxych1ZOWY6o4ABLnr6Lh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicUNja0VGNnFmSUY0dWhuRFpzc1lYOHNKSlhwMEpEQWdqR2syVUNmayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126311),
('3FLy3sJiQnSlt8uFObAtwv5LjWzmAtMRekTmeU3t', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUY0dmNnNEZMYmFORFRYNHJXR3RUajZtZldqUExUclU1OEQwV1pydCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126324),
('3hHX2FKV7AC86PrCeEUHe9GuEdFBs1uChHIRSM98', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWE83YmdLU2paZUZZcjNvckhHWTV5WndXR0Y2ODBLalN4NFVoZFE5aCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126832),
('3LjNMWUfJu1fi8Uce0NkSW4J7zuIPtQ3pAIky74R', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWlYeWFmanJHcm9KTERpRjNqaW9UVGdyamJ1d0s2ZG1oaHZmeWM1ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126637),
('3QtcRI94Suz6r1Z1C3wbUw78kYUQJtih6VutHniv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiem9WNVBhNE5tN09zVW12emUwWkJTM3laN3U0V3AwRnhTbTVyVUZYdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126333),
('3rheo9j37Wn7L8ZvyKXckgD6l7kR2EB8Tu3WySMW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicDdoNHI5a2xiZFVHSXJVMzVWM3p6RnBtdFZUUkNmMnp3anRNTEVUeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126139),
('3SXNc1whqzU8p7ijBfO8aCJEzt7IK9DWoIczE511', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicE5UV0JFQWRCRGdrWDhEdDUyM1h4cXR4TEx0bFZCN3h3WExMYlpGbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126062),
('3TfnE7LOsslb0ihOAXLFKq5wuK680C0nCkIMh3Jk', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0ExVE1iU0h6bHFxMnE5UFZkZ2FBRU4zRDhVWTlMa1NlazRSMFU3NCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126028),
('3TrvLyKN3XqrboH47JePPw7Rx2KtQDnjvGQLDW2n', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR21IQXl2czJVUFZNeFBsZTYyMTFjSmd5QjdlTHNSSm5OVE9ZbWlGYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126121),
('3Y6eVSuh6x3DFS8FiiJooc4g1Q33qD8VBombRmFK', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVmt0WWpmdHpaa1FXUzZjcjRwZldWdDBZVzdZQXFRaTh5OXFiVnU0WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126096),
('3zc46q1yByT8xsmBLI0iqYUDBO2bXNOtf5pBZOSn', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidjNQb0NkUXp1RkRUMnBzUGd5UFZaNVA5QWNGQkU2cDg1cnB3MUFKTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127524),
('3ZresDPTR31KRnOoG8InExdw7lwZKeos8SoeI9o3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRE94djFRTE5LUGs3b2lveHpUeVlreXQ3YUlrQWNUR1BTc3RXRHhmViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126383),
('41pZOMhjAIhTyUUFT7TfV15vZc5k5o8igWnBBupW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiems1a0p0aEVHWEx4cFl0ZUZ3T25uNFhDOW9Gek9OWW5JQ1ZLWTlZcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125991),
('4Awx2F2KSvZGElaNk5NfLZczzvCNYA0U9KInnTmR', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYTdjUHA1bUUwUUFGRUpGRDZNN1NVV0ZXS2lkb25VUTFqeFduNE1iWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125906),
('4b9rFp7v7MoXGmgklZlFBOt9axFEmJXQWY6CNaQN', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHRNRjdZS2l1elUyN0swd25oY3RzenJST1VDc2JJWTZ0YkZPUUdwZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126038),
('4CHSb2s7sMwnTLkK5iIbL1OsI6VuXHHHm3RvbLUP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiajhONGZVRUIzYjI3OFR0RWw5b3JmOXZWMzlKdVBZeXdLSjNoTjlNcCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126050),
('4CjR1qtKichxAFgSXfzWhXyU8N5OusmLyeZ215k5', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTThLd0M0dFhXeFNyZjJIamdmUTQ0aEozVWw4M0FmSUU3ZktMem5QQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126570),
('4e4GP0cYzhUJInGvubErjzzj3RxGyX9McBqE2E1e', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1BiR015SzBrMGFEbXRyS3dzM0l5TE13NjdxMlBXRGZxTms5czM1dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126254),
('4FK5jx87fCEKJKWBoIGSQLFAtrfcQZDasfmg9NX5', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1M2Q3JNdldlME12NjJDNTUyQjVBM3RxRVpIdzF6RTBKN3l1UThrMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9hcHBvaW50bWVudHM/cGFnZT0xJnBlcl9wYWdlPTE1JnR5cGU9cGFzdCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126975),
('4iMy0T5VOdjYyXsFRawXmhEeY46H5aykMfFptxYJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSUpqckRlR0FZVWFleHJ4TnZ4RHg0RlFrbzEwdk5ua0xkZ0l6Tnd2eiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126031),
('4J24ftIlGjkgMIGmmAsVkEEn59jpoJxcjw2rZwYs', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoickwyZnRpSDRzdTVvNGZhRlNXSjRsSmdmdW9mTzlyVlBZM2xRZTlQeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125910),
('4JqpcNoHA2XyEz50ZURZCAn5taXVMmCVMiwMqAGA', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUGdXSENkT2FlTk5vMVIzaDYwNWdyZnFOOGhHdGludmF5WEtMRlNZcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127582),
('4kEVOfA8BB9xjuYhBJvVgwXQVxEsCAvJyIY5i0cB', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVFVwMTNJYkpIOWJjUGR1STV3a0NCOXVPcFNwTWQ1U3dxc0pwQmZ1RyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127000),
('4kx8tmuipS4xFPnd5BnkrwhvjpiKJXDxZ2lxq66Y', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ0N1SGQyY2FsbGxRdmI2V3ZKeXdtMkFKWTZ5YmE3Y1QxaXJHZTMyZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126698),
('4PFFHGkBHCL5nLVkf3wRcDfH1JzAbyoSms1MEZEj', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic1NNZnBDNHFwVEFVMGZtNkxjWVk2ajloTjU4MmlxWmlDNnpud0djRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127151),
('4Pmycxr9QMwb8ZoS27UfGLUhzfvNPjwAVc0zqFUv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZUxjTUhZVW9xV3E1Z3Rza0NmYkppRk1JRE5XaDFqbThuam9GM3NjTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126103),
('4Qhr4JrUppSCcGJgkKYO6vWtrPn06FGKp7BMzwMZ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR29hODVzTVpNOEVmWHhQWlppM1g5bm1BV04ydGxUSEdlQld5ZDEwSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127010),
('4TRU2KySFEq3bWGiz2MyEOOJF0IZ6OxCRxoSe6hk', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVpzWGVBQ0hWWlpMMlhXbms4NlpQRE0yOTdtMjA1OGJoeGhmZ1ZySyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126196),
('4TZFoWyz4QjcqScT2z5KQ9VdkCZo5l6cu1BWfipw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaU5Vc05ETnFEdVAyYm5OTDJaU2o3dEZyY0EzV3V3eTBjbGVvcjd2TyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126020),
('4Uc5LmLYC2yAls5NsQzemle4qzSXica15UMImAww', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidTE4MHZKa3puOUp2aXlIcTdvTks2akU3ajVHOFQwQ0F2cW91aEVzZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126048),
('4ud2p4Ziq2GUnVeSt37OvOZLlVZh9Ms5HV6kOY2i', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaTJBSFE3NUQ4ck14anUxSFk0MHM3bU1IcTk2TnB1bE12N2ZZdjBqMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127223),
('4vIf3dtNbIeKC4rLKpGIiEiDH0zhBqSsIXBZjycf', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWkdvTXlJVUNBQkZwaTdlTk9VQzV4bUtDeTRqd1k3RVRiYm1VMWE4RSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRkcmVzc2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127309),
('4woSWGNhjRcJ7Kbt77YFHUutxrp5Qf0cqmw31fVz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieE1LTzMxVHZHWkl4V2wwblc4emdxR3pWQmdBbnl4NUFEYUUzTk1obiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126645),
('4XcStksynFTxez5JyGApnbW45ZOANrwb8bgPk52d', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiemJ2dUI1ejZucGl2OHBidjVEcmVsc1hYcGhydHBNcEdxUElIYnNEcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127003),
('51aT4sRwVs70nYK5l5VfD7j75UyPPUvRoXsZUNir', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYnVHOVpPRWFrd3I3ZHhyUWRIRUI5bUhvYnl2b1lzOTdhVTFQRXhkcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126138),
('53H5Fk30VBJWXYW6C7chijGI5EIVocqeSf0xhPc3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaTExNm51d1d1cTBRWUNSY1U4T1d4RnhBVm5OUTA2NnlJZ0VYSkhyaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127491),
('5DyYZ9ZCPbEtFtqyKmsk94pXV8OTk0dPZ7dMy4Af', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUxieHdhSGRRbnJZbVcyNHZvS24yVU95SzBDU0xlcFVWV3FaaDZZViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126588),
('5fiK6FvCaoc2mbsoLCqS18TBQIW63Tcao4GWh5cW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM2RNbDlMUHJYbWFYeHVobzYxS0VqWmdUUjRzOEM2Y3JWaVBiSEROViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126189),
('5g53px8GBc3jm4w5WBuv5FjFHzc244crxX6UOv7D', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZGtONDVmWGVtUzZhblFOaVQ5NUFteXFONFlqNld0dm1MNkNTUTlJMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125981),
('5gPahQLQuY0unYknjZR4ZWdgsuMYpiVlXOpx94aV', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidklSSnRiZVVLY2U2SXllUnkydFFFaE5lWTFxWk9aYk9uOTVjWTllbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127057),
('5GSwywtikVNhx3XskyFTZVIlpXMei1zjsgbvMRDG', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQXJycmVjc0pRS2NnWTJYQkIwSFVDYkpzb1VrOXphdGFmU3MzZ1kzdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125939),
('5jBeYIjvs2eRvhFfuZT2yaXMcyOYdCmj96dggBD0', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWNyUXU4RExuQ0twcWZQTHBiYkx1V3hid24xemFSdk9wNjRxMjRhSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125947),
('5sjRawbLB981nwM1HSeuC9pXagHRdpRTQAYikKO0', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZmVadnlPMllsQnVKRXBVNWpPdFhDY1FnaFVPbWZIRkNrZDEyRUFWNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125865),
('5sn4RuHQk85TAQbd7KAUqavFb60S9hQq5q92ExaI', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHdZZmtpcWlRS0lMVXQyZVdrdTI3WTR3TmZHcHRVQnRSaWVrTUczUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126067),
('5UpwkkPQJlraBEFQn97dlWClCiSsPgtR06eSsg36', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUliMlhOSU9OOFN3S25oMExmQW1raHhOc0ZoaE1ZSjlpTVFFNjJMbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127557);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('5UYe7TuMXNoJz6Z5YtnVOL0kd6vlcXVfxNbycmLn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid2lpOG10RGFGdUIzcTl3TVlRRFR5ZkxGQVllZk14YzlFTmdDMnlWQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126054),
('5v3eGrUHKTx7zJUhdqzSbyjflEKjNjQ2NWV7jcVF', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmppRUwwVVNzUUsxTmZ4QWxySkZkTWJ6dktXZnBUc24yaGFWc0tYNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126168),
('5wyjNNgw5sLu3XJsn9H6DWYSUYImnnAxYci8limV', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDhiVUdVck1SVWdKUjgxMldHUlNqMU1yVGMzQkhoMWVnZm9STHc2NiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126698),
('5YN8Hosbyx8MRhVw8susu96fn5TQ0fdCQYGv1iKz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOFd6cWgzU1FIa3RRUEV2U1M0eFRTbkJobGhjQjZvbFZ4TWNOdWlNbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126564),
('5zY5jVsgdAhVEJLoD1Hve9wM8XpoGt9Brt4Ekbex', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTndlSUJhZE9PUE1UczZSVGxsdjc2TkxpWkUwYk5ONTVURWxxcWNZRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127058),
('61GnA4Hvnjqmd1jpg0lZR8VVDUiXuXzNI6aA6z0T', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2lSeDJUbzZvQ0lwbGVyM3dvemJYTTFGMWplejZZQ0YwcEdFc1NYNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125881),
('626Fpkn6fHzC6t7SGUqjNm4YwF8Fzqo5JLzRHPKC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieUtTckxrNDBYS29QQ3E3QmVGSUFnZm1zbUV0S0RmY2YxTHRaYjJoSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126108),
('62rb2qJ07RWtMiWDyNY7eP8ydIxarPbXGjN0fGW8', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVHRDZWpVZ0hQNmNvTXZUSW45ZHZtZkVhMFBzMHJrbVZ1VUVBZDNYYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126339),
('66vp2yNRNeXR7THfvahcnblA2NhPlaKqynpEMWzA', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibnNpU3pNZko3Z0Y0SmFlS2drM3dHRTNwMERjT0hWU0JXZFBVek0zSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127548),
('68HJ4ZQvANUZqjM8TWchoEX3wTiqAv8P7FDwOH7Y', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaFhRcGY2TzRnekllRk4zY3gwZVZQcTF2cUxGRFF5Z1NNc3k2UVBQNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126052),
('6gSdR2ABRfr8crysVzvcm926I7zNRYvedJxo4Hex', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0JxNzBDWVhNU0t6cktMaUM1dldRTTk4N1k5QzJFaHBqNnA4ZXVpdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125864),
('6GuQbm8ZNQJ4GSeJ43bJzLB8FwkO0M0oHU5V0qtW', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWHM0UWpJU0NjYjBmRmhXemtMTVRrZTAyMWNsamtZS3RXVEhmZFFoUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126162),
('6GVansgRRs63mrgV5lXjn7m1blJISSiS38xFTh3b', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMjRDMUdhanpENkFONmlIN1hiQ3dVbm1wcWo5TFdhUmdOZjIxTWF3dSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125947),
('6HdGBNd2ZlKW7AYn9Sc3WUYkDIpzeCDj64LGLYyg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYXRmS2FDNGVHUlcwREdvTnd4MVRZNXU1QWgybmtlSmNzcm8yYUd6aCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126325),
('6hg5mM1HzoicDTx7dGkhnkFzzbMNej0Yv3D0x5R7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRDdRdVBxRUVKVElqZ3kzT0FlTlA2V3ZoMHRMeXc1RDlKMkxFR2ljSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126165),
('6HYTYsR7vrCNvRgJ0iq0iX7rGfDJuqcN3yKuipim', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidlpVS1BObFd4UzlJU2ZJdll3OFAzM2k4Tm1qdm52QzlTRU00eHNpRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126021),
('6IcyICyH1jHVYazvtKXl056K9lxaL58yDHTEP2Fo', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS0NpWDBNNmNub1NkTWFWZmN0bGpCN1JLUkl2RU9MQTZmSmpVSFFGciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126516),
('6knc1wAwqubtYa6kAPZJeObsOZrmU8xoa5kGzl0B', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVE1Nd1g2cnQyQjRpamFTVEVwTGNmR05XdEpMaTRTS1pJOGh5QzlKaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126113),
('6mvpoXGpO6F9c44rrxLm4YC22IhhHR4RK2Ah6ytj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUm5pS1F6T3VVUFg5NklFRVkxeVg5NENqZUMwMnJTMjNIbmNHcXBKNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126264),
('6Ozi6z4l8KTXPUFtCrBiztLYPTHkoj6xkt9ttXo1', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXFWcVpsbTNtNWVpbWJQR2lwdEZ3NFhuT1lTU1NRSzNnR3phajNJSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125887),
('6plfAFYPV5W1OHjSOEBel4MIoCQN2WRZOu2vIryB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoickc0YllQMFlCS05aWlFsRFhSbjlZTHd6Q0RjcEFzZTRjNG1jOXhBYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126199),
('6uQ7cT2ONnzvOmeIAjLyRvKhIwtADwGowVP8Q2Fj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWQzR0tRVENESDdGRjhFVXQyVmZaUWJDajhoU0tWMURrUVRVdzRnbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125995),
('6vSq6pqpFnLQutt8xv1tBEDhrlxwKJXgYOSiIhNp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXdGYWE4dWl2S0dxTE5STmdGdkpCTjhLQW9HeVZvS2VEbkh4Y3lmcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126023),
('6xAfNyPPsxCUapjpTUGnRHByLt2gh1T7HAHYy5ar', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmVNY1lITVFyRUd0czRLM0E1amxFNU1ycXR1bE9pYjc4c3pXbVdvNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126146),
('6yRaOIAXDEL9Z9v6kBieSmYvlvnokNkFvyxDJx77', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTnZsb1ZwVlYyaXNpYVpBYVNIN1A0SnlCS0VtRkt5OGs3Y3k1SDluQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126280),
('6ZZ7PhDNCwEIUDntl7QgP84XlQ7J5ePBDbnF0hIe', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQW1yZnpvbWxCN3RjZnB5RDFURGNZdzVOa2dpamJNTlhnQWR4cExvRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125908),
('74IBbneIJ1mMrawszGdBslxAGeavTKQDKuzWsPWz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiWDAxNUl6dVZ1MVZhNkI1N3Q4MHFpckZlUlllZkViR1ZURUU1emszUSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790125965),
('76RXk8l32ipfgwFa6BhZ8YMkcA1Wf5d1DbqPhPln', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUEd4ckcyM0FWRzZqVVh4bjdXUmRDQkQ2UFhua0MwZ1E3SXVWNnBQZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126085),
('7aZrxyFsW2HRD0zE2wN3UHNsJaMPsy3fyaKZn9Iw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZHJJZUJOcDVyVHdOem1yME5MY0pNSEwxV21CWnVndUZoQThaVFp0RCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126154),
('7B2SEdTQ6ABGVXqgD0zSHWZk7plQ01xIit1PVfZu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVByUmY2QVhLSmVqTlNJOVVDa1VDMW9TYWRIaDdnV1RaRnZJZjF3NiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126939),
('7g9CkTCwxRMGo2NKhrbtMo8t4PJM3bEOGMUcZLx9', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWWFiQ1VFelQ5dHNUM0F3clNRTHpPVVBIQnNrRUQ4TU45YU5lTDZ0dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126757),
('7GyyZC5qVAJkLDKSgVC2sGWlbVL0yVsLkcpscsN6', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUdNMTJJazNIU2ZMSDdDMFdPVTQwMlBSRkc5aVBoTGljRDlpNHpPdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126132),
('7ISujrT1aeFjDJZsHgtTXkeEykez6UmwM2xAkqrW', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkhMRDUwVWROc0ppS29uRm9abU9pZkticFhIWG42NFlwWGR4RkRjRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126477),
('7K7rgHGotqqkk0QlvASYGzugRhuQd5GVXsP5YkAS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclU0WmpZcXJJajNMMFdXdTJUV1lMVG1UZHdnSldtRUtHTlVDdDNxeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126002),
('7oBAkCfE5gPyULkBAhxmbIMG6De3tSyclgCF127h', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTW5LcGdCWTJXV2V0ZkJFaVU1SG1lbW9sVHdtNnlWenNVZ2dRd2loRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126379),
('7P6yzjX2TycWrmcsSF0PWLtEdjjkG2HSyKQQca5X', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWHZXTldHcVBUTmE5Mm1YdmVwWm94MWJITVFuSVd4ZkJrdGxHNmhBSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126180),
('7pc9ouMHKOBeBqk34pCOQm1BlobZCCUVr9cPObGw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHBGd2oyR1RmMnN0bXhxY3FoVnkzYzRLUjQxdjBXaHBHQnBITEJvZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126101),
('7RoLKAOJYUYSIjyHBHNyDxPHQ0wFOSkLlj5Wrgih', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNWVXdXhnMXV3aThNaUt4VXhzQzloY29SUVJ2YXY0bncxSlZEaTNicCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127671),
('7SdJPAY0CgqoPEjgKGZBqRVArvhnnyMS3TMmmQda', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibElmVXJGQWZFWnU5RHJDR3dSNGFjenpTY1hNTmZuUE9aWGhOdm5LVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126510),
('7u03DgimazERSU0pzHTmL9dNMOCXpGZO1Z5iHCPt', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUU5PS3BCb0FTakxZRlg4UGdubHdrMGZ1YTY2eW1vWjl4bzlhOWdMZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126507),
('7xt3j05zgoAuSLu1gRTDX1LJt1YGbz838Gm3004t', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1U3NUpheFVsdXJSdENUVTJUUE9kUGJSVDFHZzJiUHpGRHNhNjI1SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126233),
('7xvPY4yPcEScxAdT8W4EHZWGB8TnhgZoaWqIigVn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXpUQ3Y4TG40ZmxXNWJDaFhBSkJVdmJEbUZzYmRxU1Q2MmlYbXZlTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126125),
('80tm5ea0VjqSpqgIvo2HsPrpIOM9ubVdcZ3QsZ0W', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHZqa09nOUtHZlpZMjc4SE9sR0FqYXdscVBacjllWVV1U2FvV3pNQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126707),
('83QHXd9OC3HUdEh8HueZVVgtT1dO4bIsZKGJ3lmK', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibnFjYTViQkc2aExUWHRaTzM1bVAyd0pVMkFiQW5JVEhGNGg2WExTWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126071),
('87zwkVk1scogi5OuqOqrNoNvQZblvtJbnUEXZV0c', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTzZzVUY5a2hsc3pjU29WbDJmUFIzV3FkVEhDandKdElYWG1kY0xveiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127518),
('8ALDMUXEj94a2UvmAqwa40i66e3XbxLak432V1ac', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWdXTFllZ3pnbjE0d3VDcG9HcmliOFVvN0tUY0ZXZ3BZVUI0cW9ySSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126527),
('8b5IUkNtVfkiN3dcZDE504kBAaFXwoZ2ayihS9Fj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibm02VFczR0tnRG5OeXR4ZXpMREkzbUVBMlNyaTdqcFpGa0dKWXZXbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125987),
('8bcfwfecExKDmasdFoquFWBkkKEZ8m0Ea8T45LnC', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZlhqck1KakdtSkxyV1FuS2EwQ25JRlNjY2tmZ3F2UFNPSFd2OUtTaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125964),
('8CGlKNg32NjfwF8GRqviDlZq0XNCS2mpMDH6bP3r', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaHJoZ1lmd2pwV1pSQmxLTTdPY0VOdTJTUlkyWXhlb3ZMQk5LQ3VpVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126994),
('8f49wWkbYiZr3hslWmCMO1MbdGYGw8WpWtlaJaJq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN2t0QkpRNXNUeXJSYjJ2SVk5Z1M3UUtCNnJTeFpDMnhjU0N2ZVg5aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126997),
('8FbNjRRlmQaRWSZ0okvxhRRekz3n91pSQuzA6gV2', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFU1OENuMjVQbVdZek81REo1UnpBalRqVWp6QjVZdlg5ZVF6MGpOdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126997),
('8foc49KlPKGYNzp63WR4QyPpYmxUfPTAsD0RwfhU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYUZkRUxqdmNDeGcyUFFvbGxidTdwUFFxTDR2WmdBb1dSbjlGZEVHdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126772),
('8h6CYCrnABJSypjiEUN1DNcloPxtzwB7MI6yvpf1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicVMxa0swOGxWemNMdk1PWU9McFI5M01VMEYya3FleUZOSDg2dmxiaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126081),
('8LzLqZYIxZg4qmuucKA3UDbfCBjJKvOVrO5DSElj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiejF2UzB2YnZEV3k0TG9nRDhQM294dmppVEVaVlQ5SVM0cG5HdHhsYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126204),
('8mLD8lei9hnbmvmPQYj46YMB6Feo3EfoEP2KXiqs', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoib1V2OTFaSk1qMWNGTEI3SldBQ1gxUEJBUkRRWlhjaUZyUEFsbTRZTyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126071),
('8PZtwwslIhPNkh4EQuptZ9Yn8RqW48ma73qh1FQ2', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUNzUng5VnU5cFVMYmdjWUVHd3ZQaDZueDNOdTM4WXc5MnBJdFZSbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125949),
('8t29tsRI5xfkpa4NWDgp5h6W6kSx5ekn4xS5eyzW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV2ZSQXpGVmw3cXJCeXhsN01XckJ2dXF6dnQ0bWdRRGh6V0prM01uOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127659),
('8uFuqKqdZptPeahz73cLp2XbAv03vlRQqeXbJrMZ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVTZwRndJSzl2VWVpMXFtZ2pmT1EyTzFZVWtFaWxKbWcyc2FvTEcwZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126693),
('8yvZ0X1lKV9lZyDzdJFxufr4sm3BCpxiA50Tqlvi', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiMUZHRWFvUnAxWHpNSTVjZkh1eWxYNTZENGVuNVZMNzBWbkswR05QQSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126110),
('8yYetGjuhwVUrbjZXi64Mhq1suwuTcPM5CY5Jia1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2dlQUN5MnBXZUVpbWY4aHhJYzVPV2VWNDdaUXljV3VYZElDeVJOeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126083),
('8zHpxEbFsOoK092yLnWokL7TYE1PbBeCrguM34C0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiOFhJOTdlTHc3aDM2bEVYN3dXOWpDWXZLTjJkYk9qc0VWNGNLYzYwVCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126201),
('8ziylr9u69kg5omeS4eXs4HhwOiDvz57TslCeebq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib3d2MUJFOWViTGFrRmVGc0U4ZWttRTBQTVZYYUZnOENzMFpBcE1xViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127017),
('8zLB1bIHn5YI08awt7T32BUmUYqd1vFVizvQqHM1', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMU1NQnVMUEdaVk52WlRjcmxiUExLNGlOYXRuWVFNVHVJeXU3dDcyTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125981),
('94GPKaccOGrxpRNk3IJHnFLWxbQ8XZU27Dg76ei6', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZERud1U2dTdnUTIxVGNtYWR0dkdiYnl6d3V3M3lEb1VOa0VRbUtxNyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127482),
('94Y5LmDGNxbkefvyFBDygEtOpkFxa3seO4jy6QqH', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3hhRG05UG9kc25pQ0d6Q2Y3Q1ViUGRveDlyZGgxcEZqSDMydUI0SSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125961),
('98ENl9guzoZIm8y0AVkRNu1oiMft1jDFLZgRFf1A', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOTQ2c05KMUlTNVdFbGxYMW1Ca2JIMlVxRFVUeHlrWnI2RWkzNXNPUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126004),
('9cCCNvImQgFvr6SMysazcyJZL07hpQYLIdw09dI3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTm5RZkU3N3NYeHBsbjNOU0NjdndiWkx3ZzF3UzNaNlEyeHlYTGNEcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126667),
('9eBkMg5YwMtX12Y5uvPUwuibgI6DhumQOFfIQLcs', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFA2TTBqNjlXWU1lQWlZNDFmNVhrMnRDaWlpSTlwakxXV1dSbXhpOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126519),
('9JdTSMJmcd3OxPDti245K1cIs3epxHLBpK4h3MNJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNFU3cFBDTTBaaDdTQkNINk9RMlJXZmY2ZWZtSjJ4Q1JOQXZXWDc1TSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125970),
('9RcW0J1zUWx0arZeU6ejFxfRUM7w0ABh6XFXPXaB', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoib0Zra2s3anBNN1NVTVJsc0d5ZDhraDhuVmdJZHlRelVCSTVadGlnTSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126079),
('9W1j7TDn0eS3TFcbD3XZd48EP1rmZUxQP6KatQTy', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaHFvTEI5aWJIdHJoTFowNlUwNUhYa3BjZEZ5U2tiR09zWlZ2QURuMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126153),
('9Yun67dZFF4oPIhdhCPosrQvIo6Q5bwFGVZEzMBz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib0Zva3N4NFFrTnFpZHVqa1drcjg3Q1haUXFxZFlOOWhXZFAxTU9xMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126612),
('A1uUBjumDlXqqvIaHbsG5xjsFm9W0RB7eg3ULY0z', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3NaWmk1S3pWc2YwQTRnRGE5TzVwRWE3TjhqOFRON2szQ05Ra3ZRQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125918),
('A2RPoeoP2Om7qQQ6LE3GibyrJByKhlmCrpi8tFJc', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFRZaHB0cmFxWkZsS1psd2hWbER5R3d0ak1JWG13SXJZRzJWM09RNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126487),
('A5cvJjJVuaW3RiljB9YsnFwTLvp8ixR7CLn47rJN', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWktOQzQ3alh4YXJPWTRBc0t2YjR2VTNmb0dEUE9wbHNvcGlWT3VrVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127522),
('A9tspeH5VvQhzxwvLU3DW7sLYFkd3ihPGZ9nrHzX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidkV2bEpNdm1vZ1R2am1NQUkwUlcwZTFIazBHU0FGYk5BclVwc0VreCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127503),
('AADV1qIN2DvcFFdJpRZF6Dwuotnd87kbntNV0JeY', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicVk0UldnVTVJQUNJem9DOGhWVUlEejRVNm9kblVpYlFMMkxld3hPeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126083),
('aarCHiemnyNKQMlHtGNy7xPJZaCE5ApsWIaBXnX4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibWNBSkQ2aGlxa0tYNlpGYXNWalpQbXdEemJhOGNTcmJ5c0xBNWVFMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790012513),
('AbvcxtH318j38SMjm3p0UKUrYkX05wIAifcYKPLy', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoienFOVVBER3ZQdXYxMnU2RG1wZVVVcXVQQjkyY09pekdPcXpKcGxRYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126382),
('aD5FbaTLz36794wBizYr2ErUMjLJhHq3g8qPhY4x', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmFWWEQ3RDhrMHo2dEpXNDlJeDd5aWNjbkQ4OVFsZGQwUENMVFViOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127583),
('AdL8jGnvFbFY7bKxJ1YJOK04WWFvwhVxhUCYAKGl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicDVEUDhyaVFHcTVYUHNremc5OXcxUjNFTVoxVGNVa1paWXJxRnJ2RyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126090),
('aDP8DXE6B3DJ064HqusIJITxTPEuoNF0Xp9Xp3Uy', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibFB5YU5iRDNBc3VIc094M3gyZ2wzWkpLT3k3S0JLdmpSRkVxTXRvNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126743),
('aeyl6PeLXDVZO8CTKQFG44KemA6k8BOBYsCApfhV', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS0t6NVduUVhyV1V1WFZpN28zRGRsM1JFRHdTUmZ6Y3JvbmJReWZHUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127482),
('Ag2XBPY33B4YI50syg1eJC9ujElWlnDXogwQoOyU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjVKRjNNY0wzWlFXTWJBZEhQWktzeUQ3MmthcVJqUDRxcXVnaVFLYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126128),
('agHiMvnEdCFDk8ImOz9E9ECBmZ7nEJ7gbJIzVraN', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHMyR2t2SUlXWllaczI2ell5U3R3RWpDNU9mbHUyM2lFRU1aZFF3RCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126088),
('aIxPhLDHARlukZyvK5FiUfgqhrSGfvwvf8rBwvcq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUdCR2w1TFVWQ2tvdWlIOVdUSUxmSVVnOU00alhrSFFCUTdiOWlXOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126467),
('Alkotp3PFetYfQZ6RINB4a8ftsW4mMrUYxMPWpzL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiallscjRpN0d3YTJyZlFhbzBTVDNJaEVjbk0wc29OT0w3RElQUktldSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125923),
('alsr95xiB3mOQDLnzytvsu1uGbIdnzjKHOEUCWR4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWVRUG5NQkpXVlhvU0ZzQm5xMmV1WXlTdlIwY1pMc3B0ZXhtTFM0TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126183),
('am6ucWLsJxTYj8r0wdKtWoHoO1oiGII4VE0G5luo', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibzhoeHJiekRkenpXRXpTT3JkUU5kY3BzZHkzQkNWbDN0Qkc1WlExOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125919),
('AN9W7Knx66pbY8nKSg8F1HQRGRUL6cDfgiV5AjAL', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZ3ppczNmZjRUbWFjWlV0cXdiVnlmZGVQRG9ocVJLcm9VTXh6Vmx2SSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127001),
('aODbSdLFp9HB8mfxEXCY1kbkaZ1P1vb9L6ZPsZmV', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3RUMEJmQlNYRHh2RWx5dXE3QXlYbmhFcWZXYWNUaEswUHp6Mjl1MSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127551),
('aQxSqPKUmg2RkPcOKUENKXTElkZesphLw7zTaZ4k', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVVVYSldQZW5Dbk56QWh2RUlBcHFNdVhIaEQyaWt5WWxoRkVKbzQ3cyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126195),
('ArD1CWXJfuWCYq4pFfK4a7jLeBm4hceWUqN71IP1', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmxqbE54alMza1VTYUZiV0Fud0JNbTd0T1l1VExucThNUWkxb08wdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126654),
('at93fDAOAT1hgnXG5Zvfk195krI1RatU1lYIyzuR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTHUwV2Z2aFg3RXBFc0Q4dm1JdVdTTTNHSzlXUnlQU2VGWnZUUnVUbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125930),
('AtklX86ab2BLOBIY6CuOyldTVvefu64Ii9SZuNui', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibVZtcEgwa1JVa0JCYmY3eW9HazRmMU5VejVPNmJtNGE1c09yQ0pqMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125921),
('aTPO4ckNPSoxPPmTMnxCSOPL0MyG0PAWgK8jZKQj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWtEVjVrbnBDS3RiMk9iUjBSQ2tTRUpWNm9hTjkzdFhzUlpLamJRcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126056),
('AUaZTEYq4eWV1o6ptV3jxh5ocFA1xDRo2pyH0igU', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlBVVFlzQVhDTGF5VmpleE13eWM2bU9wT1JSSFh3Z3F6YnRpbDZ1QSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127341),
('auNl2XPWbjfRtivYG2U80Ynf38JHfvcYmlCmSg0R', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMEx3N2hrOEpLQXVmZm5HeHRza0IwRUZNRXNvZGtjWldRRFlrWEFHQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126052),
('aVeCSPgv1uM8KItHrU00GG5fuNv68WmwwCcnDPwm', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidTBJT1ZCTjdZckh1V01MVXg5Z1dRQ3FTRkdLVU5mZGZuTXdRbzJ5VSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790012527),
('aWGQQ4HU73s631trEBFq7KcJxxAsirA8WWAA3bNW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN1RSbXJQTVFPMld3aW12aFJHTWZXM21WeWo3OTR5S0ZlSUVYZ1NmMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125993),
('aWmyTvd2LhCpxVJEnxC0kCgpF3Fq7g3ttcyP7a4M', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiU2Nkd2JtQ0lEMW0xNEVITkpWcmUwWUxXb2xHRGkxT0lsaWdpTXUxZiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126999),
('aYqF9mzYRIqIJtEwJlZiT8kuw2E8F2Y4FsaKQ0FU', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRk5ObnpnYUdhT3o0ZlVvZklSdVRzcDZwWGVnNG1EUTlYZGJVWGQ0SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125913),
('aYv4sKX7xVmH3ap5ETXnALGztph8jOieDGcs2jVV', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTkFZa3J6SHo2TkxWeG91aHFSUVFxUGdJZlJseHpZbXlnOGV6c21MYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126997);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('b0o7DATPXansyT6mdEk06zF0IcRD8y1NPw3hsXIv', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHdMWkxXc2g2ZklRZTRqcHpLT2FSbUZGam1ZWU9GQWJZa1NJUWJnZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126624),
('B1hc8h4ZlempvdeAQEXxyMov1ZZK2xXdZzqFA375', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibG9jTEQ1a0J0bTBXN1lHeHNOV1NtSkg5NE9tbm9ZV1hHbktSN1BlZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125988),
('b1Nhhxxd8rOgQkZyMqbkvrtda8uv8ndTRWyVF98h', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkRVaDNlQkpqMGg2bzVRQm1FWXhFYTJJN0dPbHQ1UVlRWDFnZ1p2ViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126104),
('B2kqJ552aTDgYUG7XXXss9j2I5UvACHb2nF4KVLy', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZjFvMVF0MklVN0tEMmFMZ0xRY2dKRjNXOUp0MVN3UVhuMHp3TXlVbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126923),
('b3bUYelF2aD9fntd520p96XeQN67ptY6aEVWc5Yh', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidjBTTzVSN1lvSkoxNHJOOHFoWEJHdm44dWpLdUhqczFJNWJxclhaZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126017),
('b3X0ir5BfYZydP4dmocQOmMK9SqjiX0G5AuyfShl', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUFDN0lJYk1FbU9MVzJlakJ2S0xnc1pLdWFEVXQ3RUt6WFh4UzB6SCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125890),
('b70g86VzxbVPIeA4CSKC4r9Vj5M8koFzOuKwWAon', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS3NRV2JWTXliOTBiSmhyYmd0VUp0eFZrR2VabFFaNXZJVzljRFhkQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126615),
('B7u2pKP0xNRESkdzYoyqcNK8Hi6QWiWSsZxa8s45', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUg4cWQ1NzRXdnppbFAxTXo3RWNEUmdnOEJDYUVtQWwwaWtHU2JUSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126207),
('B8SIKBn4AdX6ydzcSZi1PRDB1HByBcyUeBOWhp2g', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGFXVFRHUDJZNEc2b0NIdFVSVThKQmVHcHBmcHF4RU8xMGtOU1B3NCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126008),
('B8W4wcecGFFoKnTSR25CrKWsQJ3gumkwGYucm5to', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNFpIY09aajFoVUpOOFJ3eGJUbk5HNFBwMUhabGJrNzFRMGpoN1BCbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126833),
('b9sQyaRJxFJfudO6VhVcCuZCGYQzY51yJStOwVwj', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZEhTdzBHZ1M2VEF4WWl0alJsOTBFbTlPNEtsN0tYc3RqbHI4RjBLQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126480),
('BBCTSvHy4ljDqSMxutjY9UTqAqOC4F7m1Y67qfjr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGl0YkFVQ3dveTlBUGdSeEpsY2JOMElBSkJIdEQ3UWJrZ0ZIdmJpdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125961),
('bbTTpmuPOc6CUvkd49NkWbfkbepkdNE4SMXxDafE', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZnJQdXhZU0h0QlVBNWFkRk9kcjd2b1BueFptN0FuV05EMnJNNDhMciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127394),
('BcJQvjsR6e60qXTMOeH1NVNk76Na3dmqS6YxFJxW', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibmF3NVcwT21za3Q3MFdUUjlSM2M2YWVhUjg2WmJsZG5pN1Zwa3laaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127371),
('bCNgLiXybMr5HBqxVZUtQab4UCIixQli2HTiq59M', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGZFRXRPZXJRQkprOHJGaEE5eEFNZTdLVVRYSlhDQjJheHdaZ2RleiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125996),
('BDHaMOsZsEigIetB0S1BR1tKiQqMyXRooBlRoslr', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHJiSmV0dTQ2Y09KN2ZrZVZzY01sTllSVVl0OXFQQ0hZbFRiWHNObSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125968),
('bdiNtreGTs9gxO1MH1Df3Ghy36YUirW4R3vSnekN', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmVmbWx3Zm5FYnpvQTR1NmxvcVU1Yll5b2p2MkRNbDh5T05RWDlraSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125888),
('beMBfkqREDNaxkGd8SsNDyJMKB1ryiOeqwcOT2RQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNkJaallxS3VyQ3FuQ3YyTTJQMzVVRTY3VENvaE9WWFZISHhPeEZGdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126291),
('bFJoTpHgQw75eqy4A9TrXwMd1IqcAMZYooHC2UKx', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2F3S2RIb0ZwU0o0b3ZidmVvMHBNdTN6NllOeU9ER3A2TmdCVnpweCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125934),
('BI1vBZpf2QVxxhLYNjish5eWewI4oIqXNgTlGybR', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnRicFoweFlWMDRZUGFHUTF5S3VtVlJBblppWEdaWW1VRXlSV2RYVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126140),
('Bk5h25RKYIJCxpnAaDD0cLNpcjeM37VGqY4pjJSD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZmRMcG1uUFR5YVIwbzZjN21zcG9ZU1hzYWw1aHF1WGhSRWtFWHJsaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125941),
('bmTqMszBTIKHU38PXdOZaCKb41V5LTzJ8qeyL1Zw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSTFwZWhXNjZpcElkYXN2QmtXdlRMbDRKbDFPZDJ4UHRnVG9yT0tJWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125962),
('BNIZBmMkpt2VKPLhTB3vKcSf6Ag3pNIOPcfj91Yb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZVBOV2VQcFl0ck9uaHExOUc1SzZCSlc1SE9RUkVhZDdXMnhqU21nUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126074),
('BNWQqpHmbXjq6j6s7oQwfM5bVTDBScReKSfEWBbc', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZU9MZWhmOTRpQ01yMU84UGh0SjRIZkdRSU0yN09NeWlTV0pXT3pUTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126669),
('bNxmizpCV8y4W64DK82tBCC1LPwQlJTORWOIjZT9', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkFTdU5RZnhha2c1aGV4em5GOG1NbVY3Mk9SRlBuTUgxV0dHdVp3WSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126159),
('bOcYHrr0KmNN50tysZwlgJ81oh7Z2HPzadee7OrR', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUZxdklhSU92M3oyS25KSjVoUnhqV2FlMUtvUzZBMzRVRlpEUUt2QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126579),
('BPc7yc9Cj8B3UEnEkbi8BgLS3XwMsCIw1m3W0QIb', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieDZNYTEwdmxnSjc5Q0JHYUIyY2o4TXR4YVE5WlZEb0VLTlBjOGpkcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126105),
('BPg0pnxoGlasMUYQGa8itMZVFn6Hye7VkLOy1ZoP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiakI5RnQxQ2NGREpXOTdjdDd6dGRGOHQ5dGlZQmtHSzdieVVuWEhleiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126111),
('bQIEatGuJQPSQgCFDDkk7zrjhDIzJwWwfmNzNZpo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRDdjQUp4Y3hYV2xTNkhtM1NBQkJEUzZaaEVkdldBQUUySHNVTWx3NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125958),
('BRhsrAf7EGxbrk5z9wB6wqSHEQbUID61RoE8wsLA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic2IyZlYxdk9FMHhEV1h2RUxzaEN0cVhoMHNsTU5WY25LUElxYkxDSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126175),
('brj47OmGJ6io7HQw5NnuFKG0PTCL8NTRMB36uHYY', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0drakRtQkpDdVlKdFIzalZOZ1hHblY1TGpRaUc5M1I5UGVOM3NZRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126287),
('brrnzurpmfd4PYPut5ei8PCdBevovmg0QyeEeYKI', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicUN1UDVqREwxd053S2g0S2RYMXFBaFZrbm9CanJpcmppMmxRaHhkaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126292),
('bTqgID6XB8VPf5YNvTNOodbiYKxfDThRpecG3Nbh', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidTkwS0NIdnllTDNhOE1CYlgzRHZ1V1RMaXpUMDg0NXRtZHM4YkVQeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126447),
('bTwUTmwYggkYew1dkwdJb6KLXpgQNOQfy7pq1uyU', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMXVUcjZUTjNTVWJ0RkhhVHhIOFloRXdtaEt6SjdlUXZUaTF4NDREWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126492),
('bu5VMXWZT09YcxIrr43VCBYMw547tgn8H0OF7BW2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGp5ZnRrYUU4WVZHMUhwcHVWZVZsQkxqYkthdWlTYm1GTkJ5SjVRNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125936),
('BuJYp1yMl3gY7FC3GNaRqFp1M8C5AptbfIf4rimQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUEpvVUsyMkwzTkZ5aGIydXNidWpadnUyT3Y2MnFrd2VKeUdQY1llTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126803),
('bVEOKBB0466uTyyijlz4UtXid8z1r8bcRwLd5ekh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoialhNbFNJY1FERDBTcVl4OHJoSEpkYzdGWXVmZXNjVElzSkN4V2pnViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYXVkaXQtbG9ncy9zdGF0aXN0aWNzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127535),
('bvwRahYJbw6RHbUApKOMFDKFD87Nsqwdoa230XNM', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSlRvOHZsU0NwUXMxamhUS0xxc3BCTHhTYjB6OURVdkMxTFgyMVkxbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126003),
('bW6xuwYFAQ1AeWkrhNotPGFww32YHxayG7IcPADm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSkJ1cDJQbUhmbm9pcG5BYUpEUnNVd25SZEZJUW1oUEhzUlFZcGlzcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126010),
('BWJZrtgunaYzTzpx0gW7PRuOaAHQAm3IGMRwz4YG', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRTZ1RER4UUFlMDhOcEtVQVBrc2pBMnZoM1ZQdzk0eDUxQ0x0NDB2RCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127612),
('BxarKFaLXw21YcRpbmvV0cGzURc9v1cpRoAAlyJm', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHVGYVRBUXdPYUhjN0FWSnlsWlp6UmIxZHdZZmh6UTkxMGhOdVBhVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126009),
('BY7jlpoe9iHBZn56N8fNjvx9RPX1NwYnALtELhKR', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNnNZRW5uNUYxNnlmYk5WVTFyOVc4c3FUQzFaaW8yTFRlZDRpN3FZNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126549),
('bZ3KNyofY3cz2IE34XIZE9UndsP9fkBSokICzXYe', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0tpZVhHblVUVW9MQ1ZJc3gwWkpWdm1mS0VoU1VIaGRQZWdyYWNOQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126098),
('bZ9y6zLhoa54b3lBuFsQgtIr3phwvfbtrnqokFFi', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWDlodFhCczlNUmw4V2U4MkVTeld4enM1NGxzWDNZd1loS1JGdDh6QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126039),
('bzFnesh2VnVUh8rf5P150isG1XrAkSsQ7CVuCgsx', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVDNDWVpaNmd6a3cxVTF1RmtvTHBpWHhPRDlzN2c2OGloWFNhNVRybCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126557),
('c1M4lUZCPBhljDQr6IDlGTYvd79fgIeDiWyM28O9', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieldKVmpVaE9IMnFSd1piT05ldm10UmJ6OXlpSnIzSnh3R2F5bmNmaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127087),
('C1vXmOMEElULP0wOQjhOKqR4NQKJXiMafdlvwRCU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNkhRVFdVaTFCZFJJb0RJWk9BSHJQakZsZkdrVjlhRjBrMElmeDRjRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126172),
('c67LF7FgZ7MbvpzovDaMvOANnrdrY3gDCGm4oIw4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1NRa3dXRWdtdHlSS3JadFdaWTJndHdROFJLaEN4b0pVS3doWktFTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125952),
('c6mMMNvxNyVjUNMOOSKC9O824TKikeN5EIJ3kpFo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0tya2pDMGltNXRnTmxKejhyMTlMcXZ0SFJpNGV0a1F4eERQT1F0ZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126999),
('C7tEpvY6sQSv7MTID3TAcIcpIbFWOaeUN9xGPP7m', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQU9SUGlMZ1UxVzZpalZRSWRNMW9NbHBiQnlHYW5vQlY0YXRsNUd6TCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126032),
('cAT9jQ0D2KwDrgkp2yYHUHUYbGrYNF9ITHcIiol1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0FLWG8wZFVYaTNqNWZQZWYzTmxNS2N1a21DOXl3Mkk0OGswY0JzVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127238),
('CB5JzHtGaq69dhzWeq1aqaQXUGpgguOfjG5vX6wa', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUNTSHRHaXJDYVhxeFdoOU5idWlSRFpjcldaSEkxOW5SOVE3UzB1eSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127299),
('cBMjwA3wTn6nwbjuWxr5xPM3m99pWly9ZLmuf96O', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTE5LTzlYTW1HcFl2cE1kOTVPaFRRcTlvaWtWcW83azZrdWdoNVluRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126242),
('cbWM2OS4CRXIPAg85vccc4pYH7elJlfW2muyFv6n', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZGFyZlFpTW1pZWVROHZqRzBpcDVBVFpLblo1UFU4cVVaM05LWVczOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126029),
('CdBttbSFsGord0MVsUPhzQ83MFE62qSP5iTTk8OR', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUhHU2RRYzVUOFRrVzRPNkRLUTRLMVp6RDFXaWFpNzFRZXJ3OVhMaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125998),
('CdiDyXVnHWIlDNOif4TOqmNOWDqM1C27433NR0HQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSnFIem5rNmkxR0lBRVZPcTQ4Zml5SnprVFhleU5rbkZyb0VmbU9aaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126246),
('CfqxoXHfgkSDutX2cAT41IXx5XJAEFNFxzDppreN', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoielI1TGtudXZSZGp2eWhrVlNaTE5XVmtUR0xPOVlCTUVHOU1rYmRSOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127613),
('cGXxVV9wMWw3VZL1FRl2WyWaaugSTqSKCL8JkLXA', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkg1NWR5QnI1cDlpVmY4WURJOUVkdnY3d25ISTVYTTFYRkNmV0dsciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127584),
('Ch5CSesLWZHWdtymAEHAo9RwtXVh3tNt7apBtfut', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2hFUjJOamMxV04xellkeHROR0Zxb1EwOHhQMUp4bUc0WDFrd1RtdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127027),
('CKI0VJdDOgqmCxSmEdrLF0zu0jjt5QafeRZQ5HXY', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXpGeVdtWUlMT3JmT3gwQkY2OVlKNmVrUTZ3YXRzWE9LYzVWSU1maCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126603),
('Ckq0HIwOaXODi0p1rUreauZPf7luG17VPJLicvrX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZHlYcmdrM2I2VDlMaTJzeTRFdVpOVE42NU8xT2FPRXR5UUVzTmVQeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125974),
('CMrxRvcDGrq7bokS6qHrd5sDPbx3tl50Sn2l5OkF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkM2VnhWMXlDWXcySkRtTjRObk1PSXB6SG9HR09QN0pLMFJuRHd1ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126098),
('cnxBOQvjYhNt1ARAbGNo8lHPJcFNOkqDG182lBhs', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY1d6UWYwOUd1NXJ3UjY3b25zTkNQTDl1eHpIMkZmZkJ5RWw2WktuNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125865),
('CNZmFMpGZwCkmThO7VTkwjtrPtGLWaBYTfqc9wx4', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiOWJyV1c0VURDenlmcDNSUUNya28xekJZWnVRTElZNzJWSnhxeUhKTSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127009),
('cOB8glSO1eK2nxJfEekq5G3wgDhDVjZAimlCIRFM', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOW9UV1lFbUZUdWhjTTFXbU5NS3hTVjYySU1TZmFmaUdhbFFjOWk5MCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126397),
('CoV6uzLnhyYku5i9MUCIPKE9cAZcouiOY2rQnGPP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibWNrU052VFo2dGVGZDl3RFZRUEhKYThFZWl5Q3Ntd2tyWEY0OFlacyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126152),
('CQolK1mzDxMw0hUM4wTgHhhafgPT9l3gmqqR8z7R', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiTGd0NlF0eUl6RVhSTm0wanU4Z1RVOHphczNETERXU1J3RndCYmVRciI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126022),
('cQzpjvAkcPNSmPq9F86fRVLLsrKCaTgj8qHJhwQM', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia0xkY0xHTXV5bmRkdk82Tk9PMWJIWnJGUG1FZEdoWHUwcG02ekh3MCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127003),
('cR8aDvvqAP6CS0IeoGRhxpTm3KXnlRdxBch4L3cJ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaTVFNUlHT2kzM0ZqWGZJNzlBM0hES0xlS0RiaWY5S1ljVTNPTVBBcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126009),
('Cr97jdPQ8mTVUCGAwPyFqyFKQt4dfZ1Bm6WErplY', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicU53UEJsbUgxUnU3OU1kVk9SRXNZZXpoaE9ZVHJJaDZEQXRvallOTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125867),
('cRAFoM2bnrvcU051BqsS3DeebaSKhNTiG2tyirKR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic1VGWG15Z1pHRWkzVEx6UlJjVHVyc3ZibzBOOXlOM1ViZXh1YkthZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126285),
('cRW5mLF6wFq4pvtu8Wl9msbEYvLJ9CAvzHI2uJYf', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia0ZGVkluRHVMNnM2MXBENHp5dk9wQ0txM2FJMGhBZExkNHdzMVNLViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126198),
('ctMITfnhL5yJ7RWjstdNoRoKNV6oxErypHvppUAS', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVVh5dW9hcWVqZTZ5WGlaSm0wSVByMlViM1dHZ3NFOXVCOWhwOHZHSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127117),
('CvNxgCk2ZFgd3VcGv0URfx3ZTpaHvG62awRsn2wk', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiamYxalpsY2YybHZpdXhmT1puVHh2TjVpdnJMbVc0bEs1SlBabmtyMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126552),
('CxptySk0zh2zsf28PVG5m1rI2LwtxONOvusDVRJS', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoicXFMOVdOeU01WG9jWWhqT1VkaWo5Vk9nczFvOWJZU2lFM2F6NW5mMSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790125984),
('CYpkd6mdGxcvRT9sydl1HMmq0Lf8wBYLwztT1o5a', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1NQY1hSTHU2bjBySTl3bDdqeWF1dlZvNk5DVElTb2FabHVjTUo0aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126687),
('d03d8F8ymhoxuQhpMunQzKPRJw0Yanbrt44BBkHL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNURwdm5Wbk8ybmpLTWwyRnVqaHh3end4d1BvaUR0YlNNaVpZeWRVSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125910),
('d1mzHoSIgPTxVLhkn7svGUW9GWk9lXeM6gR5Z8TV', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ3YwTVVwOHFUaHAzY043R0QwZzJLNVM3RGJaSjI4ZUdxaUhRbnNaTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126190),
('d2LnfpCH3OnKuIrRnvlLWOzoNKtd6mrbVnnQeGIa', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXRFR1NPeHZQb1BPVEpMdk1HeU8xOGVLV0Q2bXc5dWgxakRBbmpUSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125937),
('d4DCiDEeqAPvDHNtG9n2dPDIxwnh09eUPU1AZ1MZ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQTRtRHhxQVB6aGZzcTlVaUFFMzdMZTZZTTR3U0dzejJsN3V6YTB3NiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127342),
('D4VsXuOXmCYPkvnEdQQ8WmJFhKKTqkc4pX4sj1xf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2NhSHNMU3BPbGJzYVRObGNuVkRxTHRkWTY5RkRnTWR5R1luc2Y5NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126205),
('d5X1TMugG734VDE12RKaUSxHqF3Mv4umWmN6q6MU', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiODVtcFdaV2I0RjdITHNlTlVjbXNPRjRXR01XZk9QOVE2NE5yR2pLeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZHNzL3JlY29tbWVuZGF0aW9ucz9saW1pdD04JnR5cGU9YWxsIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127612),
('d6k2o2gHXVNFAjcqDGK7H00RV1alnSH0rkShB68s', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWTJYMGRrbTlFNDI4bmZlUFo1UGRNRmN5NlNtSG9pQ1hsa1BsT0g4WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125971),
('d79u91f3JS8VCnSbqLvBHqeebwJQP6niJ9yGodvb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHRmSDJVdndaa2FtSUFyeXZUcWNSODc0MEhjbzFFaDZxeTBkQndMdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126040),
('D8X4hN0jTFdjgGTLpDFV0XX8sLM782fh88TsDwZs', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFpSVmtJYmRTb2tYbnkzaWVSZVJUUHJmMGtKTmRMNDNLM2hMUVgxZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126099),
('dAQkUqDW0z4N7Gwj8STOczBsJhrqDXtCrnqVrbLO', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoib3REWWJ0YWJOeDhlR1JJVTkzUW9zbTJSNWMzZlVjVzl0SWZWdW8zbiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127001),
('daYJ8v9IjUOt4sw6Q3hvNvrsAn2iXYu5D8qnGatl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOTNRdFdjNzAzdUhXcUx4YU9GdHhoanBEY3BrOXRXWVY0R1Mxc1hjaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126116),
('DBKHUwzlg6CoUJhg8QVxvp4dbxjNcFYWuczd85ae', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0FDdmRmR0dCb0E5bGFwZkZHUjk4YWZLcjFVU2NSdnBsQVppcWdteSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126639),
('dBtw3fElm6tgeePP5dMhxAeRum0IjpsOtnpmCC2j', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieURSYkRSUDRLaUUwT3FxUjZxTENTUHVqYnpMWEs5R2VEUE1pamxHSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126184),
('ddDvEJFbqMh9XCpHPC3Vpi7PBmwpGzc2frO6Q8nI', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0h6QzM0dnlvallMSDlVeTVuTzJQVE0wQUY0RVoxY1cxbEpFampsaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126237),
('dEmpHv7DetXW0PL2d8t5nwCxjWqiZlD1C40dES2Z', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiejFGQnp3REt0YVVKQnF0a2xtOHhlN0VVeVBOSE1OM2w2bDRoSHdrTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126216),
('DepayfIfLLfXwAobSFamZrhbVbuqVzj9BlAXad7g', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmJmand2RVQ5MW5zaFBRUHBqR0FDT2w3Y05KQ2tSaWJyVnR3OGdZbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126642),
('dfpI38stk5aV0aiYuHhGbJOQL3EQyJZ0JqaNBZI1', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVkRaM2E5bHpVSXoxS2FHWUNxRlJRVzVqUmpSbE5NenNXRGJGMDdGbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126204),
('DgKWfWCQ9at1Rujj6I5KwhOQSiTxqeAVFipQNw66', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibmQ3V2tnSmllQXJoVXpDZFQ3aEt3MDlVcWl2WTV2Y25ObnEycXVpRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126041),
('Dgm7kO7xXHpBPrOsCDhgvtAzN61saQmEmo2MmXAa', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidFVIU2gzU1Y5WVBkcnRmMUFwQzI2d3Bpb2hhR243OHozcHZEdno3NCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127642),
('Dgy8gEB6PNaisqooxcUg5tEtB2dkCvAUTHQgYlu2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNzRDNHZQZDdOVEtyaG5XVjR6Q1htcFRucEFhb2pEamJjN2hOVEpHNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126135),
('dhnKQY7nTnvcVOj2mQFQhA47nGVTSyxav4DOE7z8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOHhSM3FpQzRPRFpFUzZ5aTBWZ1dzbzlwV3BrR1NkMGwxR1hHdXhNYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126126),
('djEbMKmlTCVQ7Jz5gXfcQpQxraATTNGJfSWB22DA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZjUwdTkyNllhMEduZkJBWHVoaEhCbUhyN2hPak9pcERhb3RWSVNkaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126219),
('djMRLhJP3o1fHXm345OZui3tQqySvqYyIEDswkGN', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieEtIYUJmVmpORWViVEZaYnJ1a3F0S0hyWkI1OTN3T29wY0dOelNBSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126258),
('dJNcdRtkpa0cBZKq6AW512Lk2Qhk5sGrD37I2Bqf', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzBCcjBRbXduRzlkUVZOS3FoMWxBUEdFb1VYWUxLSXh5RXNQYWcwNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125954),
('dJnfLaC93lTPS0ms7ZozWk7F8x6Fj6DoxMbAK2nN', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTXlWY25SQ1hSWlF0ZlZnMFJnMHVWMVB3dmJ2T0p3ZnBJS1d5Y3JZZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126262),
('DjpD55WvHWBAd0XM3L5qSYA7vyiwFJBMQauaR5xv', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmd4U0JudTBudlNpV05TTjJ6Uk85bDRVNTBpazkwTUpoVlh4MHA2TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126465);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('dl1oHt90ggETeJjNIKfEpegEh29RzLGXcbJEltro', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT2NsOHNQaWo1T3VMa093YmdTVlcweHdYZ0N2b3pmVnlXNXdxVDh6WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125926),
('Dl8adaqnsxVFscv7k4XEcnesGaSKiLCEDzgp5TrJ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUEVCWXZ2NTZuZjdGNFB1cDhzbUNvRlJ6VXc3Z09rWTlVS3BocTl2QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127018),
('dm0mmILQL8GxPyh6uzKtI8P9gjeNKd712uxQq1sG', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWXRJTUI3d2FDckNmWmhPNUs1RUxtcjliMHdzR0tGdlptMG8xQjFEbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126705),
('dNyzNlwYzdUxxmd9wnc5xd3LHjeIy35UtWVS0Aqr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWJTNThhazhSYzJVVFZjNGpiZjVveVBwaUhxbWVOVjI2Nk5UOUMwQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126879),
('DObfEc9023ec3zN2TeD1BagTTU6pgUXSm3vsUH6g', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibWpPRThmOE0ydEpXcU8wVVU5ekllUVNVQTduRjhhdFN3a1c0UWE3byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127432),
('doewIsaBEnsEY3ngvPYugg7zj8JjEb4Q3a3rAHc6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTlRGRHJHUkRJTDlabUROaGRQc0l0N0lEd3BXbW1xcEVxRmV0aHIzeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126078),
('Dp3HT0OINAXSTcbgHRXQ4XBEzIDSj8rhxdpVKp6i', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMXlhVlpLSjhJeGhmTUcySWR3UFY4Mk9WVndVZnlLYnVzSlNLM3N6NSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126317),
('dp8yQTDCUgmJBvPFFSWCrwk1V7BDAmesaLnU7A5M', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibmVDRnlTUHpXcDhVaFU4NDd1SEw0UGdTTXptdlJXRGRUaHkzNjY5YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127187),
('dPlduxiP2FnsQOmS6K4vPBk0MmnC5SXlRUgtsR84', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjBMdTZmald3OWF4dzZyYmVIN2h3WXlYNzA1TjN0Y3c4Y0IyTWtybyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126697),
('DQpqhrAUspTue0LreeotlG1pv5DRfGo28RPdfmuR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTEU4SENnNlgxWlRWYjZrd3JZdzQ3SEx6blJiTTBPOUVaQmtWRGJHWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125928),
('Dt0w9whXKPSaHhITiLNjb63aiobORIDQpC29Gv0p', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWlEUFUybGJJSmI3bW43d1J1Q3Y0eFZxRURxd3pkcHdZN21ielhCZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126113),
('DTLoq6LR64rmOKoYizO4E2BWZYFh0fXchrlHdAFk', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVGxmRlMwWm4zcTRZS29mUjJjUTBFZ2txeTNvb2VpTzdWZ0Q3d0FWbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126006),
('DUXdEHdSKXu66Yh7zNcT2okCOlrTqvB8iUjWhpfj', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYmJLeG5rRE1tVWtRSHZFSzF2QzlGVDU1YTlxMVRETGoxeUdIYWJQcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127005),
('Dvw4ehvKhzbSTAcOVTLZiNcEGewc0BljlYYNx6dr', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic2gyR2xpVjh0VkFWRVVLaUZXRUZIT2t4OHZGT1lETXB2dWNMOXRkQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126080),
('DwuyvpupAZ3vJPCfAgxblLkoegyRVOaNVNv77rZ6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjdHdTVwRkJXMkVGTW81SzFIT3dtcDM1VVRCV1A3YzQ5S1M0eThjbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126270),
('DY9Iap9j56tOLxasKLYcVyA9veWdF6fXT7QljnOh', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiQkd1TlZWbnBOVFVITFE0TUgxeGJZMHZJWGhMeThHdUZNVVJzcThzZyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127298),
('DyS4xSGhODDg8VQnaTtEELQ5LKljSSU7Rre4UnWM', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWDFCTVc1NThyM2k3WnduRW45MWh0VDVUMjhBbkZ3Vm1WaDVnWHhxWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126098),
('dZKTz9kyMmii1NRSu89hp8R8z3rOjLmdcLZBq6wM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGlLaEM0N3k0UFc5Mk94OGxLbUhrYmdGS2JjZFQwZWdMUENtMDlKcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126210),
('E0OtojgWVLVLw6TQTOImYXonzGTluAdzO2CGTdb9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWmV6QWRCWkpoODB3RXJxaVdySkJiQ014aVdiVE95VUZ0SjVFMEhGUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125990),
('E1FYVyEDkDt4feRrmgByc2qzqxfe6WpJzRGbBSEX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHVkMldNR3c5bXAzUHJ2SE5GZHhzVzdUUWpteDZEbHFqck1NNFpWTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126120),
('E1wG5p4UHhN7JD3WfLhoa5BBB7jSiE8AJOwrr95Y', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUNJQmxyaXlPcklVTkhIb0FsRXJxdHR5WjZvQzB2cHVONVhHYUduQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126268),
('e2iQPjfC0OztPQTvAeRoeD23CqWrtCdmnFQH7vup', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM2pqazdKWndwU3lEdDZMQzRhSjMxV0NmZXNzdU9KNkZxQ3BMQnhwYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126030),
('e3Lf5r0PMDb2SCm547LblJ1xaEv7NdHmS9jbapge', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUTJpSXoyUnpURHBUbDlNMFhjdzV4UHI4eXJwV0ZvenlrZGQwOHQ2ZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126036),
('e7LpRnGQ5ozmeC88IkNEU4c6JswpMO3k5L4bWPot', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicXpSckNraFZrSW85SmxESmRja2NGeUNVaDVhVHdWdjBkRFg0eXZ4SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127515),
('EAICDqhzs3c8ErFvQmEdGTre5YbRoir8YcXgSsUz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib3hhN1pLdlRRY0VnYVFqNk9vcGJSVk5iWWpoUmxNVWdnd1dzZ0NCSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126666),
('eCBCiSt7EP4gl0Qnq1dftabMOsRF5MngrOUc4sjt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0hHRnJRajNROTJiUFpuWVVzZDNtYjVWRmFDTWxJY0ltQkZkTXJNbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126168),
('EcByg74RXz824kpMVOlRp0goIa9N8x0eWioZLDbQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic04xYVFVUTRsOWEyd1VrS1RhdUJSRnJPMkxDaThjVWJRcVdwWEE5YyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125992),
('eCF76cf9fUnelNwUWfVFiZzLCgYCpQ5xq5WQJ3kz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNWVrOWg1TlhkWmVCNndCUmt2N2ttOHRwR1FrTzRMS0tXQUQyTkdYdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126067),
('eduy7wqO5Zud2YG3zKTtHWA2cdNSAIC6VipZep1v', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmdtTXdpWGJ0SXZEdzNYYlV5MEJsRG1wNmp2OTFrWExuaVA3TGVuVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127611),
('EEBh9dISWaBWX8qR63eRLioxGIgeScp3sOE7kWOx', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclMxNFFwelNpVzlsck5GWkZwRFNxaE5YTGhpeXZvVjFFaElnRzdoaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126582),
('EEk1Klue0NCovr85azIf5t1ODnc6KowFUwrtT1LA', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2JMZnFnY3NVc3U3bVBJcHBDU2RScXAzZjVEblEzNFBkbGtXcjQ4QSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126201),
('eERVTE9U7SKGcdOWT6k8cW0Jgm2hUVnTsNGTZj5G', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMG5FTkh0NHM0QXM0UmtNelFSVndQZ0s4dUJQS2YxemxEaEZOUEpETyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127461),
('Eewht6qf4rMoEHipOkTDPKJVhxBDLguxV1cKFqoB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGJhQ1l0OWs4aGsyZWpOUGVRakRZQ2Q0R3FyYXRKSGRSNzRDeklVMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126339),
('eFCw942Qlcpvvq08eKQNaRdbY2u82wRTDF3CRw02', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM2RWVml3QVZOSVJxbHBvQ2E0eTk5aUNScGZoUnAwQ1dseWhCYXYwdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127592),
('eijVA6PVeksXE16fmCV2rauSpu5sG1WCp23cZrt7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibnY5SG90WTNna2cwQnFLSXM3bnhsb3Q3QzhMNHMxekRxVHZacTZ0aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126232),
('EJQW7riPAtihwfrw3dvbHJiGqegtoVitcEoMXoyN', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYzdVTU1HS0Z0REcyT2JscXVCSGJ6Um1ZdFZBcnZWQkZidnc0RXRUdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126577),
('ejWFqH1hRvdkYZVNFy8N2U7dkQ7tKcbnLC1EjGZq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXRWNzM1ZmFEVGU4Z2JJdnJ6ZllWM0RabUVVc2VjV0l2amc0RFBqMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9wcm9maWxlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127234),
('ejYBzEiBj9zDyvzvy8nM4gS9f7yXNWnIk2KTCu76', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWF0MFBuVXFRMldXSEVPVGdqZ2lyQjBCVkg3SEZSUVRaN0dEWVBvYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126068),
('ekLNj07uXcxPKXmP6XmZxWgydaAkqFOHkuRgwNAd', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGUyeXgyT3o5YWpuZVk1VnE0VktnV2Z1VTVQRURjenc4Tlp3bnNMYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126066),
('EkOphsH5NrnqIGYnrfJdrzz31AT3BSXtCuBREdao', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibEEyTzc3cWVqTW5TQU14RWFZVzNDcEJncjQ1Q0VOSHZxQzlYemNCNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790012586),
('eMJYObiAIeh0FJvgwSqNGA4qXrFQtID6z4CDgJDs', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2xYZ0NqTzlGdHBHUHUwcmVWUGM2UmxYV0pJUjVVdXVVUlk0UVo5NCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126158),
('EN4IsbBnKBLpXFyjAHmWXYqe0s0awDbNYV6UgRYX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid2h5OGhvbWZXS3duaDFUbWR1UEdIRUs3ZlIyVk11WEJsVTFMSDI1NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126048),
('eoGyYppz2qFcu2n3VHaTCjfSxLLHlVpMaWsFbc8W', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTFpINUVnOVNabDBEYUpCNGRUc0FkbWp5dnBGczA4NjdycktSSlJyYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125866),
('EoIOzzCAMQl8dRQahpjS0PPVq5k8IWDCpg1z8gsS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZGI4YWo5clg3U1pxU0VRMmZzekYzV0tFZ2p4WDR0clhQaFN1UXg3WSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126259),
('EOsImEfWQjXTYoG5XznxcdyBT70t0MCukjrlSCHO', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR1NEc0xWbGszMElXRVNCMHpWZk1CcHdleU1vNUJFSENQZ1NtSExNcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127506),
('eP8wx8h1RYjGq4MsJtUpcUoXNR1mznjjAyeQoPZT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0I1OU4yOTBPQWVBOU5neWg4bzdtUlVjR3JsSWF6bmVRZlhtRXlOdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126802),
('epf1e4f0sbc0LU5eqtxKs2hc8y5yYOTbuIj9MII5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHgxUkRNM3A3YndnMWxNdjR3Y0xjV1ZkdXlON1hud2dheUp3Q0VXQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126265),
('ERDuqERDKF32hoiolfeXglVKiaKxi4tD7nU3w1Gq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib0RsZ1BSZVlwSFRCeHhqUXRlTVRqVXJPQ3BtWGFsSGxCQTdlbjNLMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126095),
('ETecskCazVka4wSeCPnHqHyRljC8lQnIb3kch3vM', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicU1wVEdyTXMweTJYSnlFS0R5VEVUSFdreXhKMlgwUEJlUFhmWk9jQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126008),
('EtPZLTwJgZIwFkVvszUYT3sMPKlzlqxG3S2a2qKq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ04zNVIzQ2hxYlBjN1Y5WE00ZUJ4OTVuS2ZEaVpKaFhSaTFoYlEwdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126072),
('eu1loiMzjlBxmmRlb3X32879Vt6A3DOXwGkcJRyj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmpjU2JleUhWbWxWRmcyc0h5elZUQVBSVHhUbzZhWlNlblhUYTJNdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126144),
('Eu5N9ns6a0eh9C85YOUvqgLCHDbElRQqy4sW9Qtx', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN0tBWVlEUFg1VkNrbll6NG1sYkFLdUtjNmIyS0ZkejBSNWh5b0ZyUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126555),
('eUHDJz5uiddBi7znWUQ6w4zsAvqQhKZ8QuwNtf0m', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3JFRXV0SnJzbzl4dU5JaWY3eVQwTmdGQ1M3V21aaGlBTmNnYk5WcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125968),
('ev6boMuMSPDFg0wckC5J3juRYPllGYbpwrqqY4rk', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3doQmxIWm9RZE9QOE5Ecm5pS1VBZ09rbWFQeFVmYk1zWTllM3NVUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125969),
('ewpfXG8bpt98EedMowSxCVwdDkM8g4CORpRwf2AC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiazlzN0oyZXc2dVV5am9ldTRhVkhNZWQ0QkZrQTZ6SVF4ZXlubnpKcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126217),
('EzTnsl1NBk3vngsYHmRVHy9lxjOyj0ARNn6F8flf', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic1QyVm5GcTlMTDVTaFlTaHVDckVLclA2VG14VWZXRHNBemNjSU43SSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126458),
('EZyOypfCsa7YDjQ10b2EjLi2rSYQJvEqT24aXhfw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVkNBMFVzbnppVjczNWhaeTZ5eGJVNXBuSHozSHR5Q3NJazBHY0FpaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125994),
('F18xAOCr20YC3cq2OX2F10cCEkuFa07GvFybtsX1', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2RhcGNEUWY0aGx6RTFmWmRJTGRmdzlBdFZnRG5vc1d1TGJXVktxZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126637),
('F7WTud07sbLfOAEGAMuPKChrKwPATPbnzxtcXSkl', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaFhzOFEwd0lBM3RsSW9XRHJjU24xNXRPTmYzUlhVMkJxMFJodEM0eiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126637),
('f9QQ91PhwSf41x57F04ywSc3zB8VZ7F4P1vuWUno', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0J6NkRNMExxVldaMFA1bHR2TGZaRHBjcE10aDNadE1jaVREaEI5UCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127299),
('FFDxciTjBhd5Hqh9tgmsW9LVIeVhdPwnkwAwEg87', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVU9YcE5aM0Z2RVNJbVdHNTBvelZDOVo5TVJlRE5vYlRJbmluUFJTMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126089),
('FFRUf2AZ2rMvQobxqIQIQ4o4KzSwN0QhhH0sf0Ro', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkVmblo3b2VUY1VQdUdKcEVlTjJRdGhrTmdxaUJaTVRwZDNjTVJRViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127251),
('FiIBKDyQUw9lb4T5G0BFU9G1jqxhejHriQBVAibR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNWxEZ0ZPR0FsTHRYanZDdk9rQUl1ZjlFWHdMd04xZGVGcDBySFZhdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125913),
('FixR8CEkbZrWST5ytHFTxIvr4BIGYbBMVw2dUCtQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOXFJdjc5c2xxMGtKSmEyYzVqa0k4aU1OUHNPcHVtYklIUmw5VzJqSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125909),
('FKe7aUtwxGGbE2bNaTxZeuWG01specpLE3bWUc64', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidVZ5YW84MjVlSmtHVEg5Mm1UdW1nMTZZRHFRb0FlcGVHUVB6bmJybyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126651),
('FKWHct9s14H0rxEWA45wexkduhqXVr6gO6oRhfXK', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicFV5M3VCMmNWcEtUNDdKcGQzNUF2M0FqNVBOZ0hreHBicEgwR1RMVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125978),
('FL80hRu3TJb1ITXHJ2hG0tRglmHkAjWDdEWSSXnl', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVA3a0RNSTEycFZVdTdScktWYlp3dDlwTDNpUFdtWlF2ejlDYWt0VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127485),
('flqfoPVqi3KgP36oTk6DLZM6xQ1Og3e4RpGao9pe', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWktBbmlTU1lNdURzd1FtS2RtYnVZTG9RRzlTbGdvWVRURFcyNGtvcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126252),
('FLV9NoPGy7e4gooCJ3SMuCMpuP6nlbqRGssUXYt5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibU9rTFozeEc4VVZKOTZWVnZzSTZsb1dLYkR6bEp2Q2tBRzBiNUtSSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126017),
('FOk2Ee7Zg5Wn5IBuMUzDILBCAYesqXqTOopY6Cx8', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmdON2tVYXVmU0hZNk1YZWc0d05tdnlEQlUxeVh6TzZQUDAxYzRkZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126707),
('FQayGSaWKmkqjxQ4Q5A7CjHzqbW5JX0uuWagZbMi', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicFdJZlhHOWdTTUdGUTJqYjJiWUFlejVCajZESFpzQlgyb1NGRTJTdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790012557),
('FUJNieJDKcw82xSS9WVFXacFEJI5u4iDlqUDUCvK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWgycG9yV3E3a1cyZktIdUszZTNyeDFkMmhHU2hsVU9hbjQ0MGNNVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126342),
('fW4vpex7qy7usrrSVVGsy6Ojoe7odP55lVqxOVSq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWF4WTRKcnpyN3hNQ0tBb09na3ZralRGVzhpRk5VV1NDeWk0dHRtWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127554),
('FXZINa0T7E8Er25eZf5XIEmVO6gb7sbRdz3APEbq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieFdLekthbUFwbkRsRUFPZW9lYUdTbkxZcVp3b0FHMWpCT2tOdDdWTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126272),
('FYBqQEAq2itRIckiHRBILFRLYCazDRpXW9XvVhbr', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibzVZem9jRjczcURMMm9KcndxWE1PdkY2azdUbk1KUHpDWXNsSlN6QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125902),
('fYN3VrdRM08QAgDvrcwEu7sVohrg0lR96YPGSVTA', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVkxxdVkzbzNkdDRoWVBNU3NMMkF2QW8wc2dMNEY0RENWSjlOOEFCaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127536),
('FZMiU4q2MmRew9WnRORg56aFPnXyooh5O7Z2oTvm', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSjdJSnMxaXU0cEpFZEx5NmF6dWhsU3d3UVNkVkJibmdTQ204N0t2cCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126074),
('FzW8QF33C2bVwqD3u1x9syef0gGIakBP5IlLf7WS', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVRSamJWQ05DT244UWhhUG1nNkZxaUNkbW5CcVlyaFhWYkRvMFMzWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126488),
('G0smYb3JXXs67BJBQ5P3L5gmj606I5H0LgkdTIjU', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjdNZFp6MmwxMXJIenY5REFhU1FTZ0FPcWYycTBQekVWd1hjTWk0bSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125951),
('g3LuKLBzT8NzzqmJpPaEdwj6tzX8wk10WlaYlJ4k', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiallBUlJRejFBU1NqcGFhM3F3aHNEdmhCWnFEVGhpOEZ3ZmlPc1NmVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126064),
('g506mix3dngSK6b0pXAfkBNfpskmXRpf7r2IwAWB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoidUlHSmtQd0xrb01nRHd0akcyZkZ2NDlORnZIc0VyTG5VdVhOYkZ2MyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126097),
('g6DyGnBhJ2qHRcm8Ebuxb1xf5AOonAweg6nOCmPv', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMXA0SDZRanJUQUFqcGR6cFprYWw5VzB6YWNhaHVkNldxZkd3RU1BQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126060),
('GAMgWFCpEdaVS4zMiAMPbQzat98OAFicI2X56h0I', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0dVbGxndXpGUU1TdTV1dkk5a0FaTU9QdWF4ODFicHRqTWVnOG1aZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126377),
('garZLW1FrXYja3WURRgwWkwZvYhglfzE3WVkVRie', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTkFOeTM5Z1FOeGlRSVRQWmpBZkVtVnBSZ2xoUXhHaFFkV0ltNmNzZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127582),
('GBENS3tXMniHgiiYp0N54jTwXzCVj3BRdgz2fZuc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWdNVnBuOTVwbWZ5TDlSTm9MbDAyWjRJRnFoamk4eUlyS1ZZa1lJVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126160),
('gBwUUi3NLWkgqQo6MHr0FjBUwCxXi9hXQ7RoJ9P0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicWRZSzlwdWJndjFCbTNnWXJ1b2NqYXJlUHZUeUtjc2pKT0JYYXI2YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126026),
('GBZXE4yA6fx52hpjfiVx4bCBNmgyQVtIstr3gYUH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMTNFWVYyQldtV2tKZGtvaDRJYVlxbHlVVlJROXFwYWxXSjF2TGxzdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126040),
('gCe1avnMBSQNBQW9WT0uwyMgCMfx8aaCg3OZJqnQ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1VJSzBleGNsTGJFcmk2SDZ6anRKOEs2SWtZYmdSSmhPOFNSZVVpQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126517),
('GCjGb54j26iF4B6NW6UJKIXWrOm0GwHiuMfst9hC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaXBoaEJRbTVwa2hneGpST29jRzU2MnVoWklXUEJsTXJuZXdsanpBVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126131),
('Gdab1oqHJZiwnUcdxHrlagEvdBPaVyalaRJHk2Ed', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOTFtWGRKc1d4UWFMR09xWmFacDh1b3lHUVBWVXdZekZ0Wno4OXRMTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126033),
('GDPCmLNpLgFmL8iJXlHOOE962K2YA2TgmZwlmx9u', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGlVZXhUc3hTbUdJQ0FQak04cjRWbk5YandnRVU2TzN2OEVRMU5NeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126236),
('geK4YQk5zfdv6dxqeAv4S0rTBOFvNQtsP426i89v', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSW9kd3IycVJha3EyRkVoRU1zeGJGUW1IMzFEZzJnWnRqNlR6OHpzQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125859),
('gFA77yllnpHFTnxGHhZ1x9fqJI8qvJKMN96z0Dll', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTk5oZFFNRVdBYkdSQ0RGZ3k1d1hzNjd2V29FalBzWWlwemF5cFdvcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126283),
('gfBW2vjEAuP0yvoF2X4086hz1kMizYBJw43ZMsna', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWhMb0F0S2Ztdng3Vm40Q0xBeWpaVTBzZW5MTmxIdHZwM3J1OUc1UCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125948),
('GgaWzdhQI03nYlk2LXC6BfXpe0cZejIutbZEmpxr', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibW0wTXdRanYzVkl3aHo1WTl4ZFk3eDJqTk1NWlAyWDFJNXRvZnZuWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126495),
('GGKbEM7ue3RBAyWEvWVaolkSOpFqzisHrDvL6OnL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRDRIcDBONTdYZE84V2tnb2lWQlphZkNUQldoM0hiazhLdGY0Um1NZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127658),
('GIhcwdTJVA6uuqt8aHYCUFdb1TktjsKp0WarwSDR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3dCOE92UDNMS1JmczVqU2o5UVZFVWpBREJ2OGJWZE4wZVdlbUNnWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126027),
('GIn3AQSQBbZtBRkYlXDVkrssmROB0fyqNIUa6kjO', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic2dxWHRHYU91NmRpMUROR3JNbE5kN3BWb3JFMEd4Tjk0dVJBQlNaRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126123),
('gjs9VaXYP6E5pB4mjnl17r5UhrDmeGzyYL00uopH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWYyMXRDVThRc3I0T216Wm5SQ092SmcyNUs0UkJtdllRVEFsOXFtTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127178),
('GjurbKdd1iJji281elV2UYdvqy18pIUOwDAhtyS6', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFBHYkJnR0FBc3lLVjczeFhXaklnZXFmVGFmODlHUGpya3VKREdRaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126220),
('GkSmXtBX1diwzswfm0568tE05adA36akNn5Gke40', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidGJHSjdGcDM1Z0dOZTV6YndXZXc4QWNkSjRtOW9TSldVWk1yZDlMeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126072);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('gleosMkcHpplz6YGWeq9sWeAr5gAv6biJQQKgrWQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidVdua0xVcjJRakFXMFJmVER6cTlOWkJvdXhiUTFLdnZqZU5QMUVPcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126049),
('gLWrw54tIvz7pmuVsrO2pGd342luyN0lY0oIBJZ7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQTQxN0RRRTZLQUVBYko1bWgxNkhiNEF1SjdVcWlNRzRrRVA4ZlU2YSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126194),
('gmflYAa6r7eWjrLnjr0QQIlf5r9Ue0G2Qkwv9lYq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieFlQY0xNZ2FtUG83UWsyejViMHJTYXJLVmUzYjNnaHNKUVJ5QU9vVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127611),
('GmuG0RnC5bKhwl4QBFjqxSs1GYIoft4JlOq36uO3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSW5zVDRjY0ttUE1NSnRxa3RIQmZhQk5LTDZBQlRXZ29EOXpIM050ZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126697),
('GNrzsNLSAsnkqpyAwufeftt8zEcvj4fOrioB7XjN', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMlZTTElvanVSU1d1Y0JaVHRSQmVkMFBiN2pZd2kxcGd2aGJ6eWhjbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126504),
('gpMuyzYPimxeA5B57jcj8mpXLcw8Pd0RkpmHZ8Yo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieEpwcnlqWFE0RXlRb0U4WEFGeXdyUXZrMWN3ODhwa1NQSUdVSkNWMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125924),
('grJU7ullNQiNylqDeG5H1Mbr8WY5BJA3xc4fbpBe', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUdtZVFUUkFxOHI5dUpNUjFCUnZSWnB5TXVMT2Q4eVVKa0FLMlY2ZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127672),
('gs4v88exKtw9QOgrsXgnsHvufFHVtCeqEFkXOTuk', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmJ5c0JCVXdkdmowQXVaQUtIb05hYWdQMFhxSHNIYVZaaWx5VFRFeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125997),
('gs5SjIWEIWQv4WmKWzqJLl2VSjO6MXM4xCFbwmHR', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVG5xc2VPMjFuT2JpblF6SHBNVW9lNk12UDhDOHVpT0E5OHpZN3p6TyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126540),
('gS7yPMZkXq9Gm1h9enLzCEeMpHCrb1VaBDHx0OtS', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnEzSzM4eEFyNjJ5RElmc0F1WWRudTJCeExpU1RWVGZqZXRzY0pUZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127497),
('GsdLbw8ME5QrV19PT1Q83rXxlg8dJdH67pBKybb3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicTBScDF5bXpaSDlkY3ZkVktVa2ZlcnZETloyanVvaDlBQTFiRklhbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126488),
('gSjmKEv4atwrap5U8syRsRqBGsHkapdfwtVDQ9m8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2ZEM04xTmVvbXB6aWpnVkdLd1dCQUI4eGg3T2xQSU40Yk5lZE00dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126253),
('Gu88MZdVEW2NsHGxfvDQVc2MH84w58Ww4yYFnx2Y', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTFcwaFRmQUdvS2xpdjBKNnZiS1l4RU9YTVV6RjRNTkYwaW5XeVhnQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126334),
('GuDplfOFnBzfk0n0jK0pN89mUYm57TW9o4cPlkuf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGJERmc5THRNWk95RGx4WXpPblBXak14cDJqclZpVnJRVVhYdHc0QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126329),
('GViP3H7Y6xO1fSnCJJB5lJgPp7r7rZqf2hG0zUH2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU2g4UkJnVloybGxMU2N4N3o5WGRuamdxVkM5bUg5MHB3MmRROVBtNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125988),
('gWmXC0iZ6mfSDTz9fWSXC9RJNwxtfJLpwxPMbks3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVkRtYmprZnp6ZzdYcDhZUVFZWnZZcVEzYjY0M082WVJheURsWTZrTCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790125899),
('gx2EHaHw8Guz2kLBSTlaAfHXk6coeA4W7ZEwgtbd', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYVdUTVdFcUVQSkF3bG5xcjJ3ZnkwWTlwNXdldkduemROQ0k4M29TYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127419),
('H6upgVTG5fmMmIRY80W9JupkSYuZMSbtScgwi2hY', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicnVoRHFOWE14TExFS2NZU2l3ekJYNkU2emM2Q3RhdHBCNlFCdGloVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125962),
('h9k6lPc3IwseBssr9r2BR73DTnXIxkJGyGUbqT0a', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidU9KcTVrTEtQdG1pc3FlNEl5QzIyTk10dXE2Zm1ud25uMzhHWlF2ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126224),
('HA3Kn0iKAJjZbHKEfLohNd1POkTyRNLXBmmMadH7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmpvVGh4RGdqd1JlTlRYUGdNZGZ5ZWY5MTZnVDd2YXdEa2I5ZklLZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126316),
('HABRsUVgIQ1HRHmk2iPTleQue9qTQWew7XQ26FyI', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieVkzblVkWXBnT0RtcDFJV0ptN25KaTlJNXRvRVVzVjN1emJ4Q1VDdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126459),
('hc0Euv17QKa7RHyXIR4gxbEwv28ZiGzcnf5fPQhl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0owM0pTZ2dSTFdlS25QRlZTREU4cXhkZUplbFJPYkFnOThqV0czRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126122),
('hd7uiDYyFPLNCFqSlADh5uhV7OMfSvpSr0lppYna', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGtuR0ZOcWRoUHl2OHp5eG1DSlAxOU5yWVRPSVk0bWdKR3FnSTFXUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126657),
('hEN5fwZObsSIND5mhRPe1sYBDobQotQ6xcKj0KrU', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTEMxdDFrd0RtSkdzR0EycUxjM3ROQzVNY3kyVFZyM3hFT01KSXRCViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127500),
('HfnoEYo6ssfokM6q19CQYamsq76lUuM2a3zZffhi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGs3eGptYUlBZDllN2tXbDN6ekYxaUdJMGxXZXVkaGdCUmxvN1JvaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127418),
('hgAtLTxKtWhxyTIGsmRPfPgjwq6WcpjJnVCKOLKz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaVdOaFhJWXlZTzRzempkOXBIMXJVVXBkZldXdGtCcGx1Njk1a2VXVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126609),
('HgrNKgVjSKCgGmCTJpFblbtOX5W7ggRycHiVkazf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVlh0enNHeFdjOEhpMDEwN3pVQ05sQnlUVEVIUDhWWVBVV2VPa3M5VSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126068),
('Hhkav7IhnmcUzF1AHBYGC6W9AxLX7MbJdvZr8uXM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWllVkdXeTlGNDg5QzB4YWplVEMwM3FkSTdkSUJOcXA4QkxoY1lpRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126051),
('HHO9fgo9VI1uAPMWKZpNxD7vudzYbCtXPbZzgb42', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnB4Uk8zQTdnN3FuWlVxR01ScVp5TkM4RlVDWU01ZXRTblNKMkRGViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126286),
('hHw4BvU5EBle1SGCRm3dpbd8D7KKDj8U1MYPYwrq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiazhwbnhsRUxrOWlIMDNBdDlEVjBsZFpzZG1aWGhrR0dvalhKNWZmSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125928),
('HhxWqaPkee9VZcj1u4DrzQRwFs5yjTRL0b7ihiVR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVGJ6cHFZZzk4eU1wSW5VTG9QVnNpaUM4TnltdnlpRTU3blg1V0NPMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126158),
('hISDUXFoRhLKlYzQ7jXE8alUwtvNbagFdzZs03Wk', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiQjNYa1h1UGVaMmxZYnFObGY2MVE2SEsxWjZaQlJwbFFjU1JydVM4MSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127045),
('hjCEamReCwi68XjqNkxbfNlEXJ3lvmu9PxjQQ5Yt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieDhtVWo0bHZhVUY0azhTS1dzUVdXQnJRVW5vQmVYck53V2pFVk5ycCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126075),
('Hkh4hhAvqaKGnw1Syc39QupdBGqm7sWD3txo2Qh4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV042QUl0RFA2RlJkZWFRamZtNFh3SFNmOVZQdEJ1ZUs4WE5Ea1NLUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126352),
('hKHRMuCjiPRjcbyOqmdm5fYWqWWXAudvHdsG4zwI', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclBrTWhaS0d2NDZQYWF0NUlId3FHeU1RRURWclp2TXdUaE9YdURhaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126967),
('hleIjkwTH7idrRxKXmFrg93vEQWl7JBXxtMsE3ZA', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUjg3TlpnQzVGU0ZZN0U0R3BQc0EwNjc2Ukd5MThWdWh3Qk16ZGE3bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127222),
('HMcbNdLlsyT34wc88qn0mhlXhPpxDTErpELcuuyn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNlg1bW1xVTljQWdHWmV4MUhQdzVhOFZIS2tGZzV2RjJkeFowaEFrSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126282),
('hMwXKYJLNrrwzZgNnfWpciZZeveWelvZTwgFOY6L', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2NoMXF4S3RKQXBkdG82WEZxd0ZXYnJ6cjgxbUg1RlJxNmR1a0hVdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126177),
('HnSqyltRNoStCDFevpWY4q3UBzZCUYXywBLjqJIS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSkhKZEtPWENDTzZqSGpNRFp0UE1Gek9sdEUyazZZT0s1MXpIb0Q5MCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126413),
('HnUWTBkwG4ltVF9yzXvOa5EeLh33TwAl9xGJFqKI', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibWx6TFlvSEpqcWlTQndDQlYzMnBHREdHYklCaTlZazdFTnZNTThIMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126787),
('hOp1pqL9PsTtvBYMv3OXlNgWmUQQWp042JXWj2sm', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHpDcVhQcGJOc1o1UEpBTU5GcFZBbUpROVRzU2dseTc0N1NnOGNuZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126678),
('hPHsc5KZ9qi9pGtirKrDiQtLV9R1ag47NvlrUS4a', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQjRPajE3OW1vOVBUd2h2OFBpUTVYdmtBOG1IZ3hJcHlFc3VSWnlGdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127402),
('HRSvbNgyK4TuurRULOmlSAeYiYAYLUqUZmdRmWwW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidE42T2VBd3g4QzZScTBaejlEVFdmT2RNVHlPbmRaQkR2VE41VFAxWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126003),
('hS3X8e1OhpoKAx8H3skUMBT7sNgD8Jno4YAHGbJE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieE1qZlV2ZU1ROW1tRGQ0aXdZRUtwcFNzbWtqV056T3U3SWNlbzFqOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126301),
('htRkEurFNwuNSbBn6Bu7oRfsU3ieluLobha7pXEG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS3IzcWwzcHBFdzBmemZBV1Q1REpJSm5XOHAzeG9aS0FwWmJtMU1NYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127503),
('hUh9hCSw4av0uVGtKOq9pXmPCxCdPNaKc1aEWGRw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXhvbGhGRWRsVTZtQndORzh0VThWZlJEdHFjOEZlNEhjRVVHM3FRdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126113),
('hVlpPgUZF1jUawnPkBAWV0iyxBxUqUAj1n2dBIVK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoialhJSjVGVEd5OG1jNWswS0FyZXdlRHZXeXVoN2JTbWVnQ1A1aEdtayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126084),
('HWLmXde2U02QrBBEMiKYbeCUxleQLDaZ9wNsH55C', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRno5YVU2dUVMb1l1UkJPV2lsMUZtN2NvanVYZEp4U1JqdU1rQlpobiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127539),
('HwNQKHIGDsJ08St2iBGSMx3HDWHdNGby15HKYY9j', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNnRJMzVHc2JMWG12R3M2OE1PQ0tIdmFrTTlKZ0FTTlJ4ZG5vQ2dNNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127553),
('HYSrdNRIJdAH0BLPYIOATKfBONn6tBjri8emHMkk', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3c2aEUzVmNHUXE1bjRoYnUwUkM3M0R3Zjc5S1JmS2hwalhaTEJpNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125973),
('I2eV7G3so9TPsjxWSnufvqKAN9j8Qhl3zDSa8h8f', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSG5Vamg2SEhZQkx0cEgwakZuNURkMGtpMHIwRERvOGlScFZvamFTWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125897),
('iaiKw22gEf4SfOaLJSnIax0tzSQuEmaJQq8j0asQ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZW9kTUVHSmNiZ1ljV3VGY05lTENtQ0VKZHFOVlBLeEdTWnlleGtueiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126567),
('icQb5q5uyaBWhg83mnUJHwFzWFZMVyU6HAvvuRaO', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmw1eThzb2ptVnZrc3ZOY2JpTVZNSTF5N3FjZnBqcmdkZFVFemYxYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125933),
('iD47LggAOc77PXCvsdSVox1d62FB1zcC5CHVFtYF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFFQNThNZVFMc29EWUNRMkJlZU5oTlNQNEduTGRhUnJzWTBuQ3pWRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126303),
('id4jlzGSyz6qzELgowID2TLuMVIFCNA2EQMgXX9L', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWThUSTlSSGlrQzB2a0pWYWM4YXo2bnZNdUxwNUkzZzFENHpvQVhpZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127569),
('ie1ANRaGOchglCHhPOogacNE6hy1h2WFdXtzEAxI', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVVhiR1BtYnBpb1VGcVBwcEZtbjZyNUJ5WVlSQ0JCbGFaQzRQcTFtUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127312),
('iGoGL75Z9qC7YZGC5snf6Yad2exwr3vKPf2qSwqy', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMnVvWWZhT0JBS2hXZ2tSQnBZWGVyYXNNaHg3RnNzbTlnNU5pTUFTQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126011),
('iH451E1UW91ojwKOUpdtD72v1rp0DhzbJu2vxLyc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNlFUTVAzTUhkaG9jdUdsT0pXREU4M0pGamdySG1VZXZwNWk3aUFXMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125993),
('iIbV3EHs86ZR51wR5n6fdFuYsYGBylx3c0xLB0rE', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMENpTGQ2QTVoNnRzVWN3SGZCU0E1d2l3UXFiVElrcEJFQlcyOUQ0VSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126546),
('IJ3ers2r33NMuZgM3uhGv1QS5hvFZqyAZloEz6hg', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWtaMEhjWU9BQmZFUWt4ZjFuT1NQQ1pmeDd2WklsZ3JSZU1vMW1YSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127057),
('IJwYOZY8r6NVCP8BAAJsit2BGpWwocc3PmOPrXni', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVktlcWRkVGZxc1pQN3hKNFNnQ1JJanBtSDNWT0FmcnFIVnhGZDZ2UiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127504),
('iKApLMSkMByMs5xRF15YDiGLy0cx86G2UNcZmscw', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmFGWHFORUtySURPVEZ2aVhzSHRObjFtQ20zOTdVRnR1YmliNDkwOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126818),
('ImFf7app7THp2dUoITy14ORnvuplYspinDQpJ6sI', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWHgwM2lMcWVldVBmMmVVVmdUMWE0REozcWNxVDFpSWFocEI4QnRENCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126174),
('Imq3FoWLGncZCn3Y1maqXnvUmn2iUf2czasQ5Y3R', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkhWS1pWbTZWSklNalVmNjhyZDlLUElhQThGeW9IM0ZoRHdYRTdLYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126188),
('IoQvWnPosEKBFB4EwnKc3ECgZWLWppf4EtJXItqi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNWhXRGFKRXpSd0EyS2VuZHlwV0JVcmx0YVRXcWoxM0JiSm1ETFNnUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126045),
('IOZdTII4TO6lU2CCykK68mrKwkfLEwsIrQm1iduY', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidTdjR1NwQVBCcHRXYWlEQzUxd2d6S21tRDhQWHBld3ZMUnVNbkY4SSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125977),
('ipkh2QvbT5JhOWowxKmnLSwvpVF17FiPGpMRKtla', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNzJLTHBrb2FGRTNlMG1Gek0yeVJzcVJtZXFTOUVpbHpjZGgwenI5OSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127533),
('IpqbTV8XY3uBIQqvjYQtEVY0cCF8CfoP3QZUvLrE', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRFNUMHNyRjAybnpObnJWVlZDSExocjBWWkVsbEo4ekpLWUpHZ2d6YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127281),
('Iq0tpQ901Ui1qSLyxgCtVi0CFaVtlzqb2DHCmi77', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiajRKWEUyZ05sb2tvN3pTOVZtZU52cG5jQWlRb0dKT0pmRG5TNDU0NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126231),
('isu8KlWjMyzfOCd9oeT64WwqbobRS92NRbTJgxt2', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzE2eDRqZ2dpeVB2SllsMmFMVTJGM0NPZ2l6VXAwOHY1Q0twVEkzZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126517),
('iUm8NidfCmtAKtNcgGGfODZMbp6rxyZtF3IbVbpy', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRnM3T0JNUk9LVnh3RlRxZEhaOUtETUpGem1OQ3JYdkl1TUNzbk1rbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125940),
('Iv0YIPESAGfs8N1v7htrggnVrjXnJRVxI3aH4855', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlZwZ1pTRUs2b1p4NnZVRnRLNWxJMngyMVlIMDUwZnYyWmM1aUpKZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126077),
('IVx7k3iFBaK06Yl3jS4im5TAgSzciMC1gB8A3J0K', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnBYbm5neWdUS2VOcDBOY0FUTWpBcXdkRXZFQXZ2Y1RDUmM5cmZ2NSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126458),
('iwgjicriYXu5adgVEdRLEIMPBtkueMkGDHcszPXq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOFl1YTZRREVRTzhVNUpGNHRpbXl3UmtiMU5XYVl5U3pTNjNSZWpvbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127527),
('iWHnOxYJDhupKTCIwmIjUM9uydIYStlM0foK1HWh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmN1TXY3Mnc5Nmd4eHB6cW5WSEtxN1BBR0E4VHdlZ3hQWlNycVlVRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126145),
('IXbHiitUY1exOHAfGnwT4FTKAZDeMwS6VaK7pKQX', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNXhydWQ3U3IyejlpNzZWVUxOVEY1TEhsaUNmbGpqYjBxUTRsdmNRbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126757),
('iXJja7ziD1pb6vzVQordQ6G1L9JeL7doScmraIc6', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSTJpNFROZzVicDd3MkxXWUF6dmhnYkNiU3J1U3FJQXZNU3NIUEgySCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125948),
('Ixmf96EUJ5guUf71yGhekmwJHs9FPyOMgl8SZWGk', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHQ1eFM3cEpmc3ZaNzZuQmY5YWN2Q2JWSXNjQnlia0p0emc5OVdPRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127147),
('iyDIgZydAe9CTKIVA0yG1W8chTnrHdJxHEwVAf9j', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVVpWWhtWWNPZzRjbkZpRVVXTXZidDhBSHhkWGNiVnIzRDRVeE01WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126159),
('IYRzSD78tN7QUeDj42dcLWpUPa7A2WuYbr3P8QbY', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWEN6Q0ZvUjlDdkdaVlNnSWRDRGR1RXV4eWlCM2FDdE1NaWJyTXc2UiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126225),
('izZPMNCKnAXNcmLxVhOMvxPJzKZ9CjYsRXtfGJ8C', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSnVhNFVIRTIxQXg5YW5ZVjRiaVBEdm55Q0YzSnlRMXVFcnNRRGpzZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125931),
('j2PL8YVV2cUhDhXeqtOP4QBLUTio8gGnjcDJT9Wj', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3ptcFJjTkhtTGxRSWl0dEpHQ09MenVPU0JPSmRJajJka3VIa1pneiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127494),
('J6wbM3f1Y7HugaE04e1TMLrc4A4qSg26LyDg4WA4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibEhTdWxGUWhpMGVIMThzZkdkVjJPU2gwRXh2Q0NnaHBSS25mWEtSZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125932),
('j7riTQex9urRpfID3yY8wjsD9kDNVXN99KmVcm2q', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDdMZk1WMEVuOTh0RXRQNUZOOGN5dmM5QkJUMFZxWmt5VHBHdVlJTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126606),
('jF7KhFflyf5wTa1ImPuBGgyf2NZKPqpCG17Vh649', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGF3dEg3Z2F2S1h1UXNIb2JpaDZETUFsdTdyb3lBVXFKbVZEM2JQMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126372),
('JFrWQO2tjR1Ndnf62zIZNsqXkXZWNaNxxnx6IZ74', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnRwRzFFbEJEMkE0WFFwNjhEeG82SDF3U29VMmltSVBvZ0l5V0RINSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126696),
('jh24U09BKQk94ObasZyc2yM6MoE2dLJK98xzAQEt', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUUNGRzlRa1VYUU5LSEhPWjA4OTNUbEtpVDQybnY5VklVUnNwTnM5ayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127530),
('Jh7bwDyrjU6cp4W1Pxv8DQuuQgoamJC9f3rc4LXt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU2FCODduUGp6MWRnbjhzTE9SUWVsNnFQOEdTOUhEY1NuT3VHQXo2byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126233),
('JiYVcFehKxJVQwLd7YxAinQlSo3NMpvaZdzzCvKN', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNDBxRDZPeDR5TkVERHg5OHE3OTRPdFNTN1lqcU1qZU9FZ1kxRmUyaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790012497),
('jKaRDm7cA5mRIiEDpNEAdmU9l95R4K4t5rTPnNhB', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRTNmSzdNTHhMdjR6TkI2NUdUeWRSWkIxSHY4NUwwcEhFWXZ6dDFEYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126373),
('JL3NE8zNN4oGzgaXaxXQMQRpKxXLGzbei2iBMNIJ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFNiaGgyR3NqM2VJNlhlQnFCZjFvb2RvaUZ1SmJaTmFnNThNaEJwOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126114),
('jp3KN5ER3zQcKIUh3Q0dCXQNUZJsEVUIZempxZpL', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOFBadGVFRHNqejJGSTM5Wkx4QlppdUZ2V1d2TnF1Q3duWTNiVlVCeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudHMvZGlhZ25vc2VzP3BhZ2U9MSZwZXJfcGFnZT0xMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126971),
('jPpslsgLINM8H0WNLMb9aSU98KIbX5GJscwaoTJc', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiamZUTkpvUDlWTmNtSUE5MFVZQWluRlBXMjFIYVV3ZnZCVE1YY1B2SyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127005),
('JTR9Aomv1yNejYoowPDaCMPEHcCDDr5lb4aDM0f9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2xqS1JQUGs1M2VNYmZ0cEp5dGg4NEx3aERUSGwwZ2ZDWWFkUXBwTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125915),
('ju61BVn5ijhUpNv88RcRzuClyNFBf5qiz1KYEsB2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQUEzdjVxVldENG4xeUtEak5JTHhlQTNmT0ZtRjhUdEloSDFpdFd2MSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126023),
('JVXbHwkdfTk6hCz3YFEiaDjCdGoCrL5PamN0azSP', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM1NnQk5UVEkyMkhMY09CZXByb2d2UE1CaDZkR1lKTkZPSHpLQ1JucyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126567),
('jwE3ohNI4RassoKS0XJb0f242YgtsawSNM4jZ0Yb', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGVVeWFKcDdKazdiMVdSQWtsVXB1cTlQVkI1V0JrRHpjSVBzQTRnWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126447),
('JwGIXncmtOhy0O2KnvECkX0MqQAXLrPMsvmrkl4B', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3U4bFNuOTYzNm5SemZBRHdPYkJ3OTdVaGtvYlE4a2xWYWk0bXZqSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126141),
('JxElrW0h654MmCy9YGzMzHLgt4qI79crM0EDYBdN', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVzU3Sm1aWUMyNTFyenZ5ZEtnWmg2MGM4QWFpWU81VW9MRG04SlJhRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126573),
('jxrBBfiC0wwDs5NWEl3Gx3hLYvEdFPaVvIfpBLm1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3lyZFB5anRSMFNaaU1ZQ3BWbGhacnFkc2hZTmswdlozbHVmTHhGMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126235),
('JxvLDEIGLkiBL7DY31b0jLai020cO98Vs9DT1l4o', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiY1I2RWRnRzV0MEtWdGo3WlI4U1lqc0I3R3hTR0VFMEliMGtIVUZjeSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790125929);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('jY6Tmwgw0mWEUdcq3bXDpSgcj0EIn7yVFq297brN', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2VkYzJMbDhTQlAyazFJYmQ3RWdTdVlSb25kZjBwTlJWV2JaRFZRUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126015),
('JYOu41avdPO4IBSqcgkLf76hUDST5ScSgnpIDSCm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSjY0ZHJyTGoydjdpM09Qc3U2Q2JrclFFa1czN2w1Mmxzd3FXY2ZTQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126699),
('Jzi2Y0bCuBBQ2KPMOUiPZfHa73lNpUvDFMHABTks', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUW1PR0ZOSVJYNENValE0eFJRa3Z4RjhzNThnRmZqWjNWRWN4NUdWayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126230),
('JzJDYMrAzixm1DZjoleMyYtFccwzmtSS0kCBXlXG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3J0c3lvVjVYOVlUQ3hqbE5pbE54SXBOOTIzNU5IQUFzelF1bDYyUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126275),
('jZPJtkK1BU3Nx7EHfny4i1tbQSrwKlgGhHLcVeeg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS25zVVBoRjRmU3FaRTVBc2NzNzA2Uzd4QWh4UlhucUExaTdzWDkwTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126240),
('k0AG5nUoyslGCXl5wimcHD5wuLxr26rNc6bx0GT3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZU5ReTB0Nk1aTUZQVFJjV056WXFJUUxieW5SajRIUEl5RmhtVzVvZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126227),
('K1EUBJiPvfyVrnRMfoa8xSG63k7RGSLyAi21AIRV', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWVBnS1lqQWlZaHlrdkFWUzF1d1paMmxOaGRrT05OQmFkbEJucUZLdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790012514),
('k2VJXgZ5O3ZRR938ZeRXpqZ0jXsGT48eefn7GW7r', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjNKc1kzMDJkZ1UwMkk2YXZvR0RwVHZBZHF1eFd3amFwQmxDZE4zciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125964),
('K3WUHKI9jNkAqmukRT1LT125LOQLQDTdZR8O63pE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib0hkbHZ2WXA1a3JTQzQ0QkROSjNuVDUxNXZjcXNJZExmVnIyQW9GcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126343),
('k7fwI3nvRA1jjDWu165gnuj5ZDwqcHlAMTPE9Rh5', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRUhWSFZVMEJ3TlZ4M3hTbnRRaDEybHhrR3lvUUx3b1RvZVlBaTZMbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126660),
('K7UEnqzrruaXjokqVQTW6UleAVklaYi6exIkpsvz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGs1cUo2cUM5VVJyWU5qYmtDMXphOFVQNWJiU21Dc0hWclY4dGpldyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126591),
('k7vmkGmteYYLTJ5Rm0UXe6f0Hh9kckWHhPFm7RoW', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWptSDVpU3RlSmNPRllZaFlhcWRodzJCcGh0WjlHd2UxODRyRUNPYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125931),
('K8PnCZHyoFKY5BIi1aOyvDvzEtS1FBeBfGdHqZ9n', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVkJqWjg5TU1MOVp5TkpiNFFFVTk0OWxoOTFjUXNrZWo3R1JDTVREMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126308),
('k97UJNGkFpTBuW2uqeGtDm7aK1Zla385y32mdlVQ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOUN0Q3ZEbGlGT2J1T2hOaTFNU01zeDNyRDVLbGR0WTBjV2NRMUc5UyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127578),
('k9l7w9q7J8E0b4GlB8fywucUPeXaXkNe0yx4ZNwX', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmdEem9zZ0p0QWljV2t4Wk1LSFBkdzlpc1Q1Y1JSejNtd1EzeVZnQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudHMvZGlhZ25vc2VzP3BhZ2U9MSZwZXJfcGFnZT0xMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126953),
('Ka2C6lmZ7ZRxUO44dp3EJ1RqEeGjjyhww3ttYQ4d', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3F6R2xuVnlKVlNlZGpLVzlwd0g2ZnA2YnFGN2lhOW1UVnVyTXZtciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126261),
('KafH0YZDKsEgTNUR0yXjkw1834gf4PQ2oXwcvQpK', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2cyMFQ1RGlCNWk3T3NMWGExYm5QdjJDM3RNZ0ZyVzJmV01BUTI1aSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126372),
('kb5pZYm2GKaemlxRt9HsFQFRXymkcAaCEA3kc2IW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkJNRDJlWmgxVzQ0STB1QnRYZzdGV1dDWGtLY0xMd0V3VVl2UUlLRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126060),
('KbhXzGgJznl25hjzvCPOkgMH8BcAlgFym8apBM4K', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUGhxNzJhTVRqMXE0Vmk4Z0M1Y3FEUnRvOU9Mdm5mcllMT3N5MDFBbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126266),
('KF5X0an3iXmtWe2ap0p3gNTxlnBUXWSP0rcSNGGh', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia1FqZlg0WFp4Zm9kcG90am4wOHMydWM2ZHVFS0VRNkNwZEZvVlF6TyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126069),
('khAVsrV0WfHIYHzioBgurLT6oPmV3pqA73exvovK', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid1J6M0lBUVZpZTZuVmhnSkxJT2o4SE9vMktQeGdzbXZhNTYwNWs2QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127372),
('khEe7jKYe036QGlsnp1x1gaFrUihVorNezpGv5Kg', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSTFrVXdHUWcxeFJaaUJsWFBlRFFjeDdWTVJPV1U5cGdJR1Q4VmN2TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790012496),
('kHoS94fDKm5hNOLpTwl3Np3hLK1f72m02rqHsrno', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNDBCWWg1YTdkRVk3WHZDMGxHWFhvZkRnakRSbVVhV0gxZUNtS3MybSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125975),
('ki1CHBMpKUEMLlOyzaWkRyE21cY3tqrcncuYY8eJ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGhQS21Rbm9nU3JzMThmYnlWazZ5c1NrUWV5eThEUXYyTEtJR1VPZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125866),
('KjMF3dXmyhaQszFki5SWv733puaYumWVdxrt3BI6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMFBnTFBROEJpYjdjVGh5Q2x2SWlWRWFrTUVSNjBpb0VoeGJWdUtpcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126179),
('KkIhSHGKFO2yB13PdoosIafFlilebhkkgTqxoOF0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSE9Sa2gxYTZTU1BtZDlxbjNWR0NIdmROTHRoM1kxdkw5dGVwOFJndSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126174),
('KlEKgE5ahgeh52vTyhzRmL5zcDmG6Id8lu9bs48u', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN2xwY3N2UHRTOUpYb2VHUkVJbXNJUGRLRmFabkh6TzZ6YTRrcTJUVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127552),
('KMgFzFNsh9SOSWM435kS5qjpwSva42ZwaOtTfLdC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2ZUZzFFeVhWUWhSWmdQSDZuc0tadk1sbjNIeUZRbUNTYWg0NkdpNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126143),
('KmO1j8rLfubgAlMtF3GLeLIbii567L6APsJ5OrLP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic2p5Z2VmWjlpYnhDQU9ucE1VQlROejJvZUJDRGJNSTVrT2JjdTk0cCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126025),
('KMStoI7dZzZW5uyI6sBnMyXsRSYoOd3RvXezjT8i', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiREExaWhjc3RPNjdWQU9IWXlVOEoxZjVYMTFIdkxnMnlWR1MwN2FBbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125967),
('knszXmHEOljwty64p1JjhBA6dSJZzJ6x1kXnjZYA', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieThlZkRhOU5sRm0zM0JLZmpwR2VHNkZsd0Y3MWhNRnBzVTBWbmJkdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126923),
('kNzByuYXRdChuZ9JarFVNrL8YwSltpTTwpkzw9MC', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQTY5eTV2eHJwcG5qWmhST0tLRVB6OEVkd2M0ckFjcEk3YW5PMHhhTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126585),
('KnZrOWWVwXM9p1ZOSr35ggz9qBP5O90m6cmIPabW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiejY0WkpqSWFMaDdEc0dSdG9wRXpZbjVTYVR1VG14VGNSY1hVUm1VcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126256),
('kpgX6bZ6wHavzZTJZSNLeERsNXY2VNWXfHgRJ4PK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieTBFck53UHV1d2lENXo5NWtJQktpa2VzYTI2MXczb3pUM2VFTlphWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127613),
('kQL881jl9RY35d8WyHX0YCd3lyseKQCJRNJoHfMN', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR1BBWlQ1WFc5eWM3ZExNV1lHaTlsd01jZmY1OUtjNGZUS21XSXV3WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790012573),
('KQLue7TR2cBAQUatrqJ4Eg2cO84b895Isoukn46i', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0xQbzFNRGRCTmt3SHZidDYyM004Y1BzdXY1b0g3Umc4VHhyeUp1MiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126450),
('KRXh6MRwaHjMgq0gLT8cLk0LWrAktb5fikqNCX2Q', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUzBONWZLM3hZbm93a0Q3ZnBHTjN4UlhRaWhvZ1U3UnpNMGpTcndiRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127581),
('ksxZeGxwEOWb3lk3toKC3JQagA5ZueIHeGXeLcxU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibTJXSzliQ0haOGFIcVR6SUQ3SXNjMkJ0OFhLQ3MxTHlqakJ4NnJLNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125998),
('Ku6CKio1nODo09IomzWXylPm2633bedgBSwbMQP7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiekpPTkpqdWdMRklIRXFGMHVQZUR1OG55SEluSVc5MnJDTEZvWWFNRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126147),
('KvJ2w9ZLgRGzvdXVNTfGIV1BOqeKepDZ6XuK9MQH', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiamFIamVTc1VST01nMzR5ekVydERSTXRwalNUMW93Zm5kUXF2em1mTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvOCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126987),
('KVKTT20qLUQyZXlCyt9j6goevwxInIlbhTzi9EDH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWW5KcVkxMEo3bEJaZ0VJRFBJd2hqNFlRVThENGZIY2gzdENOT1FQTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126221),
('kwDE57mI7rXNtuQf7McZiM0OHBIp8vHBEYXMUl7f', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid1p4bHV0VEx6Z011ZkxzazMyZmtQaGVBcmZYSWQ4eE1uWkZuVkN5RCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126092),
('kXbfUoTP8mn40Dy359CPqSAHfkVd0lv8b0TMxaai', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicEFaSno3b2xhcHJUYXZuc0xIdUNkU0J3ekJza3hvTnplRGY2ZVZLcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125863),
('kxK3Ddqg7Bvvs0Upxxxf9MnENFd4G4RU4pSIlxp0', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVpvSmlRZTlSNkZFMWlmZWpKcm01NlRiV2FVYlQ1eDlWSWYybExuaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126597),
('kyPAPW7b81PMMejPS2hIBMIHAcDeSmpkq0aWK1Lv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWxNRHIxS3A3QWo3RERyTDJ5ZWRYb2tZcndxbkdIYlY1aWNSRGRwRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126320),
('KZeaujMxUvHPhzz3F2nIvQ3fHYAN5YJ9iTgmJKrM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzRhRWdCOTZ5VTNMUVZSVTZJU3FBWWY0Z2prQ2UwaGw5N1FVVmJKUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126173),
('L0Ph0g2q68W5ckapfUbBcjXJNz0Pgd9BKrpkJSyi', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGxLcmJjUDhnQ1M3VVBCN2tOYm1Ua1JmQVk5UnFxckhJTmg5UVlTTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126517),
('L0VKWFHSTlO1dmcHV3SKT808MDeVRS2dQaDRo3R7', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiemNGMXhES1h3SzhLOTgyUzZEQXZQbVB5NkNvRmt4U3RoamV3Z1NOdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790012616),
('l1UZw3n4JPFCKUme1kadfElEcdSqLxjNzhIGcxFA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM1VOZVR2Q016Y2dQRjVUZ0ZpeTI4VTdCZmsxVUd2MzlXTGE1Vm1hYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126114),
('L1ZYfLGg6pVpZL2KDYCjQFSgYxoHLnxLy9lRHSAs', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieDhNaFdta25CcktrZVlBZVVpdEw5MFVma0l2TWRpQng3YVkwdEtTbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127394),
('l2HvbsEkUTGMEucZlwiUF3LIPwSG3ZaCmMgVaC0f', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQklLRGliSXBodkdSdGttRnB5RXZ1bjFUSWx4YW5OckplVHN5N0lqZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126244),
('l6AfDEU5sO65Y0WhVohuH0YymDXSaV57z3Q8wWeI', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNEpaczJDdnNieUR1a0hJbEVzbzlMNWRhd2IzdjdCRURMc1JkcFRJNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126062),
('l8p5Mh5wR94iY9vJYRd5Zeb7HYMRPomggGolqehZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSDZGSHplUk5EZERhZmtOVFByTmxZRG90OXB1cnE2MTA5UlhJcWthQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126143),
('L8TgkLktrathmVbUS0ewRAI417JVLBwFP0aeK2Kz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUZmZk5XVlFoc0QzQUZ2ckdGYktCVEI0a3ozTVVObGROamptdWtGMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126045),
('lC9YSzgLPs52HDC3X4EmQzrWeGaj3CsSxD2g7fAp', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUpRVjJPb3htTUxZbjZNYnZWa3hGNFhFWTJoQTNUMmNNQzFTeFliSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126340),
('LdjD2FhvJkPnUgcW6BjTlicUx9C6Oy7wv3M4ZUJk', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoickxsS0ZuM3Bya2NDTnhlTG04R2tzTlAwTHVKOTUwNWlJZEdsdEl3VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126073),
('ldTZxVayIKZJuPSfNoWqHg47O39rZnicXAYMJ3oJ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWG5kRHI4TjZiZ2xGcDRscDV2bE5YTjdjbU5odHpXcVpvSmp5aXRpTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126627),
('LEawrWmza00bd7czjwjKLXd2t7hfxtRAJajdrWPB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNFJ2NW9EbmtZRFhXSnBCVDFTenR1WENRTzAzVldSZnBDZ1VmT3JkNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125979),
('LEMs6lYoAFsNJsJrw7ia2KrF2UdX5T2fQjF8eacx', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMjdsVDRla0xnazJMZ3BGOVpNcngxMEhlYTVzYTM3TDJmQWt4T0wzTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126314),
('lFp0jWrLLRfedfoBPJyXyFMdxNCClMiahI9mbNVY', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWU9xOXJBdUFud0FmVG1KcEFoNGlLS01FQWFUMkpHbmFHRzkwN3lWUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125869),
('LIOIG9efxSXZXNUyrDOFObmmOws8hueCdJQFn87f', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkZVR0dQWlBsSDl0ODQ0TzFpQUxrZGNBMThPTGc5NG00V09oRUk5WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126001),
('liVfdSctV2PEgM22k6c1b6uxBrGnJR4S3U2zb4Gy', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlczUHVpbWtKYjQ0UVF5NEZqeE5hTndkMHJQNnRUVWN1SmVqQTh2ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127552),
('lK6zCVGDlz7JpAHpIqri0BxcPpBXIzTG8gYuhq6Q', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2Q5U0NuTklXS2RlZ3Z6dHRPeWh3U0pWaVU3clFmSm1vYmxiZmhqRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126133),
('lKpFBa2jK5sEDT0nilN76fu3HuTFo5UflyIGyrQL', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic1JUUVdxTjVuY0tZdE9UbjBnT1g4VG1GTHJRZURsc1RwODhpQWtNSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126128),
('LlnUl2yVXZx5kCf8xuA9RX54YGjd1A8fBrPKkOoZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXgxSmppTThEUWI1WVJzcm05MWtzRWFTSWJLdmdDU1JoWURGU1NSUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126071),
('lLNydJUa2yFXXUxvfREOi0VUUjnkFyYL1mOpRymn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieGU5RTc4bjhGNGhUUmdzV2lUOGZkaTZKc2NNc01aaDd5YnNQMWwzeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125985),
('LMGP1sBBSOU9Jw49T5F4Cgz0hw4HuUlEnJC08Gfj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVEtiNVNYdEI4QW4ySjc4c3RiTG5md1FMNzkxaENKQkMzbWIwMjNZUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126203),
('Lp9pyu30jMssfjlAMvQwth5bTfvofdCzp3pc9hAD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWRUVERuQzBrOHROVmJCY2pkN3VVMkNXZ0hpUTRPb0NkMEVjc0dXZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126298),
('LS1hOdqrJ7NVT7sv3tRUMNAhVvrP7VN40BTI58To', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGlhcnJTSFY1WXdBeHF6dktFQzM3MnlhZ1Q3ZnNrbUZlYURnOWNLZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126344),
('LT2v4xooIqn0MHM6JySkXNgOcJLWRD4EsODGgGVF', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQmZINXhqUGttVGZRemRuMFZBbXFMU0NCSUY1ZVVTMzQwbDNBYVVMMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126189),
('LTWZu4IIZ9JSFXsQPPSu2BlPAdxZEmV0mEkrWINn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjFhSVhOb0pKYW5ZZW5ybFJhSTNsTEN1WGx4eVJLRDFXMktRNFpCZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126322),
('LUKH1D7NH8Wx5J4KbaoKU0tNlWsTDolJdI30ncOr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicXluYUpDZExYWnFHanBiU2s0dFVzejZLNEtiYzNWTXE5RUZydmEyNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126182),
('LVy6WhWEHAxy8P2Sygg2QnDy4Hq70PaxxHphrbl1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUk52T2JHZFp5d0ZHaFNmcWVQUVRmZ0NZMmVNdXRYQzY0YVZzQUdZdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL2RpYWdub3NpcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126344),
('Lx6zpJNA985ToyYpaDEEvHkr61cpQ97smLPj2cWp', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNVpFZGRxUGZKNE9aYVFaQ3R6NUhlVUJqZ014Wk9nRnJBZFZaazJLWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126817),
('LXXq75ig3r0pafNE1ELo1DAebIB4nHQRWownMWGK', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRFNPTVNqaWJmTVREdjR2S3dPcFBUZjAzb3VnaUVaa3pVckhSd1hhTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127462),
('m0apqcZXl9wiHSbnxvhxKAry6xwVhCRuImrzAAiN', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUDJNS2tWRFpOb2o5ZjlEanNJV0Q3U3lMTklUMlNDUUVsZkxUdzZINCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125918),
('m2vLndLnm5o37UQyNOueBWzkzq17cxcFtLSqHkIO', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0RzTUpIalREUk5hWnZPQ3c2RU9RVUxaR0k1NjA3Nm11aGlWT3QxTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126130),
('m5garj8NpENEbopOZHOU40ox9ZLTLrBG9vvpJW80', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRTFWQjVMTkFhOURkMUExQ0RQR1BHYkk0OE9CaUdVMnNiOXdDMDhRdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125934),
('m6YTt2FojiMk7x88thBQz9ivdm5Ap6nlvP0TA4MN', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1ZPR1RHYnhjVkhOZ1BTTElCUGhieXB5RDlUODBEd0tGZFowQnJZdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126160),
('m8B2bBwT0mObTZ2Jq1UFqPcYogmDz3vhUZPkUxuO', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3NBYUVtd3pybGRMTTJNS0hQMk9CYVR1bk1ON0dhYjRBOVZpVzJ0dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126059),
('MbniqpOLiE0vma2wbSRegWOLJEs0xQUGBcj6DmX7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibk5RVWVENlR2UFVOTnNycVU2eUtpeVYyQ0dQT3Nxd08zODBYa25TayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125982),
('mBOfAtEnD9YGY4Ez0FxSwfqkIauy5Rdr0cnMd4wJ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQVVSQ0RFUFhQTXdxcjBnRzltTTVad1JIamp5OEw0UUJLUXM0VGZ1SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126543),
('mD4AxAjTV0NV1H7bhGuFJiXselVIfqj3ctMrUo2K', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNHRYUlNEVkFqU1U4WWpqT001N3hFT0JmVGpuUmFzSTZpb0pOM2w0UyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126146),
('ME0kc9LMSdKy2QRL99X6zbnZM6X9NUi3mDytqu5P', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS3ZGb2VnOUZrbDIyUngxNjdnR3I4VWtYaEJSaVl3Z2x6cFVoOGlMeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126096),
('MGMJ7CfJz9p4b67kRhOdSXtZxccoTvbQJ82flSHt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYW96bkIxSmJ2WjZDT0t0N3FCNG1wZHJqdUl0QkNsZVhkRXhFM0dXOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126340),
('mGRXq7NCZpHktRl2Ckqyx22ZVRnzun4c4yM7VpZr', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoielB1a1BiZmNlMTNQTEFFWHY5Yzl5Qkw2UmdJazVjSlI4dGhQeTZlTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9wcm9maWxlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127392),
('mh0H3dmKP6Uq7Iotd3RWSht6hVg6SKviRqfUIX0l', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUjJzeFFqaUxWaVZBUjZNbzl1TlVoa1RTZmJZbVcybzBmTlhMMFJNbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126053),
('mHCWtJy0ioW3dit6MBONNlmVGOkz5sB5qFskeSQj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia1FjdHg5VlBNTGZDa1VFQnppZ3Rsd25DSjl2cXZLaEZHOGt1cGtjNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126061),
('mi2Rl7UWVsYlCmlXK7tOmjlrlPTC5AAZUIISJilI', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicDMwdzdpQkRhdk15bW03akVIZWh1RHE5TjJCWWpvTWswQXVva1FvZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127282),
('mJ41nbSasIUcnBOp2AWqWb86RUGzjTcKYftURbIX', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVdoZUhwSHozSTFXZUx5TVBEZ0ZPNzRiUUFlQlF0V090MG95OWFzbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126178),
('MjhfY3FQiCcKiekiwtC1TZSbG7IMFcdV4r3sPNj2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHRSMG4xTUYzU3ZBN0tSc1Zod2FLTndpZmRXeWtMWjUwTUtaeVZ2TyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125955),
('mJQIki7iuoTpaG93I06hZKk2x54bAuCcpkZQC4JG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZEdMUmQ4a2p6Y2NzMzh4OEF5MlpPajlENGE1REJyVGdnd1ZBRVE4UCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127239),
('MJW1OPu86dsswxkJYJnt3JcPACI3LqI5sVViTd6K', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidHh4WFpFSXN5aDY5TUVBbGhxSXRzZXRQUHZzeGRsR0tpYXlVekV6NiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127572),
('MotdALlVEp1xTVN6TPy3jyzDT9Ha1iNZchfSRZyx', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibDB6VTY3V2tESlQ1cmdVcFZTSk9PWE4yZ1pjQkVEVnZZOVZXRlVvOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvaGVscGRlc2svbXktdGlja2V0cz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127516),
('moXFYnzQ67zHgneJYREKrSi8ZxqdD6RW7QF8g8qh', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU2FmTVI2MHM0MTA3dzJYZ25CWTJ6OUZyMnROS2lnOWRZYmR2RHZkNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127492),
('mpJwcPFigwVh8JXPAiHgl3wHPGaOU9u8cb6MRVkP', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzM4elpSNEhScG53RmhEdXZTa3AxM2VtMVR1M0x2MEF3VEx4ZDZOOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9wcm9maWxlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127368),
('Mq8qCpskeKJDTfXFsxEb0FVA6r1GHIZQW9awgGN3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiczBKb3pSQ0RVcnRaeUh3ZzRwVDBaMFJDMktEclZ2aGR3YVlodUFWUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucz9wYWdlPTEmcGVyX3BhZ2U9MjAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127224),
('MUmG3xUbRD2g36fsK3uKdNXa1NBJdFvI0YY2VCHh', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0hvaGF6OWRLRXdJTmlmcUpLemlzUUNDQzlBTmwxaVNxYW9vYUdySyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127018),
('MVNLhqnfh4s6npKDNsdJCNb6j7Zs66s6tVmVWPgd', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2hHQUlrUFdRak81QXBhdmpGNUdxWWxIbDlhbUZKb3k0bkdkWTlCVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126525),
('mW5mfzm7NA0XD8cgHCqUUftbi8vWiEx6sXOuu51K', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWm5LN0J6bVZzZDFxOFJGSm9oZXJLVXk0emtwSUJOTXRxQnJDSUNtbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125953),
('MX6uq9yeD1ANDpCYz47jBkzShuVIoFm6BKSXTHLX', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOUh4SlNJUHRkWGNwRlQ5RHdWQXQ0dm0yQURieGVpUEZ2dFBsc2lobCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126156);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('MXbo5htMDFeeec5aUYpjndFlU7w8wiW13VKTCJJA', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWk9ocXpaU0NBSDhORU5IR1U1MVBaSzZlUFBFbGtvWlV4OWJ4QmpBVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127188),
('MxUSj4tSmKN9LZcaeMx5KVAMnPIlnniqmuUwYzuk', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidXQzdW9pNmM3NlFEYzIyOW12Mjk1ZW5EcHNwcFBIZU45NFV6UUpHOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125899),
('MYtCEgFdk2oFL8LST7H3KiRMt74xkYduNrxXjxQE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1pTUHpaOWYwMUYxQWFBZHNQTEVnS3RDSVNjNFNDSGxqTERQcFV1dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126332),
('mZ7xagzp4wHTZ6K0aily5grW2jiTpwbtTKEPfhAg', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0FCVURpbXRhczc5YTJuUGlGSmc3RTU1bXJEdDZtT2pjNG5LWXNPaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125893),
('N0lPGE3BfbZe4qZumStO8rnNKh37W5cReYrI9IpP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicnlVT1RIcG9NVXBFQlFRVndKeHhXNlY3dWFPSTdzcnpXQnBMUnhXRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126879),
('N0SZvwRfGBJve9jSXzMrVoE5TAtMr3G1tRuS8a7x', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGtRVnIwZDdwVWJQZEoyVjNmOGZLTVVYb1cxR1R3dE5CNUpHN0xmQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126099),
('n2KgJDBL1SmaPLKCCJWRyn9BlbfkCW4TsxOxoJd2', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSlpZOEFVa0NpQ0JlRnBmQlRxanhJakJrMUk0aFpxQnVJS0tRUTl3YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127401),
('N3DYV32GnGjsXRcLJAfXbQj0XibWRhraX9PR66M4', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNW1ja1lCeE9MV0JlaHVEVTdzM1MwbE1iMWZtcmRvOUZGSDdwOFp6UiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126498),
('N4YhCnOknq6pgltwgO4Vs9hy8yzB2yFrex7allsH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVm5WQzBhdkxGbzJzVjBCMFJJcWoxdG8wb2psU0pXb21pRGR5VDJhTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125946),
('n7WVvGtwe6it5hCARAsxyEOuyLkxee6J5fOZ4j22', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNno5RW04OTZHdG53dFJucHNDWWNiSTg0V2s0QlNORFRhTHU0V1dqVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126108),
('N7yYSx6MyUy3Ck3AN0tl8ojKioQ9jqxSTTmGeu70', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN2J4VjlwTmZ2dmttSnZzMlNUUGljMlJ3dkJvNUVad3JQaWNSQlZZciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125864),
('n8pjfwn067bSm9eEKGYmKrw3aqBJxZWVGmepooQa', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVGJwbEFrRlVWODZXQmF0bHVaajhYZFZBZmJsOUJSVjAzM2xOd3NRWiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127365),
('n9rP9Oji2jOt78s8jQYonyMUFVGD0RGpaOvQ9K86', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUEFIcGZzb2tpb2lONTRRS2l6OEZ5SUphaXB0RXU2OHZmTHkwOEhmYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125932),
('naBGZegw9be8zM9qKlVcwm7Hcb1YKwlmdgwnu3Re', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoienhKNFo2NHR2aXB0bEVINDFzTEJHWHNxOEtRcG5hWXFPRVR0R1hYYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126326),
('NbU0rDnI4UZu8OxyQyKE1YItsak8kOSWcCdkhbqD', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVFIaWo3ZFNuaTVwNU01NGVOb0t1MnVLV0JieGpkY2ppb1IxM1RDdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127223),
('NCBzM45Xmyb5zhdoeazMreOnLXMB2kWYVqa55qgK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVFSZ3AzSFZ4ZWltWmdOVmV3SWJaZWdDU1FldnZjVlJyNmxVblJmYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126119),
('nCTNa5T9lPI6FCanfAeiS5XPrPlSzsBuk0E0bK5V', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUhKRDVLd2E4c0QwMWdBRm1zSVN4OHZlckQ0aDdjbkd2SUFYcWZ5SyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126328),
('ndrUIYnDD8RnC0HZJkCTyLimMAiQaSwYj5sdBLTh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ012eExZamY0aW5pWHp3dTBLZGZvbmlnSG5PRDBHVEowUG5vWElmYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdGVuYW50L2ZpbmFuY2UvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127543),
('nEVhEeakKhCxzMy0Qz7DO4lbRcUymcd0Gzm33Rhs', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidkNFcW1KTW8wRlVSMnBJVGd1dWxWSE5DNjdjSGFjdmVJMVdTc1lXYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126657),
('nFB8aFLZ550WLTmcfTkkY8DlTlxzoewZE3Fikz0u', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMlpWRkk3QWxtSUFvS2hHYWxDVlBVR3o1T1AyNEZqbklJd2ZsSkUwdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126638),
('NG3UgeS3IuLkLHLU0SfQuaxhon9e3F18dkqg6v3t', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzV0Q3dCNkVZRklEaUpQeGlUekVZb0l2YWRMd05CSkhUTndjUGt6NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126162),
('nGph5vyBZ0G0CZmXNczSoCRiyw53wwI47gBlSRjG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1RpT3lZdmtVUGQ3WTI3N3J1d2tGR2VIVkpCUHM2VmRQdHBHN1VUcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126341),
('nHC9v1BaPblvTuAj2i6NeVkCnRvt626wOTGr2PaD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU2tmaHdjclZSa0d4U09uZzNSQnc2NW5VZTNUWnlwdGE3VEhqYlpSayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126307),
('nHdZWeWDnxDelgRcnsrMwwYTEkC378bdVnvTEdUs', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUFxdUZJZGhkQ0pNa3c5VkNETlFyb1hDeXFnWGtvZDZGMVVBZnJ3VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126537),
('nhgJCU5i9w1dC8Z4jCy3HL6ueASc8dSPDtXfbMd8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1dhUDM5cnAzOTlwTUE2UVRYUVpBb1BHM3JvNXFBWTBvSHhkcjAzMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125922),
('NHtrPqiyRxfsrW7e3dfS1B3glqDNyA8Pbb5OkWHe', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWGpBRUV2ZDJkQ3VSZTZXWUZMU3ZvVmdvdUVxaTVpQ0tvRVNJSmJ6YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126558),
('NiQyQ7kd9tTEBIRjiUoHgxRCJAhiMvXfPw4BnBoy', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUFRazZaTVBvU1BXUnhKeGZhRFNubldaTWpIbFpLSXpjM2VsemQ4RyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126243),
('nJ07uxVAHkgfvKZa8ceFLUURlK8E7qjAWGblE3Mo', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRlo4YjNDWHR6Y1pnbnExelZGWEFvWkVVTnV3RW9qMHFCcm9IR2xGMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126058),
('nKax6QPmDJduCcqu7jYJ5KUAt2VX83qEM8QhZU23', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVZ2QTZ6cmxUNURPNHVlbTFjdEZrV1BLdFhjazdPRTc4VWV5R2hoeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125876),
('nlTgx2OPN3H5iRSBhPPEL3JpHOwKJw67lqnMOP51', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQlVBdGN6d0Rkb1RxWDdFVmE5SW5XQWxKeDJpeDZTQ1hra05kU01JNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvOSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127020),
('NMnbjW1ofi4oIlwnK1SXEbM0NgvOkC2fozfIX6NL', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOUg2b3o5WjV4bTJDWVQ4Umo0T0pkNWcwaURETUZzZFE4VWUxOXFIcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Nzk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9hcHBvaW50bWVudHM/cGFnZT0xJnBlcl9wYWdlPTE1JnR5cGU9dXBjb21pbmciO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126977),
('nPmVIv9c3xXBoLAidavhNq7Y0yFyrSduwR6GR6B1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzJvRGt1UU1YTW1JdmNNakJTNHNNdkR3WkdDUWh0RlJiTzZlY2lNeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126010),
('Nrwy6TZOgf7LGhUexQCE3xI3mqloez4kZpC2zPuT', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiRVZxWUJrN0hFbW1vS3IycFlaWEVYRG1idkdPN2NXZkhZUjhRRjdnaiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127279),
('nsrrOBiYSsIie9F1g86f8c1DhXqdkf5v5eWWUwxM', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOUpqcTIzOGp1bFRkMnBVSnBBQUVESGJiYXBVbm1HUlpicjJ2T3BsSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126279),
('NW1Gx4ESXrkrx4QKgqGbQzzUgWii4ngOZFq3T2b8', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiamZ6YmlaeERRNndnM2t0RnhGbFJPMXhyN2dCQXpZQlJ4WTR6TDNXcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126617),
('nW46BbgbLYYVMn4JrjNr4t7sBTEM2LQ5fw8SdNdO', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3dzMW9FQkk4WEtwcjlpeU9pQXJFZkFSVGRwRDVOc2pJejdyR2g4TCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126687),
('NWuwaK3jSCsye2Ci2gmK77AXN3KtNI12liTP2wGZ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXRQTmNSZWJGMlRnN0NmZk1RUXhYR2ZFVVVucmpETFhZdkQ4aUhEWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126561),
('nxYOJ4YG6YInX4Zl9SsVk0Hy7XkNIiI0frchT51k', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid1pYcVdUR2pPelhjbUxFUzA2cHRQdUV3SnQxcVBqZ2I5RnROWk5KZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126457),
('NYMyiFhz4wjIAi5JQXsOP2s42RiHRoM9CAtia3ms', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWWNsRG1GcGdCMHdhUWxOZEVGM3k5Q1VSR2MwOU9aVUo4WUtpWUhLdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126055),
('NZ8GltHsHir6mBpEDmjG9i6vepp8QeAxa4Ezmuzz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiblR6anFlR282ZGttdHp0cHdqTEh0TGE2U08xQkxvRk1pWWRoTzRSNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127545),
('NzMXxklOZbyNdvYqh21hsmxhqRmwIISGoOazjyiB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjR0aWdOU3BMODQ5M0F4UGZ4bzlpdERpb08xRGdiN1JOQU1UbWllNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126038),
('nZwUboNJeCL9szjRRbp5SZDPfNf7ufCsrFl9LvEQ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3d2QlFGODVzSk12U0c1ck44UkFCWnlHSFZ0QzVvSHI4alBHWFlzcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126126),
('NZZnaI0ezQ8TluoWB2iRr703PRPdJGzdOPO5gFyC', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoicGdRNE9GanNsVDV2S3hlTzNkSUhTcVYwVDREelZybWsyV2pSMkdYdSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127189),
('o0Rna88BdJ1aF8Nbcp68pJatAtfAEA5lXHpjo16f', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclFHYmtWbDRmRGxVUzdSQlR4dU5kdVAxWGF1NFhsT2QydW45MElTMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127219),
('O2cohTSRLQZmAkiISoFjFEdnQWTD0jWUStpqTONw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid21UdjhGcDdrbDd2MldObzlNcjhHSVR6dmdibDdyZnUxanVxVDdZbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126250),
('o2imnD8uLvMuRMIYcpD5priYUMDEmuccbJZNLzbY', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWDV4Z3JjUmkyVG9Hb3hDVmt5WTdCNlQ2QXp6SWVXNVJBOUlnSXRGYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126013),
('o3HxDVDgRVPeZoHoO6lCdzN9vpnnlhoGUai91As9', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUURVV0hqNjlhVzRKM2ZTSW1UdVJrVWlxdzJrV0lxb3gwTnF4SmdOVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125958),
('O5sLa6ZnA2QDA8X62FBQW3ZhdV2SmTZsLLNBwwms', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS0N5b0pGQWNjTTV3eXRuR1llWFY3N0VQTDYxS0VDblozWWVKTHdaciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126100),
('o8VtT8GWsxqsuCMyOwc9TDXRwIjMxsGem2jtMZEZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWZwWW1VZVBjYVZNMngxaFJKZDBhS3ZoM01ITHpoUVNtT2VvVGtPQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125964),
('o8wgwlHoxUHzG2ArpGTmZjCdL8oXCgYql22TwEKq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidXI0dEpqSVpZVXIxQUsxM0ZkbjlwdmI1amxZY2xza3FmVkZ6QVRadSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127045),
('OAdH1qSctlgtnhqcL4n5O1oGh1HbzFCgnSCG0yOJ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWWxBZGwxUktHTldaeGkyR0VOS3VwV2tLWFd6M2hPOWxZYmloWTFHNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126087),
('oahizklMchj8T6BlCLGbe1TAACwpdHqtzBWASkkP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRTZzN3FZcnZSN0tXU1p1TFVzdFVjZVlmVEpQdHo4YktoalZXRE91YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126053),
('OAsoxCE6llntmJsVvtLBrz7goCweYpY72g8OjzLh', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjFKTGdDTk5jTFlhbkRCRGtQVk5IYzRPM1BhWEoxSEh6cnBKOTBGRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126462),
('obeW7WDO6sQQFrsWZU0fQ6Ij7EkNRSq7SmyBshyi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVTJJNFJTV1FaZ2x2enp6bGowSjFNakd0cUNteFNrczNoczRTR0lFdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126281),
('obKUthQcZWIB7R01Litcl7UeyjMy5zKvYAwJEeQ9', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTzd0RGpocURMenRsWFVxOGZGaEJBb244NVpHQUZiQkExb1NKQzlkeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126189),
('ocmx0osTsCjwIRf32qVAM6iOQewlrhaY7N4qdfFz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVh5N0xweG9nTzBiOHlFUEFpWFhMejZqbXlXSHVzWnYwcFhxbjFjRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125912),
('OD3anOIIKnWJmmEz9mH9QMi1uZcjq5AXe8GOR9bl', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN0JLUjRlOEY5MTNQZGZUZXJIdjZONDJLRzhJN2NNNHIzcWVGdGdJTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126607),
('OdA9mWQGaICEBN038C2M07CdTga90xP2pgKDyV5D', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTU1JekVYQWg5VWRrQW5oTHhBdTBwUHVzNkxrVkdUMEpka0lDdDRXTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126211),
('OeJz2nmegQ9FLkyMfG4RSEFTo8vBl1GmLAuq9Kg4', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWhMZlhUTzcySWpXdnh6VmxqY0ppVVpCcjZFUGI1UlNiNFBBVmhISSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126077),
('OFfJzW9pmpTUKk7JzPobp05SJc6KujE5D5w8PKoh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0pOdjhVWlFmR3p4amJHYjdHZlVrbTBzcHJxU2Z5RWJFbXZOcGdSQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126044),
('OfIW0f1LdzBWriatbOx8nrlBYf8xyA0q6DoOv9ws', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiWm5PZThGNUZrQ2RKWURIeTlmQkU3eHFKcUdTREJFYWhtOUxmOVR4cSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126127),
('OfKVmzrMEaYI9xuIcoWhfVkc63a5xO7oq3PpxRdq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYXZKU2dwU2FmN2F6MVFuV1RCYnpzVEo4Mlc0VUNGeGNuUWZneGc5ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126578),
('oIjux9DDQUBySvq4ZflDytFjN0ffIF8FNwQXOkKa', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRThoR3RRbXdaNFFtYWNCWXd3QklYSXJGU3ZGREVCR093V3RVbFo0ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126049),
('ojBIuiC02KUbnkfo77zifY6WUNCf1tXOPGOnhqvK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTklpMzdJVXRYZ1pnbmtHYW9JV1NFbFZKYTljakp0SjV4VjJkME1vNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYXVkaXQtbG9ncy9maWx0ZXJzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127535),
('On9N67TX2mVGkjhtfGmAkHwraV4YndLsGa2yNxJ9', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnFmWVV5ZnprbEtpNnd4TkxNWkFTVjdMNEFqekpqODRtMkh5dnU4TyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126090),
('onnAgD2JzKDPETKApfJHrSNFDfqV2oOc7pWVLbQT', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR01ocVdzYmhEeElrQlFpWXNXZDc0ZDRWZUMwaVlKY05vU1NadjV2ayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126636),
('ONYlDvpibh7dKnkdldzm3X1bJdWNRqgQ50kYI3m4', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid05aOFk5TDFkTUk1dFl2TlQ4SUhHQzJFTmlhVzR5YkFWNGJXeUhITSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126135),
('Oo189MoXu9iwzRc6qkbs277dCD8jmtISbJvxCdY9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidU1HMEl2bHRWSm9RNDcxUjY3SVJKMGVXYXVMbERZeGR2dDRybDl5WSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126132),
('OoUVIMlB54fgVLldbuLNuqSPNq0KmcRSYv0sOqyJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2g2YU8wbTFTdVZ5bmdpT3VQbEhTZzBJamFodHdIUm1oM29sakRLbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126130),
('OOvCJoWYaqrmHzXuaESkjp8PuxBI511ELkxhxyj1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiakdSSDBQaEh1WlFWdWI5Nm1hcG14QW53bTJ5MUNpb3FITEFqYTJiZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125929),
('OOX4icwWkRGmKTTPV6IiXeX6nMl67NTNbmUgFZpj', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWEQwdjRRTTdPMU1jNVBXS2YzTGZNMUhMM2dma2IxOThyaGpUbTd4RiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125925),
('oPOYAM0yTY9Y2qfiMWAP1Gk2xmF2FVdflEhAoM81', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNjJYczZRYTB3NE5IOGFTSEpxYUYzY0lKelFuUjVCWjB5clFFQXprSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790012526),
('OPpiDexcHhYwaOLvfG6w4I6PckGwSCzTnMIF4wHe', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkFqSmN6WGYxenNOVWpLamhKT2tJVUNMcFYzYjdTZ1hCbjRoTVJWSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126618),
('oQiP3wBEDaOCkpZsHRwwAvIPi7Wdy4JpXwTbXixL', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVWNKck83dUo4MWZHWlJuQkhzeFhKZG1nS1dLV24xN1hTaDdxMnZLaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126280),
('orrAnEqssw5NnzMwQHgezma7GJ9RYMutqAeXLn6D', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOTdXME94QThXbDZxeVA5aW8wTVd6WkNTS2pyckpXa2tZQ3h0OEw3SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126223),
('oSoEXwSA0KgUEl0DOsLSawdQ0DvZqKKQcqfmcyco', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWlFQb2RVMGtRVHR2ZzFKaVdtWGZqN2pqV2dBYkRYWldKMmV6VUcyMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125914),
('Osycq9aZImxH5O0c2LcG3XZJvkbcph5ojIg6JrLj', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVGROV2VVRHhqOEtrNnExenZSWlVZQktxU2hRNlhiR0N2NElYQ3hxSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126020),
('OTQSextRQsv5SNJtAEutHe0aRcR9wkVkFNr323u9', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTW9IS2VYWWZBRVJSN0J0Z2dkTGxhVjlOV3kxTDVTbHV5ZzdzUHQxayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127552),
('oV82QqQM90sUiFZo8bNEn63RoNZveObtwMySR6MR', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic2c5UGJrNlBUZHh0U0RKMDJoN0dHMlZ0Q2ZFNDVUUGhGdHVPdG1laiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127147),
('oVQ3cCykHlvWoCycg9Jy2YIUu6xsiBmY4Gaz2KwU', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM01OS3NHc1RZOHp5bHN5YzdMaXk3NmZ4aks2MEVqdnpUR2ZjSmpDaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126983),
('OwagNIHjWbBO97Ki80tF8GHDcQkMzGIXJMDUTBWb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkJjZHp2UTVxczVmZW1hajBpNDBGUXJSM2M3SmMxdmpsZUFYb0ZBaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126105),
('owjcl0IIFu8GJdqnlwCQkQ8HjjSxfkXyqXYt3mKU', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2Q1em5qSmJ4QkRLT0lBT2poRWpWWlhYOFdEUGV4Zm1JdElDbFB4NSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126880),
('oZrPg2CPZNVUUsWT8iiKLopkO02q8qchh5oUEgMJ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMnFRaUFPSGJ1SzdvUkFKQmhramI5dTlBZmxDdjcwdzh1cUw5cDZ0byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125942),
('P2wGbRMAhiJC1r3mRMPX7kzScIevGxqgMnlvhEOt', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHoxMkRIdUladlJDTExmNXlRZloxUDNEaE1HMXBqNkJqRFF4M2E1aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125945),
('P3E4VGOGVzX3MkOGssaoCTafnio9tlU8wn2KB2Oe', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiakgzbTBQN2FiODZTNTVmVjlUYXJSS3lJMTdXQnltSWdoV1lONEd3QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126221),
('p41ubDtWJj8uRO3ekhgLsS7h01zlR5lB3dPr5gG3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiakQ1dnc4UlJ0YXZ3QkNoMjFJeTM1b3lubDJFSkpzV25XZFZFYW5xOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125920),
('p5fPjbNw3ploURXoHzaL4Hk5p0oMvYe1AOyXlcKe', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjJwSHJCNWZ5V2dES3NtT3RHaHFQVFEzTFJZa3hqNldjU0R0OVdTdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126034),
('p5GbtBHSxJ8jHiXU0DgVXt7i1ohSXu7pvXrfh9SG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidE1IYUdQd214Q3JzQTZ6c2hYMG9YM1FyZFlBU3ZzWjFUSGdNR2dOciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126315),
('P5LXOV1F0yrmcYJVbKQ5UbMc1vO263tHF1WOcNEH', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidzI0TUVkYXBGYTRTbU1uOVhlUUt0bTNEbEowOG9Yd0l5ZEFvODc2UyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125887),
('pbdZO6KviRzzyaaMN1CsjmBOP2rr1B5UoZPEfr5M', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibEs2WXYxRHF1WkFGVnpFOTNlbjI3cElTVFA5ZmVTaVIwbG9YNnpVUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125918),
('pC3TgJpKfb7cKOesxYsTTYuom97ukTMWtUw1ytfr', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibHBnc2N4a2NEemNrN1V0ckFFeGxkcGFEbEpxaTB0djZCbTVFZ2NTTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790012617),
('pcapnLjzsQ4ibIlGBVV3z68CzfabjiIwsWmm2lFh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYk9rUGtGb2VyNGN2a0RTeVkwY29DeGtlZUJiQXJwODgwWTlKcmJhWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126248),
('pemJfQQAaWlpBkhtF4t1IsBSXpDi17KxEim9L4cD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZU10QXphYUNER1JDRldGUHc3U1pXR1l6bHRqWHJ4b0h6aFU2NGVpeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126018),
('peYmvitkneXse7td99pmy2EPBaSsZPbV7xfiMpwI', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaTZzN3M0ZFBOTk5VNlZPZzhNNEVpZEVMSzVlOGE5Vnk2ZHNscElKQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126295),
('pf1VrpbPzSwVPorPc57lxe4RkTebrsbpgtniBrT8', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzRpQ3FISlhycjQzWUZxTVROcnVvNDRES1hqcnF5TEZOVkZtd0tmeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126702),
('Phv1g812UvnnfbvEogExAq1a8kSebZWkiPFYy9SB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoielNJc2drRGRqMEFYaWZ0cTZwTG55QkIxRnM1cXlNbGg0TUpJYTFlayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126199),
('pItmNwUXGmL4PFb61STPlSuNmbucayDVtUFFSORS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmQzVG11RFlvZjV0ejBBQVU3VWlVYzZ4Y2pFSWt6emk3NWJJMkNJYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126998),
('pjsHQcka3BDq79t6d0HCzT4ha4hduOlg8NCBl9g5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVU92YnBDM2tjQWtsR1hVV0N6R2FjRnA1czlHS2lmTFJmdEp6Nk1hTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126193),
('pKEeBQmCEidpQxvhrEIXK2DzwganJDgO5wMJRkNZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUTFSOXBqU3NRa21DaGNDdkVtVE5iSElsZDM3SGFMRmxWRXZuS21LRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126297),
('PkfLEiXqvpAwUo7aOhw5grvDeCNmCdMf52Zlx51x', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicWJseWRTblRxMU1WYVYxVXRjeFVwTjZBT2pDTTNkQjdJVTBvY2pKQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127523),
('pkli7KKqGw5fj0E6lql35gjokikXa0gWx8YyWntH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3VHb1FFTDJaN2ljY2JpTTJFTWU1YzRVQU1zaUI4enBrckNzOGJNViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125942),
('PmnZdWRG3lVp22bPcV8oVFcajaD8f7kJWsqaOLyC', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVZCZEduZDZPV3k3ampybmNwNWlPcG8ycWFkNVlOREhYcmUzQmhCZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudHMvZGlhZ25vc2VzP3BhZ2U9MSZwZXJfcGFnZT0xMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127371);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('pMqqx372fmXKsm92OvEPZh9Vw8bz0grHKdUDqQiV', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGdPZWhmZ3h5T1l0Ym1KejJrNXA2NE5uSG8zc2ZScktZUWZVcjNXNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126300),
('pOVJOhi4UNColVqsIiMUoqC3DUT39c6JRGn0Hvqz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXVRTE1FREw4cEpGQ2dpN2QzdWtuc243TUUwazNLdkpYdlYzSVVXayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127222),
('pOygSVQjWtCyD4oYKmUCgrwVi8wgd1lqZdsXFbPF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaDFmUmNQMFZpYlFiR1dIajJCS3I2Zkx4U2dZSDN4elJTaDRHRk82biI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126245),
('PR4MddRtpPmifeKbZHSIK9gMuygMZjCJNjROXJQC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2pUSXNHRHhCMG5oRUFEVHRCS016M0tqUnVQMmtkOTB3cU9LUk5FaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125933),
('psY4G1nc65AvSH11ztlxVVtWn7e41NfaVinHZ44n', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZG93azZubjNLV3FrRk1uZHVBS0ZqSFpYejYzWEFId1JuT2dWMWJHaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125897),
('ptTdXWeCO8YTvR7UeYSulNypRUJp60CAhXBgsoe7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaEZxb0tHN0cxcDBobm9KY1haQkIyTDZmS3hIRUtJaWw0VkJGMnk3cyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126772),
('pUMRb1gbbJfVj2lxPFo1kyBEqwG6aQuKDFkPXGr5', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlJlbFljN0kxYUFVT2FuNnFIa292dThZOUN5eWNMYlgxeDgwTjF1TSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126220),
('puQaS8JK68QoracaJpHi809Opyv5TZCNOx0IE4ch', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT25GNGllWXRGTUFQYjdyaHVtSVlRdXNyUUJGa2xkU01uQm5RNHRTRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127217),
('pv71gRZX4hAwLJL0hhYXhVMra5tNbB6HshFPs8Qy', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMTkwWG5iSVpjcVpORkdibzFNZWRSanBGeXJNc0lSYnhqaXJxWGdFdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126054),
('PW2ktCtoWPt4cj1yKUQqAsJAAbO8q9aWFsXtcjwK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlR2UTlhNGpSYTBVMGRaUVZFeE5Md1BoNDYxb0sxMWR0TGpOc05GMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126143),
('PzOLHl2Yori7jrNTBCNvKTIa5Rn5K5dxATl44DkF', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNFhhVEhleFJpM2lla1F0SVpzaVhrZHJFTEY1SnFpVnRaRzVlemNnayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127311),
('PZWldkGSCnHPbxTUulN22TxfczBLGWj8e0wOPV0m', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiWDlhYWV4R1dpM1hJZ3JiSU9ZR1BlMjRHamx4NWNyaFVtenVSd284aSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127006),
('q02H3rCSqjCxte9qy3ow6fEzRfmWhFtE4l2SMPd1', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3o4U2F0d2NEYnlGQ2dFMzM5UWMzMVhKWXdBQld2YTdPbjhzazROOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127566),
('Q0Hik4bAHZDbq77mU5HsMKoC5PjB6w8rx4fekOmZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDFCbExlRGRDa0VYMWp6TGpRb2NHQXdTSm1tQUloVVdROWRObjJ0NCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126036),
('Q0n30IcE6D9C2gcgeoKsZysPMMJ0XPbBdXdaDSY1', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU1E4RjNxU093U0pFRko0ZzFBUmtaWk9lRkJFTXdSQ3ZEd1FuSmF1MCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126150),
('Q15hlbgyarQYYCC4GU3TgLmyguvN6aAhABxn3A2v', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHBkM1JjVVNzU3oyVzM5UEtvdWZLdExVQXh6U2lRMmdQR21QeEtwSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvOS9yZXZpZXdzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127020),
('q8MjwWfHsG3wwbNAI5S6HAmIaiVx9s96n0JLzTez', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZnp1a0FTTWdHdGpzNzdkQU5HM0F4dXJMMW9tUVJRNE9WTjY0aGJweiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126627),
('QaLL1KiABLuSxDjsy0TurRAi67fINQyaFVaxpOE1', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRWZ5SmtJeXlkUERHaE16U0Z4QjZmTzhnMklBVmM2b0hWSW95R3F6RiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126372),
('qBE36b9P27RnlRMdr5DlNVziWkVhVfxcvjzivQqg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkswN3pBV3A5dGlDQVRiOEZKNnNsZUpZeEdaR0plOWNnMWFLeXZKRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126083),
('Qbvz0LM72HE7P8zTdhCUhjLtk1FO8yX0D8cBIIyT', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ09yMjBoVEx0TDd4emd5NVlEMHdYUTczMlhjSmhOOVVwWWNBbnZDNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125875),
('qCe3VKSRAh6kAnsRHm7E7TTpV2jMz1MsueLOd7m2', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia0g4RDN0UVJ5bHg5S0lBc3g1cm1IbFF4OUZoaUJsckZKc3AxT3hVNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126468),
('qeWyVirZCrakWni5bQDopLMwUYOCwX0gupP85Cq5', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVmtQSHRTcHFIS2NUazYzM0hxNU92b3l0U1hJOEx0WjU4aXRTTjFJRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126129),
('qGAoryqPgibCJ3qQW915zmvtMLPVlnjiknHydLAT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibm16N1pOVEFtNE1oMHRMT2V5aFFnc0d4dTJCeGpIdGNnNnVHQ1pBUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126149),
('qGoMBNxKbNhxLsQfOuUNhkivcbp7bqizNfS4ozly', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUs3R2RNWE5INHNUbHhHdFVzVHpKMmVmYjJZQzlXZzd6NnliOXpBbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126058),
('QGYysyZOCJoyqars5ilBANVkOA7w1lSl9VWNcCXr', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVWEycTROUzVCQ3AxZ0F4SHlqZUVBeU93Z3FzN2lyRzJiU1BwOTAzOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125862),
('QgznauQJN7P0aO6N5sSOHrEBUL3I5lUPgNM3kRnM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiamRTODg3aE1mOGpGWTBtZlRKVEZBWVJDeVJVSDRxY3FkSXVYdEhwNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126331),
('QH2fJLSf9DurdOezvI7R2G1IEeoCGJVnbxMfipvn', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS3R1YjZBb2pzMU83VXJqRjg4b3JPWWNnUmZ3cFcydEVXblExYmJvaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126192),
('Qi4kNzGElGqqaUHtNwVkfOffUqBwhGGCv7MClaIQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTHVWTFJ2azZSZFEzd2RuVWZwT0lHdHpON0cwSXN6aFRXRlNDVkI1eSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126319),
('QjDo0Ktrpphu0rI3cpZSc3DBHBzlb8xMHLsa2n1F', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZTdUWXVFaUdBejdkZnBKU1FWUXhvMUsxRVN4YWJxa08xTGtkaHN1aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126195),
('QjdOjJ7hgZm3RYY5kX6QWPnAikqFLijkbswPbwMo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3JxWG1UTWxwZFo4aXVHbW93N0c1QVB6VjhtYUdMcUdKeXEyMFN0ViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126292),
('QKFQ6JubPhajCwuKBsxczPBjwoTTlEtunwNo4Oqb', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOHhQWUZjVWVZSGZ0VjV2aVZyZlFCeHZWc3NNOEJXVVFCRkw0SXhTVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126084),
('QL7cV1xJZ1Jw5kb1D09J7YOrebLqcVaeSRcwE9GS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHhnenFZV3FBOUY4TEFTSzBobVdPOThpa1BZT0l2VWtQc09mZDJMdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126102),
('QMBzkT8l6BmNKbAGTxcBknT4nxuYD13sL1wrRVRF', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYkdzQUQyNlhwUzZJaHNyenRac0psSnlDY2ZLTjFhb28xRkZLSXdxbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127219),
('qNPPVnX3PCOfEZXVLSeD2bDbEYQTayToPns6IONA', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaHFKR05DRHl0Uldabnd4QUF6SENveU1DV2VYNTBKUWR5UHY5ZWF5UyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126011),
('QNSsrfm3XzXRAgzpFgXMizzaRU4oYIZdKoNTD7jk', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUJvbXZTcXFOTGRwVVJJOUlVaExTdUNMQ1RLb2drMU9scDBJWVBLMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127047),
('QQJupCfcMZ2in5hBuNeoVGlZEaE8nJ7iEZyWSgjk', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2VSeExuOEtZdklhVHM0TW4zQ2FkMUJzeHFtQVdnbjhPNnlBRmdPYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126257),
('qrbHen2Skl9JicR0jdM2HhepbS1Tv8cC8atketcc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ1RiTk9VejNnVlQ1d0F4cVBaRHhOTVVjWVJpWTRiemxuZXZvdnFKYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126030),
('qtYf5ZbzHNwHp3ZnyMPCjnCqs9gOsxwj0GgIolU7', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoidUphU2M1WDUwcmJwUENQNFYxb3pBTDJmbjZNblhLSk1QTWhJOVN3SyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127606),
('QWJXMbSiadjrkRoOrl5aPz9Tzv7RWZw0BVUb2Kz5', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWkxHOGVrM3A2QVE5STF5eFdWdThLWTFQMlpwSXMxeWNGMWFETkVXUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126405),
('QWMryBUZ9MkQFmyRgHzM3Q2QL3IaNUt1vV6WrrvQ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkNGRGRCSWxmcFNtRmRpanVaU0l4d0plWUtnZ0ZXNzNxOFduQWlheSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126681),
('QwuNnfZtf6gtv1sbVsGrVzfjzOtXlqmf9QO0kAIT', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNkE4VjJxWjdQSzBVcDd5cnJvM3FadnhSOFBzVkhpMU5xMlU0VnNKciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126675),
('qytD9X9n7UqZWyzBye9dodHzM1Z1uZBrsMutMDUh', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicE90cHZub1lkNGJUSTNwRU51dmFLS0NJTkViQ0MxWHJKYkJiOXpZaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126577),
('qyx9jW6TedGXelnMXJrqWsOuglUgYdzIkgNnRymT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMEdwTHhKdmlERWxsMmNLUUNuc251WXZwOXBrSmtTMkxld2dWTVlOWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127118),
('Qz2ixeVE1byD8PgakLaelYnklk8HsOn65WRvJhlC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibDFvemQ4azg3V1lDWUhDVnBUTUVZZGJrSGJsY2FBSkl0ckVWeWpmWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127523),
('qZob3j1bC2yfaCEHQFqN2N2GUltDhBvzmy7K8UEQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiME5lcWNqZU40TGpQRm9iTThpZlg1ZFdKVFVLSDBkVFRBNjFYeWVNWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126202),
('QztV9GUiJ0sPHiNuU4QA1DOjixt2pzDaPIwu5FSd', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHZqNWh4ejI1NU8xWFlQT0FVSldyTlFsM0VRd281T1Fxd1gzM0w5NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126165),
('R1SgAloM41VtTsvynvivSyIfIHOXdMvGGywZluMn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVYyVWQyNmc1bmJjbU8zSnZvR3VMTk11MzJ6c2s1YW1OTU1JZDFtOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126263),
('r1zaHQN2Mq4aVzspZMv2UfB9UjvqnfFpv0EI0ULf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT21pOTRzMGVyZFBUNkxqWDFqR2JaS09vQURGc2VVWnZwY3Q3VE5FYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126185),
('R24BdHoDGKkjKTdOdZgS0IfrB60ZNY1EwrPv7Rw3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibTJQejBUNk43Q1Q0VjRDRm1ZQW9XVTEwbUVtM1hsZ29HZ1NBZUgzeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126155),
('r351q8Ub7EYdnBT45BwAEFQic7BWMl3qg686g0iu', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM2dYYmxwYUNuREs4SGhyVjVVRHBGRER2NDBtSmZmejgzS0tJSUpIMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125987),
('r4PYiPWeJza4MQyvie1Lekvu31GC2T2vedfJkxqV', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFdDVDZKMnRHT1hyNmhmT29OYnhhSU4yRzk5bGc0Z2pqQlk4SENsNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126178),
('r5dlVsjIAPBPQehTqua4DY3uPpKCGIpoKA2w9Ndx', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieTBpcTlJZTFpVnhNcGYxZGU2eFdodjNqYUtJaGdyNjgxSHY5NXhtYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126129),
('r60l2jx07T8QteC64UmkuepARp7T5fLqazMBM4yz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnMzN25qUXRLYTNISHBQc29iUTN5ZWhNZzJhSWJxZGlsb3hheW9WViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126534),
('R667v2UkPfPRtHzOJB20sWHqCUzLMOyBmY4BjlMw', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibWcza3I4dzA3Qmw3Q1FUUGhKdlp1TTZDcnp3UzFaZnpXQXRjR2JPUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126471),
('R9L6Ks0cdW0JG8KPHA1nIL5VcT7YwJ7Lyet3X1Te', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNHlHa3FUR3hlMG1WaTdpemw0YXhiMENDeTBXc3Rydjlta0JlMWxNaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucz9wYWdlPTEmcGVyX3BhZ2U9MjAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127213),
('RA2idV1Bka41ScwFJvvvRW8YU6qIRySXuKf2xIZc', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic1J1aXhXczVoMUZHbjhxVktrOHBxWjBJdk9SWG1XWVVId25KbUNuZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126457),
('RC9qNUMeH4jyXoN8LPvWebDKjCCigkoNUuXbBkMp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidk1FS1RBN1dyZExHVXE5dWRSNkUxdGpIWEVJbm5uaFdEUFZudWcyUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126639),
('RepbYtUDrLBNEoAgfcClHEcbctA1SNiC5SmSnmEp', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVTFmVmJKVnN5b0xFR29SeFRadUJ0WE40cVJndk84TDlER1N5VlRLVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126501),
('RgFziL0QIC3P9yMUvxOs8O24uvQLqQHjxeYZHzPd', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicXFqM21qc1FGcU9FQkZsZDUxdndMT0tDT05JUWlOOXEwRWs0T2oxaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127217),
('RgJa9klufyB24kiFkMHVZxv39OUZFPVoYmArwMwp', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWDZycnhYQ3ZpSUVaRFROa3JFSGZzT1pJTWUwTTd2ZW5ZcHFPMXhjNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126528),
('RGl0Vomg9APxsxgbnxLO8J2cHYgwWW3DlG2ZNfxu', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNlk4SmpzcjJkUkpGVHhHWHo3RjloZE9rODhwNGtvVXM0aVhwaUJkRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125863),
('RH5U0rBIwxQuExFyLstxVHzqfzBeJcuahA9sw7F1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidlZPT2l4Z3cya3hFdkJpY3ZLaGRLWnVGNzQyYnVIRmFYV25SNkZvQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126093),
('RhdCrMB8GzuFhyQLlv7otKbjz1u3JuLhx2iCyUgK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQng3YUI1MFVtaEFZZ1QyT0NmYVFjWmlKdURYTkNmMTNSNmZ2WVNDbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126336),
('RHFIWBLDhsb2L1vBtzL9e61vmKPEgV74BvToBRrL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVVOSHA1a3MyV05uNUlCdnVaOW5selEzNHloYUNsdjVublBUUVBQUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126169),
('Rhk80exO35XftGTHX4KxlewJkdGo14wvOua46Wm7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib3FnOEQ3NHVObjVybVU2cHNXS2lLUVpHa2kyMFlrU0ZVdTVjdHNjNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126296),
('RI20IZY8LL579UNgli2edHMJWNvM1QiathKoG2Sb', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUnJmV1FYMENhc0s4M20yelBUeWlDVEpGVkswRTFlY0JQWnBCb3MzaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126183),
('RiOTj7PAdSOnehE9DoQHBpm6xcdtuJv52cXwqVhu', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWluRG0xZWFBTDhJdWNIamhSZ01id2hIUlZlWktxVWROQXl6UDJXYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126377),
('RIOZWphOASB1ozhxwyZH2pS3pSRgjPR8eBfOBveI', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRUNTODhLMEQxVEJVV0VQZlR5VUN6dDVvMkc3Vm5neDNRT2VUYVZ3SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126239),
('RJ1nl0WZo0KaQM5zbe6rplL1cxXXsMkA917YKv4J', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSjZOanpZcDM5VHR6RlFFdnpXMjh2WWZ4TWlURGZMemNvMVdDT0xTQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126597),
('RKE8FogOe1kZ5OEmlo5EUkPsQDtEGpTPouS1bo1X', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUpLWnV3eFd3aHVzRmtQekJPTUNMSnBoYTZIWW1tY1F1OUdUM09OWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126014),
('Rli91wNIHb3paa6q5UmbTB5u6vhD2NxACbWhyRCW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0tRd2lGd3RJSkUwYmxTSUhJOUhqajVYSFJrOURKM0lWb21xdHJHZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126742),
('rnazuPxof71oOXcUVrMS9ZJD2rXUN2Tod5tVF3UZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUtObUF1dXMxVnFPZ0VyamFoR0ZPWWdBSjBGdmlHWjdBajRLNHU5cyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126518),
('rnUH135OfJzu5qHofdox9MD7Vquwx0uB70T85320', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlRhRWxBbmJmUVFVejJ5dzVCYVdqMWxoS2JqUGxIYlljcG1lVUN5cyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127119),
('rOyVITmY9hR5Jh9li9F18NMXYg2kzTcvL3F9fq2f', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRWdJeGw4TzViZHhFb0ZsR2oxWmZrT1d4dE9zVkd4R1FXQVBQUnYwcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126091),
('rp92HN9fraqteGmDlFpZqwuTJfwNh0Mrv1hCfzEd', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieFllZGlLOTJ1WEhoVzIwblJHeWI5Sm43Qkkxd2ZMVnpiMVFocWtVaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126249),
('rPSuzHUepjRgjvpWTNdwfqPs1p9DdPG5Xa7je3lQ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZmZpS2ZBQ2JST3dwTkljZ2F2M0RzSW9WYk9OaFVheWlRdnhyRENsMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlcnMvcHJvZmlsZS9zZXNzaW9ucyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127376),
('RQSIAyc4BdVmB0Fl9mUPiIYJ1iRLXMC77mUcrz7I', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHZrcmY5bUxNMGp2Y2tidlJhQVk2SDBIa3JlREJPUEdqeHRyQ1FmTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126226),
('RrCYqwbfny1pEQWrQZQZOWrnZhAQCS99awbWKS8t', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicFBzWlU3SFJZa2FvVWk2MXYzREVsa1FDdnFKaVhCMldSRUxDSGhkVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126136),
('rRTUzPicv6HKZNJJxtEuFOXWxXTg1S3FQjEbqZfH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1Z5d0xmZ2lmdkthN2M1VlJWNHA5Rk55VnlTQWNTVkdHTGIwS05XYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126273),
('rsBApT6Y6xNphqdiiUShZO7XjZSXdRBi7SlT1Pvg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYzBhQ2JCUUxhakxLTllqaUV2RlV0RExMZjluZkw5OWNRY2JZNnBCMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126306),
('rScG1XRSVdxkJtL1pkfGjCNgrAnBKXuEtdyVanDc', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTXRlS3N3YlpIelIxTXhGcTVqcDVDMHRTQThWSlF3NjNLTGxmZE1GeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126607),
('RSwuLOuIV2n0YKsupUZta1xQXtv0iQWLbrl7WmxI', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRmZad1BXMXBNd2tHWlRJQVNiOWRHamZpMnQ4VnZZTkRtQ0haTTVhbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126116),
('RT0ELOV9vqedmlsIN2o465Jlfgpv8wDlQllPE2hY', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUThEdW5DNDRWdGpXRDRsN0lKVVQwNWlTUHBFdlZOeERVUWNuSFRxdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125976),
('RtC1Sy5OgDpUBtDv6E6FlxCElu8Gs7zIQekunD8z', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSWFhYXZka1dkMVdPV2FyMXhJZXJPYmZTcEE0bFIybXVvNHh0QVl1YyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126006),
('RTMDinC0rZ88tz5MEJ2mkP8BMc6XtHLY2QXZAvvo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVTRld25qem1SZjByUW5SYU5CWlBXUWZ0VVQzWU5SazRtVkdGTVp4UiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126023),
('RVmdtNJ3qd64vVk1MTwI6PjGvyzmhL5eGVk5UiHc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRExOQmNEeTNkYUlLaVpHQUlkQmdMa2IyQThsNnN2SEJJWEY2VUgzNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126260),
('rzh3gwcRn0aMTgkVbeQzSfyqqHPkgdWkWfddQ0Vo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUTRDRjJXcWtXQmc5VUFXZjNrVHQ4VURCODhRN1NwcDFoVVZrVFJZYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126309),
('S2vMidaFZ77RhFWw2j6cwnyROdVINwfGiNC89CVy', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWNwT0lzUVFTeGpCSTVWZ3F2V3Q5ckJHdFBZN2Q2WW9CVVJuaGdEVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126497),
('S3tggFufwDOAkpjUo9TFe1DdfZtf8dlWLO4t6CHG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDJDY0p1bWhNTGluN3hOT3JFOThvVjh0dmlPUG8zVWRVaTVSUkV1diI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126330),
('S3yQtrv0moyadack8CTc79UAvRBdmQV9gkQ73GS6', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1dhcnFSb3BCa2g3Zm9aOVdQTWw5cXA1ckZ1Q2syUXJVbXJ3SzR4SSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126513),
('S4ePl7fFh56S0FPyMut7JmUKyVKX1KXhMLWa3QO8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZnA0dVAxbEhUd21paVdjNFBQN3FhSVg1aW00cTRQY0xsQUN0OEdMTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126222),
('s57YjatpahnUAbGa7QDW6HOEPTgKpCzZHYITWpNh', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGlscDJNeGV3c3gyUFpXR292cU9JbzRXOHAwVzN0ZnpiTHdoUTBPRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126577),
('s83syGfVWdA7kZEj7nWqkvmo9YmiM5a8AETypxOT', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQXVpSW83Q0EwRXZSb2w5TVRsNnVkOHVPWmpBeDlBQjZvanMwZjl5SyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125958),
('S9DqQ0ncmKzxs6EnMlMSJRa0ftykkCDEnmU9XtDC', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieVdndkY4bWJBTjdRWVNuaWREeTA2N2ZrN3plejlLVzNYTVdESXhGbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126489),
('sc3DstO8vXOUDO9ONO6oalZBmLCDLmafRoq9j574', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRzIyNXZUM3c5Mmh6T2IzTlU4Z1lhRndFcmVscGg0dlFKazhxUnpISyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126937),
('ScHFduPiVfsmZhE5RPu53p46F5MKjY3PXSyCZxXz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNWJzaGFoakRlMGtESzM3WVdrdENiOEpjT1FrdkVZNDZTRkhoUUhHTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126684),
('SCK1IyGcWu97ntm57RlHZD2zdH2LADwpgzTZrUHU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ0NTcjJuS05XT2FxYnNnd2t1S0JySmZGZ0lSaEtWSk9KWUYyNFI4RiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790012574),
('sd4HrknqU21rzwvonizPcsZyuLhKq472xMvgyYRf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiODMzUUtTUWlIbUhlbktUVmdkTVo4MUZqcVVSNElQdm92bmpEZEFOdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126335),
('sgaolo817bZnC3W2ePzra4965417gUcZdboiD7Tj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkpBd0pMR3BsUlhzNlcwNGxkNEQzS3duZmxjbzBGald3WWdQTXVlYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL2RpYWdub3NpcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790125866),
('sgFpHYrJziuujZQgslcN3J1BtkeadzsrOCQtHNYT', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNTVINVlSOExyUUxsV1FreHB6TVZ0SFFnTllRUm1sZERQcnkyUnhvbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126547),
('SgUafLFQLsopbLntFgHovNI6dNMVovtIjj9HA0f9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZjdsd2Rxa3FOcmVqQnZpQXpBY3RYeVBUWk5DQ0EyZkdWS3Y0VkE2TyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126119);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('SHYsjxVZrDpjDkdpIx4DnE4Wt9JTKo6oJVBjmeQo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS0tCV0R4UmZMU3FyaHBjTjdZZXprTmtyYWJoY09Ka0FlUlJQS0xqZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126267),
('Sj5Lso96vUXHVMCxCqISYZOAJe7QqvtJfFdMPNlO', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUVGcFdSZW1WV0cxc2dHaTFkODRhalFkZHlLNkh0NE1WOEI2NHVLOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125998),
('sJrIt2F2tOsySdYoyEghNXPSklEapzF1DuRF9qSK', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNnRhRURlNW5od3Z1MHJBR1hpZjRsRzhoWTNMWVo2SUdab3Nqb3VBZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126027),
('sLRSRq60f02u66z3OTWMLpjuxaxmePqUvjgplkT3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3YyQU03QlBtbFRmN3FhdUN2T3RqWU1LR2ZEZFN3N3RVVjNEOVM0TSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126323),
('sND5m7qCH2z4D4sARgGcNC8CZ0O3ClnMCXNTOPIs', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmtJM0h6NEgzWndJbThpUTI2Y0ppNmM0WXhOTVZZMEg4QXlNTmJDOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126232),
('snYWtMhGqCJgop2vBknIhiPnU80Tm3YbHk1F3dm1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2c3cktiVUhCenlkcUQ1bGJzYzF1TDBqRHM1NFpqcnY0Q0hxTDhtZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126109),
('sPDBIvZla9n9GSzN5ceVlCDuopmnhydnDL607nVR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNHVSbWZkQW5JWjdPd2xXdjU3Q2RSY2NGQ0NvTEpNRGQ1OEZ1R29NRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126000),
('sPe2cVbyKwceNq4hiHX4UdiGKDsVliHxdkHVR8q8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNHlTZ2VsajVhekNLa1J4bkZlbElocVJRVmMxaVZhSFhENndBNUxVMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126200),
('SQ3Oe35LwbasUVBqsFopKnXe86dr9rpI5hKf7tLm', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ2l5YTR2R3RsQkZRamxZc0RRcTF3TkFNaGdySDdTWXlDUXNUb05UQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126008),
('srYXGCTxfe7HFZu8H3ufpG5GZ6CWRGUgY3ADplw7', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWkw4TFNtUkVjZVFJbkswNzNKeHBYOUU4Z2RpcWVuTUU2YnpHVTdKTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126057),
('ssMkmP9AXZLSX3t8YeDvTkKC1dumYnpNyoYxIpfP', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1htZHJTNkFiR0Z2bVJEYkIzb3RqOUFUNmVlSEZrRzRvWFVBOUtLMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126488),
('sUhJNs1dwikppU0ukOsPPy1QqU9oJH30POusK7MD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiamg1VEhmZWJGb1oyaHFKeDRQSkgwd0hpNmpNNGVMWlhJRGNkY0lGdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125951),
('SvbANqnA7Xqoj4Cz73H7SmERBMJJyH3AjqJPa5w7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUlUelVvTldHaG9kQVFsQkZ5Y3NRRkJWczlEZThqSHlSUGJEQVhPQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125966),
('sVwH4gY2PnfmAW7lfoZvBGR7Fg037Mwr3vWOtMk7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWkxSWjBpdTVUN2lhbnpUZHV6MVhmM2pWYnVYS0N3NDg1SllPbnJUSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126094),
('sVZqI1AhJ0RX1eiOqqcgqV0NXOSnro5a8HtVulDo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWlNjc2VaSkhtOU5vaGtxeUljM3hVaFdaQXpzMVQ5VmVJbDRzeXJ5UCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125920),
('swO3l0eDNo5AE98bqvW2nYLm3e6NtOcTGmLR7c4z', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1pHbDlZOUgwYmV0d1VuWWxFUkVSYkxWMDJJekNJbUpsNlFLNmxSUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126788),
('SxWAEX4Y8UBmFDBWlXtwSTbTs6DWGAIFBsOdLzPu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVm5CMjZKTnVPcnMybDBrU01HaGphQmJNSDM2QWpTaUVyWnBLYzRpUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126214),
('SzqL1My653n3JZ0k63QJrA5B7jcbqGHfAMbHLqmu', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZTdFZ2JMU3N6VkxWWWhtY0pYYUFWNjRtdXFyZnFwSWkyQzl4b0dWViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125990),
('SzWl4xuGxa0ycRqcUHJdpdbaBv4xjeBChaIKX3cZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVG1EcDlvS09IdmdjcEVsYWRxazk5OTRsR2hWQk52WnpTTUlxRlR3YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126192),
('t2exf0d1wlMvcKhl1hYGEShAf72CrrF4UfLuVJoi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidGJFaHF1WXZiTEg5ZEFNcUdhV2lDb3M2Wm5DOHZaQW81Um5QN05tbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126327),
('T2XpkZSWMOIYhjwD3VfQt1N8IpwBkWk8TUwsw4Fm', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRFBPRHhpelRnaER1ZTJoSU05Y2R6N1NYWUp0Wm5kNG9YTDgzeGhWNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvb3JkZXJzL09SRC0yMDI2LTAwMDAxIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127187),
('T3WqKgv9yZ1esEFu93Ju7yA5Bdgnd3sNpFNmIvXu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidVprTTFWaExmS0liUk8yMFlDSkFCeEhSU0g5VEh0RXhZb3E1a2k1OCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125939),
('T4Sqx84j1ftUIh4a3pczZ6197L1ytUESF6KwEzzz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzBlTE15QWJnSm5xMFVtamdBZDJEekhYQlkwZHRFY1VUWEZoSVBzWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126158),
('T5jw54mMksbaZB8bN6y72UAuRCnLvG4ERrifaSAQ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiODVCak10RlRVOTMxWVBSOW9TMmRJV29WTHRNV2NObVFzMlljQ2FYNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127611),
('t5oCpyiPfQgUa43rAuKXEicRlwBFWZ7Ug2Ggtjai', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjY4eFRYc0lQMkppSmlZdjhrZ3RiYWtrdjFEMUR3cWhidGtGT2p3USI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYXVkaXQtbG9ncz9wYWdlPTEmcGVyX3BhZ2U9MjUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127534),
('T6zjnWAcdcrnzNWpZ4pRJ14lSf4k9gvgEFWA5Xct', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVTdLcnBPTUlPdWFUUEp6c0U3OEI4WDJZRFJhQ3VXVVN2azI0c004YSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126219),
('TBQRGAsho62oliyJb46A358slZu7oqsWHYzOItAz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzRYcDNQTWVFOU5HWGUyOTM5dUhBZmE1T21rcDNodmVwcUx1bnR2YSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126771),
('tcAwics1oyTZbsdYTJb8Nj75jzeH37iUcksbr2eZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSElpdkFUNmxuY3NOOXIyOFJ2M2MwQllVQ25rbHBLbmhNSThNQ1c3MSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125984),
('tchMgm2vyeoOcl8SuCp8Sn5lEbxz22Y1O70SqQcM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN2tRdWt3Rjh6Snp6QXVLS1VwTHJSbTNhQndNanZqT1VCaGVXdFN4QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125937),
('tD3kn0QCW79AeV7fDDucFp9Nwt0OjqiqDM5dv9VM', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFZac2k4Y1Y5dlBwVzRncUlVR3VXWFEyZk9iOTBVelZoZ05EckF6biI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126102),
('tE4cjcHhtNNjszIapHXgQ8Iq5zVK6DehZbOzewGb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieXBmejVoWmhRMzhib1o0b1dHWVNYQWN5S1BTcFAzOUt1RXc1aElVNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126579),
('TepKpvGppBLRyDM829uj3pJiDVMUWJ8SJfDGpumS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWW04aXgxS2dieTV6N3RyTnN3enZRZWVnTVhSVlRkUXF6RmpjbkVITCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126238),
('tfGEULMp2eOQgdYD30mMFQE0xYpWEVfDKG1lEarw', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUUVOZ3hZSFdOcWwwcHBxblpzOHZjd1NKZlBzRDZkTGFvUWFaTmZSdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126279),
('TFuKhOgQUHLlxrj4MhL1lWNpUlngdJTCaG11wSfz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidExDZGt5TVptY3A2M2s1NkZDcGhabmxCeTA3bmYzNmo2THBQTGlrTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126065),
('THnqCQ6CAqPKMj5ZsDta9OuL1rc96hJaXRVbxxXp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMjg1bTZRNGhjWGVkbE53UGRqN1BtWWoxejdTTk9XYkZ4cnNDQ2sxZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126293),
('TISU88lBLgKcdZfP5nzD0gHf0CtukmDKhYymK8zz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU1R6QmxCNlZMV25iTnJvS0NDVjc3ZzdzNFIwOFBrbXJmbFdPYVZ4bSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126984),
('TjUWOCIuoO0ny5v0ba18yaLZCzMU7NjdYlVGMRed', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFBLYXhoZWUyVEhabFNVeU9OMUkySVdxM2NFbkoyb2dYNGFURDVzeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127006),
('TkdFZQDSdqWQbf6Hckjxpwwld8s7V4aw6gluEE3l', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRnFpNlpoSHhPYm9BZEpqaVFMdlEwc0pzTTlBRmk5eGlaM1dWbFBNYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126234),
('tmik1iJRvMFgYWFILy5uWg1tQ35VKve4QSN4zWIB', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieFBBamhCclpIbjhTeTZVSUp0b1NlRE91WlBaS1E3UnNBOXdHdEV4QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127590),
('tmIOhLr4VTgUFtLx4ecLOPBfLDTd9DcRAWN3eeTt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRTZZYnpOTVFUcGFmZGx0OGZRdUFmU1kxb0RlMVV0Z2ltVjZpcHh2eCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126938),
('tnYEpgQazSNlEI3z7OikjTWvzagB74kB9cPfVQeJ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlZDT1Q1MVV3Rk5PUXYxRmI1eDBETWlkenM3RXZtTnNQRWNnS0xUdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125916),
('togQSzwIehwsQjB2kf5fdRMEraRtnJsKwwDmhLje', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkZqamVQdk0wemQ4b2p5QXVVWHA3VURDWnhVb3owN2d5WTJZNllPZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126206),
('toX0yFyvyWtu5AHMGYKlllkNWJt3PIWuvJ5tdMY7', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieUYwQlZidnU4bDdSeEIxVTJZWUxNdWQ2T3lMR080Y05HY29rNWJBVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127575),
('tqhY5oX1ezwp5UwVU9SMpaL6Akl6XPsXo2Lje3Tp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3NuMFFhcHB6Mm9yUVlmZ1YzcFFUY0FSb29kY3BheXNZdHY4aU5zeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126111),
('Trz9iP5Dga1ABe4U63PKzrmU6PEFpPfer26PdRA8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN2lBeFNLUjZScGt2d3l4SXc0ano4eHM0d1BMVmZHbnJ1UXJXZndFTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126209),
('TtMhlfFeeEDo1hiQ1Jb2XZYq7aysoeUTNhS4oUW6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYklmQ005RVhGRmNvUDIxREZOTFQ1cDNWcmNTeWh5ZXlCVnoyazJYZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126058),
('ttv8Uqs4us7GPqJIn7PmMkqXrNcRySQVB8Zc4viH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaXJPeWVSRzJ3VkpkQnYwOXdBeVJldTBhS0d4dkhXVXpYOGJhaEpQUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126176),
('TwNzYMXbM8QjahlWE5xqzpbJxLTD7FCDinHMOgWF', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXBrUWt1aFAyYmJPMHZvVHBxU1NHTUI2SlVDY01NR0NiMmU2b2NvTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127560),
('TXzUbpEmoQSuTFKw96eN7FD5QVoYFqyXoSVGTlfF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGdKTHdwWGtEdjBrRnBtOTVrQ0lsS01pTnhRNEdpSGpTZTg2aGJxdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126279),
('tYf7z5iV7XOaiY52tBTItsQz8SwfhZn2Ot8OnOtT', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWE51UFJLQ29Md3VycFNMcDFjUFdyd0NEVlNCTng4ZE12THJJZjVpUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126633),
('tynnqoFIJbA8PdAogmSZZx3P8D2Xz3uX2i8XIOyX', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiSkZnZkxzS3Y5MUhFa09HUnp1U05IaDF3M0p0N3ZTVlZPTzE3Vk04RiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127002),
('Tz5BXDVickct3PTyZCHyq7xTp5UKl0iLSRzy8mAo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoielcwQlFkOWJXMnpRYzZpSVdHOGNlZUg5NjJOUFh6Ujk2V1R3OEt5SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125989),
('tZ7QfUIlVs4eaCiWETapvdknN358wkakbICt653L', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaHBlSGd0ZlhGT2lOUHMxMU1RWkZ0NlJXY1pTaFZyWERZc0hqSDlTTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126255),
('tzHTXH1lND9axEVUdehutsZdDocWwi6LYBP4gb1W', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoidlJXTTNFYUdDUER2WVU2b2VLcjZsN28zOUdUaEFpSDFObUJlcXVuVyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126333),
('u0AJtwn1p1Fl5a8SUpMWJRKbnHw1Itq5lvTZ8ejt', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaHI4N2hJSDBieE0yZWRtWU5CVGd0WllGYU9GSWtDcGJhZ2ZYbktqWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126144),
('U24OuCGIHaYgxmXgQi500CggUSmHA8yh9GcTwIz4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3lUZnl0SDg4WktkSjZPeVo3ZTdVZzVLY3ZKMEt3VXRBdlN5Z3NLNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126313),
('U3f1h62kVsCHLeqrq4yAaFR4JRAmnbu3Jzi8kXyl', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclhxWm4zdVI3S203Wm9UQnhRbzlENG1ObE1Mb040NUY0cFZPVVhnRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125905),
('u3viSI9SbPKO3XUXDccyMawhKPhbxIAzlpuF8B7J', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWFJLUTdoUVhwbEtFd2o4bkk3bWc4QmdmR1BiTjJIZEtxT3hRMjhoMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126138),
('u4V5izeAtA2N2jgH1jfaCZS911V1iYz65zchBIEX', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicXlPd05lQmpIY1BUWnNxcGllU00ydDl6RDE1QzJiVndNVjF6UTBtTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126727),
('u6NdJjb6yQvb4RK1DqVGekRVveTpivBUk1liC9F3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTlRHMEZhbDYzNEVENDhqWDFNaWx6alV3UVZidm1DSzJuMXJwM084aSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126039),
('uaD04vzhiKq2jaW9nnSTsnlPxu53LJq3yjeWwl3a', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNFBtSWtscW5PRjc5eVNpSE1FdFNkdXhXWjhvbUVjNWM3U0Y1bmpFbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127512),
('ubJEQS00cW4cU07OJVlFQTpLsuaxVWHLb2CDCUUw', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibld6dmZmV1pDRzBvd3VTQlR6MFZlNW5KOU5Wb1VHelNXV1BmcW0wdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125884),
('ucqC5FktalZjt1pobrWDYeNEWeY2FDYFP6zOPCId', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiblJhVGFLWm1rT25jYTZYcnJjZ01XQ0tXcWpMRnN5UWtFNGo0Y3gzUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125872),
('udi4D3ewUF5y4U4NlPExpQHAf0gZVLO7Zwj387nq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicFdUbGRkMHNwRnlLa084TUtZaTJocXFpWExyQnlTU2RzS3FEeXNQYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126607),
('uDjnxTFYMWOFmmR6apFmzbrI6I28wfCapybIL9Rg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjA1akRtTUFhUDFibDYxZ3VrSFFDUXoxbmcwNkdGczNiWUJGM3hjQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126289),
('UdXgOpYe9IbUlzaPAaMG3qZLRk0bMkSTs7RAYD2p', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzVMaGpIbm9SSTBnazMwS2ZNc0pwTWRXZTNpSEMxeUVpNEhDWUJvaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126171),
('uEhXR800sH40opouAaYcvFW8gzRdviESPgEXnwm0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHZxT3dDN1FFMVFBTGE0cE8wdE1DR0EzS0UzTE5xYlZ5a3N0Y1N1WSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127479),
('UJlS2yZWU7WNdtwEetadU2M2KEPknNUjhUMSXsMw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHU3SG1RQ0FCMHgxeUhUM2Q0ZGNLbzJKclRINjlNdDRwdEthMUJjUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125910),
('UKhT2PVvDM6ZgYrS4xU1Vbp5e0vkxLUXmtDYNTGD', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOWtrT2paSWF2V1p1T01zb3QyM0hTTzk3cUhkQ1Rlb29yOGVrQ2UzMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126028),
('ulpERShJNmQik4RtQBaHlA17w4SSBFGjTKDvZGGM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGlYZHlVaHdOS29JY0MzYjYzTElUYVJnVWVxSmJ0SnVRblNmMHkxMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125992),
('UMxael6BYzpddcslwSW21lKMVMv0tesa84XTYyA0', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUU1S3ZGSkYzTHNHUTJDS3lLTEJZTW5oN2FnNFo5RzVmM1RXYTdQaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126381),
('UnpCdfdy98m1nTdZGeE3FcitRlT6N6LItIjO5IOQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY1Z5UHQ2UFlmY3R4a3VSMnAzV2tpQ0lGR0JwSkczQ1lZSG1mU2xmeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126299),
('uNuNkyGMQrVQnJ8xWtkme4GB16QUfPe1HXVLL2n7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidXZwSExzcHY3UjhLOEdtMENzR3NSQzJESjl4ZFJ3QXVDdWh5YTN4MSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125966),
('Uo3AnWh4D99JuR9rQNmwkOudcLL6HZnbUTVuNpeF', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaFFaSThrWVZieVNSQUtLQlBsU0xaNXJSU2g3Zm1WZTF6T0xnakJSZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126699),
('UoDFsxavHtrPIPNPeXLsSHttLVeqyKDiZzlhoBbb', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidlV6d2RZdW4zUGFDaXE1Q0c5QXlFN0ZnZExUZG1ZNGxXa2VqcjhvciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126188),
('uOUFZSPl98zXTAHkoYaOojmOzo6NT2SM89WbumO8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNnpyTzlnR0ZYWlJjdGg0c3I5b09LaWhyRmdvWTNvVHBSNXhQbWpTOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126412),
('uPLm5sZZrAA7zOXtx1yuzUVIhZW1yUpUjXlm4hzW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoield1TDRxSFh6eVZqdGpQYTBCTUppeXA0UlpVM0hOQWw3SWU0bDRTdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126207),
('uqcr81Fp8laXAvqq281EF6X1jhDooLmHl9QhgYYb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSjVPYXNLNVd1OFVWUmdsZTNYblFRT0VZYmZzUktxTWxnbldCSmxOZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126069),
('uQzfZLDtTpHdOojDUiEkng6kbNKK3Ul3NFziSzqa', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYXB2RkdrVmNMUGFndE1lTW1nQ2I1Z1VoUFRlbHozcDRtNGVTVmdKRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126576),
('uSKIwpFgoOPEnuzSHUMJxTXi3iRhbLqM2Jwy0Uof', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMG9zU1lVSWdyUkNOaVZXWUphaW1ORzByUng2OUlBMUo3NUh0aHJnWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127583),
('uSnvz6Z2fGtbkRR4BcRYZdUNDsmzs0MLTJLXcTfO', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTFd3eHJJTFRicExvYnZYTm53RUp6VDFpQVZFQ2lwZTZYNlMyZlFRRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127431),
('USt06JRXBxURs5Pnz2swJHExuKNIVTkZizYuyzaW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNEFTbXpQN05qSWdvbkJHSUFHZFNPYjAyQWc0azU0bUtxd2h0WjV2TyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125954),
('uSTO2alCsVIcIzuAhbB5oTNJH3voHixN0cq7IZ6V', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZThqaVp4NlZPdUdMdXozVnlaNFBCSG9oZVhBQWphVlZNWVpMMzV3QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126156),
('utFtDtaXILLZHOftHWfTY52nhk494j01Lw5YCwUa', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiODBDdWtsT0RDT3N5Y3RpMWVRNFZsVEFIWUFzRDdwQ2lyUzM3bkU4ZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126440),
('utuFBJUg0UD7vFqIy0vLscY7K9R2Z60bUrSeXvPf', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZTNYMmdoNWhTazgxQkxzWFNSZ0ZIU3hrcUEwdVl0RGowRzQ1SnlCOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9wcm9maWxlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127373),
('UTuFMpLFTCSU0Sc6sy7YT4VaMPu9bQo5UCCq8Ok3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ01EdGhkc1pWT0JmSUd2bUg1ak5kNFprbWduelNjUHlpeHQ3SjdudCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126288),
('UUHA319kcYF6M6eJwlNbpafbHU5FE2I1vYVHmZJ7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMEhjb2h4Y2tBYWpIRWR6NlBzd1c1ZzdUdU84Q2w2MnZPMU9FME9sdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126115),
('uV3LZ5FIvUuc7tfZ2czpLA2Su7Yy5wLvhZdqhm3a', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidXg5bnBaMzJFekVZSk9Rd0tvTzYyY2xxTVJMY1h5WTU2SDcwWTBhNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126213),
('UW6niX9Zyg4ROrkbXnZ9Nf591Xprd2HY1OXr9ZF1', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoialNweUNmbTJiQVFpTzJkeWl5aFI3TWdqZnVTTWd4YjNVY2wyMk1rcSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126994),
('UwzlQ6kELQcZPIhn7Mz7k7mErfpcMFtdrmNi91Am', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTU53YW42NHlFNGU5MXJSMVBLc1FwTWNUUmFtdXlDVEdKaVQ1a2FpOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127488),
('uxcVnBns6zQUEjFlfPBHk7lfSQfeB46i5XPEJijH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS3VLYXhwZ2R0UHo4c1lUNWxaQ1RmMU1rR3BqbDBObGdZU241eVlUOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126170),
('uYpEgraLTyckYnkVIcGsjuBsxMlnlJGMUIFTviSN', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQXhCb3VMcTFYRzFDSmplTWduNENweXlqWGZLbmR2eGwyUWJlbnNTNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125938),
('uzbrZfscQuHvxXnSE44mXUl5BAro4V8CpF0Mt935', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGFjMkRUazFyTGV5ajdPaWFZenpRemFEb1RpaWJ3VTA4NUpqNXN4ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125978),
('UzFJMFldotGKo5mHHa1AQ3SzlF1ECGxVO0GJpN3a', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUDFqcUNoekJZdkhrbTVyRG5aSWE5c0xWQkcxYkhBamdreWNlTUtkOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126024),
('UzFLFwWWYHMZMjDiZxEepYwreMGDOL8dun8e5hQa', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVVdvRUNQV05lOVpTTFNjdWt4NXZvc0UyTDBiOENwRXhpMUpnZFAwQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126302),
('UZGlgQ1g29hEV8j5Q50sV86UWjo03SkFq72hhduD', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2VDUnd3Y2hnUWx3MlJneFl1alF0SnhrMGtQR3RxWlUzNkZOc3dFVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126648),
('uznuKMADHx6L6ifsEJ0uBr4oizF1LO6DcbIoM7Ca', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3haWnBmY3ZBOXVSTGRUM29ZTFhZWTlKYllKUkZSZXUxeTlNS0x2UyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126690),
('v1MowQH2KkD8nTDRSkjaMj6jVjy7AR3Psc77uDxH', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUQ1VEpoZHVPNlZOODRmR01jVUwxWFA2OG1tOTV3V05HaE50c3lhQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126117),
('v5PWBUBuTJiRPou5XwqgfWSuN8yNBCmEMx8IYrJX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHQ0aldIbUxhM3J0REtRR1RnN0NhZWZMOVFPUnpqaG1GVjlYZHRsbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125944),
('va0n5gqaaT8pOlWl6APwOz8Pbv4UedLbz1RD4Oq7', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHRyNW5tWDg3elp6eGZOakF5ZjZLQmpxbVJpM3dTTVpCTzJ4aTIzViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127563),
('vAfwPwg5hXoRbUjqLUH1CgYr3T3JmrBmxok2Oe48', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFBWZ293Tjk5SDlUQVFxV0FqWnNWSnlXRnM0QmNFN043dm8xSVk0YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126086),
('vahQLHxurELI8rd0ENvbjiGntroMQGAQM1OTIvIN', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWXp6QW5VdUhTU1JFS3pkNFR0cHY3VkVuSFk0VjQyQmhiTGdCRVpzTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126169);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('vb3xS1EqKUZPL8FixXb6HY0tHLh4JxaPAS3cXtew', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjFQREdqNnVjQ3VHbHlpYTRScWtIUHR3QTVZOWFtWFRxNllPQmh5MSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126087),
('vD24oJkeE2ZCVJgYA72eCmoe74q85N0Iz0TZSyxU', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXRzTURkMjJKeFF3d0FFdDVJU0Jza2NvcWx0b3BieVh2eHg0N2VlYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125928),
('VdYfDRf85pCJofdjk6vbxZUW4RvSoujIuSSE1Z14', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZndadWhCMHJmWTZNejE5T3BzUHF3eUdZa2xQdEVwS21EM1hhWndEVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127509),
('VISc784rknRNnERZslP1mu8ie7SIyulVeL9QYAKs', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkdBNk43QVZFemY2a2ZiSjh0ZEZnTUdLMVNJQUlZamlYcFVNMWszTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126128),
('Vj5oe3mWp3IaFC9O5JBlBWOL5R9VsfGUP6FaLMWn', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYnpEZnJsY0R3eVFidmd1bGxOVDJOZkZhdWhHbThJZllOWDRCUzZxbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126186),
('vKtfvigtZuEoQKK2TjZxj6ZhRwfYKqOdrU6n7bIx', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2ZxYUpZOWs4M1V4ZkEwM0NvYVVmN2k2ZUo3WXVGVjBTN2pJQ29UYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127403),
('vP8p81YiH1Ua6B9JM2ciNPlOssAcHUt5ErUX0D00', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVWVrdTk2eHV6WmRLallveXI2YnVVdTV5NThUMkJNRTl6T3BWYTRrTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126164),
('vpaQqBqRLTxVFUNitevayl3c3GVWdtLY3UGI7dLm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0FPQWtobGVwbzJEdnpab2dHR0EzR2l2S1d2NnhkN1p2OVRQS2FmVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126100),
('VpavgJVBXOhoO8ViIajd5qzLvFnXIV2KfU13KUa2', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGdISkFGcEJRTmRiVEtYaGE4QVpFa2lYbnI0dGVLSE90UU50UWthaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126051),
('VpPDJd6IIY6NiIErNDGnlJrggzvhz6VYPl1M45de', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGxwUlNFUW9GUnlxUWJkVUN1SWNJTXZ6UGQ1UFNBVWtyb3BIU1R4VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126489),
('vs3d6Zf1DBWbuKV16PrjAeNtCsIYm0PH4dGicnlV', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0RSS1RHY21iVmZTeURFSWtodVNublUyZ3VMTnd3YUtSejg4dVFFeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126677),
('vtE2vzUIYiGveMEvUi4MW5lTqwHTVDte8G2TisyT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaVhsMFNhcHNYR3JiNFByRFUxV0FXV2swWld5N0dzQ0VzeWtEV0x1QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126148),
('vThu5pnmczVJf0VvINiOSW0HodSUhbBu2cZOkES0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSndwVW83V0dmTzlVMVBxWHB5c2xSZlZieVpzZFJvNGVPY3Nvc0xIVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdGVuYW50L2ZpbmFuY2UvY29tbWlzc2lvbnMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127543),
('vtLom1HeyvWzrJTxNxamThi8Wd9xIeskQ5oBoZHQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVJYbmlYSzh5b0VzOHZWMEg2aG9oeEtRcEY5ZzFLM1JXd3Zxd21XayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126713),
('vtqnepxVlfuqjZRRYcXdkxIPbFNvO7BjGUwvjK7F', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTDQ2Q2c3S1BXamNMMTBYWHpWcUVPQTBZd0t4ZE9zQlEzNWZXZEk1NCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126600),
('vtROlOw69zllNYYG5Ci7rwjDzDtH7h7yzaaNDak1', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkpweHdXbWt6ZktGU1FtUHN3c0p2OEJ4bUVFc05hRm9BMGxwRTdvNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRkcmVzc2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127051),
('Vu8utbTNujUoGdeRmbL4iUZenbWqGkhFRvgaJufm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib29xT1JLZ1F5VXA2S3plWThMVjFKSHpyOUd6SFRGQVJya0FaRFZRQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126276),
('vvZCxSeRwIbtRxZCYw2qdx7fCpvLiZNM44T681ui', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVkR5SHQzcTA2M2k5UmhxTU5Gd2RSSHBZN0RqRElLM1k2TUFVM2xuVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126065),
('Vw16TIFqRxkDvYXbKhONHJN6m0ZEwLeWNQgurN1A', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSU1KUUZNNXVUVkpHUEo2alNJTU4yRExUblZ6VXUwWEdkSHhDVFFaWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126728),
('VWB0T8080kvNPrJJvSH1hbfiLBQalYSZGebZ6dHt', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYm9IQXhwbFEwVFFmWkdEckV2c2tKd0d1RExNdnkzMVVMMllXR21nMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127117),
('vwiAOB6cZ9KFS1D3u7oQoFLzgCcRhARiVcybGv4o', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNVVSVWhlc3hhTWF4WGtmY0lOMWJsNmVIZHZZVTVaNW9jY2pXTnBmRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127359),
('VxMM8U9PouYuYgRUdiwfne8sdoB1NQiQRoxRDURo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSTRkOHdRZGY2aHQwb0FqN29kWGZYSTI1Q2hvbnZ0cXZyZHE2Mm5ZVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126322),
('VYWlx4ZcgDxeTEyqdsZr3q7Vw05XPEMJ2oghVnyv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRmNMam9GU2N0Z3d4dndvTzhkUUFMOHNtRXpyWU8zQmp5M1paWURSUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125975),
('W0hjQ0TvBPXI5FiLAUzcTyuS52qnhb1ushLTYmFb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTkN4d1JWTXNNVXlnWnNSWDdoZHNKZVJ5Um51OXFqd1FpQ0hhNEZ1aSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126212),
('w4go5HDsR5tXWXq9iot4AfVwF66XL1BIFsCfdjz1', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGlXczZlVnoxRWFWQm5JemVzb1RFVzMzWWRpUVlrTFlMZTBXeXlScCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126014),
('W7hUCIDfkdIZzxYe8IQ775djx7y3qk8vsSdwdJMQ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoickxueVhNdGQwZnRpY0wwd01DRktVdUVUS2Q5TWtIT3ZwSm45bGZRYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125978),
('W7XsG9E31TIbMG41BhlvInPBcYAW76rgv4xV2bi5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2lCZ1ZwbEZlbm5yazYxMnJPU0M0Tk5EaktqNzdGRmJTWHA0ZFNKbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126312),
('w91FNwepSW0orid0K68p1qcbBEGJv9PhOwJdBdNO', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTDJzUUQ3Z2tGUFdDcmNhNEJKODZtdURsRXA4V2R0OHNwNHVBZWNyRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126024),
('w9P7w8lcce65iXnEej0potkltpiUeWTwySzSwV19', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT2hhamx0eEM4RkE5QmtDRGw0Njd5aWJBU0ZUNzBnNkJqU3dGemtUZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126228),
('wCIEUfNoFK1rBPXXLs5sbb5MC6M7UunLoRWbgwgI', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1RKckhlNHhmUGNqclpGY1FlWjlocHc2N0JPeGsxWWN3cGN5MURUMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125878),
('WdkaHaZWtFBuaTcyy0k3nNyCW85kHtkJPxtfzudd', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaFZJd01TMk1iQmVkcldDUk45TnJQV0FkN3VOZDRBMnppTUFyckd5WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126000),
('WdTZKLS6SYWaO0HidOn372zlfaordfWrdhSR5pBI', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUZNNEllMlJPUHhtcW5lM1dRUHdtbG43cDZGbkMwSHhvcVpTbkNaVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126937),
('wDxtroheeKQKAVr40z2Zb0bykGI3Npp7EHt8m9aB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibm4xTkNFQ0VZMW12aUpya0ltbFF4RThFTVFjQVhhU1BHNWFCTTZvWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125985),
('wFwlzpOjCVhobLKwf4TYhhvc8QthLRMAXr56aT9u', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidFl3ckhIYldlWXRPRUVCcFJ5bVZWd1oyMWFDamZVc2l0eDdNZDZYeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126150),
('whhVRAx760N7qoZCddNqr3Al1UWNOLk9qzZTqXbT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXJwMUMwNkgzcGU3SlBSRzU5em5KcFZPeUxjSEppWVdYVlppN216MSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126284),
('Wib1SjzdMXaMPNgsHWEscWQYCthNTyLlH3ikKwfQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidE51cUdYcU5FMkZPSkFRZDE0UkpQVlI5ajM2Wm1qTkVTTHVBeU1YVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126161),
('WljygjlLreijIL42izClC8u2pYkqm2hxQFv4QIbl', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYzlyRGRSN2MzbTJmUGo5SjJiRU1tMW1SV0VGSmdYNnJuOWprZzIyTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126198),
('wnJ6wCBAt2oh2uDhjdPCHMZB1wQheIy9WsiTTrwl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFE0V1dLS3QydGlYUmM5STdRZWhTMmRPZ1lkYVkyUFF6UnZmZnRlcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126109),
('WnxF7Ot5brDTKvudI6ctIJShz4kIBUxYmGDtxS0J', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZldXTkp4elhWQ21RRmdNVXF3VEVzdjYxZDh4YjFoczY1cFEwS29WSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Nzk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9hcHBvaW50bWVudHM/cGFnZT0xJnBlcl9wYWdlPTE1JnR5cGU9dXBjb21pbmciO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126974),
('WOQiGE04DWqkSVJ3kdUrYuaP37kjiKjuHt9Xcez4', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFdUWDZtMXgwc3JYOWJYSUJJOHBPZHozWGFFWkZHSmx3YzVkcjFKZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126168),
('WPP6sl5VBFWG4joDdLOxctmrONsiO2JtgA7beivs', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3RibXhnWExpazRMbDJCRmh6QmtNblNwS1FMWVVndE13N29PTklxTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126018),
('wSsPfHJ5zEJW8nDRfsRaMCZ4F84tMPQqoYne4MRr', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3hhUU52eU1YNmFEdjhvOVpZWEZHam5ERVo4eU1ScFZPRGZlOGdQMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126965),
('wTRG7n1vfSzxCrbeBxF1FEIlRGTOys7FGcvZ1etR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTEt6WjVJNUxCcDVoVzdOSHpJSHFtTU1VZ2hCUEpjZWEyMjJDeG5yYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127553),
('wtZhdKXhabNSrMmoXA08UICHLcU5FIgleKIPsDhu', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidmtCc1g0S3VBT0xPbFg0TVNNZ2pmNXo5UjRPRlhEQ0hsVzMzVTdpNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125987),
('WvDVtrEVhihiQdqnSGmSUwYDzgJvs9qMQVNrEqp3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3VpaEh4d09sUVg3UzhwOEc4dnRab0R3SmRkWHVJTGRHeFRmZzZkTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126340),
('wVfWNSlFzTCWev7j3TWdCZfASOMdVuKrucgAdlxO', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGVTamRlT092REhrVnlmYVBNUGNPVkZMNGp6d1ZPbXhCNTNTQjR0biI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127358),
('wVT62xTxH128qyvMCzZ8wPWDhyMuBQJDJHkCU8dr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZlF0V0t3N2owSWJZUzdhM0xmWkFaY0NRejBieklmQmdKeEE2T3hBMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126079),
('WVUZEVasiuAe158g8oJUYpq5SVZ8qxLRA2qDUxmp', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZnNLQlNUOGlDNFhJVm0yY0dsZ0trMVplVUlFRXlsbzZGRG5WMkgxTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127027),
('wWQl3q4mk8RlWIOTW6EoGRNYyrRu5jdoLOaDCE2f', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMlU2S1FWSUJFWXBnZzZpQzV4RnZUN2ZLMVZ0dVd4NWJ2RGhFRGtXdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125946),
('WwRawH1JL5pAm24ss1w3zF2rFYJiDSuDYm3hgK3W', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidkppWTdZd2xrV0F5S0pHckEyS0d1eXlQTGI4SngxR3pJM1BhYm1sYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126163),
('wzPD4hKY4tF24R6C4vyUD3QhrJmcRZvVqB7vlQFe', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmlWa1FFT2lKc2duUjh5b2haMGJPVHN1cWpING5ZNW9aSlRuZldRbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126984),
('X0DI2moSR5LweowVrliVnR0soM2KR8Km31wJpsrG', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXhsejlNanRHcFdZUkFpelR0Zk5wWUJhQTRrWEdTNDljUUtSZ2ZGQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125970),
('x0yoOTVbbyHxUICsZo4qeeWWPOspDT5Ti2nBCPyP', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2ZjNUcyWDFyQzVpaDNEQjNraTV2RE53SWpzTVNCeDQyZVU3U0h6NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127001),
('x1vBs0lByTBb1STQmaL7PXWJhZg9gaSeC6T8TDgF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3lKcGQ5ZnFsUE8ycGZtWEYzZ0EwdkxoemcxM1ZEZXRSYzFZR2M5cyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126294),
('x2KzEFzgMckjFEvd045peBxQaMD9Wpehg0Wp3aAc', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWVljNGMwSk1uejNvTnF3dUVhZzJTbmp3MndNNEpPSkRTaHVsQjVscSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127223),
('X3MpYF0Vz9BkXqtaX2rwxriDpyfrpDxd1d3DlliR', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ2RjaHdxOGp3NUhaOW82Z1RaaTdieVVUbnIxd3Zra3NIQmVKdTdrSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127223),
('X4gpjkU4xbdx6mfi4kT0hLJQ0ZVLRh6e2x6FDbdK', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOEtoZmRvQ0VicGNzSDV0U1pTWlAwYlRoektBejBxTHVQdWVkQ09EbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126180),
('x73Tzxh6Wcvo4Qou0tSD2byrhunXBb7eD6qlrmlJ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSjY3aTk4TmsxMkUxQlhSTEJvblJ0SkJPaGRndHpxSmI4d2tMSThCcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125886),
('x8tl0ImqTSEESPhzVBLKYoMax5Bg4xrr0wc1yiVb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmVJb2M1VjhhQWpTcHBuWHBxUG15WW1nN2lkNkxQODNSV01ialhxSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125864),
('X9esMBJdobNXYz5bu1O230b1hS2RRoVcfeBW8ps2', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiandlU1dRZzNyMnI2Nll4Y2Y2amhMbkxEc1FqZGJoeGY4N0dhV1VjcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126879),
('X9PltSaSdbQc3nnNDRVrQUnZHYvOY72um96CLU8C', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmtqNFNCdFBWN0dJbXhTQ1RGY21KUklGdGVQckZ4bG9ZMzJweGFNUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126459),
('xaPSo9CfG4w2QA64xGmr5DS0jJYemx8DE4ldLY1m', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUpaSG15bmFtTFI5MDc4amRNc0Zoek5LZExJUHlkcW85c1dvM3c2ZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126663),
('XAUiZg3rjow1JzxFVkb7UCR9gxKJYkZOic5Esnkx', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUlUS2k0QTliMHh0dUJ0bkE5ZUREbWZiWEo0aTZ2ek5oS0VCWFE0WSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126208),
('Xb8LaNzk6uQLft8myhxGsL8M7a5iW8PK0vYn0YdT', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRWVWeUFQdE82MXF2MHd2bUlGV0t6SFJkMDBrOVFDS1B6eVdyVlI5NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126280),
('XBZz5iRrRGGyZpUy8ZWwFPOYxfeUQq76jXNYWygj', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid1ZzMjR2Rm04SW9TeGtIQlJMV1ZQR0UwR3JKRU9BdnFrV3Z2TUUySyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125977),
('Xc4kmd5NEcadbJmJMut4hQwO77KyMmNDKcwu9avG', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHBQUENncXhEaEU5bVlGVjFrblBoUkhObUdZTVk2clRXdFREZ0JPYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126093),
('xcnm7Uw84h4xCdzqN8pu0H6fPVLvEXcEuC3EjbXm', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmFjRHVPU3dmZVpJc3g2YW5zOElidlM5WlJBbGdlSEF5aUNOVnhrRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126477),
('xeM223AUlNz0IDRGbqPxgP28m3fM7D2bkmLNSrek', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHJuWnNjRVJXOFR3aFhoeGl1eDg0WFd6MXY5Mko2OGVtbVVNRXBpaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126171),
('xewhaRSpsta82rfDDQgdMcQieaS3Ks98LTO1FpLQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3NEbEI0ZXFReDNiRWY3enNMbVpQaTh5VjBFalVEdGVSb2ZDRGtCYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126134),
('XFKlvd8Hb179cmgjhXMC0n4oqNz8iVj6qekWv5kk', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiQnVVQ0pUMWE1dFRGQTUxWWFoUWY0NGZQY1g5SE1WV1VZQjZlcXdJMiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127248),
('XGcxbFP31EE2q0wDYHPUeeG93N6D4cwiTRRNwVG1', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidkRZanJxdXRFV2lsc3l3Z1A5dXdJblVuUWN3aVROdWJEanBMWVl6eCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126108),
('XhAmKsTqbm7zmQwEZzkY3hi4SZVD8m8paBZHXkno', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkd2NTd6U0t4RmU5QnBvR0pDM3YyUW5wMldIVjE4clppcmZnbUcyTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125936),
('Xi9GrS7wexARtWBu6zxH0Vt4JfFvevMFe2wx6r7V', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicFVMVFVvbjZhWGZpMW03RTdWUVFWblBxUG5qR2xjNmlOQzR6TExFayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126173),
('XihaHSubHHm21PGrw9g8qPXfnJkTVllVjBlBtK3j', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3BqS3hxTW9BTW51dHlFYzIydE5mUnl5UUJpMjdZVEs0VG5rSnVwQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127522),
('XihfC2yYTJ9kq2ryfbaC66viTX20QmJnk4bSAMDb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0pJSW5DQlpBa3lSWFNlWGZoeG16NXd3dERWR0x3MURFZGdURTJKdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126080),
('xIV3rIyEfwpHytqMPOGDpzgcaJVd6awxgbfc9Ih1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSjdVTnZ3d3VjWlBNcGVUYTlVdkdUTGxSeERndldOMEw4SjU5cFdaOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126140),
('xKZfQVrvQgVzyM0CGW5jsjLHSEe7F8fvG2xMPjLf', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiR2VoOEtyN3JURkRoMlV2Z0JoSmM0Nlk1NFdyWUNuaFFRcmtEWTFEVSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126139),
('xPC0E4ijbum0euLHjZuYt5DtpwYzFp7m1vk7D6Tx', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQndJemg1TVVhSk5YM2hHTERYRVZGVXhnV1FjanpreVh0bTM4WUpxdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127587),
('XPoo0qSXQ51KPnD0qnwlfN25VdYXiwp1eFJ50fOy', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVVlFYjJTRGhXbGZyOThYbXppUDBsYkdTbGRPQmZpRHE3R2pTZ1RCOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvOC9yZXZpZXdzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126987),
('XpTkKCiLPaqPqt6tHbm80JnldUitSXn3CIAwrPGv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2VnY2xnZU5zUXY0ektMRWQ5UTNwdHNCQ2wyZXpIVHRmOTFKdXhLcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126310),
('xqfFiPhEzrGBeSRYIYOpDCNf9X1TCtC5XeVvtn06', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZThHdzRHVDh2YUtIakY2WFlWWkVVdVZGRHpmblc5MElCbzlLZXdkdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126432),
('XquCBgQM8zTbLiuvX5ZVPtKaMPglzmNmu04Xm5Op', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidjREWnBNeUZERmVxV3JLdGlMb2ZFbHpBaGh4OEtXc0xqSjJhZXVtayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126012),
('xQXpnSMPBhVHcHyZwlk7XJ5TD1uDGsxtQkFm2WvQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZlBDajViMUVNaVY0Z1NrekNKYmpyUE9rS1h2TnNaR1NwOFFyaEtFdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126323),
('xs7XKUrWu5CSpt4cxI0tSYrnntZh53ve8Q0jJvP6', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibEdFWVVjd0FIbFUyRGtMUHVvQzBQNFR6Rm5tZXpQVlZQbXR3ZzZ2YSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125967),
('xSbXHw84aXN91hhg6ieyMHkTuMqRK6ivyJR2Qsod', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjlJZ0FuZmV6ODhJNW1ZZHFKUTNIeFVheG5Sc1dJdG9EbHJ1dGZOeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126088),
('xTdeRBzs5iT0sSrd90Ta34N30YvknO0DQQ2DrplD', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUzRTOUlBQmdxTzlETUNFbkRQOHZQZEN6a3BoM2NCNWcxeHdHQU1kZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126672),
('xvIjAJ1vaIiMortOtM5eyszAggCur0AfS4L7oa6b', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTnBGU2tDTnZUQVhxcFJVdm9ORHE2a3NEWEhhaHVXc1Q3c0FjWnJTQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126046),
('xxlHNHyTJP2tsyOkA8TIOPMyY2BHK3I3ObOjfhs3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM1lzVUhjNDJOalRRU1VVSHp2UUhPMnpDS24xNTJObXR3MFAxRndIaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126263),
('XZAo5C9RsXTs4KGEXFAjh7aPrEP21ELRdWvAAyj7', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXZDQUlsOUJnQjRPQ0c4ZUg2SENPd1RMVDlWZHhkQUdUdXhwU2o0WSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126017),
('y0AH9pkUO7oxPGq1QHL2mcXRTdpYNROBG1deGXUu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia3ZkdUZYYWZEMm5vZ3BHRThmenFFcERDUFVTcjE4c1JVRmx6TFBUaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127179),
('Y2iqlFW8D8asO4J2eTSfYdSwQIUwQddiFzHmTMxM', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiblA0OUd4Q2xHT1NsczBYaUIzOXV2dWN3c01lQXByZWZCWlV1TTViUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126339),
('Y3AEugoKjn6SE7z3lZRSHcOxDZGDww0LesgSgYqA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ1VxSm15TWFsbkhHeFJFTW1yUTM5TEZWQU1GMk42dnZnZXc5U1pPMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125972),
('y4x24V1LICmqspreV5V73MKy6ALTlxmZ6jAIIFlQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSko1ZDBvNVJDZDA5YklRTkZVZWRwVkNBUXI3RERxZXJSbzg3RHEwbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126290),
('Y6C8w0lnucReAAPWmDDct3AoBXG1hEP5uMPIpR8W', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQTMyd1hIZkVuZU4zOTAzTExnRlVWV2JHQWxneUF0Mkg0NEg3S1h2QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127613),
('Y6IRTMS5bRBVoEsLcaimuAdroR3lpNzqcXVexMHt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU05FZjRmdGdJaXB3b09TaEVHT2tEeVNhTGk5eU1FVGxieGZ2N1hhcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125949),
('y6S11tNJYVzj9i4kxig2fS3T6L42mKvZSS26JC6R', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjlGODgxOExBSjFvNTgzeEtlSFZJN2JtTzZFMm1Kb0I5VE94WFI3ZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126247),
('Y8sOYBwjDSEOW7NZI4sfH1z9ihNR0ahj9f0Uab5r', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZnpBYnIzRUZ3eVNtOUNnWkVqVHZWRThvUjNXRzR2VWZTYldWYzlaVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126405),
('yc2ImTtccwFUK5FXrFyaEtpobzFss15BGYlKqini', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnVvMTM5ZGJ3VjRKQ3BjY21Fcmo0M1dnTHAyTGloM1hMdjllTzBXNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127492),
('Yc7eFm0tgCWhw2DXKeSXv3sHIe3S1QOStebkOwY7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHdWZGt5S2Jwd1Vmc2JwSWFpeTByUnhVaUtGRWRVRGdYT2FhMXdOSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126063),
('YceLFApYMrTklvkPlRWF1z58qxSJmYE4qk3V66Nk', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUFoZEpIYURmTjZCRmFMVXk3QVZYcDJBWTZSY2ZRaFc3cTVpelBHayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126123),
('yDNaKLvWGLASU8MXt9cFutj8SMNK7yRH4OrDkgnM', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3ZucW1jTEZGNm5uZHNxYWQ1bU91SWlLVHk1Z0s1TnRzd2dBNk5JbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126038);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('YeLQ3NEGcyR9TWbWjum0IhgYLk7clvxwW7uDc5Ss', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWWZaQ2dEOEdnTW12NWtIMFVFYjZPQnF0Z3k0dVdjOHNadUY5MjRRRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126474),
('yf0AGSMHyWtOj1sLS0y8ENss9AD1nZxL6BjAmbAh', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmlMbG1TTmFFbncwVHlvWUFvcG54U1NBcjhLZ3BSNTJGb1ZZbHF3QSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127218),
('YFFkpY5S95MkICpqWngwDGVh5Q27XZANX1rMlu7I', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRnRkWTJtcUZwendvS0k4OWpYamRac1IyWEt0eGxKclFwbG1IUFl5aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126647),
('yI3nvQ1WPOPooV1nh7WRAoqCGkUPvtPJQPAN8Wpr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV2J5Zko0Mlk2TmEwd1pndHZQTVE5RXVKYTNCMTQ4NHpMd2h3RmlRUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125951),
('ykMCERAi7muUid61gzS49vPiA8RVWkgd4cbXchU6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUFYM2FZTnBOYU16ZzFsZTNxd1R3WVRFSDdTbjh6bjRkZDZOWjNpUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125959),
('YKnaRtpd4Aa68ic501gc1FZwruMZhI85c45T43JX', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMFA0bjh3MFlhQ3ljWUlRc3BROUh3amFCanFKY1NUNGx0T2xhUkZXTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126667),
('YleYZ7ShbE92MQQVveGoLjMyWFGQEEr9RQT61ve5', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGpnVkZOdEg3TThZOXR1eGF0RVJMRHE4OTZGbDRvWnh0elRQTGl5UyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126147),
('YlxpHGsUOQ2T54CmRWRHMNi73okg5lg7cxZFi9U3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNzFJTE9UR2hUMFFoT2FBSXJiS2tIYzd6OHE0VEdjbkxxN2M2bUVGSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126110),
('YMoyJH2DEekFp1cPtb0eFSCx03tzlyZNuv5Ghzjr', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWFlMNjhHekhLbU10Zk5xSFRGWVpNWTJyVHhGRVpWaW1FMFEyRzdncCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125858),
('Ymxz6UdjRKebIbBm8hxAcW3g2PYVctiRNpwJ9uvf', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMlVRM3d1eHRTemd4S2ZmUHRldjZJRXVhQ3ZFa2p3dld6amdWZEZGcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126432),
('yOnJrrgkzlvmt4gY2DnXHhNR7dzbRQKw86Tk2SO5', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoidk5neG8xdXNEeUFQQTZFWWRGbkhtcWpIN2dFWWdvWU1kWnVZbXd6dCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790125945),
('yoT0XXNtuk4AYPs0VPBSpy8AONgYZIhyVv0iMoOp', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUkRYdmd1REIwS2ZKaVdlSll0WUNuWG9HVGprR21pRFRXMTQ4ZlRrWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126594),
('Yp60NpRxjmlxBRAY8qXZ0dbfUs3zyDijWagXlwUV', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWDkyWmN5MUZlQzFDQkJPcnBoSXNoNG5wUk5UeWh6NVpqY0JaU2ZTMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127402),
('yPqkGRbq1ZcoCNoNdgt8XHjgaqdkRUv80B1pG2LB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia25pUG1XS1JtZFVPek1PZ0Z6TWlWWTVGeHdrUThEaHIwY25rY0t3RCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126304),
('YPYMGta7RcyjERIjyXK0fVwPx8mIQBfH4E0UgFFM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibktwczhzTVgwSGlyVUtEZDg5ZG41ZVU3ajVLOHpIdDYzQkE4T09obyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126269),
('YQtTKnv5UBy4XSZ35PAX6magbJzwC4RyLxUOzac1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHU4U0tWa2ZOM2loV0hZN3l2cUpJa0pLdURHVGFybzd6MEk3VkhrWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126019),
('YrPWKBaVKBCzWqQNxcvjCivDrCpsNXlH0leMDQpM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVVBEc3RPeWRrS0tYbWV1T1poMEh3MVl0Z3c5OE9mRDlJM1ZzcGszQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126262),
('YsIStGTleliuqbUdOozU9KnR2Rjd2lOqasu6Vvll', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaVExanU5Q0Y4dFBMQXowOHNHVmdUMm9vWDNiSUpqbnhNS25Sa1E2SyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126181),
('ySJvdkgEA63y9UMgTLGkFCMliGe2CaVjRveV1Th7', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM25ma1lZZWRWQ2M5NnB3MTZUV3JldjJrdktzbXB0b0hoUjR3NFFKZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvMS9tZXNzYWdlcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127542),
('yT5piTFRUDRmINa60oxHuFyRBuEV6GgmEbLfepqx', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic2l5VlNPVm0zOHhqYnVHZXpWTkpGQm5QZGZmbTlMYUEwQnRsMmdmWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126186),
('yTAFT93o22DIrJpFqxdpYziQYbeVCehqVLQpGquC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2NKRU9RYkxWT0JoNVZaZjhNT2wwb0RiUWd6OXVvYVNsR0I4SzFneSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126140),
('YU7FzB03P9zjxwKmmKxGNLiuzKBv5HgyELepI9WC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFBoZFZNNXlXbVFvWWVFNm8yVldpWllJVGNSTkxrb0NzQmUyVlRKdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126712),
('YVPt1wfWK5U9YF4ZHev5EbLtqutRwbPB8T9ZdikK', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3RZd200d0RWTVQzYzlnWUZGd2VhTjAxM1ZUUlI2dGVhbGVTS0VGWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126397),
('YVsMaCFjGK1KcJUS1iOoopP8kXFW3LwKaS10ktpg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVjJZZFhDS0ZCemV3Q3BaRHkyWFNmcDN4akpXUjFPOUxTYml6RWlFUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126172),
('Yyu5R29uQ3tLGINtPHKDFv4gATho4WLygnnm0GRj', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMTBqNzlEaXpFMDZsRDYyNlNUdzZwMWJDQVRPNUI0RVZaRG9UT1RPQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125994),
('yyZjDNRVXZZ3Twt8vD8TRSLWwHmMiVOAd3vPafq1', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFg4eWg4VlYySzV0eVlaNzhwRVhxM0MwRUYydkphWTV4MXZrUjJhSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127394),
('z2rD8VskkA2Jh10xeMGiQVWqAgUBt6wfuigqpl1L', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN2ZHN29NZ3dENEUwNE8yZ3lvQzJBVjkzQ1RvYnliVnk2TUhpMHpBdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125922),
('Z3EIihdMl9sUDgvCINSP64aQwVGtTcgnKwHpUYv8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGJxeklKTVNRMGFGY1hyVnNwMVRXa3ZMRkY0azZsNFhYb3N0ZmRieCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126043),
('Z60rgXDHaFn74x1Xzfz3hOcpn5L3fGhIWZebMfOZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM1hCSzRkUXFEQWJpVlZDajhyU0pUbE9GcEU4dXJHVWhlV2dFeFlYRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127478),
('Z7O5guQsaA7rwzpMJSn8ZX80a0QHM2KTdEXZQewg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWZuVEtsbERsNXU5OGRUSHhVa0IxWnZ4ZU1jSTZCMDhIdTdEd240YSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126106),
('Z9rfyIKvJr0qgksa9U0gARkRfGSjSHMwJG74gI50', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0xUWXhZenJLUmRudlBPSW96OHN6a0ROQUg2R240U0JrSE5iUDEyVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127003),
('ZABQw46MMGAOe8aLbbNjlgzMvozwXGRkz9iEDjsw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiblVQS2VDMEo4NXlwWU03bmlLR0JIbnFkYTVvYTJ4ZVBqOWI4UWUzZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125916),
('zaZxzId26xXJZ6OhkTJ8IcdSkAZ1rnRiyA6Op3uP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic2RmcDAwR2dZWUwzS2IyOElNOHBCNUlUNWJlUW1TNXFiaHVHdEZybCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125962),
('ZDxzaql6VV9hFoshkK7pDTe1cFrjkFB7IQGm3sDE', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSndSQVM3SmZyZEF4UHdoRmJCdXljcXBSaFpqaERyZXR5NEdTbFhldCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127087),
('ZesAX3s64ZdztxkdqkLUnXFwPGCOsM5lx8rZzzXS', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVllIb1ZTQ2FGVU41bVdIdzJMeEl2bzJXRjhIbnZBd2JUUmRPS2NlSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127592),
('zFkkxrAxlqkZZTpqsKP6TLn2OyqQUCJG0rcWoo1A', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmdCc1lFaFNRV2Y4ODc2U0JqdkxzMXNwRVlOektkVXVlNVNBSDRibCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127188),
('ZftFHgPRLG5KL4GdvAYQXAIIsychDbRt9hIM5ZfG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWWhiRU01WEdCY1A1bjZzUXdZelM4Q1gydGlJN1k3WTVxR0x0a3FsbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790125911),
('zG719uP0Shv2XxPmGIimHxYPf9ByRVFLOLwAMm5t', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWGJCZzdEbllLckVJTlR1Y1dlWnI5TktSU0RqanBRN1FDUGRrNFVleCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126215),
('zHSEWNJ5A6vfp0uwIP400QIa6HwVJAuynQZtNRxU', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXVneW9HM2RFQWNZWnNBV3U1aExmUUtRVTRCaDVsUFlLT3lTRHNNeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790127002),
('ZjxMNj40fji5V4TeEQy0RWt6D7H947fDM2emD6lI', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUnVGRWtMQ3c2ODl4eEtOd2U1S0F6dXFhMmhnZjdNc2ZyVVNUeEdKaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126198),
('ZLB9CjfFhHLl5XdUERHhhEdjbEi18kV0DCYD8IrK', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib3NCOTdCdkJ2d0dNZHhuSXJ1a2lUTHpuU294YVVmektpZHAyNWEyMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126453),
('ZlW4JeuGwKDoL6wMRG67oYQWX0gOQTpkGQcmwTOK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSnNrMGRFWnVLTUtSUkJXY3ZMcG5wUTlYSHA5RlFkUHFSRERlYXNLciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126042),
('zmyLyqw0PpiyhAEAlJvq5hEYT0OyKm9XUDUqFjYQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYW11N3dTVnI4d2ZBVGF0bkxYRTVvM1hMWW1HWlpibnloMWUyVTNHNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126124),
('zMzw74W3QP9uiBPYNvGUlaJoVpzcwJ4AX0sUlrxw', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVlVpU1JsemZlV3ZHMnRHa1J3em9UYzlKYm8xemtxZWx6UVFMbWdPbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126547),
('znJ85nVwGmlPYKAgdO9OJpZaZBqpuAUucT8z7Q2C', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoicEJ5bXgzR2dibUxoVmpJOGNBN1hVVkFsVmxTalJra3A5MUZTWnRTVSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126006),
('ZOLCGTvg2EP8FvbN3on7DxBDSGWAPjQDIR0VqwNc', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRzJVamtZUGtvVDcwWGJzQmlPWTFuS2d6Tjc2Z2xKaG5WNFhRdHRkWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvZGlhZ25vc2lzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126668),
('ZoZncdr1zVLbKzI3UKdPOCjgu30bGnyTY6MFdx7f', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclVyV3ZCbFBJUVRiTmZtVWh5MHhGdWlJeG1ueEEzYWZjQkRZdkt3VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790127522),
('ZPOnanfp1minJQUFqRtJKZUyqBO5vXwcdtPXyAaR', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjZ6eG9KTFhsVUVocEJpbzRJSllWWHlKSHVWQlNHOTM0ZmZDS3lNaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790012556),
('zrh3RaSVsvkcm0mjIBLXUUOlWPtjyfPmbtw7HuFE', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicWp6R2NKRklsNGlsOVBURHFPMkk0N3g2MzAxVzc1bWczSTBiNnpVYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zLzEvbWVzc2FnZXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790126522),
('ZsFSIXBgcNwP5L1vRxLcOtVPRC5I4GYd0B1preXN', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic1lFUlg5dmJ5VXhvY1B2S0pocEJOdkx1YVNubnZyc2pKRUZHTWdIaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1790125863),
('ztehXZSQKgG0K5pL8uwRBwa9W7pHjpwQsjYEa8IX', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVRTVUZydmVwZ2U2M1c4UlNQSGhjWDk3OW96clNZdlIya0xUNVVWRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790127252),
('ZVP3pr63K8qgvpw2a7NYYVFhMuUEIzjK9MDqPWbg', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0Z0aERxTkFVbHo0QVFxQW43OXlBOTZCU1hTT2JaNkdvcEtJMjVhYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1790126706),
('zXjgj9cMQiKesDoTD6ytByyQGjJLb0hJdV0ancgD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWRoeWcwVGFEM2lzR0ZjUExpYnRyU3ZXdngyUTdDWDhIUEsyckZ5OSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126277),
('ZzMEhitSq04WzxuPav42Y8a35QnITFH20QHAGSHb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibTNCbVBlWFdUUDJ0NjdNMGJvYUhraXU0RTV6ODRjR3lYNDlxUUhKUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy8xL21lc3NhZ2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1790126271);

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
(1, NULL, 'Platform Admin', 'admin@dermaapp.com', '2026-09-09 06:46:27', '$2y$12$DzT/WoE/L6qujzUTlkUvV.PEIwhnniSq9UiaWW0UNxEM/iOj/27xy', 'platform_admin', 0, 1, 'approved', NULL, NULL, '09123456789', NULL, NULL, 'active', NULL, NULL, 0, 'none', '2026-09-10 13:29:30', NULL, '2026-09-09 06:46:27', '2026-09-10 13:29:30', NULL),
(2, 1, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', '2026-09-09 14:16:33', '$2y$12$Sbs4QRUihfjPoY3CtogRheeyuPsvvgrxKLxJzKnfqF3gWKXGBAIEG', 'owner', 1, 1, 'approved', NULL, NULL, '09179677648', NULL, NULL, 'active', NULL, NULL, 1, 'approved', '2026-09-21 17:04:50', NULL, '2026-09-09 06:47:01', '2026-09-21 17:04:50', NULL),
(3, NULL, 'Karen Angela Carullo', 'karencarullo00@gmail.com', '2026-09-09 16:49:10', '$2y$12$HMrZ6XpJ/Ygkz2UVsiRqAO.G6lgyvJOAHTJUSm4Oys6VCDgoSBoxK', 'patient', 1, 0, 'pending', NULL, NULL, '09913796477', '2005-04-28', 'female', 'active', NULL, NULL, 0, 'none', '2026-09-21 17:05:29', NULL, '2026-09-09 16:48:50', '2026-09-23 01:34:58', NULL),
(4, 2, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', NULL, '$2y$12$6H5KMveWrJ8sTwaoxvf1dOPGnZn6YMx7WNrYdGzJI7V5gp71wc4/W', 'owner', 1, 0, 'pending', NULL, NULL, '09695908385', NULL, NULL, 'active', NULL, NULL, 0, 'none', '2026-09-11 10:41:20', NULL, '2026-09-10 12:59:54', '2026-09-11 10:41:20', NULL),
(5, 2, 'Cristal Villanueva', 'dermaapp.staff@gmail.com', '2026-09-10 13:34:57', '$2y$12$y/js3nuZCo5qC3BslThwLuYQq8tvFMrRXiiyTGgDsbGrrtw.bAsp6', 'staff', 1, 1, 'approved', NULL, NULL, '09171234567', NULL, NULL, 'active', 2, 4, 0, 'none', '2026-09-21 16:46:34', NULL, '2026-09-10 13:34:57', '2026-09-21 16:46:34', NULL),
(6, NULL, 'Renee Louise Urbano', 'louiseurbano0@gmail.com', '2026-09-21 16:26:04', '$2y$12$M5zbuzJrZz5HukcEhCvzhupJJRCYTGpnnouD/DoUT8QFhhqtSZhRy', 'patient', 1, 0, 'pending', NULL, NULL, '09396759501', NULL, NULL, 'active', NULL, NULL, 0, 'none', '2026-09-21 16:49:15', NULL, '2026-09-21 16:25:09', '2026-09-21 16:49:15', NULL);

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=116;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `clinic_users`
--
ALTER TABLE `clinic_users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `dermatologist_profiles`
--
ALTER TABLE `dermatologist_profiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hr_work_schedule_days`
--
ALTER TABLE `hr_work_schedule_days`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `scm_purchase_orders`
--
ALTER TABLE `scm_purchase_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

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
