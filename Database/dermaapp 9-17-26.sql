-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Sep 14, 2026 at 05:00 PM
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
(98, 2, 4, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', 'updated', 'hr_employee', 'App\\Models\\HrEmployee', 2, 'HrEmployee #2', '{\"position_id\":24,\"date_hired\":\"2026-09-08T16:00:00.000000Z\",\"updated_at\":\"2026-09-10T13:53:37.000000Z\"}', '{\"position_id\":33,\"date_hired\":\"2026-09-07T16:00:00.000000Z\",\"updated_at\":\"2026-09-10T13:56:53.000000Z\"}', 'HrEmployee #2 was updated', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'PUT', 'http://127.0.0.1:8000/api/hr/employees/2', NULL, '2026-09-10 13:56:53', '2026-09-10 13:56:53');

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
('dermaappspatie.permission.cache', 'a:3:{s:5:\"alias\";a:7:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";s:1:\"j\";s:9:\"tenant_id\";s:1:\"k\";s:14:\"is_system_role\";s:1:\"l\";s:11:\"description\";}s:11:\"permissions\";a:133:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:10:\"view_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:12:\"manage_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:13:\"suspend_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:22:\"approve_dermatologists\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:19:\"view_system_reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:22:\"manage_system_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:11:\"view_clinic\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:13:\"manage_clinic\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:8;a:4:{s:1:\"a\";i:9;s:1:\"b\";s:19:\"manage_clinic_staff\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:22:\"manage_clinic_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:16:\"view_all_clinics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:19:\"create_consultation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:22:\"view_own_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:27:\"view_assigned_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:22:\"view_all_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:27:\"view_consultation_analytics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:16;a:4:{s:1:\"a\";i:17;s:1:\"b\";s:20:\"conduct_consultation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:18:\"close_consultation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:16:\"create_diagnosis\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:14:\"view_diagnosis\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:6;}}i:20;a:4:{s:1:\"a\";i:21;s:1:\"b\";s:21:\"create_treatment_plan\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:21;a:4:{s:1:\"a\";i:22;s:1:\"b\";s:19:\"view_treatment_plan\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:6;}}i:22;a:4:{s:1:\"a\";i:23;s:1:\"b\";s:7:\"use_dss\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:23;a:4:{s:1:\"a\";i:24;s:1:\"b\";s:15:\"manage_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:24;a:4:{s:1:\"a\";i:25;s:1:\"b\";s:13:\"view_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;}}i:25;a:4:{s:1:\"a\";i:26;s:1:\"b\";s:15:\"browse_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:26;a:4:{s:1:\"a\";i:27;s:1:\"b\";s:15:\"manage_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:27;a:4:{s:1:\"a\";i:28;s:1:\"b\";s:13:\"view_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;}}i:28;a:4:{s:1:\"a\";i:29;s:1:\"b\";s:15:\"browse_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:29;a:4:{s:1:\"a\";i:30;s:1:\"b\";s:12:\"book_service\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:30;a:4:{s:1:\"a\";i:31;s:1:\"b\";s:19:\"manage_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;i:4;i:8;}}i:31;a:4:{s:1:\"a\";i:32;s:1:\"b\";s:24:\"view_clinic_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;i:4;i:8;}}i:32;a:4:{s:1:\"a\";i:33;s:1:\"b\";s:21:\"view_own_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:33;a:4:{s:1:\"a\";i:34;s:1:\"b\";s:16:\"book_appointment\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:34;a:4:{s:1:\"a\";i:35;s:1:\"b\";s:13:\"manage_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:35;a:4:{s:1:\"a\";i:36;s:1:\"b\";s:18:\"view_clinic_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:36;a:4:{s:1:\"a\";i:37;s:1:\"b\";s:15:\"view_own_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:37;a:4:{s:1:\"a\";i:38;s:1:\"b\";s:16:\"process_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;i:4;i:9;}}i:38;a:4:{s:1:\"a\";i:39;s:1:\"b\";s:20:\"confirm_cash_payment\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;i:4;i:8;i:5;i:9;}}i:39;a:4:{s:1:\"a\";i:40;s:1:\"b\";s:20:\"view_clinic_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;i:4;i:8;i:5;i:9;}}i:40;a:4:{s:1:\"a\";i:41;s:1:\"b\";s:17:\"view_own_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:41;a:4:{s:1:\"a\";i:42;s:1:\"b\";s:12:\"make_payment\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:42;a:4:{s:1:\"a\";i:43;s:1:\"b\";s:17:\"view_all_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:43;a:4:{s:1:\"a\";i:44;s:1:\"b\";s:19:\"manage_own_schedule\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:44;a:4:{s:1:\"a\";i:45;s:1:\"b\";s:23:\"manage_service_schedule\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:45;a:4:{s:1:\"a\";i:46;s:1:\"b\";s:17:\"send_chat_message\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:6;i:5;i:7;i:6;i:8;}}i:46;a:4:{s:1:\"a\";i:47;s:1:\"b\";s:19:\"send_recommendation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:4;i:2;i:7;i:3;i:8;}}i:47;a:4:{s:1:\"a\";i:48;s:1:\"b\";s:19:\"view_clinic_reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:48;a:4:{s:1:\"a\";i:49;s:1:\"b\";s:15:\"view_audit_logs\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:49;a:4:{s:1:\"a\";i:50;s:1:\"b\";s:24:\"view_own_medical_records\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:50;a:4:{s:1:\"a\";i:51;s:1:\"b\";s:28:\"view_patient_medical_records\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:4;i:2;i:7;i:3;i:8;}}i:51;a:4:{s:1:\"a\";i:52;s:1:\"b\";s:18:\"manage_own_profile\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:52;a:4:{s:1:\"a\";i:53;s:1:\"b\";s:13:\"submit_review\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:53;a:4:{s:1:\"a\";i:54;s:1:\"b\";s:12:\"view_reviews\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:54;a:4:{s:1:\"a\";i:55;s:1:\"b\";s:20:\"view_dashboard_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:55;a:4:{s:1:\"a\";i:56;s:1:\"b\";s:22:\"view_dashboard_clinics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:56;a:4:{s:1:\"a\";i:57;s:1:\"b\";s:28:\"view_dashboard_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:7;i:5;i:8;}}i:57;a:4:{s:1:\"a\";i:58;s:1:\"b\";s:26:\"view_dashboard_credentials\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:58;a:4:{s:1:\"a\";i:59;s:1:\"b\";s:27:\"view_dashboard_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:59;a:4:{s:1:\"a\";i:60;s:1:\"b\";s:21:\"view_dashboard_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:60;a:4:{s:1:\"a\";i:61;s:1:\"b\";s:23:\"view_dashboard_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:61;a:4:{s:1:\"a\";i:62;s:1:\"b\";s:23:\"view_dashboard_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:62;a:4:{s:1:\"a\";i:63;s:1:\"b\";s:22:\"view_dashboard_revenue\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:63;a:4:{s:1:\"a\";i:64;s:1:\"b\";s:23:\"view_dashboard_schedule\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:64;a:4:{s:1:\"a\";i:65;s:1:\"b\";s:20:\"view_clinic_holidays\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:65;a:4:{s:1:\"a\";i:66;s:1:\"b\";s:22:\"manage_clinic_holidays\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:66;a:4:{s:1:\"a\";i:67;s:1:\"b\";s:19:\"view_hr_departments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:67;a:4:{s:1:\"a\";i:68;s:1:\"b\";s:21:\"manage_hr_departments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:68;a:4:{s:1:\"a\";i:69;s:1:\"b\";s:17:\"view_hr_positions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:69;a:4:{s:1:\"a\";i:70;s:1:\"b\";s:19:\"manage_hr_positions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:70;a:4:{s:1:\"a\";i:71;s:1:\"b\";s:17:\"view_hr_employees\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:71;a:4:{s:1:\"a\";i:72;s:1:\"b\";s:19:\"manage_hr_employees\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:72;a:4:{s:1:\"a\";i:73;s:1:\"b\";s:17:\"view_hr_schedules\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:73;a:4:{s:1:\"a\";i:74;s:1:\"b\";s:19:\"manage_hr_schedules\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:74;a:4:{s:1:\"a\";i:75;s:1:\"b\";s:24:\"manage_hr_payroll_config\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;i:4;i:9;}}i:75;a:4:{s:1:\"a\";i:76;s:1:\"b\";s:18:\"view_hr_attendance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:76;a:4:{s:1:\"a\";i:77;s:1:\"b\";s:20:\"manage_hr_attendance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:77;a:4:{s:1:\"a\";i:78;s:1:\"b\";s:19:\"approve_hr_overtime\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:78;a:4:{s:1:\"a\";i:79;s:1:\"b\";s:12:\"clock_in_out\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;}}i:79;a:4:{s:1:\"a\";i:80;s:1:\"b\";s:19:\"view_hr_leave_types\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:80;a:4:{s:1:\"a\";i:81;s:1:\"b\";s:21:\"manage_hr_leave_types\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:81;a:4:{s:1:\"a\";i:82;s:1:\"b\";s:14:\"view_hr_leaves\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:82;a:4:{s:1:\"a\";i:83;s:1:\"b\";s:16:\"manage_hr_leaves\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:83;a:4:{s:1:\"a\";i:84;s:1:\"b\";s:13:\"request_leave\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;}}i:84;a:4:{s:1:\"a\";i:85;s:1:\"b\";s:15:\"view_own_leaves\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;}}i:85;a:4:{s:1:\"a\";i:86;s:1:\"b\";s:25:\"view_hr_salary_components\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:86;a:4:{s:1:\"a\";i:87;s:1:\"b\";s:27:\"manage_hr_salary_components\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:87;a:4:{s:1:\"a\";i:88;s:1:\"b\";s:15:\"view_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:88;a:4:{s:1:\"a\";i:89;s:1:\"b\";s:17:\"manage_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:89;a:4:{s:1:\"a\";i:90;s:1:\"b\";s:18:\"approve_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;i:4;i:9;}}i:90;a:4:{s:1:\"a\";i:91;s:1:\"b\";s:18:\"release_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;i:4;i:9;}}i:91;a:4:{s:1:\"a\";i:92;s:1:\"b\";s:16:\"view_hr_payslips\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:92;a:4:{s:1:\"a\";i:93;s:1:\"b\";s:17:\"view_own_payslips\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;i:5;i:8;i:6;i:9;}}i:93;a:4:{s:1:\"a\";i:94;s:1:\"b\";s:23:\"view_approval_hierarchy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;}}i:94;a:4:{s:1:\"a\";i:95;s:1:\"b\";s:25:\"manage_approval_hierarchy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;}}i:95;a:4:{s:1:\"a\";i:96;s:1:\"b\";s:20:\"view_support_tickets\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:96;a:4:{s:1:\"a\";i:97;s:1:\"b\";s:22:\"manage_support_tickets\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:97;a:4:{s:1:\"a\";i:98;s:1:\"b\";s:21:\"create_support_ticket\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:98;a:4:{s:1:\"a\";i:99;s:1:\"b\";s:24:\"view_own_support_tickets\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:99;a:4:{s:1:\"a\";i:100;s:1:\"b\";s:20:\"view_hr_job_postings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:100;a:4:{s:1:\"a\";i:101;s:1:\"b\";s:22:\"manage_hr_job_postings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:101;a:4:{s:1:\"a\";i:102;s:1:\"b\";s:20:\"view_hr_applications\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:102;a:4:{s:1:\"a\";i:103;s:1:\"b\";s:22:\"manage_hr_applications\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:103;a:4:{s:1:\"a\";i:104;s:1:\"b\";s:18:\"view_hr_interviews\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:104;a:4:{s:1:\"a\";i:105;s:1:\"b\";s:20:\"manage_hr_interviews\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:105;a:4:{s:1:\"a\";i:106;s:1:\"b\";s:22:\"view_platform_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:106;a:4:{s:1:\"a\";i:107;s:1:\"b\";s:24:\"manage_platform_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:107;a:4:{s:1:\"a\";i:108;s:1:\"b\";s:21:\"view_platform_finance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:108;a:4:{s:1:\"a\";i:109;s:1:\"b\";s:23:\"manage_platform_finance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:109;a:4:{s:1:\"a\";i:110;s:1:\"b\";s:27:\"view_platform_subscriptions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:110;a:4:{s:1:\"a\";i:111;s:1:\"b\";s:19:\"view_tenant_finance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:111;a:4:{s:1:\"a\";i:112;s:1:\"b\";s:23:\"view_tenant_commissions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:112;a:4:{s:1:\"a\";i:113;s:1:\"b\";s:26:\"manage_tenant_subscription\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:7;i:2;i:8;}}i:113;a:4:{s:1:\"a\";i:114;s:1:\"b\";s:20:\"view_own_commissions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:7;i:3;i:8;}}i:114;a:4:{s:1:\"a\";i:115;s:1:\"b\";s:24:\"view_discovery_analytics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:7;i:2;i:8;}}i:115;a:4:{s:1:\"a\";i:116;s:1:\"b\";s:18:\"view_crm_customers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:116;a:4:{s:1:\"a\";i:117;s:1:\"b\";s:20:\"manage_crm_customers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:117;a:4:{s:1:\"a\";i:118;s:1:\"b\";s:21:\"view_crm_interactions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:118;a:4:{s:1:\"a\";i:119;s:1:\"b\";s:23:\"manage_crm_interactions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:119;a:4:{s:1:\"a\";i:120;s:1:\"b\";s:14:\"view_crm_tasks\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;i:6;i:8;}}i:120;a:4:{s:1:\"a\";i:121;s:1:\"b\";s:16:\"manage_crm_tasks\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:121;a:4:{s:1:\"a\";i:122;s:1:\"b\";s:15:\"manage_crm_tags\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:122;a:4:{s:1:\"a\";i:123;s:1:\"b\";s:16:\"view_crm_reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;}}i:123;a:4:{s:1:\"a\";i:124;s:1:\"b\";s:22:\"view_crm_conversations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:124;a:4:{s:1:\"a\";i:125;s:1:\"b\";s:24:\"manage_crm_conversations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;i:5;i:8;}}i:125;a:4:{s:1:\"a\";i:126;s:1:\"b\";s:18:\"view_scm_suppliers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:126;a:4:{s:1:\"a\";i:127;s:1:\"b\";s:20:\"manage_scm_suppliers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:127;a:4:{s:1:\"a\";i:128;s:1:\"b\";s:24:\"view_scm_purchase_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:128;a:4:{s:1:\"a\";i:129;s:1:\"b\";s:26:\"manage_scm_purchase_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:129;a:4:{s:1:\"a\";i:130;s:1:\"b\";s:27:\"approve_scm_purchase_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:7;i:3;i:8;i:4;i:9;}}i:130;a:4:{s:1:\"a\";i:131;s:1:\"b\";s:17:\"receive_scm_stock\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:131;a:4:{s:1:\"a\";i:132;s:1:\"b\";s:24:\"view_scm_stock_movements\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}i:132;a:4:{s:1:\"a\";i:133;s:1:\"b\";s:28:\"manage_scm_stock_adjustments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;i:4;i:8;i:5;i:9;}}}s:5:\"roles\";a:9:{i:0;a:6:{s:1:\"a\";i:1;s:1:\"j\";N;s:1:\"b\";s:14:\"platform_admin\";s:1:\"k\";i:1;s:1:\"l\";s:68:\"Platform owner/admin who manages the website and platform operations\";s:1:\"c\";s:3:\"web\";}i:1;a:6:{s:1:\"a\";i:2;s:1:\"j\";N;s:1:\"b\";s:5:\"owner\";s:1:\"k\";i:1;s:1:\"l\";s:70:\"The Owner - high-level authority, handles final approvals and finances\";s:1:\"c\";s:3:\"web\";}i:2;a:6:{s:1:\"a\";i:3;s:1:\"j\";N;s:1:\"b\";s:14:\"branch_manager\";s:1:\"k\";i:1;s:1:\"l\";s:43:\"Branch Manager who handles daily operations\";s:1:\"c\";s:3:\"web\";}i:3;a:6:{s:1:\"a\";i:5;s:1:\"j\";N;s:1:\"b\";s:5:\"staff\";s:1:\"k\";i:1;s:1:\"l\";s:51:\"Staff defined by role name (Secretary, Nurse, etc.)\";s:1:\"c\";s:3:\"web\";}i:4;a:6:{s:1:\"a\";i:7;s:1:\"j\";i:1;s:1:\"b\";s:5:\"Owner\";s:1:\"k\";i:0;s:1:\"l\";s:70:\"Full access to all tenant features. Auto-generated on tenant creation.\";s:1:\"c\";s:3:\"web\";}i:5;a:6:{s:1:\"a\";i:8;s:1:\"j\";i:2;s:1:\"b\";s:5:\"Owner\";s:1:\"k\";i:0;s:1:\"l\";s:70:\"Full access to all tenant features. Auto-generated on tenant creation.\";s:1:\"c\";s:3:\"web\";}i:6;a:6:{s:1:\"a\";i:6;s:1:\"j\";N;s:1:\"b\";s:7:\"patient\";s:1:\"k\";i:1;s:1:\"l\";s:41:\"Patient user seeking dermatology services\";s:1:\"c\";s:3:\"web\";}i:7;a:6:{s:1:\"a\";i:4;s:1:\"j\";N;s:1:\"b\";s:13:\"dermatologist\";s:1:\"k\";i:1;s:1:\"l\";s:48:\"Licensed dermatologist for medical consultations\";s:1:\"c\";s:3:\"web\";}i:8;a:6:{s:1:\"a\";i:9;s:1:\"j\";i:2;s:1:\"b\";s:7:\"Finance\";s:1:\"k\";i:0;s:1:\"l\";N;s:1:\"c\";s:3:\"web\";}}}', 1789219668),
('dermaappuser:2:consultations_last_seen_at', 's:19:\"2026-09-09 22:47:51\";', 1796741271);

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
(1, NULL, 3, NULL, 'active', NULL, '2026-09-16 16:49:16', '2026-09-09 16:49:16', '2026-09-09 16:49:16');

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
('682a561b-8c43-4b87-8bee-adaf27db1892', 'App\\Notifications\\CredentialApprovedNotification', 'App\\Models\\User', 4, '{\"submission_id\":3,\"message\":\"Your credentials have been approved!\"}', NULL, '2026-09-10 13:21:59', '2026-09-10 13:21:59'),
('8e8a7d63-8be6-4141-80f1-1a2888841885', 'App\\Notifications\\CredentialApprovedNotification', 'App\\Models\\User', 2, '{\"submission_id\":2,\"message\":\"Your credentials have been approved!\"}', NULL, '2026-09-09 14:16:15', '2026-09-09 14:16:15'),
('a6f78b2e-623e-42af-91b9-12a53d3f7664', 'App\\Notifications\\CredentialApprovedNotification', 'App\\Models\\User', 2, '{\"submission_id\":1,\"message\":\"Your credentials have been approved!\"}', NULL, '2026-09-09 14:16:13', '2026-09-09 14:16:13');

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
(1, 3, NULL, NULL, NULL, 'type_2', 'college', NULL, 'Tretinoin', 'Acne Vulgaris', NULL, NULL, NULL, 0, 0, 0, NULL, '2026-09-09 16:48:50', '2026-09-09 17:03:17');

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
(28, 'App\\Models\\User', 2, 'mobile', '1554f3d265754df57f35935666c3d8186404e667d2afd3d9fd966e1712527427', '[\"*\"]', '2026-09-11 13:32:49', NULL, '2026-09-11 13:27:47', '2026-09-11 13:32:49');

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
(7, 1, 1, 'NTG-BHE-100G', 'Neutrogena Deep Clean Blackhead Eliminating Scrub', 'neutrogena-deep-clean-blackhead-eliminating-scrub', 'A daily exfoliating facial scrub with salicylic acid and gentle micro-exfoliating beads that penetrate pores to help eliminate and prevent blackheads, formulated for oily and blackhead-prone skin.', 'Active: Salicylic Acid (BHA, acne treatment). Other ingredients: Water, Sodium C14-16 Olefin Sulfonate, Cocamidopropyl Betaine, Glycerin, Cellulose, Acrylates Copolymer, Glycol Distearate, Polysorbate 20, Agar, Fragrance, Disodium EDTA, and mica-based exfoliating particles.', 'Cleansers', 'Neutrogena', 0, 299.00, NULL, 0, 15, 'products/w3FLwdNOu3YlqSf3OGRuVenuaUwQgLfCqIBSssuM.jpg', NULL, 'Wet the face, apply the scrub, and gently massage in a circular motion, focusing on blackhead-prone areas (nose, chin, forehead). Rinse thoroughly. Use daily, or 2–3 times per week for sensitive skin.', 'For external use only. Keep out of reach of children. Avoid contact with eyes; rinse with water if contact occurs. Discontinue use and consult a doctor if irritation develops.', 'Mild tingling on application, temporary redness, or dryness with overuse.', '[\"Targets and helps prevent blackheads specifically\",\"Physical and chemical exfoliation in one step\",\"Non-comedogenic and dermatologist-tested\"]', '[\"Physical scrub particles may be too abrasive for sensitive or compromised skin\",\"Contains fragrance, which may not suit fragrance-sensitive users\",\"Overuse can lead to over-exfoliation and barrier damage\"]', NULL, '100 g', 'g', 1, 0, 0, '2026-09-09 14:41:25', '2026-09-11 13:32:19', NULL),
(8, 1, 1, 'NTG-ACF-040G', 'Neutrogena Deep Clean Acne Foaming Cleanser', 'neutrogena-deep-clean-acne-foaming-cleanser', 'A foaming facial cleanser with salicylic acid that uses Amino Micellar technology to remove excess dirt, oil, and micro-pollutants from pores while helping to fight acne-causing bacteria, without stripping the skin\'s natural moisture.', 'Water, Glycerin, Sodium Cocoyl Glycinate, Sodium Cocoyl Isethionate, Cocamidopropyl Betaine, Myristic Acid, Glycol Distearate, Acrylates Copolymer, Lauric Acid, Salicylic Acid, Phenoxyethanol, Caprylyl Glycol, Chlorphenesin, Fragrance, Disodium EDTA.', 'Cleansers', 'Neutrogena', 0, 149.00, NULL, 0, 15, 'products/yTpjDVHBmwHuPZit9SiBntLJ5X5j0WYgAKlXrvLS.jpg', NULL, 'Squeeze a small amount into hands and work into a rich lather. Massage gently onto wet face, avoiding the eye area, then rinse thoroughly. Use twice daily (morning and night).', 'For external use only. Avoid contact with eyes; rinse with water if contact occurs. Discontinue use and consult a doctor if irritation occurs', 'Mild dryness or tightness, particularly with frequent use in dry or sensitive skin types.', '[\"Compact 40g size is travel-friendly and budget-friendly\",\"Removes up to 99% of dirt and micro-pollutants while retaining skin moisture\",\"Helps reduce blackheads and pore congestion\"]', '[\"Small size means frequent repurchasing for daily use\",\"Contains fragrance, a potential irritant for sensitive skin\",\"Salicylic acid content may be drying with twice-daily use for some users\"]', NULL, '40 g', 'g', 1, 0, 0, '2026-09-09 14:43:52', '2026-09-11 13:32:43', NULL),
(9, 1, 1, 'NTG-HBN-050G', 'Neutrogena Hydro Boost Hyaluronic Acid Night Cream', 'neutrogena-hydro-boost-hyaluronic-acid-night-cream', 'An intensely hydrating and firming night cream formulated with hyaluronic acid, amino acids, electrolytes, and peptides to boost overnight hydration and support the skin\'s natural renewal process while sleeping.', 'Water, Glycerin, Isopropyl Palmitate, Cetyl Alcohol, Cetearyl Olivate, Sorbitan Olivate, Betaine, Dimethicone, Sodium PCA, Sodium Hyaluronate, Sodium Lactate, Urea, Amino acids (Serine, Alanine, Glycine, Arginine, Proline, and others), Allantoin, Fragrance.', 'Moisturizers', 'Neutrogena', 0, 899.00, NULL, 0, 15, 'products/82Id09NsfEDo6nFpQM65tyNrCdaeYiFNX68ldBVb.jpg', NULL, 'Apply to clean, dry skin at night, or whenever skin needs an extra moisture boost. Can be layered over serums as the final step of a nighttime routine.', 'For external use only. Avoid contact with eyes. Keep out of reach of children. Discontinue use if irritation occurs.', 'Rare; formulated for dry and sensitive skin, though contains fragrance which may cause mild reactions in fragrance-sensitive individuals.', '[\"Delivers intensive overnight hydration\",\"Contains peptides to support skin firmness and elasticity\",\"Suitable for all skin types, including dry and sensitive skin\"]', '[\"Contains fragrance, unlike some barrier-focused night creams\",\"Richer texture may feel heavy for oily\\/acne-prone users\",\"Higher price point relative to size (50g) compared to daytime moisturizers\"]', NULL, '50 g', 'g', 1, 0, 0, '2026-09-09 14:46:48', '2026-09-09 16:50:18', NULL),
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
('04jgfHSV6M1SHOa4kQDo4Sg2kVa4Vgcbf61A0dju', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0Q0SHd2Y0pFQVhDcWljaDFvTEpiVDdUdXUzcllEQzdySHh4WlY0SSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122510),
('065hKuvE4OH79QxNo8upEupFCmSvy5GbPeREGRGy', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVHB1TlpqTzRRYmF2MzhQRWRKamFKMzdHaW04Wkl1RHBsdnJqdmpmYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121660),
('0AFW6DFg153DA8s47yKUu9zBdevjQeczwSLkrnnc', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUkZpajRpeXQ1dU9MM2syUFpzSzJScXpFR1FQdW50N0hzdkRsam84SCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118967),
('0DgqwvJZOUq2mJO5hJ3ksE42ua9KJ8Zsf44F50TD', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY1B6ODh4a3VUMlk0VE5KWThkOEF1R09tTzNaMkRNQWdHcWNhNGhPVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122350),
('0EH0in9WL21A1Co0wkpusqCDWEeBqF2pksu1RnHO', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjZ0RzZEbkExcTk1bldvVGZDQUhzU2pBU04ySndWZHFnOTFkOUx0aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121068),
('0GOGCllfLTXnNJz3ZRBlUE8YCyMBKseS8Zf1hdJi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFhLYndEZ0o5ZVZqODJxZDd4TmZ3Q0VPQW0zUXA4NEtuMGE5Q3BMciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvMSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133275),
('0HNdBcSMn3QZRS7B4R7e85dTL5gHHL2EfSdlCP1d', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ3JEZDNvQUMxM3Vjamo5ODZac0tpVjhyTVZwTG1LSFd5UDN3Y1JnOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120881),
('0OZsMLvdmnrS9W9OkqQRN0trgyAXPpMDNg9VxrZy', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNU1oM2hHV0NBaFRaMlpnZmh5ZDVxMXFtb0phREN1T3JncXQ3NHJhTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6OTU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL3NlcnZpY2VzP3BhZ2U9MSZwZXJfcGFnZT0xMCZzb3J0X2J5PWNyZWF0ZWRfYXQmc29ydF9vcmRlcj1kZXNjIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789123332),
('0ReLoLjBew4Z3TP6XGhDM5qgDc7SLciEMP9seQ5F', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSldoS3gyR0V6R2xxdmZwbFhvZ2psVU9nU0RCeHRYUzFMSFlKTjlsZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118787),
('0RS7XTfp2yDJD7RUGT0UkpKlaDf9UwO9znS3msXB', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaFA1WFF2T1R1SlJyREEyS0ttaTJzSEFGZ2pkeTNxM3dRSHJId3l6RSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789121039),
('0rtCqiqqyC1dNq0nC4Nn2VykOz4y2pOlfMcU9jrj', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidW9zenNrTlNkMFd1M3pZRDRrOTU0bU0wcU53WjVWUk5MeEJhTmJicyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118277),
('0wTX3eT3O9UgJdr6s2rtjU9oimdZJk2BXhX2CSlq', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR00zOXRWQ0JqbTkzR1Z0aU9NWFVNeHZQOGd1YXhFZXhtY0ZWWDB0byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117977),
('0XTNXKeplWHWSQjgz1EeP6177EaNECllAmT6EBHB', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidmUyT1I1V2pDcHJCQ3BBMThkRU5XRWlwVGJoMWI3eFo1Mm1DYm54TSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117107),
('0ZKZRe6tmtFpTAAvzv6egHDGXTiuwkKzBcFCkqFH', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUkxdUxFTmZGZXhUSkhFQ0xGNHFhTEV4TVR0cFQzTW9Sa0g4RGw3OSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122661),
('12GaGs2YwdyxMzYZQIw6j97Nb6oJ9TuEfqJv0wJH', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOUN3azhhcUNlZ0RXYjMzTHhVSVlCN0VucFlnVmF3OE1yanltaENQYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122861),
('1biYNkJ16mGSXqT9qTTc8LhaXRNfgoDFlqn06fO1', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYXR2Wm1QcHU2U1B6M3pGTFdCdlkxZ3lsZ2JVYnEyQmEydVhFUU4ybyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117857),
('1E0fmWFlG1xgE8AWx7KeDdXgfuTi3JdqPKWni41y', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGRyY2FWV2VDb3A3UmtkSkI5a3I4NXk0YjZNak9PMXdVR2ZsVHRTNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122889),
('1GRpVMLaYDbTvI7Sgi2Ft1ilOwjxlkvVmcVFO4Xu', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiejJlMllidEFETm5DRE83ZzRlQWxOcFpJY3o5V0ZpRE5pZkttQ0xFQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122860),
('1ID6EMk6mQ4H3dWPJOtgwn2j1S4JnUYBf6z8wchL', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2tWME9pc1dtV2U2aUR5RjFNZVY0ajRWb09GMEJaS0J2T25rVWVMMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118277),
('1JWy2nNvMtTjqQhmYA3xJLeiSuLGmEMrvhy6BbRA', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM01OVml1NXd0VmsxSEJHUW04Yk9ueFduRVJkOVFlUFlDc2l2MkpvZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122509),
('1k3QnJuJG5SRq0b9Ps2L9ucx0kZaRfSD5CkGDxmJ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0o1R1ZQdVVLT3Ezd0twRHRVanVLYkIwRko2MWQ3aDVRRFlsWnEwUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118877),
('1MWZrDU9Ig8Cl59SV56A7j0S3yDRhEEITsOmGDHI', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYkoyOGNPZGR5Q0dGdzNFeTBaRllFcHhUSlVKN0xBN2VnUVBJcDBuNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116717),
('1ov08ETF33tEvct0cYUGSVNXdQa1zPyyvZCCssuz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0V3WXVibFM1NEY1d3BXT2J6Y3NSUnZNOE5ya3JHdXNrUlc4UVhkWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789133336),
('1qy1hN9NdSMFqa2vkWhl7GWJcF8TxqM8qQufWb9i', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRzdVNmVEeGJPVkMwUVl1WTBNaEJkUmIzSGdWamxBUEFraDNmb2Z4biI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117317),
('22VVaIpvWJReA7qJ8FyLSjFDHkXVo4nqxr2dRpbo', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3FlcnNWZ25XUUJwSldnVFloeExDUHJwUjUzOXYyb1N2TzhMVXF5RyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117137),
('2al4C7cGAOZ1Qb6cKwTRFAFAUJ79wL8r2UAT4v7p', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFp6Y2FTeFR2aVQ5UVV6WTB3aUtTUm8yVVE0NGJkY1FGSGNkN3RNNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133478),
('2Bqej9mQDeY7WHpYN7a1i3DHktgDYmrcXn4Eld3k', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUEJtWE5EZWJGMFkxUGFPQzRYMXg3RENPallYdVYwTEdYU2NlNlNnbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117287),
('2dzheKU3vA8TqBpMN40a16Z7dwgVE1CS8nUrNXhj', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWRUVjF0aWRkbFFYSWF2bzQzZjh6bVVHaFdsT3RzZHFpVTI5UVlZOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116987),
('2KQ53HyiaxXuhB49cK8ph0Rb49ggnp7gqSTjku0E', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0ZLcWZ1V2FCdjFzUTZBbGxYc0taYkNJMVMxZVA0QVh6SGl0aG5lTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119717),
('2lclR6nxV5TH4vWLzVBm1895OD2kJVxWwQODiP1p', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVEFoWVpQVGdIRExjdnJBTkZpM3gwbXdHVGNUWGwxYlhpdjFZMmhYdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120798),
('2m6gE7RsElrZYTrtdww8hZpwA6trHmxOUgwPuylm', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM1d1MjV0eUthMmhWTFRkcEpOTnFIUUNZY2dEcW02RFQzZ005NlcyTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119088),
('2NPvqqnEJ7uELuFJsUffdD394pjho0nmwxKQ7UJx', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib25oNWcxM3M1UWRuYXh2bjFtODE5SktEbUFGNGhmOVg4Y2RuN1VqVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117137),
('2pE4De0jfXBseKQpmIFCsrRNhXIv1jFmqxLasYyo', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRkpVaWVPNjZJMlBlUnBrTWJva3NhVmhvY3hqS1J6UnJydWU4dnQ4RCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123281),
('34DnnAMVxAx3hDsnl3R7HBpz2Qg30T4t1x6sVTcx', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWXRBdlFIbFJ6TU9zRjVpOFBLRDRhM1hBRmNwcXVkZkthZlh3WEtJRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117437),
('3AGdrWwVeCbq3S3434Gtidr2Xbuz8VMhfBHBUjzz', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHY0NU9TeWRGc3VaR0dnSVlIYjRUV09XRElKNXpnSk9Uc2xvVnByRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118877),
('3arbAxe6Svn9ldHGOrkoUTNdlZiQzWtb4AEJCoTo', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2sxNHg0dEpobHBIUjNXNWxDRUlxR2I2RE42SEJsSVlaREpLMkxYaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120685),
('3cKlvc4loD2HaoBzwboQhIz0gD8FAQyartdig9JO', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRDk2dlpXZWZzVGFyY3JrSmYzUzNON3lxR0Fkc3FiTVc5UTZlV3dnayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117167),
('3EBMi2OWRsbNgIy35GE89q1AkG0wPYL7pzvLFrTS', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMk0zRk5TUlVkMDFCMXptbmVDM1VaMDBoMm8xbGNxYlRTclFQUkw1SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120647),
('3ElzHCLibAbxljezATIqfJmGw1HjOLINbJvKla0z', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRkdLZ09QWlJldDhRc0FwUnM3Q1JXTko0VlJ6YTBpSHdiRGhyYlhOMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116747),
('3mHJXfefMDzt7H4ZQLQnEd5kFPlvIdxwQTm1Ee7T', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiakhkYkdiTG1Fb25EcW5mdVR3WHdaUE03SVBUOWl5TEhJUm44UmJwTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789133388),
('3odjxvxFDrUEsGIuluThNsOK051CtoGprBohNSk3', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZlVEZm13R2RnUGpmZ0txeDMweHp1bTRWVUxETFFMbkhEdGlJTkVSbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120437),
('3VMKPfdZZ7xvgtH6INlAXFCsN3phUZIceKcuOxIE', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3NlUURwUWw4cEFpbVQ1Zzg2ZlBoQXo2TjRDWkxyN0RpUTBBOWRjbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119989),
('3xhEFKDvBaMORIWgiwiUahqKp5BhECvQEg6Q7t9z', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNzRxdWJMSnhtNm9wRnBoR05KWFlDNzE0TnA2d1pGV1FuckgybUh4RiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118997),
('3Y1DxiDIztcrRZnBkXQfn2K9zza5TIeyxdO8xcqF', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY1A2b0x5RUJlYzhBY21tR2V2MmxiVlBFYlJzVlVGdVFyY1pjOTdQTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121002),
('3yed3xX3FmCZxgMz9WGdPu8tPQMtVZKabLAW8K92', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT05EM21KQktMZmlqY1BrNmdpVVhwWWRlZEc2UFR4bG5VRm9IM0U5biI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122237),
('3ZIDbea79LieGkaeN7BxS7A1m6XUlnspvazpS4Ds', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaFVnSWN6VGpaRjdjNm9XMHZLeWlrVlZPa0dmZWVuWU1ibGQ5OTlnUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121907),
('40wojIs2V86dtAmtkR1uqXjoZbroJqJVqRHMzaXY', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNm9mcHVuWnFJZzFSUzdGZUVVajNESzZWYkpQS0NXSzJFbVQ4bWM0WCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117497),
('43BjyobQ69FX2HIR2VYl8bkiWruGG5GJxe5rCWoA', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmIwSDA0VGZyakVFUDV1aUhYWkJwYWVMem5JUVM2S2kxaVBTc2NTSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116267),
('4CEHWFvrIVKvK9ChQKJxZTgpdeVPRXCj5AvI6oVi', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiekpHOU53c0d3ajlCVmE5eEo4T3lVUlBXUHNzWkFKRHh3Uk53amJpNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119717),
('4D20vD6SsHyFmamcOnN5NmRGkPoG1YMOcln8c9hR', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidXY0bmVMMGRIUndvVEM1QWpWRUtON2hjSVVwSVNjZmlNTVQ5Q1hoOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121660),
('4Fax6j7NHz3XeSkopHd3xuG5YB1oPjUijAAf9qAj', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOTRuZksydkt0WnN5bjVORDdYd0Y1NFIxQXNjNnBmRUI4ZEJwelk1OCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122301),
('4gP765JhRKXhmm3gWG3g5KuJnTivTEbTV8z2nDO2', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0w0Tk1ScTJlcmlObENKVHJtSHhwRjJwTjd3QzVDZzZYWTV6OFBoYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122919),
('4iHeDsT38aEJmXNYP8jrOftW5UEFXU2MH0Kjwsda', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXB1R2tQTUhJTkdmWlpqR0dPNE5hUzVPYWdSSlBEREdIcTZIWnZvayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118217),
('4JtCXMrBNw5P5ehm4pnn9VJNgkZZpank6Vjc2N0f', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY05kbkJwdUhIWXF6M1FiN2hkelB0U3dSS0VNZVJYUEE0bzY2UlBtMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117527),
('4OdKQiW5FJPEulTPqJQbtEn1bE7aXMZbXIsdHkyr', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGJqbWRPUjd1WGZiRkFxZjVrS3oyRUw4RUlxclU3WW1XQUZsdkZ5bSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122327),
('4QWcssGP3QgqPGFKLDrsj3BrzKk9OGwfhrZ0yLwk', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidkt6Y0JTclU4SHQ1U1Rqa0tJcFNSSjR3RWRUbW5zbkZTRUdOa0lnYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121370),
('4r5JKLLIZrZXluzF7LpzEchMohg7eXUIL03oJPd5', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGhRVkJJOHY4M1RKMmx2S2tJU0tMajc1TUlha3pCMlpUb2tHZjkyOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116297),
('4tKCNDC3V29Gk16cRyCwhWiRPmjDyDDGIyzD3j9k', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZEtEM3pPeVBHTEM5Uk9xd0F3UXMxZW1JQzlXTjZGSnM4ZkkyODdhTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122147),
('4zf7cmyEAC1XenIBBcxGbbhaC3T4gOd5p5etqt7T', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjVrelpZOVpXRGpjUlpxN2g2WVZLQVRNY3lxcm5NYlNSMTg4T1gwWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117617),
('53O2iIJuGgrAqZ81IuvC6O21UuBvDf3YuMCqYPHv', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFlDUHR1ZkZ4bjVCM1B4UXc2Uk1BVUVxWkR4TU1MWkxjQjd6MlpZSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789118981),
('54L4bpw2MvhsGlS8GDVCc9S365zTuEYUCfBmuHjT', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVkJManRzU2dXZjFIN0lpVW9WcDNLb0JXVm1oVXNuM0RTVDk0aGRIayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117557),
('5biAQGncGWSB3olL1ytTwiIdqjW94P25vCHHU7B9', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT2J3U1RSeXlJOG9LWHZXNjlFRHJCSERpUXNwNjJDcWtUOXVpUGJLcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118427),
('5CoxG4tsgRCa6hWuKik06ctXCEJM0sjtQKh3tovt', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibmFLRjl4c2VablF3UENxYnFOd2w4NHFrcTdtb25aZXg0MnVZUmxIbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122267),
('5GlruDVi0mQCdE5kcau8lVtBxHa361dIfVtqP0mA', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0szcWV5R2FUZ1d5bElvZUFUSXBrQkptY0JoSlVYOTAwTVFqMHNDSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122718),
('5JhEAgDT13ia4FaMfUjTBJTvCvPqyxye7jOrbedB', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQlFXRVI2V3RXbHlmdlB2ZWFnbUIwTHowcVNMZ0E2a0l5aEg4ZGRLViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116237),
('5LHjTZ1sfrFARKBBelfvP25GR87Rrm1VQkxMkSzX', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYVVtekdmOTg2V2dMUllFclFCZDM1WjFYVnlXVkc3aEdpYTE1bXgyZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121489),
('5mVIEI2m9Yxr9ajRrHUrhWSCl0B6HiHPeaTJTHyL', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNTJtWWhvYkp6bDFWc1RDSTlyekc0R1FGWjBEMzJqT2NpdW5VTU5idSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117347),
('5N07MtvEIb0OsocsZIeSEBSfoXQgeNi9gP3kg2uY', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidHpmTkpzMWhVTnpOS1ZqUG9wWWxNZjRaaUZmNW15cUt1M3NTME1xMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122909),
('5usXX6dTPivnPDxoASrbeTfORaacrPnSI0MqFjha', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib0pGWkpGNkt6TVRSbmNPSFBGUlpGYW9lQ1A1SGN0SXBFeElPc2N5TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120049),
('5z5RASwXNXxgeXcmmmr0KpGOr20okyNyknz0VSb8', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieTJuZXVVSFpEYWpFeElTS2hNS0N5cDIyQldoUGZCTXk5RUcxTE81diI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122657),
('6301JfcjY4zFIOpwRAgmjlJUnRn22tpGIkzKrcWG', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic3JZUVI5bm1NaTluTHRJbm9PdXVMYzRKYmNPZ2NWUEJQYWZjWER1OCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122551),
('65Z9l5Bq1QPyv1FfUGEzImanAtAkqaGCPsQPJjSs', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaE9LTVFiRnkwVHRxZU9rNjVacVAzZ2U1WmE1ck55cTBvbmliYmtpYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118637),
('6HhTq5aeU1Ri15iH2Q72sDvOOAjHPO7CSDN3oIRu', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0MyeUNHc1FiNWpjOGo5UU5TRlBaVTlYTHZYTDV6aUc5Sjl4akRGNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116507),
('6kuu2RJ1y0o3rSzb0ufLnzvdIZZjsDJBx92Dkz0h', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNnl2T3J6M2p5a0ZhZGRBcVBPNlJZbWZzaXJVREszMmt5a25MY0JUSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvMSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133344),
('6LePFdK14oLdYOHr4O9bPsalQN7aSgAAijooPbhI', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidlV4NUJtRElZREd0Rk5RanhXS3NoRGI0NElCT2VtMHZ3MG1nc0xvayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118547),
('6nVR5T27tb8OnPe4NgawkY1W4Ga6KJmCKnVWJ862', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0tjYk1HUENWQlFmZEFVZGhzcDF3NWpOUXJ2SjBxaVdwSWJFckx6VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL2Rlcm1hdG9sb2dpc3RzP3Blcl9wYWdlPTYmc29ydD1yYXRpbmciO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123308),
('6nYRoz2RMId7gQjjlqh7dQalfMTa5DoUvFq0kA8Z', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWXY5T09iSW1IeGcyRFUyckpnTXRxdFR3YktDT1RmazMwR2FOT1lSVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122909),
('6T3nTJukIIVPy4E6KNakoolSMvpeQJwwJ1Rdofyk', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHdWbTBPZTBWT1NlRkdidnZuOGZ2alF3SE9XaTNsNnBHd3FZZkdheiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL3Rhc2tzP292ZXJkdWU9dHJ1ZSZwZXJfcGFnZT01IjtzOjU6InJvdXRlIjtzOjExOiJ0YXNrcy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122845),
('6tgfZksGutEbwohGAKuWwjEgdIwv8z9in1btYyvC', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibWg4azJLMFJrcXdPT1pmaFNuTTZWU2h2ZWNhdjZWaDA2OG9PUkIwNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120791),
('6UMgupZkfZmyAtXh3jB6JL7Xw8QPw2b5Te6zOrbu', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiajAweUhPdWNFdW54UlFSV2JQTEtreWV6aHd3eUdzem45bVYzQWswayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122649),
('6wy3TfoNZfafS2sb1xyXSA8YuwqlJ6SRmU7U5t1U', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTzZ5NUZqOHluckt1MjBmeXZoMTRURENsWXZwSlBDckxLMnB3OFpyRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119507),
('6WZchUXotisS2Pt86EoVsH3j50h6gfJAM10DagVl', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNVpmOXZKdXY1SFptcVBnbk9NTTFkbDF1UTZRSnEzV210eFduMU9DVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117557),
('705BpjImfrH2awRAk2SoQkSylDCNMGMZCsbEhuVx', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieFlReWVlTm80amlHUTV2SEl2YVBGWGJOSGdwaFVCSDN3N3VGZjdzUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120971),
('71mGYbUZZhdF4e5tWftBm27csDywqm1CqO6Sb2rb', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoialI3T0FQbjd5WVJIZ3VkWGozSFk2MmZqRlcxMFQ0UjZybDY3ME14RiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117017),
('76P6TvB8YEeyYbFgNPQcxlzTJNlvME3mQt4wFruM', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3pLaVhaZlMxRFM1YzlINHJ2VDlBbU1YVHZab1lBTG9DTnJrUlZQayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122889),
('77HBXKfp1rM8ZapoEvgTUoFSll04qr3BtZkqW2g1', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVDlGeE1kTVJPeWFtc00wMDFGMjBGdkNyY3h3UnYxeEdTcnRnOWs4eSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120350),
('796ueo5hgABDy3g5abZ3qJ2M87WqWfz0Xgv6oLqH', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1lGazBsQTUySVNEN2RaZGhNUGRhOW1OMGxyaXl6bjJmbUx4NmU4VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117257),
('7gZxFxPLnUAgpjSQuaRRvYXwiLJ4mAn7emVFQgAk', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXdqQnFqRzV0bkFFRUNLYUExN1E5Y0Q4UzRKMmREWWxUSUE4ZWprMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120647),
('7IJQiSYUpSd2hqqPN3Pg4DULMeNxKGn1gYmGaFiX', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWDZQVUFLU2UxSFBvajJ2MG1lS1g5ZVdPb1ZEWTBUM2gxeUxJcVY2eCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119387),
('7k9rCh8HttjmnngTqaXo242ozaeHMIa1CsQ55xuF', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0FsS1ZWRkRyUDRGdXNrUnlUcXBNUnEzQk5RYURsM0dWUnlBN010dSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116837),
('7tkRzzXIgT2HAuSQkOhdlwmsQHypnbTgAhXcOndK', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmFEVnZ2aGhwcE54dTZkSzNEV2E2MmhvQ3B0S1Fjb3FzY3FzaGxDciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122807),
('7wbj6I6NaOy2TWNJcI6sUpVgV0xf3ypneX6f3wP4', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYThSNnlGc0pHTUxTZkNDZXpoSnRZQXBEOHVsdG5ONTM2UHM0M0VlYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119327),
('7YuJ8qaRhPsM9v23RclXo4K8R0ljaB4lRnn6mFiA', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRmphVER3OXlQem1Ibng3a3ZpYlFQbzl5Z0lwbUdMUGJQb2V4cTN6RiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvNi9ibG9ja2VkLWRhdGVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122204),
('7ZKAJ0gpNChJ8VcqERWko8hfjX5paxxEF4yrQV8P', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2wxSTlBWmQ0R1o2a3R0TTR0ZXlGelQzNlppQnl0aVA5QktxREpUVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118187),
('8aD1SSRBoDTM3F4qH49GbvYa06aFszOk2nkPmMGj', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzJjV3RhcEVCWXh5SFliaHR1UkF5cXM5WVFzWXh3MlJPOFV1VEhxbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118067),
('8CpFDhhoDkfACqvuTha7jGiELYOSbb0Carn7rSV4', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNDdnNVU4aUZuRGE5Rjhlbm50Smk0R3BObnR3bkFVVEo1aWlScjU2USI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122147),
('8JCgOznJVSAsVTVBI8BRc04nHkOAnAPai5I2LlbH', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2dpcHBqdG0xa3ZvN0RYczI1YjJudFRhRjdFOWFaRXQ4cmFtZG0yTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789123281),
('8Jga4QZSg2HG9H9KlFhmfDjC4XVLy94xnbkI3xs6', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN0tsRUVGY1lMMTluOXZiQk1xZHMyU0lsNVVhQlBzRldTS0hTMmtTZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789120783),
('8LYkPfMp4owwhPSWwDov3zoZRgwpM9RqLMmrLsqK', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXNRdXY4YW9mTTRyRFFjUXJwUDk3M2ZGVWNSTm5xb3J6ekRVenJINSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120229),
('8nkwF4aTjbq3uGKAdUmGIPTibHyB6EDZStzZrGeh', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidVA2TWlEVElMelg2VnhvZFJSNWNZWWcwM2tLcG9ndjh3ZlBQUUJjOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121009),
('8SmxhO1JpJEACBHj8LO0mnmJ6QllHUtS8YkF1EuC', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaHVjUk1yUWpFbW8yUVNHd0hIWERveUhFOUNhSnFHckdaS0J6ZEFWNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118907);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('8UXOznjDPPWjn2GZToXCU3BRuCaInrR3N9vWgxsc', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVG55NDVIUUxNdTlLZ1U4cWVEdHB4dXF2OWczQm5oaVZpV2ZNTVhFQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120890),
('91YPdmXwWcfjZ8XqCx3mEOyVJJzO4D0WBLvEWTT2', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQVlqOElOV1AxN3N1c2piZWpMYnpZT1g4aTA1MktxejRuUXdKOGZVTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119747),
('92niiYW1aCiRSroYpIUf40TMLpl39QCaBasgJmiT', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQllFZUZqbEVhOXRnOW1vMWNORkUyaVRRa1JHREozYVVLeWFmRW8zMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116687),
('9bCthHAD7FgxUJ85lDWYJYwd7t4fvgssUIhBW2rQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYjR1Z3h5akxZZHc0TTBNbTFuMlBkdGZnVmxiUkVpbXc0Z2FLYnFaZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789133271),
('9CikoDQpHZsNRKwXHfJ08cdAj58TLniCOYhpNmK1', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoickxwY2g5YmczNFdqQmoyNlljRGZwWjJacGpGbG9GUmdYRExya0pzMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119387),
('9hfF4Stf9sKkxZk2UaoN8xoVl6nCdPlztYwrpXRC', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ2l3eTBNQnQ1Y3M0dlB2VzlQMHAzN1VZZmdyWk5NdkJuMGlZaElJOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122909),
('9KJ9xOLl3KPoQiMLsahedtB2ZWsnIezZJzHtoid7', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWFQZklzOHZuWk5JSHBqVGdISFRDcDFOSHdHUnp4dE9xSFoyRnNicSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118847),
('9mwgyu6pOgh8QGVttyaoWnlQG8V84KufbFj3g7gU', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRkhXajAwRW1rVFdYYnNZSU1ualVJYUhoZGFwRUx6UGtpSTc3RTNRWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120409),
('9mzcSRRS0pQcJ5OsUIdVs9Cpmuml7SEmQLeWb474', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGg2VXRQMXhVSEhadjZDWjlPNXdXMUNic0JlVGdTSUpONFFKYlF4cCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121967),
('9NClhjldMJ22duuZpPjWocqGZ4pDaGKDHpbMunXD', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaTk3clNuRHpaaExkMXpWRlF6WjltZkFjREdOa1g3ZmVkN21jOHg2QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117197),
('9Rb4AFSfFAuApm9bJRR8U8LsqWO4x1Cteb5HypoZ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHZhQUlkZExPc1BqSEJwaDNxVjQ5STJjMHl1Tm5kYVlCbFd6Z1d6OCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119687),
('9sZdLELkNi0eQRAlzOFXMQP6m04Qog1HImdcnmYV', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieFgwYzRXNFFIR29iWEdSUXhzM3JDdUZBbUpraXE4ckFHbjhXbXNiUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvOC9ibG9ja2VkLWRhdGVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122660),
('9vehwHgbEsiqFEEeFJHv9jzcbXt7HbwTZ8Suivpw', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1pickFacHNXNWEzU21ueXRkOE9nQjhoY1lZR0hYZm5QdlNPcVQzWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118577),
('A4V2t2fi5ZLnMgftwbAZVEmfJUaHBLrKV7CNM52w', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1RsSWZuaGFCeXQ2aGVXbkx1TlJSdzdWMEhKUXp1c1phWHBzQ2R3UiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116327),
('a516hOy07LnmISgzMpRJTEaRJBpNxGPNdXGP3nds', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidkM2WWozWGVWUWdnNFVYdm5uS3haR0U5SEVBZXh0N1FZUzR4Vm1nVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122762),
('A56ZmIjHEBfHtCIyKaIJo5IF9VnNQmCbua9vUsRh', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0dzQlhCSFh3TTNWdUZrWU44akR5Nld0WktIa3REZzhOSFNCeFVFdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119507),
('A59p8NeOsqflV0JgDbDFKwZUi0xa0ChJ3WcoQCAH', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieEdDSHhjNFREZnpNYlJCMWs4SU4xYVlhS3hUZVRkbnJJTEhmSkxqVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122685),
('A5sjG8Yjo8elkziXf2lkFLsDRExk90d0wuPXdA7s', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZE9ZRGJHMnBTTXFvbUxjb0dNNnUyb2ZtV2d6SXFQbDZZY0ltdjczbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120737),
('a6sMzRCOvvHypmRGq5WFvzOvxf0k1p7JjhdRDKRk', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGZoekRKTEo2MEFXdEZrYWNXZnlVMHNQQm56bDkwTDkwc3QyVzVBZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL3Byb2R1Y3RzP3Blcl9wYWdlPTgiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123709),
('accsofHxADEqzv5QFWtPVveSm9yMb3GtZUOM23Id', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTldIOXBDcXNjMXlTSlNaR1hiaGVFN21YdTlIZGFuQ1dEaERRbW9iYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121817),
('AeGaOr5N1Z480PWZVzP4fPzvsYONXELE6teAfSXE', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiczNhVWZYbEt3Q2c4U0ZMazM1T01SSmY2Tno4eUZVTGZSR2lyVG14SyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120109),
('AfmiuK5IroGjLqpdsUlQCCB8g52qsnGEz0ySEjXD', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUGRtcGhCV0pjSHdkSGVNSmhla1YzeXpLVjdnc0dvS3FaR2F1cmdUbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117227),
('AHGv12yF8822ShdxZio2CbO05ZJiLkMdLRV4KK5a', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieWlvZk9LaTlqb2Zob2Fzc2hpclBTb2pXM3BwYkFPeGhBMWVhRlY4QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121698),
('AJPpFpUQz0qpJIaOwGI7zAzSYQMKcKrXJkds8uBz', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiekNmNDI4THhGV1Bsc09hbnlsV2tXY0VvMkpubTdSRjBXV0kwUjNHbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117947),
('AKXy90lHoxUPQFD2l3bDProg5ki5MaQz9T5o0Gd8', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTEQwcGFqMEJnRjBmVE9mcnQ2eFNkMG84c2hMbzVteUtucjJucjlydCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116717),
('aNYkqN01Hzy6ibNR1g8rYm5SXrf98jcvL6tQj9ZD', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXFBYURMZWVSckFSR001R1gyV3huQk5RUHNDTTFYOWVGbUZmdFVHeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789120684),
('aoLUW94AQUTAipY7NL7RUDPlNskenReQT8KUluJq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2l0eEd6WjlmcUE4dlVicXJGMHMwd0RBOERoUHVaeW9kZjFhU2gyMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvNyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133528),
('At15UylYCcWTTSJF0n7lv4s25w6zWQ9VwtU8EFDl', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzhteTZ6aGxJTmJwNnBNS1VFRkloYnJkeGpmd3NUeHd2MThhRzBvMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789121792),
('AuGi51lhVMlowlj1a5xTUV89XDixc5al3mpElVFO', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNkwyaFkyeXZkVFJHYVBORW12OFp3czN6SzJ1SWJOUUxxbjJldUJWNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118847),
('auk2NYuUmfh01R6odvf026KeKSkqk5aWdImEUEgP', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2FrS3hwWFVQQkxFdFZJS1hqTkkyQVdSMUNIcDJ6YTRSR2RTZHE2ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA4OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PVN1bnNjcmVlbnMmcGFnZT0xJnBlcl9wYWdlPTEyJnNvcnRfYnk9Y3JlYXRlZF9hdCZzb3J0X29yZGVyPWRlc2MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122889),
('AX45P8Dx75TfvDhUdIsNsQpDO1hFz6RZcH08YX1E', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiWEN1RDNJaHN2NWVBclNxMVlNNnREMGFzSWY4ek9FZklvTkRkNzA4cCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122345),
('AXDY7O5D3m5fO3DZi6DQKJaitxG1nfUIu4zPcYS9', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia0pwV0NpQk1lR2M2T0ZmdWZ4Y3NjbzdRMk16ZlBXa2ZNUzdrTUkydyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvOC9zY2hlZHVsZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122660),
('AyEksWoDakSBgojG0ADchd0QBYNUMa854cJDPOer', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVcwaHRRd0ZKTmVXVVR4WFhLTnIzV0FBMHEyNERhVlFWTmJNdWF3eSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133269),
('B17ED9wOKs8JsBBwBV4GEsCftjIpF849tBz4DHlI', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSXk4N2pZR3NHSkFUbk1jUE1xYmN0U21mTG5HTHIya1hDejJnTWlBQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121061),
('b285rpNty0oTtT6o6Egl58GVCjqXRfjoCUaJhrJR', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidHpHNUpLNXNkc1pENFpaUTY5QUhIczBpbzh2TWpzNEdzSzA3YmZ1eSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116567),
('B3QS5aR2NC1hHiJWIkPV0RXEuSH0VTmpDkSHPToD', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoic0REOWVnUEE3ZTF1VjdneGhxMjhzS05wNEJ5Q0Iwb3hvMFBBV1AwdyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789123299),
('B55eEcs6Ylpy1eeO4zTV5PF2qYr15YesEZvCmP3M', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidnBqQzA0eE0wYTcwRndJR3NhM3k4dzhmaFJIM3ZvZTRTZmRsNU1kTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvNCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133401),
('B6FfRQ7S9OaZVReGN5AtlCHDeYDLrHwLXfjcdXSC', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoielUxUkVNWndPWHpNd1ZOY2JhNEVyZ2hQclB5NnFDa0NaRjRpOVQ2RyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118487),
('B7tNppK9tko14o64jZDwUIOTloYU7kDTLihv1bli', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRDVJbVdZbVM1VTlDMWhOTjE0bjlTSVpveTNHTDU2NkRVM1N4RnJkTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117737),
('BC129b0w5QmgR9iIdzyuZdsNuSUDmGwDE8o3JUnL', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3AyUEVvT1EwMjd6YThncWhQT3JKdzZiTTVnMjd2dkR5MENVbmN3SCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116537),
('Bf88vnZ8bDwPlF39RP6TyLjmitIuEfsZuZGhFyPe', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzhUNGFkVHNKSEEya2N3M0xkdGNHYXI4S1BZdldQSmhtaXdDNlMyUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119057),
('bIpdks9Fx3wnyybcmBYuFU0tHYoi613XTLb6bcGT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiQzM1d1dLTmFhZUxKbFVibHk1enM0aVNEemdXNGdxQ2kxVDhiNVBEcCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133387),
('Bjw23MElnW7He5OD1yETZ8s1hcMPXm1QZTssZSbY', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidEtEN1hBV3VmVGNESG9OcU1ucFRZYjdUSzZ3cnBEdlc2WnNuWVpaSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117677),
('bKgFHZxjynSpoPnXh1BOxbGlzLJJ6c1zvYniLOAL', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUd6U3pacllMaTlWNGtPbWdQUHdQSE5qdm1wb1RqdTJNUXZVb1VZSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117287),
('bmGmKtBaVejGQgyU0Opy2UYk5eSyvzKaJoZhmbd3', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidmFYSmlRZ3JoTDVFdHQzYUhCbFBvWUV3aW1yc1RWUDZQR3U0Y2JWWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789120684),
('BNAk1PhXwZOmxl8HhcEmJnf9o5wIawSUS7RwA5ka', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY001QVNwS0lDZ3d5WmJWWlV6MGswTkE4Zk03eEp6bzhvUm1XZzd5TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120289),
('bqbKPrs3HKBd4e0NONRCu0QT4bLGDi4zo1IPIW1M', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGthM25tMEQyV1NJVXE2eFZhRkJmSnRXbnp3SzJiYUhNTEthazJUUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121098),
('BQKUHRxNNFg20Dy3V5tzVhbBbOLkpCzNoxtFX4ny', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0s4OWJyNnhmYU5abG9sY1JBclpQVHBxU3RTOHpUMkNRdjJOVENOTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116957),
('BQlMuKOFjkH85g4X9YGDQTv8w7OBwpPOa6aJ5Gsc', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiazhid091YWVBclNsWWh3QzRtMjFMMFMzRlQyRFFWNURSWXlDSUhjSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122551),
('Bqn7ErXVTY9lfV7atlCeA9kLBnqEMH5DymbD0yL9', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRnhSSEFGdVh4dHNNSUh4VEgyMks2QmVEbU5aeFpuR0w3UjVyNVN3TCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118007),
('BrowX27f7UDCq7ZcDB7ErFL7DUr0xXRWr21Yigak', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSEN5ZkQycmhVeTI5d2NvcFFNekxqWFNSb3l0cGo3MmlMSXo1cUZUYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789120451),
('BrQOZtBRDVb4pJDSX3pf2hWZnwDfKpFPi4DTcmop', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRVZGVmNZWTdweWR6SVVzS3ZkUTQ1SUt6aXNlS292ajZhQVRZVW94biI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116417),
('buGqv2rZO3S4Aw2yXpyEDo7FjDpTsdpFnS8GDaU0', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidnRLQ3Jsc1BHWExxZjFWYXlUVElja2UwanJIU0ZHSG1oV1VreDFnSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116807),
('BXxgMqerVkZUH6fTOap1Ec8UivjjDmvHsRR2Muvf', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMXlRR0FvN25zeGt6MVF1TmpzZnhUMmJkT01ZWkVyM2h2RzRoVWtOVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122979),
('C1ZDuWQmaCpj1VVmdPEyk8nbLCyflpHS2J5SU1BC', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZGJRejNXaEpPWklBdEwwOGREUVVsR0tCZHg4SFdTbG91U0tOTXZUViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120587),
('c2pZY95fRuRTjxv9aKuWiCNPlocpN1YSuc3KRFZo', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOFlyWWVUcVo4VUVLT2dvNkNrUGhnenF3WkM2WGdjRWNBOE5acmNXRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116747),
('c51IMe0H9BUvS690OoYPe0ezuQtZJZt3T5GzUx3B', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV2xWOXhwUDBVcGR0MUpyNDRsM1BBckx2cGlyelBuU2hBU0NYQ0c2SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119990),
('C6N2LA4tM34m8bSNc0HxyPFEwtG0wxr53fF7vhV1', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia0NEaGVMWmR1ZFpwUXQwMndFdnlNdjlOb25GNml3UTBlNXlqZnplRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121550),
('c7WTELcDyswM6j0HNZVbpD6RNatT6kkHkNELrnl9', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWkFFOVpiR0VrNDZzYVVyNDdZZWVlSHpuUlpMUjljSUU4YUNOOG5WUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789121039),
('CeHgorT6ykFeXLD7KKKkBp1iBhfEZW1SAXIaCAT6', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidnYxQ1NZNmYyNTYzMjgzNFl1NHB5UFFhYkE3bUd5OUJGVWRPY0RmSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123099),
('ChrRuE5lAwexUTBewqF5toC9fGrj6lMWEjXYwjxr', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWQzWEhOZXF5dFVvYk56MHRhR1N4aGs4a0dJaVZ2RlFIeExicHJjZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117377),
('CJreGuubf3hGbWHpZSgilw6bPkR0zCCWXUWqwJnh', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiakE2QjhaTk5HVVJ5WGNkYzN5MjZYcTYydTZHN1ZyUlp6czdTVkhhMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120737),
('ckZuit6YX2dxHe0eel9X6VdbOmv22QJuiRthOXGe', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ0VjcUZqTmNRZVdmRlNDM2pNUHh1Y1VQU1M0VWVGTVR0S040V0pYMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTEyJnNvcnRfYnk9Y3JlYXRlZF9hdCZzb3J0X29yZGVyPWRlc2MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122879),
('CL1bZNOKJuxuGS8Cxxyd1MfvU3I3z8gR28R9JRKk', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiRDFmSEYwcG16eGt1a0hLbXgzbUhvaHhJQVdnb3Bjb2c2cE0xamlRdCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122683),
('ClPNP1LX8mMWW2rR9ps712UqX4Co9DvUZYi61XB4', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUTgzZUdTNDJIYUpuVDhYaHhtVnUxZXkyUVA0N2hORk5RNmRMSVB0bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119929),
('cmogYg3MXlJMJ1oHS8pR2jVCwoeM0DcbR33UVs2U', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWExYQkR0M2VMWEliNUNpREJFeFJrbkI3R0daZXEwZlZuQUdpY0YwMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119597),
('cn5FNtZvV5IISVIuG7N8SsE6wnrUOaly3wlJwE9v', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiOWtRaFJ0Mmk0UDVFT3pNMUl2Qk13dUd0Skl3Ynlpc3BZeDhORXJJdiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122761),
('CqSyF4fEnUxC5Ft4lo5bI8zAr2JmLXKl0aODIkrG', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1I2WkVGdXRPMjFYeVVreVAwWW5iMm94cHBvblpYZ0k3TVZNWUZxNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789120783),
('CRuvkpeEfd68yFqhBaHeXa3QMwkuHYcqKXJEfPSu', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieFhvTnJhWGltdkRseFFHcUlZaGdhVnRBMXk4S0xtNnNmUGN4REVqYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118337),
('ct0iLYE5wefE814nYQnFecq9LwDbQsZ0PFo9OFuQ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidXFIUTh6UU9rcm1FdlQyS2RtN1ZhTnpaUE5ORmI4T1dpMlQ2TkFmMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117077),
('CTywOtheiGqcTAam1ClMeC4LalLfe5uCFqbnbU9F', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVGhwS3NNOXdsUDZ3bHlnTzcxcTh5SERQcW54VTJhM2hRNW5ibFQ0bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116537),
('cXFfvbJiaTimnSG2z59iTiXCDpJmnt61KehGKxyN', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVENCYzZuM1lmVFhRYTJmYzVRWnI0UkJ2bnZHcVlVbnVLMjFKVHNxbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122826),
('CXVyiKY0GUZcydjHY0LybxrAHbKxDH0QnNmMhJIf', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTFA3VnRHOThiNnlWa1RKa1pzUkFyNENGSU53YUtqSE1mREtMRmxkTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122448),
('cymUQHhF5rFjcOv9d6srPNBwR5g42oFpbmhPXpI7', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNjFGTUQ2Mm54clkzQVFGVmFiRkRMZjhBUkUwRno4WXQ3NDZVSnkzeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122567),
('cZABueuJ1eWavGBkmigf0TGvZKBych2NWuJDXazk', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmRJMUl6aWdEYkpsOUo3YngwSThZSzd3UzR4NXVTeVFNTXlDbjFacSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117077),
('CZFEsfyNDiHyNqJXGSniKasiSCbXfnRN9fzYxyom', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic3o3RE5sZXpLaEZZaXIyb0J3WXBiR3pKV1NQUjA1SDVQOUZUMTRnVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122231),
('cZu694RFebd83X0Qnn4cvy8SrD4DAsoDEtTPMuDd', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1l5NGE3WHprWW9qNWk5NkpudnB0M0dHeDFMZEk0YVBBSGV3U2tMNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118757),
('d144ZQwNsjqw2pTZ6Epk6R68ZYPhgzig3EjdkgUm', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0VJT05WbU9hNm5IbVhNMU5IZThneUUzWXdrTmFLd0hVNDhpb3N0NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121249),
('d32OmFMhAfp4CgBYclujfbVYcpdftkrGUCABGVPr', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicEVJeHJoWldtdTBYbDFpSTJvOEVNcG53UndsSnFaeVVEdkRQRWNQSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120595),
('D34msbmUhH9zLSx9eaFtAE7NLeVOAW9kfkjRJiCD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0ZkN25PZUhVakUzSnlsTjRpNFJlZHpmeDhnS1l6T0FHM3g2YVhwRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvNSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133446),
('d5LqAyu8IKEVF7hqnPENq3ex6BRSmGV8O9YvZAOI', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicWFHeFozNWNab2pRcUZ4c2VHMEpTWm0wSFQyNUJWVGVXV3V3dVFiWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121997),
('dap2oLmx3NZHDodsCKnf71VcndGhijO1zdd6Qzo0', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoienNzamxMQWNTM3o4Rzg2OFY0SUs2eEs3bExOVFNHTFlMWDlTTzFUQSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122202),
('DEhsF78R7CdZ9yXBt1OZWPhlqJINr4SEBURh8bBc', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0dpbzNGR0NxZTdCcXhNTjlLRURoNjFRdW9nV2hDc0ljTVFEUmxLMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116867),
('DFS6GyIgS0fRq3VDthDWRPDPnBRsNXYSo3VOwVzH', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYzlJY3NmWVhQZ2lyV0ZvY0tzUXdWMmZnM3dhVWNXYWhLZnQ1bTRKUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122349),
('dGdqpWOjrUWALCB88Fa3iS3TGJ0YK8YTbcdP9xzQ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia29SdzFZVkN2ZEhsdk83ODJUYmtSVzQ0ejdoUDllOG1ZMzU2NVJlSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119209),
('DgYa7WpS1Fn7r6yBFWvcOCxyWHQZjI33rlWi4Rjg', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiemt5S0RPRnI3aFJOcEp4ZXNPUUZXR2d4WWowUkFoYWxyTmVPTnh3bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117377),
('dH9dJ7DfebcHCky1UkuCcidAMDBwuShMz8wEFAfL', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYkwwSFRDRko5d1R1emlqWTF0TG9DMG9pdm84emtvYnhtVFdVSGZGZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118607),
('dIewt4SLKuGmkYMqSzM25MgniF779xFZhpbOOfJ8', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicDdvWXppUmx6UUlCWGlvenR2SVBBQkpUaFdkTEw0QXV5T0Jodk5ZVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118547),
('DLQz3oS3CkHeN2U9KLdq9rhTy1keE5bsfGagvnRZ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWkZxUDlRRUxkS0NJc1lVQXpZUTkyZkJRYThOWUZMYXpUc2lTbXl3diI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121667),
('dOd3xydNykUGB2bnkMVQfY4ukYhs0O018JRqJ3SB', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiNGZMSHRIOFNFaEdtdDFWRUtqekptVklUYndiZE5LMm9wMzRFZWJmQyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122648),
('DQ3cEDSeYec7ywOzbWt6HbGTDzXAcDBnCopqJTdX', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid09EUXVCTjRWTlM3VmpDc1VWY2JYdlBTRXN6V051UWo1elVlbXN1ZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119269),
('DsnASU0qnoKYmWS24aNOlsHGQRCgksycUi3De2sv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiajk3OFQ0aWwwSVcxT3M1WHQ2WHdhNWdvdjVkWGlGQXY5amlRWDhDUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789133563),
('DtdswxhXV7pyldVMh5TvbmXc1tkoHmhLM9LG3TXf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZ0pqQnhybElYNG5uSVlkcHRpTWQ0aXY4aER6T1llckl5OFVKTFhTSyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133539),
('DTdtIRho3mbGJM0E1wc6arS8PxPOq8rKJF4h2PHq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMFlmUXhublFmVW9rMnh0VGFQZmZsQzZpUWpXa1dweFhXWDQwZGc2dyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122949),
('DVjJhc60CUEwTdTbIX3Wr5dAOY8WNEi6k4nayWV6', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDVkbWx5MUNldHhkakJSR1VsQTV1Z0tNalczQVpnRXFRaWpEbEZGOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116807),
('dvx5cLxFGfSA18WJqUb4rpXtstzPqept7uq6gqUe', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVBpbzNmTDIzUUxxd3hwcGFvUmVaT2luTHc2VmlreEFPWUp2ZlcxYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvNi9zY2hlZHVsZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122204),
('dWyNoApbqckoTqSxZsrNPZgsgWnUnQBRYCNJTyyT', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWw2cUpoUm9vckxraWoxS3RaUFBBd0MybEk3d2VPR3kwTW9neG5DUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123281),
('Dx7BCQWzALr7CwV9RRpHNPlnBBChYq989J3XH700', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWkdJenhQWFg2RlFzbXFqakRKRzQ0YmJ5VFA1eGtGY0pLTmtSdERTbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122177),
('dy7tJGz7WOEIIWUaay44Sxj4Y5MNtDib0DrbHbX3', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOTlOdVQ0R3A4R0lFWGFaUWtkT0xmRmZIdng5dURja09XU2lPWVBXTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123288),
('DzcDMZClWEb613HEbtTgTxwjdekBmQ0WIKj3zZOu', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmZnaXlhRzcydHNvTFlFQTZiRmQwQUsxd21MNzZZQ0pIb3NHRldHRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119447),
('DZl3Us4buij5wzcpks1RR5PnkNGilVV2xbrleHLX', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZUgxdG5JOUoyM2wzVjNFZ3g0bkFJQWFOZnNrajR2aWlXR2RRampUcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122747),
('E1jaH57q9IKUwsVhwbVzt9nTyYx6DR5xGjexq9W7', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib21iQ2RSN3VwTlJldHhLYnBkY2N2c3JxMlRRMVA0TlNBQ3Q0UWdyNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119870),
('E22OgiW21wjsTL0BlWRBliz8MK69gqEvWW3HOmCb', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUFSVUpkRlFXVFE3ZnpaTUN4bFVqU09LQ2VLVXB0VWw0ZTBnQUxvcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119417),
('E4iOZV9WabLIz3lYJ5z4GzCTrEZlaj8pJTCqrrXm', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGVnWFY3cUFhM1B0aDJJUnJobllBYlJ1UzlNYkZMNkpiQkU3WEFFSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118697);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('E4IVWV9FUZFcrV1Xsx1QLCw8yfv3iNwBVQBMUJyb', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicWJDZEp6RzFNMk9DaVNCNUJ5RnBGOG1oVlJ6ZDJuMTk4WmhpdDdFSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116147),
('ebiTXDTbWUtUUtoEAipZ4T2ebsFBeAp4YKksJo6o', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3lNOEEwWTd4bnVpME03dHE4N2l3WVV2cXBVUDFZcGVXeUNJUzJEdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122350),
('eC0g3nkGNIxwaZautVjKzzmMeFgRIxicsGluiaAV', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQTBhVjhnNWhVV3BYdUxhZTNkbjVLdG8xZk9EZWswRmJCOGJRNTNHSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117887),
('EEWAdMWaKPO0OOE1EeDXfAiTzn5o8lsh83rtfhCD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3lqeWl6M1huNWdDeTZnWE9sOFBEUHdpSG80OGdCaURmaFJLaWFpcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133465),
('EgPxYWtYhplqa57FtNpxjoUkNCqRUoxptGNU8QYc', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0h3TU53OElvQVlSbUdVdU1LTk04Q3JsM0s1ZUNReThJak9qU2xKZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122207),
('Ej5NOrawoReXMgHiCj1xVB8rDCt2z1DsOpSxcU6I', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZkFTZmJGMHZMV2lPM0JXajFQNXg4UUZkNjNDTkw5VUJzdHlOb0pCNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119027),
('EJaGWecgy9SheUx18enI85KfzknL9Ht3lnC7k6Ub', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSXQwUGM0cGtneWdEbVZBWjUxNHFhc2llRTY0cmd4UmExaDF3dTF5QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118817),
('EL4NzVELJF0Dpa1tAaWfbdXKtiTrVmbA6kNJ2d0Y', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ2NyY1BFaWVxM09DdHRLTk1LNjRwSmpxVVJtY3pjNGdhN3lUcFhmdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133329),
('EMMXAb1E0Hd2bBG04aNP3InQ2Pk6R004NTRLYrA5', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTElWc3BYdEo5NHdNRkdYbUtrQnZMMWFFWTIySU1QVUs3YUNLM09LaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116327),
('EmTQ9Z3m8PtuNJrRYyPqHBUqjo8VbZUKY12bhyGI', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYkJXUWdGMWxWY0d0NFZjOXBjZWJZQTBjV0Zjc1JLTzJuVXdBTFNjaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122387),
('ENSdizEAeSVj35seoVU7VRhjesOQqgtChZleV7rK', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWDE0YUhpSlUyTDhBNHUyU2x2VWRRRlRFNHBvaFpSMjNQMlZkc3kwTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvNy9ibG9ja2VkLWRhdGVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122303),
('ePpWyhlAlYdcdLwbf8lDS3uafxxupSvM3CP8OAsX', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3cyUFc5eEhLZUFJUVVYTHVWSmxUWEd5R0lKQWFiejB2dHhUcTVjVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119838),
('epRGl09GfQhvnWzVNZmOJTMlqeTJz1DakqbxVc7W', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM09sY2lNd2VOY2ZFRFYyOTZna1ZtdDFGeVdDc2treTJYeHNJTnlyYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119567),
('eTWpy1F5zlvQHua9rXVZYfQcIpJS1L8he7OfdKsp', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoienJ6dGVPSjdVV0FOTVpGWElWdEkybkNsNlU3VTBEZlpDOU4xYzNqYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120453),
('ev4G05g4M88vAAwsmyD9K0koTjMl4WPy6k8R82tl', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoicFdjQ0ZLaXlVNnRBS2g0MzcxUzlzM1c2OWt6dkV5bkdRakFGaEdyRCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122854),
('eXZPgLg4rpV86G2pjMVYJQ7peAPNt7U8V7yzcyy6', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiczEyck10ZDdidWZPZDhVNFBuMkhOOFlVMkNwOXc5TUt3UEhxb3pzRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117797),
('EyLxs7Uz5PeHdtYhbkinzVYhV7aF9DpD3Abl4saP', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUDlGbm9GT0tjMlBTaW9GRWZNNElKMzBTd1RERm1LbkJvcjd0ejZRViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119929),
('F1kLGUaJwNSsiEcFrgQT3h8ltcAxiuIbM9QfkcR4', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDBUbzRoTDhKN2VhRTg4eGJhYXlQYThMdnpEWlFuSWhINVdtYWp2bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120677),
('f5YPb6FuzNu4t7CbCOcPEfDL2YYed9ZvutWwuhs2', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRThGcGJBZjBlS3RXVmg5ZEFicVF3dmE2eWhDY093clAwQnlBSDA5QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122649),
('f8S5YVBQfa4pSJHN5JMpvWPwS1AyGq92fIY95O3Y', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQlZ4VHY2MXU3bHowSERJbVNzaFV4c0hPVUJOSnVaZ3lMa0FtdkRFOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119687),
('Fb7wbmlSGz8F9uzNz1UR66SaCBoBvVbMhK74x3N7', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUEt2VElSOUxQeGlWM0p3bzRTd2FwNHVhT09VclA5QlJTVHJzemxwaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118007),
('fEKOX6491Ki0qPBCfwH3cyTSVd0U9cNqCTTFS2Hh', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnhZNEFSY2FBQlJHa2U4SHVjWjQzNGlINjZsc01lcXFXeHNJSXdFWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118127),
('ffAOVVPihhwEONOmP2788v7iw5frzIGuGJeWfl1Z', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHBDRnJ5aFVUZG5VT2N5YmdNYkRYQjA0UmNaNExkQWlSS29sdk8wNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121097),
('fh565Fb5RTkKldtsX2E40wNUgb9f5oOQMJVdtIW6', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0pvYkxjblQ0cXc1OUF4NkJuZHg5N2NWZkNZY1pWWTVJRHgzdzNweiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA5OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PUV4Zm9saWF0b3JzJnBhZ2U9MSZwZXJfcGFnZT0xMiZzb3J0X2J5PWNyZWF0ZWRfYXQmc29ydF9vcmRlcj1kZXNjIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122898),
('FhsLMawMihYqMwoCRCTUVR0X8eMHVeHvN45XrvWv', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiakdTMllIck1YY0kxZFFEc042ZjlFTFAwTjA1djJTWnA2YWt3Wlg0QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118577),
('FmaYCNdp6IRYPaiHmANPCNPrzXfZdEBN5DuHhRYP', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMnJxbzlYd204Tkd3N3BUWUJucTA3T1NmRVM3NGNSbVFYSEowQkdvWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789123099),
('fphfgPJrycqShtdV81l6cQnuVSiuiRUErE6BOnfp', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2RzOWtZMWRxYTdIOUx4c1ltV0pFSWV1Z3J5eUlwRjd2VEVTeWNsYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121158),
('FPnd5N4IBf1elRnbNPSeYbEvnmwAZSjpHmW7b5XM', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUHE4aWhQTUJ4R2p5eWw1ZUJsMTNneGdsaG9JVGU2bzdwaDlMeHIwQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122418),
('Frh8YFjz9ekN9evlWMkalmA09aOTO7ERsM0jd0n2', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXplWFJkdmx6bjVBaVhFYjRWYmh2b3dUZXRVOG9sYTh0SnhrSnJneCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118367),
('FRkddvS8kqPY2aVXHChcfFwpZpJ3ndkd6Z2v1Jcl', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZHl1eU5KY05GRDZVcFJLNjdHbXRteENZMVkyWjNIRGJkc2ZiUkp4biI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvOS9zY2hlZHVsZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122775),
('ftb5I5YXdyuO2xepWnNvhLAOKLSvnUlgzlsokkaM', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibFdVRXVSVEJpd1NEZUtwWFpqMmFaakI5ZW9zMHJVRVFPT2F5a0ZxcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122207),
('FTvgXydnKHXnNVCqqpkECOlTFtLwlxjSJO0ohO4w', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSUNEUk5GVkVVbEZnV1BEbU9DQ2QzN3p6NFBkeHhFQkxCZ3Y4U1RTOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119627),
('fvEfgMknSDtANQRbeTZzgJCYC3rcGoq3eCAU9JUB', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieW41TkhuMlFBVFBVM1lpeVJrZkxCRjFycWV0WnhhRDBqWUFmcVM3QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL2Rlcm1hdG9sb2dpc3RzP3Blcl9wYWdlPTYmc29ydD1yYXRpbmciO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123468),
('fWBFY8ykXkFg316CtMf4OQVXSKqN3RIWFqFkswzO', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibERwS2RCSUdzQUVsVTdyU3FzVHluT25FZDU5MXNDNEFhcDA0UDVkOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119537),
('FxMgqgvLOOVhjndjs2dHqfEPuaD5Dg93CrmNCQ8Y', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoickIwalNrSzYxWXVhNDBuS0FNMElYVW1JYmlvV0xzZjJXeWlheDdMbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119357),
('fXwp9s71yTC2szZ7nUrfFPVbJaJpik6u2qsJslpu', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmFsbUVVTTNJa2lmeDFDSzdOYlhhREJONWs0RmhWallMQ1ZNY0ZTWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118697),
('G0qC4PAeRE8OkvpDDZIR0FxDgTGH1p3VbOO2BTHm', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiamlseW5JRnVwYVVxREVjWFpsODdVMjNsRTQ5M2k4aHZlaklrMVFLUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119777),
('g2ETl4fQ9yNH0arJU1wxjhPy56LpZIFYNx2mizsm', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiYUplUTczMjRFSUt2SURCYWtuNnJYQlNZYWxLRVJCYThBeWx5YkxjUiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789123280),
('g2YP2EBbNZBnD6WVNydrHMLEI4q6KcHYkvlsScxF', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWZyZ212MVdhYVcybW1EN1hJdUh5MGVjTEdLYk42am04bG52WHhMRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117227),
('G3wLkkzcbInLz8R9ffBgUgw0tVfIrUD2DQSQTMsc', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVURYVDd3MDVRTE1NNTJzSjlRbnlwRGRYOGdiU0VWTkFWZEhONWdFSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122177),
('G7wBpnsbXr6e0oC24dp2dlrwzdAlh9DGlpzMsY4P', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNThNSTdxSFBxRkJING5CWVB3Wm5VNzBPamIzQzdvaTNjWGM1cWVUTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122447),
('gDc8SqbSwtImt3rgHkVpxvHNHGByql6hyyKTPzFf', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlM0dWhkdlphQjRhY2JXbG15YzZoWlJFNlc4a1lSWm1DZFl3Vkw1USI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121062),
('gEMFOcmNiwWANss66d4QMIlig7c0nrnK529jATyg', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRGh3TFR2VXRHam1jYnlUN2NGaGVnb01ad3Z4Z0V0RzlqYWx2eDFKUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120110),
('gF1xUYoq1T7YXOC9rT4BvXuLdxey9sWbkXkiLUnv', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmZVY0o3OFRVM3FKbzhod3k4dkRGbWZqRFpKMVdhRmxvc243TEk0cCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122653),
('gf1zygq4udiCwZkGJm2xcdrrqgdnWwiPlpzBER9B', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiNzNWS2IzUzM2bERBQjk1MVVhbVlXMHZwTG80WDk5UmNYNWtTU3pEMiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789118980),
('Gg6aHvVBnYJkKf6UKdc4bnFiHwMChv38drojZZQo', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidG9BNWR2a3BIVDVLVHZRU3lDSUJTOUN5cHVhMkNYMW9OTzhRSVNQbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121037),
('gGtY3Ffeu1QZ8tnkcqFUww3ACfK1ed7SlWNMZB5j', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUFTdW5RTlFGTE9RVm9uWHhLVFkwRFIyVTN1eXY3UDgzaGlVTHlZQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118067),
('gJf43DG81BySUutmnZo4wN55tQGkRoM0R0QE8OxT', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidEZsVmEwdFBwUHk1SkcydXdwZFdNUWRvWFcySTZBR3VIWXFmV1NxeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121042),
('GjK2lC8CyQ5JYOS7quIMlc2DDlFl0G4HWlNTlEv0', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRE9lZHRRMzBhVEFkQnZObHo3Vk1zYVBnMU42MENuWkRkWEkxaHJZNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121847),
('GMLoPojgwmVugDMU4HjPZ6DEretK4w7qBG6cjj7m', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOG1LWUxvSmhtcG1VVmU5Z2xlekpOcFJ0Z0g1VnVLS0JMZDVibFkyaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116237),
('GnNefBZOwEz50oFhFnbVDILGYkOUEFpiyzBxggxn', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT0ptckxteDRIbjRyVTV2dDFwMWxVNTFxQUF2Z3p6UlpJRGJLeFFTMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117617),
('gnvejKersUssM2LhRyTE7rI9reBMeLvDk6oC4SiF', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmpkeFBMRnhjZ1RyV2JGdng1RkI4Z3lrbkpBd0h5VTRiZmxmYzhHVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120911),
('gNwQWhAvUJJByW5yDoLraLwuN9S3AdoRsmCw8DlF', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3dIYnhYMzBkRjdiN0xKVkJCbURubnhwQmw1UXRkODBpZEJicHNDOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122297),
('gReVmnYJc0LCVjr239JLgCb8ZhrP1BAmKFS0vrJV', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWtyS2hnVzZ6RzJSVkdaQ0c0TWNGT0VveG5ERUlVVTdhOHhXUHZLUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116207),
('GRHMIQ5f94vgi75zFxZXEVmROHns2SnkkK70FMUR', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiakJNOUNSZGdhanI4Y3A1bjFTQUpVMGg3Zm9NZERFNU4wV1V2WVRaRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120050),
('grIbE2cHIFWJ04Hn1iwJ0rLGa2eODc5CxZrVwFEt', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiNXp3NjM5VFdiQzNnSjk3WmloR3dyaDBmd2pMN1ZLaFJpR2RXcW84aSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789123108),
('GsW5dU89OElWXdpBj9QY1sYUF5sCe22wwB0wYev3', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclVGWUlsVHRrekhVc05FMzRNeEZvcUxIZFQ3S3prWklSUExtVXM4cCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117917),
('Gt8JgiRLeSSGGKfhXVMOzAjgCVx5goKz9A8uGd5G', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOUd0NUFnR0llQ1QxRmN4VmI0RzlwU3YySXNQbXZQZ0Z3VDBKYUF3TSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119657),
('GUVR3WlK5wcAqoL3RoX71UpcW5LGYgcfDOdqAd7n', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzQ3alpQRTdMNE82NXJqb0xpOGM4a1NHOTRnZjdLUGJNakcyR21JZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121067),
('gXC2e9xiQwJ6z5BbCaA4DTU52s7N31R2Z2kK1eF6', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUUExb3BiNHZJU2MwVTVhM0h0U29QT2NUMU5VVzFxQ0h5NU1Sa1hrZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120467),
('h5UKAA3XUIqHrXuJkeYaXqLSTWz5Yj5Uu7fDpHeT', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0V3TTFOWnhkSUQ5bXBJS1ZtM3ljaGJtRXlodTExSmhlcmd0N1FYdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122029),
('Hd4lNK3JMijuBtmiQbEohxibKS0iYQiiC2RjaIlx', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT0xVa29xMjVsd0tjdmxLNmttWG9rZkRUamRBQWVoNmk5MjdzaGtSeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTAzOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PU1hc2tzJnBhZ2U9MSZwZXJfcGFnZT0xMiZzb3J0X2J5PWNyZWF0ZWRfYXQmc29ydF9vcmRlcj1kZXNjIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122895),
('HdAtv4U1hB7wMxmrfwCI71fVVNQq7gdHJpeiiXRc', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidloxQkRYZzNWeFRtZUtJM2trVDZpS2Z5U1hTN2tnSHdtUGdpVWtyUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118997),
('hdyTwrs8wH7PGQ730BUtZoC0OffTAykqEPlnmqXc', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVzg2aXZNaVJ1aXpoakJtcUFkdlhodnBDSDBvdnBQbzlRWjBEeVVkRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122627),
('hESACPg56mqBE2xFDXoTtEF014JH7hxbDKBkiXvK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoic2d4QXVBOTJhUzJQNnMwZTVQcndUMkNaUkY3TnJvQTBaeHB2eVhGVSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133464),
('heYmqJqkTpXXRC7NmDFxdI3WXjo0EtaYq3qmG5TD', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieXcwV3I5Zml6MHJ3M0ZkMWJzVVZkZzhOVm5UTGNWdU95N1NtQ0hvMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117917),
('hfceNEObkD3aZYjys4DXhJgi5UGP6mQxTJ5SWE1v', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibFE0cWNLWThPNFp2UlJlOEFHRmpHTHJMMlBYZThZMElJc0NlVkNGYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118967),
('hg27IQop9ZWtxKHe2ZHvGafdjEW5tpAegLtI829F', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmduVXZlbTREMUhETkZ1WldzVlhwS1pFckJrTkRFOWVXY3NOVkFpSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117467),
('Hj8zhOJ2xrSNHTUJlVWjy97O0P3uJtVE0a1hJBDL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOHc4M0pDSkFnM25RTjJUYVAzZUxkTHFrcjlCMW5RS1VKWWswWktyRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133298),
('HjyqesWhm6t20OGpyy9oBvrhMEoRV31gOweFCxNc', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaG13bjJrTEg0VG5yT1pzRzV4RFB2ZFFuNkVGcXNjN1JUR0NSaXdlYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118037),
('HMETZbfbWPyoswd5zRXgOUXgt4Yw9rSsbBcq2zhu', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0U0N0NuaUQwYkkzZUwySk9CQ3R5Yk9oaWF6RmdKSVlIRVNTZmNpZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119417),
('HOjZIYPicVieX6UKNpPE0IvYjpIOCImqaEcpC98D', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOXJUaU5Tam50ejlyNEZxV2tGQ0pYSk9YSFhSMVpXcHFMODdudXBRcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118337),
('hOkwU24d2HT5gdbNpSPbZsMHVQo5IRZ4SntJ6CZ2', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQmRyUHJPaGNLc0hPVndGRWI3WWJxWG51dUl4dHhoN2ZlSkxwVVpZcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119087),
('hQG0xYIvq5PAGelUbMctCOttivFxeeeKVTUIOu5D', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0dzbjliTjQyaFhqc1E3M0JQSUZEOGdtSFJvWGp0YWc2Zzc5ZnpqWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789123009),
('Htyh1pM5urkqp0K2ekQmNr7fUR6XiSrZEruJueOd', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjZ5bUZZTFRWTktQYXFTQ3VTT0VDQjAwbDJ1WG1zeTJRVFo2YXhuMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122979),
('hueIjCi4G4LEKSOoO7zg5Qn2nLLviTDRXb4NCIqX', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSlJySmRmeEpHZ1dZUGFxdEJXZ3AyZU9CV3ZLaE9SS1Vsc2JVZjZydyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118247),
('hvc7cYiKKG60Rrccg85uXcbT0KJDkRxaFq2WB0TM', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWZLemhhQnMzQnRXdzJ5a2ZoZWR4RzFMMGw2Zjh0QXhYNENNQTM4YyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120912),
('HvfTnGk0ILcCYFg63g1UfIYaPIppyTVIgFBDzvE3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUZyNVdJMldnOHNLQ2FRS093OWdCUUhHZE0xSmFQS25CajdER1c0UyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122860),
('hwPHuqb6EnIQDZafRa6Lz2hdyBoQ2ZGLpGCZnXWg', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmNiTFFIdk5tS1UzZ21VbFpDUU1ucHRyOEdNdW9zRTNMVXFyaGdZVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120822),
('HWRhIJbZvqxWpcA7UMxLwWbcFdWxHLivb3mvBfEQ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZm04Z1JRZGIzR3VQbXRhQktMVkdpM0hIOUlzMjhJZFA2Skwza0o1bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789123286),
('hwXbdbOZJAQvL0wwEEnZYTowNs1lcYpHDxtMeTlr', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGNHVW94OXhxVzJhN3BHSUhqdVAyYXIxVHliQ3NtaU01b0R4TWM0NSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116867),
('hy9d3VAlcUPeTRtPpMo01u5rP4xVcfKmPcuFLApu', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiT2JaYkFSaVZaSnRheHBZUkFjdDRrRWhXcENua0N6aG02akhCbjhhcyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789120450),
('i6wdPjrgXf1wz1b0shsmiYK9wgrf122udQNEdjfN', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGFkVk1DNkczancxTVFlZEJFYVdRSU9MRkZQaUFXMlI1eFh6bnRMbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789133423),
('i8C6BsGgWIn4mKkt5pXLr4g1ykvSXnb16cySgb7c', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR1B1d21XOWN4Z3JEM3p5cFFOb2ZoVXo2WFFBMUp3aDhTUFZtTWhPaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121490),
('IaGvCQgDhmtDWJNEMvg4Ff7lbGCofaWt27j137sw', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2RJV3RvYkdSRFJVTVBoNGEzWXBMcHRLRUQ0NzcwNkNsaG9RSGVRdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118727),
('Ib55n05W7C1tzhvZXsnbshENC27dxa6RdBdk3BWP', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGJUQ0xTejR6NERMaFNscGJNbWtEZEZEdVQ2QlNlYVJqV2ZJNkFYcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvOS9ibG9ja2VkLWRhdGVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122776),
('IDNPWTLbOVFREU6oHEQSj2YQR7REZ0eppcZ5GfVn', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVjdsV1g3eVhyVmVoVEkxa1A5dVhQMnJ5ZTNaVVNZaUZnaEdnTjVVUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117317),
('IfutM9I0UFQUnrMzeWMXl3zSP1KER5tQN5DZD7sM', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia1l4SDZBU0NUVWI5ejZ3YUlzYnJFdTFBUHo1V0pSdDJETEw3eFA3SSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119869),
('iGzEawIPTtmX4njUO8ru66wLIca1qBL7UC9iDC6L', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN0FkaWl2TmRvZmF4QzgwMU4xN200Q0FLNnJHekxYQXZPaU56TWpleSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116207),
('ikQCaw9MDX0gQ96XzRZC5go4ejAn0AwxsG3ps9Dx', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYzVUTmVPY1hpT0pOZ1p5ZGNNOEJzRzNuSUVpeFZPYkduNGYzWGZ1SSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120707),
('INdtj3rsxqhNUGyM6PHLLm0QBtUjku17RhvQUYuS', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicUlEQ21FcUtWWHAzSkRFMjZTQkh3TXltS1hFQm1VR040TlQ4ZzVSSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119627),
('iOLoD4tjFWw6yeZMTyP5AhprgBVpDAWQU3zaFNw4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMnNmVHVOd292TEpnY0tpb0NJQ2tmY2NqVzZyYXJXUUtvcUhhampadiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133563),
('iPmARdVfvgGgJrqewFli3wocvnhcHvzNQH76eZVq', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTFlTNndNTzJXYktRRkRIS0JuVlc5blNCbVE4UWxiZkR2bEhjTHI0QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122267),
('iPS9H8UbXvh1RBVxpP1FIo6aa6ArwFqhT9Jj4QE2', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDJuZ21WV3RiNmNUdk1NazV6bGNWbnJQT29jYTBkQTFWQnREaWNaMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121549),
('ITAB0cgxtyVwjXylLR7BtwsmR1M11spuZfOUaxA4', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSWx3cGFlTU94anJFRGczM3hmUW94QnhIVjh6ejhMcXFrUmk1TVlqZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119357),
('iTckqCGo4xPXPP9CPnCTbNt7x6QBeJhyBhCKE4Yi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWFzcDFWUFRnSGJsQlhpak9HbkFDRGVvWFlBZ3JuaVVWNEFNMzg4NCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133269),
('iUJDDJHpKqy92gEQfBGYUuMZabCCRbbeVEEE4H7q', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidG9ZbEd6ZWdjUnp2SXBrRHUyRHRlRFZBZmd6aG42ZmhReFNDd2Z1ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122838),
('IvaVR2Un94Lz3ZPjbNxlRPwxSFPNUPyO6qPuiQ8w', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWtUNlc5MkVwSFpNN3VNdDA1NDhPTDhJWG8zRU45N2p6NjNTMTdlcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117887),
('IvinO5kKInCdjx6Zs6hIBAwFoT3azQPWkZQpdfqk', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoialk1ZW1nMko4RWJDUHFvMXpMQm1vWWI5T05KRWZYTlhXdmlSS3VuUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122658),
('IWy3Q1fsRaDXzlK6DMAm9SKQB9s4Y6h5QQ0YsJES', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZ0xiWEVhTml3MVNLR3RtRGF1S2ZOVnp5TXBKSno4UVF1V05DRDNEbyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122822),
('IZno6ioV5JnkKw4Fc6Jobf3UT8mCmlH3GkKYhD20', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZG9CeThTWWNWejFoWWdVNldaeVBoRm1NNVI2RnlTNkRFZEZyRmxZdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121250),
('j5ppFG0SMm48SBHbMCIsz0MBBqXj6DJF3QfifZI9', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXlkQlo4bzlUZGNsV1oyeVFEQUJJS1dGeTFYQlZIUlVTTVQzNzVtZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117017),
('jFMcikMULjvjt9XU46Vs98O1zEI1b9XCoIgXDIyv', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieVpBc1J4bXd6QXJTSURwcGJDUFhWZm9rSW9NY09Kd0ZNdHZud01QSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118127);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('JFsokJooRKhEyqPLJfcfM6YIBJXYoEVlsSrNNrOx', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSWprdGhnajZ0UEIyVjA0QlhRN3JPdVBuTjVnemJnek9sMTRlSnhDQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117707),
('Jgz1IBLiVFFBeMKWNumIBdMGvowho3k42Kn0IVor', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHpFR3lMSGQzZno0enI5ald3UnJoeGJHUjNuVW9xcFRvak16VDZVSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120851),
('JHtnotgBy5tyTR3KSd1OmIflSeigKWHmw0il8aor', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkhIS0RtanlHdTVRNTBKVjZrWTRQNVdOYU5jYWxCa01zeVdWbHBFbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120942),
('jjEnd5ec0oSbRdZXfkc7nO0ImozzVDm4kznVzh4b', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSDBZSHJhMUZrN25IT2lxTWR5N2lRR3c4RWk3OUVRZTJpM05yTTJkMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122357),
('jJjQLqeTi5h3puXKzJ3YQbvZDarX9HipLKcDv2IA', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUTNEOXV4SGhhRnhCcW5rTDg5WFlURkg5YU9rOWI1M3ZBSlRJdHp4OCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121789),
('jkn1kEM94eSuwskXsiqAXZQkba1HDFuve9doHZ2P', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMFNaZG1WU2Z0WFQ0OFRXd3FLVGIwUTNEMGNjQWFkUWtEWUtUb0twVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120852),
('JNj1LZdYGhSszyCfm4uAlug7wOcHCCYVuKUJemJ9', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibDd3akpGRFJiOXV4Vk1NTFpOaTRvT0tMSjBpSkZPaWR1N1lzWHFBayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118217),
('jS4Z75Mnwc9mRWUaCYU6UwtMThJvMmAkoKpPsWdn', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQXhsUVNxek9VdnQyR21BNEtDaEFKZW1MdzNHb3dmVXpNeTNCMHhUTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118427),
('juktD7nOzZivjYiw8phb6Epc6X77AjFxT3CGcCpp', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1JCSFRteXJCdHhwV1doUG12alBpSUlFVFRnQ1hpT2dYZTVsVDl2ayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117857),
('JVJg9XnnR3ol57mFd5HccjfBvb9POs3whMx0tXsy', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieGw3aDI2Q2Z1NHNXQWxrc1hNTWlndGxQeXVwcnpTZGltODY3Nlo1VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117467),
('jzMiRlePflOY7xHk2l5Goj7bgDoUNDqqmpAobBWB', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnZ1M05HNjhDWkpFRGlMelFwWFVtZ0daYkNuVngySG9IdW85NnZoaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120527),
('k14VJLU6LWi7Z5CjP2g7veZqQd7yTZ5VZw9ljGhR', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRVQwdTlHTXFpemVzM2FLTzR6WUxzSzlRN1FENEpxVVlwVkFuZmVsMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121042),
('kAoYs8yfoiAmVDwXplVB3NkeaTzDAPXM2ItH0ObY', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZVNGNk9ZTXM3RUlnRkFDMkdsdHB2UlVzV0NPaWNUSmI5WEt2aVBqSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119027),
('kATxJXfBJz3t5AU6KBzzg29acDfSOGbtjO9waL1e', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUNSbUVEREQ2WldRRXN0dVcxWlpieVF4bGhPbEJibzJJdkVvNU04NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122568),
('kCcgNlDhteg23tPnZ9xB1k7MxqsvDARkt3dw8g91', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWm55WVJFcXVNZ1d0dmlweDVscHFFRTBnRVZkblpQbjlHTkhCQUMyOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Nzg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL2Rlcm1hdG9sb2dpc3RzP3BhZ2U9MSZwZXJfcGFnZT0xMiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789123326),
('KddxRzvqpQwautFPMIRy6d4Cnx4QP7IxUUYMGQph', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRFl5Tlc2c3hvOTR5bUV0M2xaaE9lTWhsUUNoTHE0Q1RPV28wZnJ5NiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116177),
('kEMfs9iSUzEDxeDheXXrEmJ2EW9ztk4u08qDlNCU', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYmdmcHpOR0hDb3hGTGhtMWRKMm1ReVVoYk81bzAxYXdKSUJVT0hIeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119657),
('KfAELWPu98M56CpyVVRkI8nwc2ze6NBU4jkZxwIg', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVk1sVnVEcE9uVm9FQ0ZaQklRbUd2T05ncGVXQkMzc256aFhYM2luNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120889),
('ki3diopEgX8ANf5rVBJUDgI4FfDm5ZaQXZCg2Q6q', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOU5VbU5MOGNaTU1tZnlmeWlvVms2YXJGcDZBa3dDV0JIRWNnNWRmdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119210),
('KJ1mSmQxb67etlmBJTxig0pdBZ847Y3f9Ssha9C8', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUURyR294d0drc1hqY3BPcE9Ncmkxek82clV1ZElQd2pWUXNvMjZteSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL3NlcnZpY2VzP3Blcl9wYWdlPTYiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123710),
('kk91wLDPoX3IUCjVU6eqZoPxaEzMC053MwnXnGqv', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTDRTclRyUnRXTnNsQjR2NXJCM2ZDVVExd200Y0djTGVNVVc4QmM5VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116507),
('KM9Bg8zuoDCL45FTJKSKXqXXkaTDBnLv7Fpbg22Z', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTHlPck9mTXZGQkZPcDNPNnlmalFCTk1RTDczTTIxVkJ6WEtvSXdaaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121790),
('ktSHpqCcXB4fI4VgE7wkQM47Ki9lSG9ltA9Bafmx', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVEt5RWxRSTFjV2VWMjlBOUV2V0FJSUQ0aHJNeDdLc0o2N1pVdmI3ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119808),
('kuE6sX6vTFxknYeJsBcXbrnAin7UzpPiv5eS9HBf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTnRYYnpNQWF5ZVZlUlN4WDk2eWRQTGl2dGpSUWdsWHZBN2xOTVZpUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789133465),
('KvpFFaDMBlf7DAbVZYgoqJLVQnHDGxmcMa8G7NA9', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiazd2TGxEbGplVXJDQlNzbG1TS3hqb2ZXWHhMR0xRS3VBcmVsWThLaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116597),
('kWtNYlWsZ7XjKik9dpBZWaGeXE8msKStp7eTWEcs', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU1JwY3hITHJ0czE3ajhoTDlqV3NXV21nYTIyZFY1TWV2MlkzalJHTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119447),
('Kx34alDMSKNdJrsd28jD55koXrriqFhiddmZBYZL', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib3llRFFWVFUwaXpnQVBnU3Q5UVZLN1haY3VmYW51blNvWHl4R3p0ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA3OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PUNsZWFuc2VycyZwYWdlPTEmcGVyX3BhZ2U9MTImc29ydF9ieT1jcmVhdGVkX2F0JnNvcnRfb3JkZXI9ZGVzYyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122882),
('kxWQtGiKkl9iRKomZxY5iNpIeowfr1hw8tZ1Fl9Y', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjhtWlFiY2JxTjBxTVhJdGFTS3dybVZsYUhlNGpOcUcxdjd1V1V6UyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116477),
('KZsAS8szKoDywlmcOXewlHE8VkPaLb8452ELolHa', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNWVCemRTMng0ZlN0dmNsaXlVSmtocDF0Z01Cd1F6RkpNb0RVTHJsTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133389),
('l1Fk5SEYMwEnp0FPvXYOH3xAGHQieDzNDkEGMn4Z', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOFk1cWNRNFlMNzRIVUZwcVlrZ3IwNDlVMGU1RXFuMGVxSWhjYWtnYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116687),
('l1XKjm4jqj98VLR8te7DjC3ZZ5JDSn4REUKsKDMO', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQk56cjFnNmJieW9EWDRzUWtCc2RBeGtpajdoUHowTkhrMDJPRmtYUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120767),
('l22juELZNX2pXUNHX5Pvrt2yj6FNGr41Z5fix3GK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibW1RV3hsZWVFdmEyWmg0dTFVaVNlTHpRODhieGJmbFdIVkRPaUNTQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133508),
('l2AnzHsFKqasKMUhTmmq7EaymMGQqfy3XqhTce04', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQjdDT1VNNktZYmFKb01FangxMUZhUnFkazBuZXNEcmFzR3VGM1NlZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118157),
('l2XWgC1r4nUYfgBX9GnMqNIutinavoCHn0v3eLIW', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiemNDZ08wcGdkVTNHUms0dkYweGZicXNqTHFOVXlET25Gajdhd0kyaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118187),
('L3agwdNGgj1PnmXkTHiFQwxVifacIQDxjMAxZU5P', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZER4M0hTUkhZY010a0I0ZW9qNVBnV1dudWNFVU5jbHFrY3lURkd1aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118787),
('l4R5SadDdeX1VHjNQvnD8EEApslh8r5pF8D1apXb', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZkdRVW1tNXQ0NHRGWXBwVVJnY3ozTEs3SkxRQkFQSDZweEhYNTMyYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120497),
('l66oXqiZOdI8rREWG7iPxrdeoO1kzWp5IuoZRNAY', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZnRodExESGtzZkpudnFPbEdGYW5aSlljeUFKeWxqQ2VqMGNxcnhQeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120677),
('lCzbkXH3dFBqW76hqW6L0Oz2vHc6G7kaY17e3an2', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieUJ3N3VlWlFmbktLcmNiMUwwSWR6eHE0Q0w2bWpCOVNCSWdUbmZKOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122861),
('ldFGUKBC0M2q97EKyPJjWyiTVDamcU1U2hSQ9Abe', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0VIVnBxdVZla3hiSzZ0bFplaVJVWHpRa25tOG9RSW91Q3FFeHZUUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120588),
('LkArCLrGbUJjQQY7isppZRVW4jRW3FEIjjmdFyDT', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoialdITW5wc1B3RHVONGs1N2Q1RGpDSjlSenVVSjRzbTdRTHVYNnZNZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116627),
('LlVY3SpQtzquJ8QOxDZZB1L42LahkMVJXmxFUBVc', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWRONzNOUlFqS0FrYWJMV2ZaUTMwdU9aUmJVN3JWRkhVOGN0aWRyWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120707),
('lM5udJalGMcU63swpDEI4X6MQX6pUdnCtOhV89Rj', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSUdwblpwekluVWlTSk04R1c5YlcwOUY5eG1KSnlkcDdzM2VUZVgxNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121877),
('lOlMQrCmMJ28rJ6M97T4TQjSAYUaZNYVzSouhdAN', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGNOQjh2YTRmOE5pclNObGZIc0k4OE9MTURucTNjT3B5M05JN2dPbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120170),
('lozqkCEchwldDJkEebZsOjQXgdaJ1zfFVA9ihccu', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR1cyWFE5VUY3Z01MOEdLYU1mV0l0NndnU3BmRFc1a1FKSTB6MGw3UiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116927),
('Lp9YKjlx74MTocmQGH4BhQ0Ml28UCfoJt6vtOjBC', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMTZHZkQ3NGs4eml5ODhKcm1xT2MxUXh6ajhlR25OT3Q3VWxzODI4ZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120978),
('LqAvGvGIC4C2PZuA4iMOJsiC3rZiyO0OcY53jIlo', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3lxeEZoYnJESzlIbVVRMVhtN2dIa2hoZDVUb3ZjUjFtdU9lenN6SyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120977),
('lqeg3enShO5fnN5W79H62fA3oJACj9zVuvp2bgsf', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYXJIRWJ3Z2dyelJjOHN0eWVSTEdEU1NFVlpBNldDMXExUExua1VMeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118157),
('lVlAYZLyZuBsLTGTKFwN9JQus3bHY72g0kiNOMn5', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUG42NnNRN3BhVk16ZDJpMzRQcGo2MGZrZDg2RHp5aUVacGdIVXdDMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121668),
('LVQAHdHC1gjANHeyAZDUyxmeSc8LEW9k6BvmspO1', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGpnREpNY1p1eWZpMGZPODdkN1AxUTR5aTNzNlIwN3M3SDZ5M3ZuWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121309),
('lVxkQcS71peJl9LXinlNdnFkyB1jadaWKn1ASPte', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaE9iQnR4OFlvdkw3ZlE3TVZRUU05am94cEVyTWJsVEpWWGhkYUREYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133360),
('LW3s15BfuTBbrvI0Wadti8ZolMBJDJUoaXgOctPT', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQVUzRG5yZ1dBN2tMN0xTcGg4TjVYR1VQQm5pdnc4bmlHSHNKeFgzeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvNy9zY2hlZHVsZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122303),
('lwdyAk00vDJ3poQRABYotgDwWp6DolqpE7NM7WOL', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWFdmMWYycWNDTldwb3JraHBPU1Q5Tnp3cktiVmd3T2gwZ0FtNW92ZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY3JtL2N1c3RvbWVycy9zdGF0aXN0aWNzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122845),
('lXf8luVbwnOmbdmhyyCVgK25pggytRhYfQAZkBsW', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVWxkMzZsaG5SMm9ScUhXZ3Y0VWhmNEZodEZEUzcyOUpCdWdVc0FHMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116927),
('m5bJ6V7eFmgWin936pkBnYsLsXDJfZsfX6bNsS8g', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib3pZVWszQnhiMWRVdkpRVk1BOEt3UW83Sjl0MkZUZ25yTU5UNFBXdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789123285),
('M77opVGJYo1KCf3BZ1LQTm9IlzpxLv1LRXCMG4hw', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOHcyRjRacDkyNHBqazFDZ3RFdk1EV2x2R0JGRDF6OU9xcXFsWHAzdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118397),
('M8fRKUF0yr1b66gq3HKAQD7L0VuEL4JDReG0tpmo', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibVF2N0c2MHh3TDdLVkxraFFLMkJHekxNbVBmSU5Hd2p4RGJpeFFnYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123039),
('maJlBtd3XzfLcLM7es6856zA22tKsA7trBtueG6k', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicTZyM0VWWU92TUQyZ0dmRHIweFJPZ0REdUlXeDIzSTlOcHRSUWlLTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116177),
('MaJWDhz9FyKLt8x71sm9oMwWElSTdJre0trDQQtC', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibHk1Tm5KZ1BBNWxzNXUzb3FwY2JVQnA0a2xibTkyS1dWVVZiTTZMViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116957),
('mkJNp9yGNXCm0UopCi6NvyXREeFwkWzeczp3BKe2', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0ZhNmdYWnRtMzRJTUd5T3I5RnBJZ2FzbkdVYmpBMlRwUzYzNnFHTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117587),
('mPxuXoSQ3hXnLd14rvX3MsjmaylETau9OyzFQ2mJ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiektPbDB0eTNOTk5NM1poRzdVSDhaRXlvZWF4anZaTXRVMUNFRnZrZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL3Byb2R1Y3RzP3Blcl9wYWdlPTgiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123308),
('MPYzHJ4NJocJWdSdQYWOI8p3NqI3n6hmVDZbiOU4', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidTdNZloxcjl4ZnUwS1dUMGx1SzE1a2pVUTZZUTJ6eUdzSEtNVlBvSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789121038),
('MtWEGNLaSwWMBjBfiGfzfRuJaELs1J7noiYV3i5o', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSXpSc2tlSFozaEtURUs5NXBNbk1hQkNkOFU2R1VKRFdlYVQyaVJSSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117107),
('MYwmKYfaj63coZ3O5sJ1JVISO8oMIlEofmNwa2cP', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieWhpS3ZUWVJDbWlNM2FKeGprREx4eUs1N2VwalNTNktlMFV6NlQ1WSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122387),
('n1iFjmjypH2XrEAtCgMTMnbEdS6qh4hzt3nirZDk', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiemEyVmhuT3V2WTVURE5JbkJSWk1aNmVNOFMwS292SVAzQmlxTVhQSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122231),
('n3KNcVm9cuEWw2NQdrVSgIfn9xnx7psACa0bworH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWVwT3FwODBCM0R0R3VXWDhIN2dwM1BkeU9ZRDRxb1ZYSFdJMm9JdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133389),
('n4RWz7k4zBKHyqkCLTqwCxcJayT0iuvpGaqDHHna', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidkI2a2FHVE51a1pYSEtrZDZsQVFmeXNwNDBxem9GWjFFM3VveUUxRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122932),
('N8ehah0SQNltAON8xez8wEVAHvShGFAgEz5UBsgh', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiME1aWkYyaDA0VFljb3N2VWZic2ZXRm5qY0tCVTVhUW9XeXhXdkN3TSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116147),
('NaZTUaWuvvEGFxbPkz9QqmuUxhCGmUqKR2WYjPlT', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRkxoV1l6VlZOekNsd3BWUVFVNVBmN0NDVHhOeGJZTE85aGxOZ2JPQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121937),
('nb0LfXEPFDBemLrPVTGsFLE0NdOK91ZmPi3iNXcl', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiODRZOUNXU29HS3FUbTVnRDM2R3h1a1FyRmV0Q3VaUHRTRnVKd2pyeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117167),
('NB9bKYDNuqqluVBL19wQtbBqBBnPkhfTbAvsuyrO', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicUtCZHh3UFRHc2hzUXpDNnMxQ0k3MkdnZEZkTkQxdWlGVEZGMG43ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119477),
('nbAt8XNfj0yeeq7vyEmAuISG4ceh10hiPIAGe7qC', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieThQNkxKNlhtWDFGR2hBbGI1Z1pZSTBKNTRiWjJGZ2tJdFJlbkk1TyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122687),
('nCgeMQ8lsCw5ZvHulujoBpHJT0lKzZhqstdOpbFN', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGxhbGxzeEVQbkVzSEtHelQ2NnpWUDBsNTRMRkJmbjU5M1lld3p3YyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120767),
('NEh7FIVjIDnYYnRanMqfAY2xWeiC9pJWzvGntUt9', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkpPeDFZSzd0eUlZYXJmNWFXNDhVU01lQzQ0SnlEVFV3OXZQVzNCTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116837),
('Nf75MisETf2NOC02csJunAUqizSgo9iXJVP5pn6x', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYUlXYWNRUDliSzFpcHQ4TEVwRTZzU1VZMmlUUWd3UndlalVqc1hPTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789120551),
('ngu3iJA7WqogcGe0gYoFJlRFrk2AXspU5jUvNn8J', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNlJKTDg0S0haQW5zR0JNOWhjcGNySERJdHZzaGo1aXJHamhYbTNwdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117827),
('NIJz8Lj2VK1pGVuTqR4QVCiDH694RrbfXF38YoqD', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWRySU9DRDUwREtNUTAwTUN0M2ViSUNVSkZ1dnBpOHhleTBibEx3WCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120828),
('NIlO84Zvai5Lzj3WFRKiYKUiH0gq3yl2r0nYKcUD', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3h0NWJJaHk5WDJhbHo2TVZNMWZ5UHdnZzhuVXZlbkM0ZjBkS1RaVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120932),
('NK95bbDfYORJFBIJs0NRa5GUAzZ1PVgF9Xx2mP0A', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0dWc05FMmk2dWtmR056dVhoZUFTamFBbkl1VkdZdGZmVHZWeVl4bSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL3NlcnZpY2VzP3Blcl9wYWdlPTYiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123109),
('Nl6fgjKLdLn9OShvp3jjCZBP2IbNnYQ156z4ugiU', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRlA1M3E5VVFEUWtBU3lQelA2UVFWSXMyU0NHd0lOODRDWVRyTUNKUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122357),
('Nmg23TOJEDCDGefpiswECoGK5AHUmhCZY2yspmnW', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWFFYam1wcUVJY3JtNWxMbzIwakVTaHE3NFhOZ0lLN0JTMEtveVRaVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789123039),
('NnHxq9gt7zvgcMhmjfVpaw7XMbA86fWDOYxM4ddE', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoieTRKbnVhR2hOY1NNOERDOEt5TWtTbng2THpqcGpHMDFmMUU4NXFrVSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789120551),
('NrN7PMHg46oBqTAlrBlUhRAgGEI3rBtO7aYc6Y30', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWFA0R3NKOFlkZFpiZktnQk1ick9VMU9yamNaZVdxUzBWV3N2eGM2VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122237),
('NTRI9U0sL5IA0WMxl4f250oqdkMyYxlOhoR84qdf', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXRHdG9uRlo2SDdJcmRvT2FEWU1Yd1pKSnF4cENYSDlSaEpoVWdxeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0yJnBlcl9wYWdlPTEyJnNvcnRfYnk9Y3JlYXRlZF9hdCZzb3J0X29yZGVyPWRlc2MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122875),
('nXuFUnFN59EfygxOkyJVryvQDHg4RipqjlvIzYco', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidFcxZnhMS2tmZEFKU29TcXpZNDRKZmRaaGpWejYzN3VHZWpFZldSNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122301),
('NXy9mX5XxikhXcHBNUSH1bUR7hoCv7flR0aFkz0Q', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoienNscEdoZE9TeGZmSHdCSXBFbDNaRjZpVEFkVXJuSDVMa0JraUF5cyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117677),
('nzsxPINoMo2AnKVSc1jStdBtZmMfogC347EWy7d3', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTlBXa0tCZ083b3VDUmEydU1aMVBVRFhoSGF0RGI5VHkxU3gwdVZWNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117497),
('o5frkWve1qRQ3zpjOs1mDJS9bOoPbwZoou2BRzYQ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHJGSGd3RDltMjJLRWlNYTVKY29Ta0dHZEF6UVdDenQ2QzVGNURsaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117407),
('O6rsyy6l4FjTV4uhN3q27mU79WFSsaWK46HJYXHh', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkxQbFdNVGc1UUdiVHF4bDhLQkpyaUV2YWkzRUlrdVlBRFROWE9USCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122597),
('oaW9vEigf5zVMXRObloRxdWDoYbHXqGf1GjsD9P9', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYmtOYXVWTnlLaGE5a1hQYW1QVVFteWFOOUE0SGhkOTVpenc2aXdDbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120617),
('OBa34IfoTAa7LLfiTPgQLiiag9rD1Saoae4ZAyCY', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmJXVGRhbkhtSk9XZzhrcmtXd040M1haV2dlVTVBOVhMcHRCMld6ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119327),
('oDIuiqM7zB6ByYf6leUjDXevZIPhczSQJsRcXdXQ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidXU4cXFzTVJhRU5paDJMOE5MWDVkM3lkZGxxSjBUVmpYcFY3QktISyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122203),
('OejTUr3zAqfguYMFiWX60vEMRm47xwE4I7RhybmF', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGg2eldId1VaWXFHMGVzUXFLZmpDOXJBWFZSMlJ3SVVhV0RMZDF1bSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121968),
('OgjRkGhSmZGzPDjVp0jN5BVRZL0MsrDO1JhjKxoz', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZEhSQXlCZVcyMkd6MXVXdHFSN1FadlBRbVowMUk4QWpUWDYybWQ4VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117947),
('oizQVip5LE4wBkEIqSVdTh2ityCzBkIZtM5lS2Fa', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVEJoakVnQWl3MUNZbng4VFRBY0tTWEVZMGhKNFpBb3JYcjQwTGVYWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123069),
('ojaTSTcntQu6ZHHByA82ZSpPvHUJj83F8sdIfCCD', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVBpSjEzMnZKM3U0ZHBNQmxaU0phN2M4N2pDSGp6ZXd5bWpTaW5KTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122861),
('OJmAtwDBnKWl79jEihGYeK96slahMpMobhMcFNl1', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNTZ4OVc1Z21YTXBpWXFnU1lKSGNSTldEZ0k5UWl3SlJnVlBrZ3M3ayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118307),
('OljBZGseghQbWRP0k87hQYpFK6yi6asGIXYZ5fUA', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnZ0MXg0a3Vnbm9LTGxXR3FvaWlPMlBZckNZS3FoMVNZUzB0NEx5VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121429),
('omcKJZUWhDL3kSvJXQrPrJagbL85AFGTyTheuxGs', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN0lIbjdSSGR4REZoRWNUMkVrcDBKZjRmWUlTclRyQ3lmS2hMZGFQTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvMyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133367),
('oNN7gFcgNIYAhNoP1eBOLQsgZvS6OyX4BIKAukTQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMlo3Mzh6MzdCY2JSVzd0SDczMUVKZlNDWHlSTFdnNjVpTW1BRkY5byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789133268),
('oOcNPmx6Hi0qFOycYLHiGXCRHC0kvtpmbjhtzSdf', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaVA5c1pkWlpEQnpXTEFqQUMwYmptVXFTMEdNNTlyeGFUVE04d3p1NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121794),
('oPA08yMKo4zJVekVJyHFlzOi9jqeI2zbkKCnZmng', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRnAwNUc4Vk16N094RkZIbU9LcVRzank1bUplTXJOTDRUVUlzRmYxOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133538),
('oPc4LHNPZlv2T2qRwNeJTCOPzAFWgnO5bPFrM1zs', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVjJFdFlqcnhCcm12d0xoY0dTTTNRSzhHRHhVTXp0aUNSR0pWWFR0QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133418);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('opIlndtzKhsJiCoCMUK09KMG2oHQmyXVZ0ArfnDp', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ1M1UjNhd3V0dkFmUFJnTFZwejQ3YTU0U3p2OG43bWllSkV5NHRMYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121937),
('OtBVhaDaB8oT3tWIdZT1gTZesoHmzzVVBBCnwvfw', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUIyVmZVUnhBUEFLOXRDVWgydjB6MmFyR09acm5aSXJ6bkd2V3BLVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120791),
('outYR4ygX5imfNDgxAuAT7q3aYoX0ZL69Es4jTTN', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN2NaMldFVTNwZlY2cFcxRWZ5c0h5T1cySTJtRG96UWZYSFlxSFlwMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120230),
('owDVRzoJfQbgWhPxtlkGNA4WAM8c7O0zpESlz1gS', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVVhTMUsxV1FEbWpNaGtpZmRxNk9HWWV6eVBJbHV5N0xFemNNZDVleSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119777),
('oyWTqxcmjmZQJbEARQILUnjjuBai14i9ZmQsLY8g', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN2M3Y2FUbkNIWmdjUVF0Mms0d2dNU2NZSjlIQWo5OUNVQ1V6Tmk3YyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120821),
('p0a1i7lkjxtwnEIkKKNf3SVG58gugOqTyz0zo2hY', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoieHhEYW50MDNNcHp5VjloR21nazBXcTQ4V21FdklWUEU1eEJOOVFKZSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122340),
('P4hF3sJEOYk8TnfGKIBE0jYu8IIDvPlAoGExGXq5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibHFIYzdGbGhZTXdPdUozRTlsZjN4amlONUdPWUQydFhxZlJTVmhlTSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133563),
('p9UgKbaCZajXaCw4w0cw10kG21geKLu2cLVPEa7q', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia1VMUWhXZlVBWnZLa1A3TGhXMGlJZDJ0WHdacUtNOWhxWkMxdVBuWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133540),
('paVpdEBnXoayWIgfOmSa7zkbikrGRkPIcaSTpIQB', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYUR2NmZBVjQ0VG1hRGt3aVU1RGdwR28yNzRsbE5NazBvbW90SlZ2MiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116897),
('PB9n9Ycd92bm5hzIhV3zSpEyNSUMNiNMxEyqIZRP', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWHNGV3E4aGxoZFNhWnkyb3c1RDdJSHY2RVMyc2I1UjhOUkJXb1V3UCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118667),
('PF7AMTknxuLgZOrKzUhLOST3IAiPzlYRhrqzHLzf', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN25vamg2WDRUYmtpUTJmTVQxVTZGMmRHV09oVlNpWEljemkzTTE5TSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116387),
('pFmSSc93GePmjgRtmcDhk38ftvPxG40fb9hcdaSV', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicnNQZUVWSzlkMGpsZFNoSGQ5WTFHbjFSUGNNdThVZGNXUDVOZlB4TSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122661),
('pGiPE8z5Mw7EtWW23eSzHx2itfFYQvkPHQMAtvPp', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib3l3N2hxUExwOVFtVENnVVRXTG9JRUM1SUZkMjVXWE5jdlZuWWFYMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119026),
('PHAwaMESvZUkAtEEZtQhx6IY8aQFUrt6t828YlIJ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaFh3ZEVjSTNLZERGNVVpbzlwd0V6WjNrb3VCdE51aE1SUUJKSW8wbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL2Rlcm1hdG9sb2dpc3RzP3Blcl9wYWdlPTYmc29ydD1yYXRpbmciO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123109),
('Pjfzn4PrdDp9bMSGWn3KPM0QxtiLXedGOatv14lF', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidnIwbVBKc21QcENndXpBaVhVMVdHa0s0VW1RdkFYbklBZnl6UXV5aSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789121792),
('pK8lvZkHsf7SQkEFWaZoowXP4vVz16vv3OcOI88y', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibVJJRW5MaXAycWt4elc0emhwazNMU2dCdXF6bXMxN0NBOVlXd3ZJUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119150),
('PLaG9ooMiiRb7SPcAuVeQ7rPoY3WBaMvAxaJAloo', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFp0Tm9NRlcySU9ZYUxSbXFHdVVpTm5BSlh0RTNFdGhJd0QybExOZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117647),
('PtAw5IxyGPsv13OTOAXquOlwIc6FXeHBQBYxNdLy', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjdHRFZLcmVDSFF3d1NtQm9aRlRrV0NKb3FtUnRLYjZPU1hOdk9VdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121157),
('PUDH3phtpaiFCPuv6Htje1yBrJ9OtRGUgasDMSS5', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYmlIbFF6dmw4VnVZQ0hUdHpWYzhPZDNneDBmT2pNd1pTSVFrZ2JMMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122717),
('pXcG5Gf8N53f8cJDgkef8b6SCZXCHUycJ6A1MIQc', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXZsdjRIaFhtakpiUnNEMDRLb3lKck9uSEJNWU1QSE5KUVlGOWJYMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121609),
('pxQpbm6gC5z1njVF4l7PBWsL2tW2r9ERFvhMoqzo', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXlZVVRYaDNvTk4zQ0ZkOTYwdnNwRjNDNkRkNzdrR0Vxajk3OHYzQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA4OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PVRyZWF0bWVudHMmcGFnZT0xJnBlcl9wYWdlPTEyJnNvcnRfYnk9Y3JlYXRlZF9hdCZzb3J0X29yZGVyPWRlc2MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122893),
('PYqRA33TcLHzbB4MK7WjlcIX94VMl1FG07oCO12f', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiY21pTEtud0pGVExTelVmcGphWURMa1FwSU1aN3ZOYmRvWndOY3VMSSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133268),
('pzvkmAXzo0OLZDJgdq7Y3NJRzLHyzUrP2ygFGlwg', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiendRenZqSWVhV1RrTzNBcEk4QzhKaW5TaW5nU3hBUGczZnhLWGQ1diI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116357),
('Q0fUMDGPVS12resFTbTIUqDCUsxrWGYeuBR8tJZW', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicG9ndDh1T1FucTAydDdsTm1DZWx1eEJGdndvU2d0TXVlMlFreUdoRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120948),
('qcRg6roFMthG0AS914dIX4zBepwVdXCNmN4PI1hV', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNEZYUW1OaEJVZGZoUkdhcEZJcHg2bkh6ZDU0NElmcXZldlJaQ285aCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL3Byb2R1Y3RzP3Blcl9wYWdlPTgiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123109),
('qEO0VfL0SKJp0JYSjsZlqT89nQAj4sUhNnD2maYt', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWEFqS3JXWFhrQ25vSHhMWERIUkZ3OFVoYjk2bXBab0FFdmVQYzd0diI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvOC9zY2hlZHVsZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122663),
('QgT6mYd4GbLbDk6gdjKiSJ7Eftk4yULZEXu2dpyt', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUExKMWhDWDI4SkREV05DNW9YOXFscW9XeHgyaUNSdjBkNDE3YzJDZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122079),
('qhashjBUMO09ACDJ69ip8slw94NGVU4EZG9Hvk42', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHBralRQdlV2RnI1dFI2dzRqaXR4endUS0VxTElKODVMQmRMWG9lWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121729),
('qhk8jMcBFgCbsrtcYsd0JlWfwKpsOyJfw13ZtWpn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGFtN2piZVdtT09waUU2SWsyWUJ3MDlkY0hQeTJldXUwZU5xVEI0QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133358),
('QI5Hlcqx0val0gaPy7M4viUfJO1ghmeAehRo147C', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVWNSQ3VEZ1c2R3M2eElGdTBHTnZwUjN1NVRpdm9USFVTWDFYeFY1OSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116477),
('QIOCQaW9wZZsYMghJeZmxQwKwsnOHfSMSqto7AkW', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidk50bXM2b1JoN3UzNE1BUnpNSk5YR2UxRERYemgyS0lWWGRVTmxTYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118817),
('QirOuFFBQoUv8CIIcpkh1kYfFPIz3BjEnxR26aix', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWjVIZnhGM0JWTkZQZnFnbW9BWkJlazM4dU9KNm1LT1RlUm5qdkZpMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122627),
('qmX0G11txXp8Zg4uTqQfzw3ckVXUvnUQMpPk8tVQ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ1FTNEhoeHVzWXJVbndENXJwdWdsbXc3RFRTZjIzUzdjbFJqRlJvTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116297),
('QnFE1UHaTrx7roOZzgLSUfxmzRpQTsHvtEd69fbJ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNXU5ZjVwbmhnSVVBVDNyS0w1QU90c1prUGwxTWwxaFZkaW1ORGxDSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118487),
('qnGA0hZjcROvb2HOuek7DNhOcAyaMm1YCs3wQHKZ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGpPdVU2VlJNclNOaldoYnF6bjRSRXZMVkc1SEdvOU12UXBreFdNNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120169),
('qnwP9H5DEiv4e3okQp48A1ITwqYunoaicSx3ATgw', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic3g5bGxKa0tMVUtqZFpRUlY0akVacnZyYUNhaGhQOGJsZ1h1UDBRcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117347),
('qrcUkJSiyElY7egazaqtVRLcScLEwjIN6x3C9pO6', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0dCWjI1alV2SmdZQnM0REdUT0JPeHdmRUhnQlcxTE1pVG5pb0ZnYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120557),
('QrKZ2jw15RkUX2z4qGRFi4IvixuzgWMuJAdJXHlp', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaVN0SXBualBrN2Q1VnhtMUVwU0c5TGlvRWtYQm1qRWdockpuaU1pTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121730),
('qxctdRu3VEbELioV6TV8BgW4dP8rPYQwSWwPSY4o', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiRWxQUTJiQVpLOTFQWHhBZ3A5bDJ6OTdTNGhpR1JRUUtiUUM3Uk9neCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122226),
('QxR4SHHwjhF5bd1enupim5vxYwBv5djKR2Ri4H6x', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiYkZaWDZ4czNmWGMybW9aQ0NCeEUyNEVaT3Y1NnBpQ201RW9RRURHTyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789120683),
('qZN2ToJ4ha4SZmxCWkcPtzP2DtxImmTuroTutY3J', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0ZoZ2lkRmNleGh0dDZJSWlZVDhxWHNvYnpPNXNRb1Z4OGx3NFp5MCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122417),
('R3y2MvISHYkVXb33Qaz6Y3zaBewzHfjTPND8Heq0', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0JIaFlSUW0xa2N5UGdVU0oxVGFHdEd5NG04U0xFa084d3pPeG5iMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116567),
('R8ku1FYpihQTsugydn9ogAjqgb6FSD4H1Y9qLy7p', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSW1sN01KTDFRVkgxQ0tLaHgwc0hLQWR3dmR0YTBjY0M3WVlaTGtwbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121877),
('rB39NJ5cDlfRDKSSOji7TeQBMxFQBhy63zozIfCI', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkNTNGxkd00wVXNZVmVYNmxPRXRpaHp1WHBZbFduMVByeTV2d1RvUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117527),
('Rd1Wm02ZDHOAXKHmxoZsX6uIbjGVWc5aow5PqckU', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibzJESnVsbkZpeFdYRWJnYXZCVFFBMzdQdlFWZ3hGckE0c0RMTEcxQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121010),
('RDcxS0il5ypZE2AwcSyQDLfqHCxDhPUFwVdZQwwu', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNjZoOEtlbFd4S2hGRjhhYXBFVUs0TE5oUFZoUFNzYzQ5NkdFcVRNZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120349),
('Rdj1a89AIhBqONwnMEUKsidN4BtVl8dFd9OB0f2a', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFlhODZ2ZHc0QW9tSEtWYnFaUFUyR0hJVGk3M1NGbVhQZENhQW1CVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122297),
('RdXBFAkQLbIjp9RVgj958PbsY4CBKHYy2dLoyyCA', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoienVNS0FkWUZsV1RJU29tSk5vVHZIa1p3Q2pwMkRmQlFhdkQ5WEtUTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119303),
('Resq9NH7qcMfhu8ZquFaBIiwFj1YjwPA5WUZyNjA', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicERoN242U09uQkxBYVpwUkhuU29OUDY2QWpSQWpuUHJtSXQ1ZXZuVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122658),
('RibuO5TUNr55ywDo1FCRnszVIfdCOMu8GCM28YFi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVJKcTJ2VjNXcndmUVV4WkFwS01XdGgzYk1MeVVQMnpOQzlhVGVtbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133328),
('RIeZg9kwRq83ALWf6f1Vblmfq4J8vykKBWNJKx1A', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiekl5ZWt5Q0xuWnBWRllHQlBLTmpRUWJScTRuODh2MHJVZEhRQUo3RSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133271),
('RKL6s2xEKTalPzvg9g5rhJxyx5WmqQjDZwdCglSV', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZTVxYUFZUmsxa2R5OWlZYmlZVUxZNEZ5MDRveWdmTDFBR3Z3cU9GZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122932),
('rl1kzs1HyZgSFKPogfoILZv5fvCCpnFExMu5cZ2O', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHdmcEUwRHZUZWY2dFE3YXZnQ0pra0tjZm5TcEZGTHdnMUJaZHJtYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117587),
('rpPuSMxCw3cKUe4wnBDG2AN1wEgvATrB1EVf7h7I', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieXhaa3g3QWpENmpvQjBWMGkwMmpxRHpsZXFhVllBdTZneG8zZGExcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL3NlcnZpY2VzP3Blcl9wYWdlPTYiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123308),
('rRlZaGv9pL7lunymKpVBroBeKYdTaNJ7TDH3nAm8', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGxOUVY0ZDJ3NjM1aWxLSTdYZGRuUHZYMHVnUzVUWUwwNDF5R3I2RyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118607),
('rS5kKgpUA6NqNSSY2MQnky5t6YAJio12ilADKQ8x', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0dFT25UNG5OMXN4ZnFWVVptcHUyUXc5THV0OWR0ZlRtWHFLSFBjRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120882),
('rT1hGC9chGcRZOTlZUaefC2D3ZWuCDKaYdmNRz2Y', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVzQ0T1cwWHVpRnJYcHpEYTY4bTc0OUh4SFhCVlI1RmpheTRJcWRnSiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789120782),
('RxicujPu6Y3kZMF3gIPzD1nebmVitwMM2XtGk5Th', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicnFPUW9IVVNzUE1HeGk4QkhySzl6ekVZWDA3UmdUMGRoRk1MQzRyMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119269),
('RZ0f4u5mWz4nu25qFSTAovvEoF66a6Bgr7TZj1Fh', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWDFPTnA1RWRSeFBRaVFZM1hKNm5hN01jRzVSNFVsUDBLVUQ5VE1BUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118907),
('s2OtGNzhiJjTpPML9vJphhhwAsAyrGAtN4kzpRFC', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVlRNVG01MWdzNG1uTEtWOG4wdkZxZ2NQT1FUSVJMMTFOY2hPNG9LMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122807),
('S3xl1EdD2ncKAapeX5IhCt9vHWOTaYnZYEbnCSqJ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUUdIME43ZWxtUjRQRWdYaTh6VW5FckQxQ09WZ0E0TFpGUTZvVGwwayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116597),
('S61hWcENLaziCL9dgmNYNRZmFlK3iPzPt4b7SloN', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzN2YmJLRHpvYU5YNW9uYlNMVVZZWkI5aVpuaHg4bmNtTk1HdHlEMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122688),
('S90DtmntMwW3RSvcOi2Qw8zUcM5XrBnOks0QTrNc', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYUZBZzZ4RXVMd0hkYmhwYkRJdkFqVUhWR0NWWG5SZnFlOWJYM2k0VSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118097),
('s9oV2XVwQjm6G9QT9zUmSG8HmDh43mnB1Hnp1Xez', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicEZobExyblEzeUhyRkRNZElYWlNzaloxekRRNVZXWnRMODEyUGpwbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133538),
('sCxO8J9dQYctRmc37yOcapo36mLekOuPRuaNcuhp', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRUdHOHRCak5LTldXMjJzSkFrMUJlVFFIaHM0dXhWUkVraGE4ZXpYMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122777),
('sectPtEhvumZX7NfhlDAO69pSoCeYjUCC7QGzplR', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaDVud05pYWtWUXVrV1NyWmtHY2hpVHppZEdVcVdPUG01ZHJhUWY0ayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116357),
('SeGQjXkS1qSnz8HhYuf59qNoRaiRCztJqgKB4WAV', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0lRaGRxeHpXUlRZUXdZcXFHUFVIUGh6MEdFc3g0SGE3SEdtTzhYcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122837),
('seyyGfnpyZV6uB4vnoHeacw8LMW73Cfs11iiyVov', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGwwcm1ZbkhieVR1ZkZMYjdja2gzMk9ZN3lwNk5HdGFMNWhoSG1rbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120797),
('shtt1ypnRVriplETy7MPHhsW4y24rZqetHfWtpUj', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3JIb1c4bzFCWW1hakhzMkJRUk44b2taQ2p2cHphMXBSRlR5RjJFMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121369),
('si2v7a1Qr02DZSezt6nw6HzgfAPlSFwyMyQw2A8q', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGY0QWxaT1dOa1lINndvYjFmTjAxQ1BPeFZWU3pCYkFPajhkcWVTTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121610),
('SK7IdBcrQl6wraieGgVKXxkkEQjZG7WSHQR0DYGE', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUjFQcnA5WVBBVENqSTB2UEtselpIS0xCck1hRE9BaGpRbEhWVmFCWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122747),
('skQ5tLl4PKR7KqGCQya8HNPeni0L3VjDKWri3XwT', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnprODBZa0o2M1JDdHpJSjVtT2lxRlNQMHZ2dHhTMDJVaDB4cnl4MyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117977),
('SMFYIxqRRreIyqgCMKEXRYlwdF7ks4McvTAnnoO2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkZGT1l6QWpjVEc5WXJHS1FzWmZ2bnRNSEZ1ZlVJU0c4TVl1Q1Z2VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133389),
('sMSZjtIjJbA8Nqf84Yj0vW8DiR5RaojllqmNDFSq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3VnbEM4RG1TRGxHRWpSTUdJb0ZXWWsxMzE1NE9vWFRrUVBpeThXbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122860),
('SMvvAIt3342nIiOxzjxqYT8FdH0jDuVHIBycqOBw', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2lod2l4YU9McEJLdEczM21YZlMzM1BJeHhScmpSanlzZmZSaEpidSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118367),
('SnBpLb23qNy4r4zuVpzRgSfjgWQW3NOzKuPzq2nh', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWVYzM0lNY0REV0VsM3NEc2gwNUZRQkx0cURXSXRqaWtYYmVFamFvViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118457),
('sNCermM4JcWfh87IQWN9zrCZfCeYeKVKBAZNccjf', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWHM0QWZVcE5hazZsNWp4UTdnRW9IWDZtcFA3SExoMnFHbGNTaFQ3dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122919),
('SnJ1YdzF4jaAHDOBaLNu7fIlIA3Aa0JQhfnE9ZnA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ05FR01DWDBsSWRHdVNyNWVqSnJ6bkJMOGIyMkJ3TU44SHpzczBaSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133448),
('So5cqEqzRwD5oZgqgSL2VK1G2LfV3W7OjZxogAjI', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWHc0NFQ0aHFsN0RFTHo3UVR5S0E0VE94ZkphM241NXhuc2tXSTNENCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116447),
('SPuWjyAzjmyyXMD6oVLA4DUBovMo4bV7yDwJ2xie', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSlk3Q1BsU1hVWkZ2RjgwUElrODlYWXNoa3g3TXJTaFI3emdpdUc3aCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122762),
('SqL5Ejncj14rqsFFbkALQ9FXUurQydkLoF5TCVJU', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3JZRnh1ejZEb1hpbkZtdVR6SVIyYjUwQVFxWnZrZGFXbm1SbmpCVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121037),
('SSf5TS1Q66UnoEmpVyTiy94saKgZE2G3EOrlXSJt', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic3R6c3hDR2lUVWMwZ1RWeE8zZGkyUlVMNlBsN2RpVmlWRTdSS216WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117257),
('stE39ukQORcgL8NuAmyZUj77FoSlLjRsoSB3zDzH', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmE4WFF4SlF5eHNzYUdyaWFrcUZmaTJmdjUwMzRhWkNlWDczTEUxNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117197),
('Svc5fzPEc59vfzvNBZggzRJfGtrhQeE0ERsluk1P', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkNtSnM1N1BKME9oUlI5NTRVYVhCcGxMUUtIUzNnbVlyc2duVEpvbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122202),
('sVX4GMm2jGSECtVnkeK92rBoMCSJWLIAgo6bOgD4', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicWFSSTg5dG5SQ2NiTTBFcGROT0hSNmNvOE04V2JMMlYxSXcyZWhJWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122117),
('swaAYLmLatUXy3wblNYA6Qeg0CNTBcRu6x531IUy', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSUxpem9wNHRReEJpU3ZOS2RVRXBXRnBlSmgxQWNEaEhPUGZWMkZkdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789120791),
('swqksn40nyGWV6kbJOaLlY4Gvixl70mj3WsqBj1M', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ1pzYVVzbE5PNHFBaHpiTUFoTEZvdUlsMVllRW85MDNldGpOMkdHUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122658),
('SZ9JQ0lUlLrvvzFNrG8azHy44jRkVYsGUBG4jNEs', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibU1QZk16WVRoZ0VySTdjRGhiM0tHTHpLWnhrV1o5cmNYNWVGNm5PWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118097),
('SzONNO4bNaS6f9el784MGAjxhRBg4zDjGFeL5Npi', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVVhQSXBmSVBjUkFicDl3dFhqM3NrZTVCbWoxbkVGeU03dHhmSkd0eiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123009),
('t59UL5B9CgA7wG4GlmadFJnj1f3gWymTNAeCFI07', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicE5UUzlxVnJaSnZpR2V5ajNZTVdKMjZET0FnaEp3UFFrQjZRaXVuOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116777),
('T8vUSstVUvaQsbXKPluyjCrg5yhrSQ3yM4U2d4An', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVVVNM0JXNTBGQTdSYTA2Nmt4b3Z2QzVpTnZXeWRNUkxSSk5nbmtVVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120527),
('t93n7zHdIT5AjJcF6NiwidebhfJBvG8gQI5ZKeES', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZnBNNEYyREhtNktrSThwQ3B3dzhMSU54clNqRDRYaTdtN1pCbFZKayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121310),
('TCMNjYcgfCtVz4xESLo72RDMIEuXG59XY4Ud4Qqc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRkxNWWdJSVVQclA5QUpzNVlaMlBKQmJoYjFIT0tKa0s4UXUwTFdpTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133298),
('TCmuCZR9UVr2qneKJNnxMNgdTEYu3VWKc2g235LB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiME1hNFlNcnd6ZXc5WXZoSkhHYzJwQk01SGtsM0FCaG91MUZXQWZGYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133508),
('tGLaLvrx1wwfTK7qV1RF0Jp0iSyIph3jVgUtIXty', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidHpaOXhTb0dzbldOcFdIbzhJWHU2clJlTEkwVlZidktqMHpNdmNzeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA3OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PUNsZWFuc2VycyZwYWdlPTEmcGVyX3BhZ2U9MTImc29ydF9ieT1jcmVhdGVkX2F0JnNvcnRfb3JkZXI9ZGVzYyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122899),
('TksX1II1xKy5oCMx3b5kyAxVJkDbGkuJ3fpJY3pE', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFNvMTNRbkVmZTBMakpGd0hxVmZJUVlMcG5xQ1V4WTE0WHVtRUxpTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120410),
('ToMB1BGwr1lPUIQKpiY3PaBuSZ59qyIgUcLiXbo3', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTXc3QWtIN0pmQndUWjZyRnZkZ2Q2YWtMU1RpemFXWllEaVFkMVBicyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118397),
('trQoH8tIjjhgG8vLBQT3QfO5mfWshcpqFQ1gjRcd', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmo4M29nM2RzVlo4c25IRlpoT2s4MzA0akhxMlpxOGJIY3AxQXp4dyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121847),
('tSZfTZNgn1H7YAe2w8B5vpyscweTM04g9xpQpBjr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoickl6VHBDZnU5S0hRak9VNlFMSmZINXJoMUgzTFBIVElrU3kybUJ0TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133418),
('TuJC7IPXAKaEzYHHy7nutXJLMN67k20G1LJoWs3f', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOWZjNFlWMjFSZjN0WnZNVjlHYmlqM2llTlFaSDY4QkdVZkJldjZ0VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116657),
('twDdPTRWVLId3svSmChwwA1gqoS216yr8Sdo7B28', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjdMZ3d2akQySVhzc2VlRDdFejJ3S3dWU04zUUZwQXRpTGVWejVWcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121907),
('TyE5isXioMlmnlWKARbvMXPvZR60urIBYVCoRDQH', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiazBSSUpBQmt0ckV4azZOTzJReWs0Z1FPeEQ2Ylk0eTRTRW9WelFGNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122233),
('U3qvdtMxK8YcdaF63kwl4ck9CbrC1fCvT8YbYqOP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUHdYczAySDBydHBUbXBBZXBPcDFhMGtPV3pFSWhBc2NDTjNoSkF2UyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789133359);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('U4vxy7WRZLp2KT0X2osXPLPrkRYCcyIBqb1fJYNn', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZlJRdUh6MlRyZlp0TU0xMU9PQkJoRTNydHBSdnpsZERqRjg4b3psNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122118),
('u6h92PoqRW2nkqFYlKKRLzHoho51bb7JSCjx4GM5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2J3MlVCVWRXQjV5cDVEV3ZrRlQ1MmdycENES2hLWDQzRHphTmx0ZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133478),
('uA3Z6IwWSIseok2s6UUGd2Xs7BetupNADWzviqw6', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibHl5SmJUdGRTVmlndGhUbHRkdGhFZkdKVG42YjRCNkZ5cDFOeWZGRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789120451),
('uFKIwfjGBluOj4YpkDpPFc8IKriQOTAKY3V3NITa', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNXZ1aUpNdzZ1QTFid3NQUWhYcWJubDFkdWpZc1JYTk94WEIwRjJIWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119537),
('uh6njv3bK1zwyWkQ7N4Sjs3Q5RIEI9ZRICyFWtuO', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0k1VUZ0dllYTk01S2x6VmpmZmZRQ3dtUEdhNXRQRlJzT0RsY1Z6TyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119837),
('UJh7VG7aLHOKkomG5tA67tIyFxOhgWZa5TklcMqP', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWTA3OUlueWV2TXhZMGpDMk5yalhReWl1ejRETTJMNXBPYUx6MGM1YyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122597),
('UkM75zjMIfGsuVwgqB5kt91RopsaDfUYoKdeRrwy', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVkJWQnBGVVVmY242Z2h5TFIxT0pFUDNCYTFJZVZXbW9NT2trRENYVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119597),
('uKQxZoedMqV4N8umJeVB1GzstkvXgCKfLeapWv5F', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWk1nVmczWElYUG9EMHpYM0s3RzBIQVkzbjlVbGtyNk5TWnAwTnJGTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119149),
('uNQybP7jqEnNsnTSfQXy5dtRwGJ9iPZxDkaE55YV', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibzdhSnhLS0VkUUtYR01rcWU2OXhJenZ3RkQwMm9QZThMdWk5T1Q2QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118247),
('uOoESsth7GfpSptIGKrvqe9UbWmQtswVO9w4FDoC', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkxkWjVJOHJpd3lvV1ZrOXhUSFNuVHZrOWZGbkFmNnk5WlJyMnNtSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117737),
('uqVSKqgFGxPQ1wUBOZaNH6JQR5n8cz1ZNe1l30KX', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia0FsY2dSQ0JWVTFZZ1JhTjE5S1IwY0E3dVBjMXF6S0pBam40ejV1ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116987),
('usaJrtLWcEDaHfrnqk1yjNlcFnTNQmGRlw6nbiuu', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0FpYVRFUmhzMm9WZG0yNjNpYnlPYmR1OThTM3BxZmdwTUhUR2NUayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117797),
('uvBsfcqhNPvANyM3VSXXSraJOcFhTSVONZsaQXu1', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid2JUVnV6QVR5QUYzNnJjR1Jsc1RGUXJ1UENBRGppQ0RIU0Q2NHYxdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118517),
('UVqjU5YGTV2wNde8lV12CKkCaGjaW3FsD1r1elsI', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGJPWlI4bUxwR2ZBTmVUYzBZWXhnOGM2V3VpTjYzMTdQcG10M0ZBMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119303),
('uwqDvewRCybRiCGlVQ7eSiXFaEtdORD13yfbCRIh', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiSVdsbE9uNnI3U2FHTFlZaXNjU0RlVDh4Wkx3aFk2bHZHZ0F5SmswbSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122859),
('uX6JrfuhZ4TN4ybmksBja21rsUMoPfe99SCaBUcd', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNFlhM3VKV2E2TnVjRXFpSzc4T0JyMndzQVZEeTB3VkVVdWpwajNYSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118937),
('UygYQIsZWnwm5zTbArj1xw6iwKvCn9NUcrYnWoUw', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYkE3cWNOeTVUMmQ3UUlaVHFXNTVSckNENlNRQ3gwZUpKOHdsRjlubyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116627),
('UyP8xObln3hu7tPevFmvuwRToiHOsw62WrWxyrPW', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUHVDcVphZjdaeHFXdmZBODY5MG5qNUZOQUJkdzRreUM3RDVGUWpmdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117827),
('UZi5uZeB41OdOxdR5uyOftcVfsRTS0Ov7egcGP14', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicE0xQm4xVnZ2SE13NU9UaUEwWjBwMUxLTTMxSnJzMEUxRnB5UzVmTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117647),
('V01fqdkpzkVTR1SSaeRaGHIq3wcnbOGatAvD3rpQ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibE5zNUNTRTVmalFsTlNuaWpLTllEa2Y4REZQOTVxTGRuOEkxQ0dPWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118307),
('v6QPNIdraKHa0vTtChpbNcdqDufo3DIQ3voHFPMP', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZjNDM05PMWRqbmd3RnlhUlZLeHRuNTFJTFpQeVRrVFVsZHdsalFnbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116897),
('Va48jKKgkpJbm6xDUIXD9jkVjHIQeZm7scd764cK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMXhNR0c3N0RxbmVzUTYzZmRFRG9VOXRHUGxPcEQ4UkZsR3JjNGZIYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133569),
('vdYQloI5IseLYXUQFwf2alGKQVUpLVC9t9AFuRNF', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGxMZVc1TUNTYkY0ZUxyTldkREQzSzVYVm1wcENXZ0hRY0JSOTNISyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116417),
('vEL9q7GEQGMQaeQ0LWh1oBc0rXWVKi36nkNnoAaF', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieWV4bEtiRFM1Tzd4cTVzVXBxazVjYVd0Z3hLR0FDc0hGNVFmNGk1cCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122327),
('VKwRsXkyDso06llo6YNgY1JiiTE8NMUyw9vldmbO', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWGhJbUxNM3lEckowRFhkd25Sa1ljN3dDVjgzNmpEZUNJQ1lnSWtuRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120437),
('VNFnzpRCcReWMkiNqyzenMPJguyHbxygBZncYUbq', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM1BIVGpMNUlmbXlqN0M5RXBjMVBpUjB2Z2R3NEZpcEVpdlFrU3M0TSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119058),
('vNoeP2kw2CmsTooKgruUNk7p1iQNbZ5hL3LbWVXv', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYmtxak5MM1V3Z1R0WVFnQmtXTXNEdzBwV01QV2FSQ0NWb0ZHRnhyUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA0OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PVRvbmVycyZwYWdlPTEmcGVyX3BhZ2U9MTImc29ydF9ieT1jcmVhdGVkX2F0JnNvcnRfb3JkZXI9ZGVzYyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122896),
('vQ3DfR7dU30Y7rP0xEFkZ4bs6k76LkLmbmgNHf6s', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieGM1Ym9IeWZKT3J1WHNzaDlXZXNpYWFEdmNQeU5PRzhiZ0x6N0xIVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122932),
('vTvFuiXLzVPyVRhYPcrS4apAAwR3VmP4Se9U5v8Q', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWN2SnZVZ3JsdDE1bGJrVnJZQTJDZk55SnVwT2FydjVqOERJZldUMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120617),
('vu02PAXjiXSEuSUK2bHWA2v58eUBt7uGPP6zdACE', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0M3WVpiaGdwQWF0dldWWnlaU3dJa2F5ZUtIcm5pSmFlZ0ZOQjdOSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122949),
('vUZdddsOwcvxZn8EH53jsGE4HHo6PvcWr6AWtdkf', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjZBd3MyMnlnRlFiMUo4YWhFSVYyd1BIa09ab0VSc1AxSnA4ck45YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120497),
('VWT4kirFha9mw69h3djCxJ0KAjIUqPhspjnKJQd2', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1FXalFpWndaNWtqSjljOXd6VmlaRlNINGxiaFlBME9OSkcwVWxuOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6OTU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL3Byb2R1Y3RzP3BhZ2U9MSZwZXJfcGFnZT0xMiZzb3J0X2J5PWNyZWF0ZWRfYXQmc29ydF9vcmRlcj1kZXNjIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789123327),
('VXGxTB24Zpz5R9nUwmwOEq9KspjOlZiw4NybqcP0', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaE9OWmdYbkJYQUJmSTFIVXl0V1FOdVJDNVlNZDloMkV3aXlWNE9WeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116267),
('vzg6TxaRGhllQLLsQvavrHQXXgV6MRvhTx9aUiGs', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUW5WbXVNaGxTU3JJZEZWUTRLdlp5TkMxVkswb0Y2d2VldXozMkRJcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117767),
('vZzAiLplVX3umAMMLovbp8DRVY5aIT6Jpe0nDyJ4', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDh4dWR0S3NoN0daWTU3eTJTbnNIV1EzRjFWMmVWUDJsQjd3dHFLViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118637),
('W05CiMyMGFvz69bIlxeB1tdtsAuuHIi4QOFwQsA5', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYXp5NFJzdVgyencwVXl0Y2d3bURIOURjRTNMOTJNMEdxcGpjVk9zaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119477),
('W5TshOoItneBpa3jRdjUdEUhqE2Cxp2N53TFUXdw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic3Y3c0hVQ2lVS3pVYVpHSFVFbHFkYWw5ZmNycVNrdEJ5Um8wVXdEYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvOCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133554),
('W5yB5o6mZZNi78ABMHBV5RTlHjplyHh19yzFJpoi', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUFua2xMTTAzREd0bGJHb1NCY0J5U29oTURsb3ZkZEJ0YWRDRnFjQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119567),
('W94Zt8QXjtjAGDIShfhpx4S7Alu8oFEmR2gKVXHx', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRGNNRDZlbkpUbEFRSkNWZ1hpcjlIY21SeDEwZWJyN1J6eGpRM2djSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120467),
('WBoDto6L5IwHNZ39XtPSJPjNxFyluZM0oYFPJ3kQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVjNBNkprUUU4RWxaWW54TGhHSVg2eTgwMEJGc2J5akxuU1oxcENuZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133423),
('wCWRTsPL1u6ezOT3gxVLBVXU8NyG3ACPBuDmP9gC', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV2FqUU1KYnR6UTBFZ21GTnhwWldSYklFSHRjMDhCSVg5aXUxNVNVTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789120551),
('wFnPCaHJN79bIT6e1CUOI26QemYcIv57WZrZOpQh', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMEtsSlVIYWFsUWo2cFBVcDVBM3JLQ3dYQ252TkxUd3hDa3ZzUm82dyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTEwOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PU1vaXN0dXJpemVycyZwYWdlPTEmcGVyX3BhZ2U9MTImc29ydF9ieT1jcmVhdGVkX2F0JnNvcnRfb3JkZXI9ZGVzYyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122885),
('wgEAQUQK1Dj1KEn66kgXqm3e1BJCrMJxuceLWmgX', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicFJjVGl6Z1pza2M4MnpYOElMN3hmckg2UlowUXM0WDNUSlYwSUllSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119807),
('wh47khNaKCKntBWIELxXagHRJ4qG7HqpI2zI5l7L', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMDJUSnFrSThkZ0JZSEpjWDlpeWtOMlV3SG1MOEE1ODZnYmNKaXFIUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121697),
('whplbiL6PnCNIZXvKvjmQhU9scTc9n8duPPPCYBY', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieDZObHJsYkV0b2MwaWVZdnFZdEhWMFMxaEZnYjRkSnZvZGc3TENaYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118037),
('WIaLiKSFqVw0PzGcCfORjMF1iU6nrn8aK4hMIdpE', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVkycGFUQlhkVjdISkhHSXRVZ0dsYkxSMG5xZ1k0MkZkUXRyNElQSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120941),
('wl8D3zvzYAYLJMiuWm0BjPDBbzBuTjEvUB08eknR', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVlpRdDl6QlFOSTB1SlZ2eWgzUE9LS3lIUWZKTk13eVplQ2tGU0RpTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118757),
('WMvQ42KXXvk6EwV0puVWv674vDhds5O60CYtsOv2', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidk5DMzdLWGFteUt4SmFvaml2MzdhTUs5Q01oVXp4QXpsMkpTb2ZhNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117407),
('WQkAs3br7Uc5nRYjoKLLxcsqxr2nqzuBYLeM8MXT', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMlduQXY4NFFoSjNFcUh4ajJ0VEFYbDhoTXZOYVY0eXhYeXVTNzQ1cyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116777),
('WtnGWaN25qc09UgIDimRgRb6rDepvOAHQMF6ahsj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUtBdDVDYWJGVDBCNFdET2l4QWk2NU90UGthOUFZSWVsUjVxU2V3ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133358),
('WTovGugUoDCfDHaoA9hL7SzLzRfNEtWNTfznFChE', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidTBNRDY2REs0ME50bWl4MXVpYmdTaTF2Z2xlUWxZM09QZnVKR2ZLQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA0OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PVNlcnVtcyZwYWdlPTEmcGVyX3BhZ2U9MTImc29ydF9ieT1jcmVhdGVkX2F0JnNvcnRfb3JkZXI9ZGVzYyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122892),
('wVei6KNuCPuGaXzxqzO9tMZhHayzGIYIDHMT6lRt', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaTVIWjV5NU5MdkRoWkc4R1JyaDdIOWdRSGRieEtlR0ZnTkhDT2VPUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120827),
('wxxC0YzarRT27sW5L2230OifFbY4yk2OOJsFbZmC', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlFBWXJZVGo1UjFGTEp3OWg3NVBESmpQMWJ0N0t0ZmF6T0s4a292diI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789123069),
('x4FwyUvVQEd39ohtdV2U4voy5RVlLAMbi5zYwYJM', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTExyVHFxNUdTRjJnSjJNd09kQlNocXNjQ0ZqOEdmYmNZdVI2TmlMRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121188),
('x4KNGW25wgIRO2cWcxt4oZaQp6vEaDX80anXsLtx', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0Y4Q2hIOWU2bm9CNmRzQVRNS1RoQXRMZ2YyMkZEeExMVjdFRlJUayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789121038),
('X9mohULPn1VoW8kOcw3kmQCyQmzLMmIeBDEKFQU0', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNjBQUnpVVjdhV1dtWk9YamxEMkN1QTFqaG5USFZOOExiZjQxYjVweSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122087),
('xCSP178Au89DjlzbPEcNLAixPUSK3qwu1Udr7YZN', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU1NkeDlhRmRUVTBDNUU0dEh2VHg5WEl3Z0M3OWQybXZNRmJoNlFtOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122030),
('XCxDgolvL1S7DR6LEzWl7lj68ddPI8C2Uha6StSy', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFJpaDVUNWJDYlBJSnRmcFlHdlA3dXRZUDVkQ2QyTW4zbTZCSkt3bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117047),
('Xhw4sYesskiAVFY4wXKxAHSblrTzjALTI520hwXD', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHRocFJzV3FyUDVrT1BLSVduMXlnMGFKNkFFRFdBZjNYNzdURVhtWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122687),
('XhYSbZ6EW02Mul4KxIRtoV7A1K1wJ0up2EVkG810', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiMVY1YTlOUFBhbFgyeHVKWll1ZVZ3R3RjamxaZ3I1RzVGTHRjUWZwQiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789133422),
('XNqWnGcMTdzmNYe8awAX0hI89hPIJcnpT4cG15GX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUgyaTMxQ1NPbUtqZkIzVGJxMjB5TWRENE03STFiNHFvSk9nYm5jdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789133539),
('xRALJ8JZR79GbMPbIDSI86MgEDB5DpRVCTR0BitL', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUFMZG9HejFnT1Q0c2JrV1VVSFRCcVpMVHh6ZnJyZzM1OXRFanlnSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120290),
('XUlmwVOrB2F7qccacU7vHEunKAUQmtWD3mFS9jjq', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZGxlUjltYWJQaTRxeUpSNUpvY0xCbVg0UEZkdEdvbVd0RjhsNHlibSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121998),
('XwgaZWmKRsM5OYqmj4KdcZnxGD45K17Hjw5me8Gn', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNm1qYXJVMXNSSEczdUZNVzFhOEZPYmpaM1k5S2pXTFZ6NDZTZ3dXRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122087),
('xx98CuZnOgmEfnGzZ9lkxHwPceOy4ikImBhGUCAY', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNWFhWkxaYlhpNXRiSVdEaVBMaWI2aUVJa1l5U3M5Mll3YklxU3ZPdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120558),
('xxM0tsnwcMAx0LErSyHxn3ivodJorYpimTTcoC5U', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmJlWVc4Z2cxd2NZaXRuRWE1Q0ZPZ3RDUDM3MFpRODZXMnY0VEExZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTEwJnNvcnRfYnk9Y3JlYXRlZF9hdCZzb3J0X29yZGVyPWRlc2MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122913),
('XYsJI8sSN6sV8seBFVtYNReRRiegUV0WzpeC07vv', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoieEFVd1VQNDJiN1c4ejBWUG5WYWZEbVVJODhidEh1Q3FiN0ZOY2NudSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789122300),
('xZAwp6ed16Bjp1HG36WEQIblpf4OxHTNLFW7uCFb', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVnJWSm4xeWJRQ0l3emwzb1oxWTVpcldoQ1d2VVdpaXhSZ0hnZE1pTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121817),
('xZLwhBsDbKhoDmspdUoNcQi0adYEHY1CT0hI4O0Q', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS3M3V25KZmI0YU1pczNVY3Y4UGs0cUJ2ZkpocXRLZXdEWkpFVEdDcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789119747),
('Y1LWw1N8WLBwz7vROpZspeaAJ8G3qfA4wgbZOApR', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmJ5dkdCTldLeWZWaE5ZeFZMandZMVVneldVSkt2MnFobXhwbmszdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116657),
('Y5tLsyF4ypNipQIx71kSe5XZw1a3C4hzjupvflUS', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSjJ3TXFHZklBWWt0NWptNzc4N3JoajZvY21GR2dxTHU0eTZYU0dieCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122685),
('y6dD9kpliS8MyLlHZZQ3BEWN1K5dlBm66rEFA24L', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3Vxdk1ndUNqQnFzNTZ5cktjWlozaUtsZlRSSXdPaWVZMUNFZ1NlQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121001),
('Y7Gfa4Ygh3aodo1Fa8GmfGOBQ1GsDqi3V4g62mx1', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQTRrV1ZDVEl3Y3JiamtoSldBelZCbjljZEV0aUV3YUZBSk5uREdNUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122080),
('Y9dcvF658W0ZNptIdAkWqympCFnxdsScr8R7iT80', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUnYzWWI4UU1FZzl1ZW9IdWNkbEZ3Q1BZVGVoemtpQlJaZjBTUnV1USI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120972),
('yEkmyj99W9bVkvDFOU25QodpTMmXAOeEvhfO09Xc', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYUhXMjFxcEZFanNpMTBPUmFqeWlHUXlwY0Z4Uk9ycnlhSUY5NXlCUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL3NlcnZpY2VzP3Blcl9wYWdlPTYiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123468),
('YilsMs7eqfHSc7PyC4beoK9tviZh9EKM0IPpH6GA', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRW8xSWtONDhGbXRjN002cVI5Uld6MW1yZE5oQ0ptbXZCckl5dEJOSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118727),
('yjHE6QJ8XaHh5Coo2NjAG99KbnpqWaOU38yXplqS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUhyVFplU1l0cW1UbDd3MjhwaE1DZnN4elBVZkVxeGtkVkVqTm5zSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133568),
('YJhPT78jXSES92LaOQjT0oOFK1loQ4WdcCyoeOaD', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibEx2M1lYbm1CU0gyb3VJUEFFSmZxb3RoR1FQVXVDVTR0ZHN2aDFNNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117707),
('yL3aBLR7TWGJWhl5HAyzCWqQUWmrxCsuDtt3qKBv', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWVKZlFGTHR1TEFMQ2NhWFA4Q3BKeG9qeGtQV2tVZ2lyWTl4MlhLSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTEyJnNvcnRfYnk9Y3JlYXRlZF9hdCZzb3J0X29yZGVyPWRlc2MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122900),
('YlbYfY56IXI7w0uzxP5z090NUQaVFenwwqQAnHZn', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXViZVlJU05MUGFlZk5GbFc1dTJxcGlCUHZMdGhGMG9oVGJ4UThhVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122777),
('Yn2ysdnQpB1oHUnzigCdly7H9VwAGvWsfVCJDVPU', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1NnNTdDaFl0YUVGVVZnUlBYMHc1TXdSaWZNN1JYNEluRjJFd3ZEOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116387),
('yt55DOVlmNdgTfibV7adbOzDYVbGAT0oF9n9geU6', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2VUYmNqbE5YTjM4Z3hCRFduWEtDMjJJb2tRYlpUVzM1RFZwQ296aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789116447),
('YTPgJZbLyFItuFg9tngWnvzcSTExPtVNPbukM0w8', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDR4aHFIblk1blVyM1ZsTzNFQklNV2ZaVkNsWXd0RHlsOU9FZWNuRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118667),
('YZVMGUvep5x8OPncGG1okgqi4RnLt4lwnFfTmKDu', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNHJZWHlsQlN5YXhZRTV5MGcwb2Z3bWszRWl6Wmo5RzNUbzFDNFljbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121129),
('z6tVs3N46Xf8NmdemHNSpY2MZLRku0XpiHS93iOW', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVGFaN0lIMkw0MFRuR1FZTkJzejkwclVRZlduWlBoR2lxVFEzOU53TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789118981),
('Z9RtEvi1P5HfympnIIhgmxbRKMeGtclucpclrDVn', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibW5vR09sWHN1SUswUmx2b3ZYQ3NWTG5uMThlWjVSZG1PS3hDOWdtcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120932),
('z9vn5sOq3Z40niFis8H1SebxzcHICf9uk1Gulg0x', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXhLQ0YwbDhhamxNcklkRGdrM1lWWUFjOU8xWFAyNHFmbTJXSzl4YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121130),
('zEdNxpaBPDFGjeWGHbrCuGEq9lyBaSt5wfjw66dd', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia1gxS3d2UVM1OVRPb1JUdFdKSTFSTkR6N0xZdGM5OWROS3dKd3U1VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121187),
('zEF1DMLs4sjW02CD1iMHJbIoHDfmqCbEOA315znK', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmFsUzJHRDhieWNtTkM2b01EektZaFZnQm9RbUk1dlRENDE4OXJndiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118457),
('ZF91GukkYf8vtTrceIo1y1twoBafgbhtYGB0yHrg', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYk1ndG04UUJvWElBSVYxWjd5aXVuUFBvOG9PWW9mMEVpVXRVNDJNWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL2Rlcm1hdG9sb2dpc3RzP3Blcl9wYWdlPTYmc29ydD1yYXRpbmciO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123709),
('ZG6s2RafM2zt7sLNNwVM2LXXv9vvvGAs62DvlRrN', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSUgzWGxVRnJraURVb2JqRGJ2c2lvVFgwOWVMMklTQmFRa3BGelYyWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118937),
('ZGbsA9W4kt1UhkulV7Rgj47OPmzCoed6JVcJQm7i', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDV6YkVJaWhPNTQ4MzRlenJudFJPNWNRZlJ5NjFuc0ZnajJNY3Z3RCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117767),
('zgsZntbtHlBdLQ9j6Fn7yoOAWcyZoQHUYkqLrenE', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid2JWRDhGYmVPY1JUOVA0bEd3Sm5TZ2JsSWVqbXpQM1BqYkFEaDdTWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvOC9ibG9ja2VkLWRhdGVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1789122664),
('zme3rbm7hz3IWOxmdoHEG6Kcu8rCjzEUnP4Ripmu', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieTg5anQ3N1RqMmVPbnlIbmRBNnY4ZVVIc2g0UTlpM0ZOUkV2R29kbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117437),
('ZMeVsxga1Jh3CmSwZHWxApeIHp5eWvVlGWrbvxBi', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRENoUmM2UkZ3RWJYYlN5UGlaOHRURW8yR1lramtONFVFQVFDNlVWaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789120947),
('zPPJFLwn1YDEHdOHykHjY8pNnrDBcUV1cdyYLHUq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib3RybmVRSk4wY212MHVOTXgwVWlPdzdpQUZUT2dJN2puTHhuYk40YyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789133448),
('zUWj55k7kfaiJPWrTpmf3kNdqlUG5yKEHAanMIGF', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMFM2OElNZnBlRVJUMTJySllSUE5qYnVudk9oZmZKZERXQ2hvR01mMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789118517),
('zxQUrK6XZMwtzGl6sl0kTe4Mn1TJsgi5Y1ppi11y', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWVVyTTZpWTJzODBNd2xid0NSWm9pYVNmM1U3SHk0YlRqUExIbGVjWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789117047),
('ZYPwyr5MV7QizVGXyUhgAHFMtw4FCBxc1qHqlH9K', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU216ZkZrZW1OdU5HVmlzMEk5aVNmRXY2czBkYkFFSVhnOGhnZk9hbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHVibGljL3Byb2R1Y3RzP3Blcl9wYWdlPTgiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789123468),
('ZyxO6jO0P1ZuEv7ag0z42tOYZ09sgmzBacJHA56c', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS01CM3lDbmFsSGlmTVlGalRmdDZxRlJsV0M4c3lac2d5TVRnTGlyOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789121430),
('ZZ7sHFVAuNQ99mFN9TR3BO4oOmplrjNPTE952QGl', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXpmZnhxMkhUZWZmTEpPRFZCT094TFB4RXI0NlFIdGQ1NVhPMW5oUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTEyJnNvcnRfYnk9Y3JlYXRlZF9hdCZzb3J0X29yZGVyPWRlc2MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1789122870);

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
(2, 1, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', '2026-09-09 14:16:33', '$2y$12$Sbs4QRUihfjPoY3CtogRheeyuPsvvgrxKLxJzKnfqF3gWKXGBAIEG', 'owner', 1, 1, 'approved', NULL, NULL, '09179677648', NULL, NULL, 'active', NULL, NULL, 1, 'approved', '2026-09-11 13:27:47', NULL, '2026-09-09 06:47:01', '2026-09-11 13:27:47', NULL),
(3, NULL, 'Karen Angela Carullo', 'karencarullo00@gmail.com', '2026-09-09 16:49:10', '$2y$12$Pwe1xvwxAXW8sla4D/T2/uHsYx/tWnj8BLi1uqEiJxR.SdUCtojzC', 'patient', 1, 0, 'pending', NULL, NULL, '09913796477', '2005-04-28', 'female', 'active', NULL, NULL, 0, 'none', '2026-09-11 10:34:18', NULL, '2026-09-09 16:48:50', '2026-09-11 10:34:18', NULL),
(4, 2, 'Frian Legaspi', 'lta.yftlegaspi@gmail.com', NULL, '$2y$12$6H5KMveWrJ8sTwaoxvf1dOPGnZn6YMx7WNrYdGzJI7V5gp71wc4/W', 'owner', 1, 0, 'pending', NULL, NULL, '09695908385', NULL, NULL, 'active', NULL, NULL, 0, 'none', '2026-09-11 10:41:20', NULL, '2026-09-10 12:59:54', '2026-09-11 10:41:20', NULL),
(5, 2, 'Cristal Villanueva', 'dermaapp.staff@gmail.com', '2026-09-10 13:34:57', '$2y$12$y/js3nuZCo5qC3BslThwLuYQq8tvFMrRXiiyTGgDsbGrrtw.bAsp6', 'staff', 1, 1, 'approved', NULL, NULL, '09171234567', NULL, NULL, 'active', 2, 4, 0, 'none', '2026-09-10 15:50:22', NULL, '2026-09-10 13:34:57', '2026-09-10 15:50:22', NULL);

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `consultation_images`
--
ALTER TABLE `consultation_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `consultation_messages`
--
ALTER TABLE `consultation_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `credential_submissions`
--
ALTER TABLE `credential_submissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `crm_conversations`
--
ALTER TABLE `crm_conversations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `crm_customers`
--
ALTER TABLE `crm_customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `crm_customer_tag`
--
ALTER TABLE `crm_customer_tag`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `crm_interactions`
--
ALTER TABLE `crm_interactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `crm_messages`
--
ALTER TABLE `crm_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=134;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `platform_commissions`
--
ALTER TABLE `platform_commissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `platform_settings`
--
ALTER TABLE `platform_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `prescriptions`
--
ALTER TABLE `prescriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prescription_items`
--
ALTER TABLE `prescription_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scm_purchase_order_items`
--
ALTER TABLE `scm_purchase_order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scm_stock_movements`
--
ALTER TABLE `scm_stock_movements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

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
