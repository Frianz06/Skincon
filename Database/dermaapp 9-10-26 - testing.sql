-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Sep 09, 2026 at 07:18 PM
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
(48, 1, 2, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', 'created', 'system', 'App\\Models\\ScmSupplier', 3, 'Luzon Aesthetic Equipment Supply Co.', NULL, '{\"name\":\"Luzon Aesthetic Equipment Supply Co.\",\"contact_person\":\"Ronald M. Santos (Sales & Service Manager)\",\"email\":\"ronald.santos@luzonaesthetic.com.ph\",\"phone\":\"09184452290\",\"address\":\"45 Aguinaldo Highway, Bacoor, Cavite, 4102\",\"payment_terms\":\"Net 15\",\"lead_time_days\":14,\"tenant_id\":1,\"code\":\"SUP-003\",\"updated_at\":\"2026-09-09T17:17:46.000000Z\",\"created_at\":\"2026-09-09T17:17:46.000000Z\",\"id\":3}', 'Luzon Aesthetic Equipment Supply Co. was created', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'POST', 'http://127.0.0.1:8000/api/scm/suppliers', NULL, '2026-09-09 17:17:46', '2026-09-09 17:17:46');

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
('dermaappspatie.permission.cache', 'a:3:{s:5:\"alias\";a:7:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";s:1:\"j\";s:9:\"tenant_id\";s:1:\"k\";s:14:\"is_system_role\";s:1:\"l\";s:11:\"description\";}s:11:\"permissions\";a:133:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:10:\"view_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:12:\"manage_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:13:\"suspend_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:22:\"approve_dermatologists\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:19:\"view_system_reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:22:\"manage_system_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:11:\"view_clinic\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:13:\"manage_clinic\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:3;i:2;i:7;}}i:8;a:4:{s:1:\"a\";i:9;s:1:\"b\";s:19:\"manage_clinic_staff\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:3;i:2;i:7;}}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:22:\"manage_clinic_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:3;i:2;i:7;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:16:\"view_all_clinics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:19:\"create_consultation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:22:\"view_own_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:27:\"view_assigned_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:22:\"view_all_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:3;i:2;i:7;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:27:\"view_consultation_analytics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:16;a:4:{s:1:\"a\";i:17;s:1:\"b\";s:20:\"conduct_consultation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:18:\"close_consultation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:16:\"create_diagnosis\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:14:\"view_diagnosis\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:6;}}i:20;a:4:{s:1:\"a\";i:21;s:1:\"b\";s:21:\"create_treatment_plan\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:21;a:4:{s:1:\"a\";i:22;s:1:\"b\";s:19:\"view_treatment_plan\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:6;}}i:22;a:4:{s:1:\"a\";i:23;s:1:\"b\";s:7:\"use_dss\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:23;a:4:{s:1:\"a\";i:24;s:1:\"b\";s:15:\"manage_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:3;i:2;i:7;}}i:24;a:4:{s:1:\"a\";i:25;s:1:\"b\";s:13:\"view_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;}}i:25;a:4:{s:1:\"a\";i:26;s:1:\"b\";s:15:\"browse_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:26;a:4:{s:1:\"a\";i:27;s:1:\"b\";s:15:\"manage_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:3;i:2;i:7;}}i:27;a:4:{s:1:\"a\";i:28;s:1:\"b\";s:13:\"view_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;}}i:28;a:4:{s:1:\"a\";i:29;s:1:\"b\";s:15:\"browse_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:29;a:4:{s:1:\"a\";i:30;s:1:\"b\";s:12:\"book_service\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:30;a:4:{s:1:\"a\";i:31;s:1:\"b\";s:19:\"manage_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;}}i:31;a:4:{s:1:\"a\";i:32;s:1:\"b\";s:24:\"view_clinic_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;}}i:32;a:4:{s:1:\"a\";i:33;s:1:\"b\";s:21:\"view_own_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:33;a:4:{s:1:\"a\";i:34;s:1:\"b\";s:16:\"book_appointment\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:34;a:4:{s:1:\"a\";i:35;s:1:\"b\";s:13:\"manage_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:3;i:2;i:7;}}i:35;a:4:{s:1:\"a\";i:36;s:1:\"b\";s:18:\"view_clinic_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;}}i:36;a:4:{s:1:\"a\";i:37;s:1:\"b\";s:15:\"view_own_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:37;a:4:{s:1:\"a\";i:38;s:1:\"b\";s:16:\"process_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:3;i:2;i:7;}}i:38;a:4:{s:1:\"a\";i:39;s:1:\"b\";s:20:\"confirm_cash_payment\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;}}i:39;a:4:{s:1:\"a\";i:40;s:1:\"b\";s:20:\"view_clinic_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:5;i:3;i:7;}}i:40;a:4:{s:1:\"a\";i:41;s:1:\"b\";s:17:\"view_own_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:41;a:4:{s:1:\"a\";i:42;s:1:\"b\";s:12:\"make_payment\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:42;a:4:{s:1:\"a\";i:43;s:1:\"b\";s:17:\"view_all_payments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:43;a:4:{s:1:\"a\";i:44;s:1:\"b\";s:19:\"manage_own_schedule\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:44;a:4:{s:1:\"a\";i:45;s:1:\"b\";s:23:\"manage_service_schedule\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:3;i:2;i:7;}}i:45;a:4:{s:1:\"a\";i:46;s:1:\"b\";s:17:\"send_chat_message\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:6;i:5;i:7;}}i:46;a:4:{s:1:\"a\";i:47;s:1:\"b\";s:19:\"send_recommendation\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:4;i:2;i:7;}}i:47;a:4:{s:1:\"a\";i:48;s:1:\"b\";s:19:\"view_clinic_reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:48;a:4:{s:1:\"a\";i:49;s:1:\"b\";s:15:\"view_audit_logs\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:3;i:2;i:7;}}i:49;a:4:{s:1:\"a\";i:50;s:1:\"b\";s:24:\"view_own_medical_records\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:50;a:4:{s:1:\"a\";i:51;s:1:\"b\";s:28:\"view_patient_medical_records\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:4;i:2;i:7;}}i:51;a:4:{s:1:\"a\";i:52;s:1:\"b\";s:18:\"manage_own_profile\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:52;a:4:{s:1:\"a\";i:53;s:1:\"b\";s:13:\"submit_review\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:53;a:4:{s:1:\"a\";i:54;s:1:\"b\";s:12:\"view_reviews\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:54;a:4:{s:1:\"a\";i:55;s:1:\"b\";s:20:\"view_dashboard_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:55;a:4:{s:1:\"a\";i:56;s:1:\"b\";s:22:\"view_dashboard_clinics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:56;a:4:{s:1:\"a\";i:57;s:1:\"b\";s:28:\"view_dashboard_consultations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:7;}}i:57;a:4:{s:1:\"a\";i:58;s:1:\"b\";s:26:\"view_dashboard_credentials\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:58;a:4:{s:1:\"a\";i:59;s:1:\"b\";s:27:\"view_dashboard_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:59;a:4:{s:1:\"a\";i:60;s:1:\"b\";s:21:\"view_dashboard_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:60;a:4:{s:1:\"a\";i:61;s:1:\"b\";s:23:\"view_dashboard_products\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:61;a:4:{s:1:\"a\";i:62;s:1:\"b\";s:23:\"view_dashboard_services\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:62;a:4:{s:1:\"a\";i:63;s:1:\"b\";s:22:\"view_dashboard_revenue\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:63;a:4:{s:1:\"a\";i:64;s:1:\"b\";s:23:\"view_dashboard_schedule\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:64;a:4:{s:1:\"a\";i:65;s:1:\"b\";s:20:\"view_clinic_holidays\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:65;a:4:{s:1:\"a\";i:66;s:1:\"b\";s:22:\"manage_clinic_holidays\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:66;a:4:{s:1:\"a\";i:67;s:1:\"b\";s:19:\"view_hr_departments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:67;a:4:{s:1:\"a\";i:68;s:1:\"b\";s:21:\"manage_hr_departments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:68;a:4:{s:1:\"a\";i:69;s:1:\"b\";s:17:\"view_hr_positions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:69;a:4:{s:1:\"a\";i:70;s:1:\"b\";s:19:\"manage_hr_positions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:70;a:4:{s:1:\"a\";i:71;s:1:\"b\";s:17:\"view_hr_employees\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:71;a:4:{s:1:\"a\";i:72;s:1:\"b\";s:19:\"manage_hr_employees\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:72;a:4:{s:1:\"a\";i:73;s:1:\"b\";s:17:\"view_hr_schedules\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;}}i:73;a:4:{s:1:\"a\";i:74;s:1:\"b\";s:19:\"manage_hr_schedules\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:74;a:4:{s:1:\"a\";i:75;s:1:\"b\";s:24:\"manage_hr_payroll_config\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:7;}}i:75;a:4:{s:1:\"a\";i:76;s:1:\"b\";s:18:\"view_hr_attendance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:76;a:4:{s:1:\"a\";i:77;s:1:\"b\";s:20:\"manage_hr_attendance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:77;a:4:{s:1:\"a\";i:78;s:1:\"b\";s:19:\"approve_hr_overtime\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:78;a:4:{s:1:\"a\";i:79;s:1:\"b\";s:12:\"clock_in_out\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;}}i:79;a:4:{s:1:\"a\";i:80;s:1:\"b\";s:19:\"view_hr_leave_types\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;}}i:80;a:4:{s:1:\"a\";i:81;s:1:\"b\";s:21:\"manage_hr_leave_types\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:81;a:4:{s:1:\"a\";i:82;s:1:\"b\";s:14:\"view_hr_leaves\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:82;a:4:{s:1:\"a\";i:83;s:1:\"b\";s:16:\"manage_hr_leaves\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:83;a:4:{s:1:\"a\";i:84;s:1:\"b\";s:13:\"request_leave\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;}}i:84;a:4:{s:1:\"a\";i:85;s:1:\"b\";s:15:\"view_own_leaves\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;}}i:85;a:4:{s:1:\"a\";i:86;s:1:\"b\";s:25:\"view_hr_salary_components\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:86;a:4:{s:1:\"a\";i:87;s:1:\"b\";s:27:\"manage_hr_salary_components\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:87;a:4:{s:1:\"a\";i:88;s:1:\"b\";s:15:\"view_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:88;a:4:{s:1:\"a\";i:89;s:1:\"b\";s:17:\"manage_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:89;a:4:{s:1:\"a\";i:90;s:1:\"b\";s:18:\"approve_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:7;}}i:90;a:4:{s:1:\"a\";i:91;s:1:\"b\";s:18:\"release_hr_payroll\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:7;}}i:91;a:4:{s:1:\"a\";i:92;s:1:\"b\";s:16:\"view_hr_payslips\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:92;a:4:{s:1:\"a\";i:93;s:1:\"b\";s:17:\"view_own_payslips\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:7;}}i:93;a:4:{s:1:\"a\";i:94;s:1:\"b\";s:23:\"view_approval_hierarchy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:7;}}i:94;a:4:{s:1:\"a\";i:95;s:1:\"b\";s:25:\"manage_approval_hierarchy\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:7;}}i:95;a:4:{s:1:\"a\";i:96;s:1:\"b\";s:20:\"view_support_tickets\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:96;a:4:{s:1:\"a\";i:97;s:1:\"b\";s:22:\"manage_support_tickets\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:97;a:4:{s:1:\"a\";i:98;s:1:\"b\";s:21:\"create_support_ticket\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;}}i:98;a:4:{s:1:\"a\";i:99;s:1:\"b\";s:24:\"view_own_support_tickets\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;}}i:99;a:4:{s:1:\"a\";i:100;s:1:\"b\";s:20:\"view_hr_job_postings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:100;a:4:{s:1:\"a\";i:101;s:1:\"b\";s:22:\"manage_hr_job_postings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:101;a:4:{s:1:\"a\";i:102;s:1:\"b\";s:20:\"view_hr_applications\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:102;a:4:{s:1:\"a\";i:103;s:1:\"b\";s:22:\"manage_hr_applications\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:103;a:4:{s:1:\"a\";i:104;s:1:\"b\";s:18:\"view_hr_interviews\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:104;a:4:{s:1:\"a\";i:105;s:1:\"b\";s:20:\"manage_hr_interviews\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:105;a:4:{s:1:\"a\";i:106;s:1:\"b\";s:22:\"view_platform_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:106;a:4:{s:1:\"a\";i:107;s:1:\"b\";s:24:\"manage_platform_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:107;a:4:{s:1:\"a\";i:108;s:1:\"b\";s:21:\"view_platform_finance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:108;a:4:{s:1:\"a\";i:109;s:1:\"b\";s:23:\"manage_platform_finance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:109;a:4:{s:1:\"a\";i:110;s:1:\"b\";s:27:\"view_platform_subscriptions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:110;a:4:{s:1:\"a\";i:111;s:1:\"b\";s:19:\"view_tenant_finance\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:3;i:2;i:7;}}i:111;a:4:{s:1:\"a\";i:112;s:1:\"b\";s:23:\"view_tenant_commissions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:3;i:2;i:7;}}i:112;a:4:{s:1:\"a\";i:113;s:1:\"b\";s:26:\"manage_tenant_subscription\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:7;}}i:113;a:4:{s:1:\"a\";i:114;s:1:\"b\";s:20:\"view_own_commissions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:3;i:2;i:7;}}i:114;a:4:{s:1:\"a\";i:115;s:1:\"b\";s:24:\"view_discovery_analytics\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:7;}}i:115;a:4:{s:1:\"a\";i:116;s:1:\"b\";s:18:\"view_crm_customers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;}}i:116;a:4:{s:1:\"a\";i:117;s:1:\"b\";s:20:\"manage_crm_customers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;}}i:117;a:4:{s:1:\"a\";i:118;s:1:\"b\";s:21:\"view_crm_interactions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;}}i:118;a:4:{s:1:\"a\";i:119;s:1:\"b\";s:23:\"manage_crm_interactions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:119;a:4:{s:1:\"a\";i:120;s:1:\"b\";s:14:\"view_crm_tasks\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:7;}}i:120;a:4:{s:1:\"a\";i:121;s:1:\"b\";s:16:\"manage_crm_tasks\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;}}i:121;a:4:{s:1:\"a\";i:122;s:1:\"b\";s:15:\"manage_crm_tags\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:122;a:4:{s:1:\"a\";i:123;s:1:\"b\";s:16:\"view_crm_reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:123;a:4:{s:1:\"a\";i:124;s:1:\"b\";s:22:\"view_crm_conversations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;}}i:124;a:4:{s:1:\"a\";i:125;s:1:\"b\";s:24:\"manage_crm_conversations\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;i:4;i:7;}}i:125;a:4:{s:1:\"a\";i:126;s:1:\"b\";s:18:\"view_scm_suppliers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:126;a:4:{s:1:\"a\";i:127;s:1:\"b\";s:20:\"manage_scm_suppliers\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:127;a:4:{s:1:\"a\";i:128;s:1:\"b\";s:24:\"view_scm_purchase_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:128;a:4:{s:1:\"a\";i:129;s:1:\"b\";s:26:\"manage_scm_purchase_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:129;a:4:{s:1:\"a\";i:130;s:1:\"b\";s:27:\"approve_scm_purchase_orders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:7;}}i:130;a:4:{s:1:\"a\";i:131;s:1:\"b\";s:17:\"receive_scm_stock\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:131;a:4:{s:1:\"a\";i:132;s:1:\"b\";s:24:\"view_scm_stock_movements\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}i:132;a:4:{s:1:\"a\";i:133;s:1:\"b\";s:28:\"manage_scm_stock_adjustments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:7;}}}s:5:\"roles\";a:7:{i:0;a:6:{s:1:\"a\";i:1;s:1:\"j\";N;s:1:\"b\";s:14:\"platform_admin\";s:1:\"k\";i:1;s:1:\"l\";s:68:\"Platform owner/admin who manages the website and platform operations\";s:1:\"c\";s:3:\"web\";}i:1;a:6:{s:1:\"a\";i:2;s:1:\"j\";N;s:1:\"b\";s:5:\"owner\";s:1:\"k\";i:1;s:1:\"l\";s:70:\"The Owner - high-level authority, handles final approvals and finances\";s:1:\"c\";s:3:\"web\";}i:2;a:6:{s:1:\"a\";i:3;s:1:\"j\";N;s:1:\"b\";s:14:\"branch_manager\";s:1:\"k\";i:1;s:1:\"l\";s:43:\"Branch Manager who handles daily operations\";s:1:\"c\";s:3:\"web\";}i:3;a:6:{s:1:\"a\";i:5;s:1:\"j\";N;s:1:\"b\";s:5:\"staff\";s:1:\"k\";i:1;s:1:\"l\";s:51:\"Staff defined by role name (Secretary, Nurse, etc.)\";s:1:\"c\";s:3:\"web\";}i:4;a:6:{s:1:\"a\";i:7;s:1:\"j\";i:1;s:1:\"b\";s:5:\"Owner\";s:1:\"k\";i:0;s:1:\"l\";s:70:\"Full access to all tenant features. Auto-generated on tenant creation.\";s:1:\"c\";s:3:\"web\";}i:5;a:6:{s:1:\"a\";i:6;s:1:\"j\";N;s:1:\"b\";s:7:\"patient\";s:1:\"k\";i:1;s:1:\"l\";s:41:\"Patient user seeking dermatology services\";s:1:\"c\";s:3:\"web\";}i:6;a:6:{s:1:\"a\";i:4;s:1:\"j\";N;s:1:\"b\";s:13:\"dermatologist\";s:1:\"k\";i:1;s:1:\"l\";s:48:\"Licensed dermatologist for medical consultations\";s:1:\"c\";s:3:\"web\";}}}', 1789059890),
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
(1, 1, 2, 'DermaCare Clinic', 'dermacare-clinic-aah1h9', 'DermaCare Clinic is committed to providing personalized skin care solutions in a safe, effective, and professional environment. We help you achieve healthy, radiant skin with care you can trust.', NULL, 'Ychickolegaspi+DermaCare@gmail.com', '09695908385', NULL, 'DermaCare Clinic\r\nUnit 105, Anabu Commercial Building\r\nAnabu II-D, Imus City, Cavite 4103', 'Imus', 'Cavite', '4103', 14.37102365, 120.93857557, NULL, 1, NULL, 'approved', NULL, '2026-09-09 06:50:03', '2026-09-09 06:50:49', 1, '2026-09-09 06:50:49', 'free', NULL, NULL, '2026-09-09 06:47:49', '2026-09-09 06:50:49', NULL);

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
(1, 1, 2, 'owner', 1, '2026-09-09 06:47:49', 'active', NULL, NULL);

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
(2, 2, 'dermatologist', 1, 'credential-documents/sxntyFNvoJBGSnMUoRCYtEcQYjXBfTP2tcx6Jh2P.jpg', '0123456', 'credential-documents/BGc7Yz5OMxTWJD3s1Pt9DeonVvoft7AYnR3xwYp1.png', '1234-5678-9012-3456', 'credential-documents/MdMXr8KEe12jslRInK6ZZ9zWZTF3Q5kNkgGVKgnH.jpg', 'credentials/signatures/GvlzcNPpibDkztpAEsVPCvYnShH9hLOhLAEh1TnN.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0123456', '[\"General Dermatology\",\"Cosmetic\\/Aesthetic Dermatology\",\"Clinical Dermatology\",\"Laser & Light Therapy\"]', 8, 1200.00, 'Dr. Ychicko Legaspi is a board-certified dermatologist dedicated to helping patients achieve healthy, radiant skin through personalized and evidence-based treatments. With years of experience in medical and cosmetic dermatology, he specializes in acne management, skin rejuvenation, laser procedures, and preventive skin care. Dr. Legaspi is committed to providing compassionate, professional, and patient-centered care in a comfortable clinical environment.', '[{\"degree\":\"Bachelor of Science in Medical Technology\",\"institution\":\"De La Salle Medical and Health Sciences Institute Dasmari\\u00f1as City, Cavite\",\"year\":\"2012\"},{\"degree\":\"Doctor of Medicine (M.D.)\",\"institution\":\"University of Santo Tomas Faculty of Medicine and Surgery Manila, Philippines\",\"year\":\"2016\"}]', '[{\"name\":\"Diplomate, Philippine Dermatological Society (PDS)\",\"year\":\"2021\"},{\"name\":\"Advanced Certificate in Cosmetic Dermatology and Laser Medicine\",\"year\":\"2026\"}]', NULL, '2026-09-09 06:49:56', '2026-09-09 06:51:00', 1, 'approved', NULL, '2026-09-09 06:49:56', '2026-09-09 06:51:00');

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
  `sender_id` bigint(20) UNSIGNED NOT NULL,
  `sender_type` enum('patient','staff') NOT NULL,
  `message_type` enum('text','image','system') NOT NULL DEFAULT 'text',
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
(6, 1, NULL, 'Finance', 'FIN', 'Billing, payments, and financial operations', NULL, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL);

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
(1, 1, NULL, 2, 'EMP-2026-0001', NULL, NULL, NULL, 'full_time', 'active', '2026-09-09', NULL, NULL, 0.00, 'semi_monthly', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL);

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
(10, 1, 'Special Leave for Women', 'SLW', 'RA 9710 (Magna Carta of Women). Up to 60 days for gynecological surgery.', 60.00, 1, 0, 0.00, 1, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49');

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
(1, 1, 15, 'per_minute_salary', 0.00, 'per_minute_salary', 0.00, 1.25, 1.30, 2.00, 1.30, 2.00, 1.30, 1.10, '22:00:00', '06:00:00', 30, 1, '2026-09-09 06:55:51', '2026-09-09 06:55:51');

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
(20, 1, NULL, 'Pharmacist', 'PHRM', 'Manages in-clinic dispensary, medication inventory, and patient counseling.', 'B', 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL);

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
(19, 1, 'Absent Deduction', 'ABSENT', 'deduction', 'attendance', 0, 0, 'every_run', 'fixed', 0.00, NULL, NULL, NULL, 35, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49');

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
(99, '2026_08_10_000001_add_signature_to_credential_submissions', 1);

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
(6, 'App\\Models\\User', 3);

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
(7, 'App\\Models\\User', 2, 'mobile', '135bd5e905f1ad1b3be661ae020db1ac5b6c60e6de677214eccb22328684d02b', '[\"*\"]', '2026-09-09 17:18:51', NULL, '2026-09-09 17:04:49', '2026-09-09 17:18:51');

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
(3, 1, 1, 'CRV-SAC-473ML', 'CeraVe Renewing SA Cleanser', 'cerave-renewing-sa-cleanser', 'An exfoliating facial cleanser with salicylic acid (BHA) that gently removes dirt, oil, and dead skin cells while three essential ceramides and hyaluronic acid help maintain the skin\'s moisture barrier. Suitable for normal to oily, acne-prone skin.', 'Water, Cocamidopropyl Hydroxysultaine, Glycerin, Sodium Lauroyl Sarcosinate, Niacinamide, Gluconolactone, Ceramide NP/AP/EOP, Salicylic Acid, Cholecalciferol (Vitamin D), Hydrolyzed Hyaluronic Acid, Cholesterol, Phytosphingosine, Phenoxyethanol.', 'Exfoliating Cleansers', 'Cerave', 0, 1150.00, NULL, 0, 15, 'products/rH94oyQnwopcIk66ayx1lWAo7ubGcKHYS6UwcjER.jpg', NULL, 'Wet the skin with lukewarm water, massage the cleanser in using a gentle circular motion, then rinse thoroughly. Use once or twice daily.', 'For external use only. Avoid contact with eyes; rinse with water if contact occurs. Not recommended for use during pregnancy or breastfeeding without consulting a physician, due to the salicylic acid content.', 'Mild dryness, tightness, or peeling, particularly when first introduced into a skincare routine.', '[\"Gently exfoliates without harsh scrub beads\",\"Helps smooth rough, bumpy skin texture (including keratosis pilaris-prone skin)\",\"Contains ceramides to offset the drying effect of salicylic acid\"]', '[\"May be too exfoliating for very sensitive or already irritated skin\",\"Not advised during pregnancy or breastfeeding without medical advice\",\"Requires sun protection due to increased skin turnover\"]', NULL, '473 ml', 'ml', 1, 0, 0, '2026-09-09 07:03:41', '2026-09-09 07:03:41', NULL),
(4, 1, 1, 'CTP-SPF15-118ML', 'Cetaphil Daily Facial Moisturizer SPF 15', 'cetaphil-daily-facial-moisturizer-spf-15', 'A lightweight, fast-absorbing daily facial moisturizer with broad-spectrum SPF 15 sun protection, formulated with glycerin and emollients to hydrate dry to normal skin while shielding it from UVA/UVB rays.', 'Water, Diisopropyl Adipate, Cyclomethicone, Glycerin, Glyceryl Stearate, PEG-100 Stearate, Polymethyl Methacrylate, Phenoxyethanol, Benzyl Alcohol, Tocopheryl Acetate, Carbomer 940, Disodium EDTA, Triethanolamine. Active sunscreen agents include avobenzone and related UV filters.', 'Moisturizer with Sunscreen', 'Cetaphil', 0, 750.00, NULL, 0, 15, 'products/ff7gIcJj6pQ8EdXkI9cw6dZhDtuGXLB2yf2G3nRl.jpg', NULL, 'Apply liberally to the face 15 minutes before sun exposure, as part of a morning skincare routine. Reapply at least every 2 hours with additional sun protection if swimming, sweating, or under prolonged sun exposure.', 'For external use only. Avoid contact with the eyes. For children under 6 months of age, consult a doctor before use. SPF 15 provides only moderate protection — a higher SPF is recommended for extended outdoor exposure.', 'Rare; may include mild irritation, especially for those sensitive to chemical sunscreen filters.', '[\"Combines daily moisturizing with sun protection in one step\",\"Lightweight, non-greasy, and fragrance-free\",\"Suitable for sensitive skin\"]', '[\"SPF 15 is lower than the SPF 30+ generally recommended for daily use\",\"Chemical sunscreen formula may not suit those who prefer mineral filters\",\"Not water-resistant; needs frequent reapplication with activity\"]', NULL, '118 ml (4 fl oz)', 'ml', 1, 0, 0, '2026-09-09 14:19:24', '2026-09-09 14:19:24', NULL),
(5, 1, 1, 'CTP-GSC-060ML', 'Cetaphil Gentle Skin Cleanser', 'cetaphil-gentle-skin-cleanser', 'A mild, soap-free cleansing lotion for normal to dry, sensitive skin. Formulated with glycerin, niacinamide, and panthenol to gently remove dirt, makeup, and impurities while helping preserve the skin\'s natural moisture barrier.', 'Water, Glycerin, Cetearyl Alcohol, Panthenol, Niacinamide, Pantolactone, Xanthan Gum, Sodium Cocoyl Isethionate, Sodium Benzoate, Citric Acid.', 'Facial Cleansers', 'Cetaphil', 0, 250.00, NULL, 0, 15, 'products/wHLPXppIr0vG0jMJ0RsyWgmfLVVYVK7PKilv139W.jpg', NULL, 'With water: apply and gently massage into skin, then rinse. Without water: apply a liberal amount to the face, massage in, then wipe off excess with a soft cloth, leaving a thin film on the skin. Suitable for daily use on face and body.', 'For external use only. Avoid contact with eyes; rinse with water if contact occurs. Discontinue use if irritation develops.', 'Very mild; irritation is rare given its non-irritating, fragrance-free formulation.', '[\"Very gentle, suitable for sensitive skin including children\",\"Soap-free and pH-balanced\",\"Can be used with or without water\"]', '[\"Non-foaming formula may feel less \\\"cleansing\\\" to users used to lathering washes\",\"Small 60ml size means frequent repurchasing for daily use\",\"Does not treat acne or target specific skin concerns\"]', NULL, '60 ml', 'ml', 1, 0, 0, '2026-09-09 14:29:15', '2026-09-09 14:29:15', NULL),
(6, 1, 1, 'CTP-MOI-050G', 'Cetaphil Moisturizing Cream', 'cetaphil-moisturizing-cream', 'A rich moisturizing cream for dry to very dry, sensitive skin, formulated with sweet almond oil, vitamins E and B3, and pro-vitamin B5 to hydrate for up to 48 hours and help restore the skin\'s moisture barrier.', 'Water, Glycerin, Sweet Almond Oil, Niacinamide (Vitamin B3), Panthenol (Pro-Vitamin B5), Tocopheryl Acetate (Vitamin E), Cetearyl Alcohol, Dimethicone, and skin-conditioning emollients (based on Cetaphil\'s published formulation for this product line).', 'Moisturizers', 'Cetaphil', 0, 450.00, NULL, 0, 15, 'products/n2Bi5qeCn7tYhaFfM3HJRlmKHZ70U3YWUemyt9jB.jpg', NULL, 'Apply to the face and/or body as needed, especially after cleansing or bathing, and massage gently until fully absorbed. Can be used daily, morning and night.', 'For external use only. Avoid contact with eyes. Discontinue use if irritation or allergic reaction occurs.', 'Rare; formulated for sensitive skin, though individual sensitivities to specific ingredients (e.g., almond oil) are possible.', '[\"Long-lasting 48-hour hydration\",\"Dermatologist-tested for sensitive skin\",\"Rich, nourishing texture ideal for very dry skin\"]', '[\"Heavier texture may not suit oily or acne-prone skin\",\"Small 50g size runs out quickly with regular use\",\"Contains almond oil, a consideration for those with nut sensitivities\"]', NULL, '50 g (1.7 oz)', 'g', 1, 0, 0, '2026-09-09 14:35:18', '2026-09-09 14:35:18', NULL),
(7, 1, 1, 'NTG-BHE-100G', 'Neutrogena Deep Clean Blackhead Eliminating Scrub', 'neutrogena-deep-clean-blackhead-eliminating-scrub', 'A daily exfoliating facial scrub with salicylic acid and gentle micro-exfoliating beads that penetrate pores to help eliminate and prevent blackheads, formulated for oily and blackhead-prone skin.', 'Active: Salicylic Acid (BHA, acne treatment). Other ingredients: Water, Sodium C14-16 Olefin Sulfonate, Cocamidopropyl Betaine, Glycerin, Cellulose, Acrylates Copolymer, Glycol Distearate, Polysorbate 20, Agar, Fragrance, Disodium EDTA, and mica-based exfoliating particles.', 'Exfoliating Cleansers', 'Neutrogena', 0, 299.00, NULL, 0, 15, 'products/w3FLwdNOu3YlqSf3OGRuVenuaUwQgLfCqIBSssuM.jpg', NULL, 'Wet the face, apply the scrub, and gently massage in a circular motion, focusing on blackhead-prone areas (nose, chin, forehead). Rinse thoroughly. Use daily, or 2–3 times per week for sensitive skin.', 'For external use only. Keep out of reach of children. Avoid contact with eyes; rinse with water if contact occurs. Discontinue use and consult a doctor if irritation develops.', 'Mild tingling on application, temporary redness, or dryness with overuse.', '[\"Targets and helps prevent blackheads specifically\",\"Physical and chemical exfoliation in one step\",\"Non-comedogenic and dermatologist-tested\"]', '[\"Physical scrub particles may be too abrasive for sensitive or compromised skin\",\"Contains fragrance, which may not suit fragrance-sensitive users\",\"Overuse can lead to over-exfoliation and barrier damage\"]', NULL, '100 g', 'g', 1, 0, 0, '2026-09-09 14:41:25', '2026-09-09 14:41:25', NULL),
(8, 1, 1, 'NTG-ACF-040G', 'Neutrogena Deep Clean Acne Foaming Cleanser', 'neutrogena-deep-clean-acne-foaming-cleanser', 'A foaming facial cleanser with salicylic acid that uses Amino Micellar technology to remove excess dirt, oil, and micro-pollutants from pores while helping to fight acne-causing bacteria, without stripping the skin\'s natural moisture.', 'Water, Glycerin, Sodium Cocoyl Glycinate, Sodium Cocoyl Isethionate, Cocamidopropyl Betaine, Myristic Acid, Glycol Distearate, Acrylates Copolymer, Lauric Acid, Salicylic Acid, Phenoxyethanol, Caprylyl Glycol, Chlorphenesin, Fragrance, Disodium EDTA.', 'Acne Treatment Cleansers', 'Neutrogena', 0, 149.00, NULL, 0, 15, 'products/yTpjDVHBmwHuPZit9SiBntLJ5X5j0WYgAKlXrvLS.jpg', NULL, 'Squeeze a small amount into hands and work into a rich lather. Massage gently onto wet face, avoiding the eye area, then rinse thoroughly. Use twice daily (morning and night).', 'For external use only. Avoid contact with eyes; rinse with water if contact occurs. Discontinue use and consult a doctor if irritation occurs', 'Mild dryness or tightness, particularly with frequent use in dry or sensitive skin types.', '[\"Compact 40g size is travel-friendly and budget-friendly\",\"Removes up to 99% of dirt and micro-pollutants while retaining skin moisture\",\"Helps reduce blackheads and pore congestion\"]', '[\"Small size means frequent repurchasing for daily use\",\"Contains fragrance, a potential irritant for sensitive skin\",\"Salicylic acid content may be drying with twice-daily use for some users\"]', NULL, '40 g', 'g', 1, 0, 0, '2026-09-09 14:43:52', '2026-09-09 14:43:52', NULL),
(9, 1, 1, 'NTG-HBN-050G', 'Neutrogena Hydro Boost Hyaluronic Acid Night Cream', 'neutrogena-hydro-boost-hyaluronic-acid-night-cream', 'An intensely hydrating and firming night cream formulated with hyaluronic acid, amino acids, electrolytes, and peptides to boost overnight hydration and support the skin\'s natural renewal process while sleeping.', 'Water, Glycerin, Isopropyl Palmitate, Cetyl Alcohol, Cetearyl Olivate, Sorbitan Olivate, Betaine, Dimethicone, Sodium PCA, Sodium Hyaluronate, Sodium Lactate, Urea, Amino acids (Serine, Alanine, Glycine, Arginine, Proline, and others), Allantoin, Fragrance.', 'Moisturizers', 'Neutrogena', 0, 899.00, NULL, 0, 15, 'products/82Id09NsfEDo6nFpQM65tyNrCdaeYiFNX68ldBVb.jpg', NULL, 'Apply to clean, dry skin at night, or whenever skin needs an extra moisture boost. Can be layered over serums as the final step of a nighttime routine.', 'For external use only. Avoid contact with eyes. Keep out of reach of children. Discontinue use if irritation occurs.', 'Rare; formulated for dry and sensitive skin, though contains fragrance which may cause mild reactions in fragrance-sensitive individuals.', '[\"Delivers intensive overnight hydration\",\"Contains peptides to support skin firmness and elasticity\",\"Suitable for all skin types, including dry and sensitive skin\"]', '[\"Contains fragrance, unlike some barrier-focused night creams\",\"Richer texture may feel heavy for oily\\/acne-prone users\",\"Higher price point relative to size (50g) compared to daytime moisturizers\"]', NULL, '50 g', 'g', 1, 0, 0, '2026-09-09 14:46:48', '2026-09-09 16:50:18', NULL);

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
(7, 1, 'Owner', 0, 'Full access to all tenant features. Auto-generated on tenant creation.', 'web', '2026-09-09 06:47:49', '2026-09-09 06:47:49');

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
(8, 2),
(8, 3),
(8, 7),
(9, 2),
(9, 3),
(9, 7),
(10, 2),
(10, 3),
(10, 7),
(11, 1),
(12, 6),
(13, 6),
(14, 4),
(15, 2),
(15, 3),
(15, 7),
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
(25, 2),
(25, 3),
(25, 4),
(25, 5),
(25, 7),
(26, 6),
(27, 2),
(27, 3),
(27, 7),
(28, 2),
(28, 3),
(28, 4),
(28, 5),
(28, 7),
(29, 6),
(30, 6),
(31, 2),
(31, 3),
(31, 5),
(31, 7),
(32, 2),
(32, 3),
(32, 5),
(32, 7),
(33, 6),
(34, 6),
(35, 2),
(35, 3),
(35, 7),
(36, 1),
(36, 2),
(36, 3),
(36, 5),
(36, 7),
(37, 6),
(38, 2),
(38, 3),
(38, 7),
(39, 2),
(39, 3),
(39, 5),
(39, 7),
(40, 2),
(40, 3),
(40, 5),
(40, 7),
(41, 6),
(42, 6),
(43, 1),
(44, 4),
(45, 2),
(45, 3),
(45, 7),
(46, 2),
(46, 3),
(46, 4),
(46, 5),
(46, 6),
(46, 7),
(47, 2),
(47, 4),
(47, 7),
(48, 1),
(48, 2),
(48, 3),
(48, 7),
(49, 2),
(49, 3),
(49, 7),
(50, 6),
(51, 2),
(51, 4),
(51, 7),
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
(58, 1),
(59, 1),
(59, 2),
(59, 3),
(59, 7),
(60, 1),
(60, 2),
(60, 3),
(60, 7),
(61, 1),
(61, 2),
(61, 3),
(61, 7),
(62, 1),
(62, 2),
(62, 3),
(62, 7),
(63, 1),
(63, 2),
(63, 3),
(63, 7),
(64, 4),
(65, 1),
(65, 2),
(65, 3),
(65, 7),
(66, 1),
(66, 2),
(66, 3),
(66, 7),
(67, 1),
(67, 2),
(67, 3),
(67, 7),
(68, 1),
(68, 2),
(68, 3),
(68, 7),
(69, 1),
(69, 2),
(69, 3),
(69, 7),
(70, 1),
(70, 2),
(70, 3),
(70, 7),
(71, 1),
(71, 2),
(71, 3),
(71, 7),
(72, 1),
(72, 2),
(72, 3),
(72, 7),
(73, 1),
(73, 2),
(73, 3),
(73, 4),
(73, 5),
(73, 7),
(74, 1),
(74, 2),
(74, 3),
(74, 7),
(75, 1),
(75, 2),
(75, 7),
(76, 1),
(76, 2),
(76, 3),
(76, 7),
(77, 1),
(77, 2),
(77, 3),
(77, 7),
(78, 1),
(78, 2),
(78, 3),
(78, 7),
(79, 2),
(79, 3),
(79, 4),
(79, 5),
(79, 7),
(80, 1),
(80, 2),
(80, 3),
(80, 5),
(80, 7),
(81, 1),
(81, 2),
(81, 3),
(81, 7),
(82, 1),
(82, 2),
(82, 3),
(82, 7),
(83, 1),
(83, 2),
(83, 3),
(83, 7),
(84, 2),
(84, 3),
(84, 4),
(84, 5),
(84, 7),
(85, 2),
(85, 3),
(85, 4),
(85, 5),
(85, 7),
(86, 1),
(86, 2),
(86, 3),
(86, 7),
(87, 1),
(87, 2),
(87, 3),
(87, 7),
(88, 1),
(88, 2),
(88, 3),
(88, 7),
(89, 1),
(89, 2),
(89, 3),
(89, 7),
(90, 1),
(90, 2),
(90, 7),
(91, 1),
(91, 2),
(91, 7),
(92, 1),
(92, 2),
(92, 3),
(92, 7),
(93, 2),
(93, 3),
(93, 4),
(93, 5),
(93, 7),
(94, 1),
(94, 2),
(94, 7),
(95, 1),
(95, 2),
(95, 7),
(96, 1),
(97, 1),
(98, 1),
(98, 2),
(98, 3),
(98, 4),
(98, 5),
(98, 7),
(99, 1),
(99, 2),
(99, 3),
(99, 4),
(99, 5),
(99, 7),
(100, 1),
(100, 2),
(100, 3),
(100, 7),
(101, 1),
(101, 2),
(101, 3),
(101, 7),
(102, 1),
(102, 2),
(102, 3),
(102, 7),
(103, 1),
(103, 2),
(103, 3),
(103, 7),
(104, 1),
(104, 2),
(104, 3),
(104, 7),
(105, 1),
(105, 2),
(105, 3),
(105, 7),
(106, 1),
(107, 1),
(108, 1),
(109, 1),
(110, 1),
(111, 2),
(111, 3),
(111, 7),
(112, 2),
(112, 3),
(112, 7),
(113, 2),
(113, 7),
(114, 2),
(114, 3),
(114, 7),
(115, 2),
(115, 7),
(116, 1),
(116, 2),
(116, 3),
(116, 4),
(116, 5),
(116, 7),
(117, 1),
(117, 2),
(117, 3),
(117, 5),
(117, 7),
(118, 1),
(118, 2),
(118, 3),
(118, 4),
(118, 5),
(118, 7),
(119, 1),
(119, 2),
(119, 3),
(119, 7),
(120, 1),
(120, 2),
(120, 3),
(120, 4),
(120, 5),
(120, 7),
(121, 1),
(121, 2),
(121, 3),
(121, 5),
(121, 7),
(122, 1),
(122, 2),
(122, 3),
(122, 7),
(123, 1),
(123, 2),
(123, 3),
(123, 7),
(124, 1),
(124, 2),
(124, 3),
(124, 5),
(124, 7),
(125, 1),
(125, 2),
(125, 3),
(125, 5),
(125, 7),
(126, 1),
(126, 2),
(126, 3),
(126, 7),
(127, 1),
(127, 2),
(127, 3),
(127, 7),
(128, 1),
(128, 2),
(128, 3),
(128, 7),
(129, 1),
(129, 2),
(129, 3),
(129, 7),
(130, 1),
(130, 2),
(130, 7),
(131, 1),
(131, 2),
(131, 3),
(131, 7),
(132, 1),
(132, 2),
(132, 3),
(132, 7),
(133, 1),
(133, 2),
(133, 3),
(133, 7);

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

INSERT INTO `scm_suppliers` (`id`, `tenant_id`, `name`, `code`, `contact_person`, `email`, `phone`, `address`, `city`, `province`, `payment_terms`, `lead_time_days`, `rating`, `is_active`, `notes`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'MediCare Derma Distributors, Inc.', 'SUP-001', 'Ma. Angela R. Fernandez (Key Account Manager)', 'angela.fernandez@medicarederma.ph', '09178234561', 'Unit 12B, Cavite Business Park, Governor\'s Drive, Dasmariñas, Cavite, 4114', NULL, NULL, 'Net 30', 7, NULL, 1, NULL, '2026-09-09 17:13:41', '2026-09-09 17:13:41', NULL),
(2, 1, 'Cavite Pharma Trading Corporation', 'SUP-002', 'Dr. Liza P. Domingo (Accounts Manager)', 'liza.domingo@cavitepharma.ph', '09206718834', '78 Emilio Aguinaldo Highway, Imus, Cavite, 4103', NULL, NULL, 'COD (Cash on Delivery)', 3, NULL, 1, NULL, '2026-09-09 17:15:03', '2026-09-09 17:15:03', NULL),
(3, 1, 'Luzon Aesthetic Equipment Supply Co.', 'SUP-003', 'Ronald M. Santos (Sales & Service Manager)', 'ronald.santos@luzonaesthetic.com.ph', '09184452290', '45 Aguinaldo Highway, Bacoor, Cavite, 4102', NULL, NULL, 'Net 15', 14, NULL, 1, NULL, '2026-09-09 17:17:46', '2026-09-09 17:17:46', NULL);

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
(5, 1, 1, 'Diode Laser Hair Reduction (Underarm)', 'diode-laser-hair-reduction-underarm', 'Laser hair reduction treatment targeting underarm hair follicles\r\nusing diode laser technology. Multiple sessions recommended for\r\noptimal results.', 'Treatment', 'Laser & Light Therapy', 2500.00, 2000.00, 60, '- Shave the treatment area 24 hours before the session.\r\n  - Avoid waxing, plucking, or sun exposure for 2 weeks prior.', '- Apply soothing gel or aloe vera if irritation occurs.\r\n  - Avoid hot showers, saunas, and sun exposure for 48 hours.\r\n  - Use sunscreen on treated areas going forward.', '- Not suitable for pregnant patients.\r\n  - Not suitable for patients with active skin infections in the\r\n    treatment area, or a history of keloid scarring.', NULL, 'services/GLXD3F1lFJWLfqBsClYImIGNfZan7QO2PgUZycL1.png', 1, 0, 0.00, 0, 1, 4, 0, '2026-09-09 16:39:15', '2026-09-09 16:39:15', NULL);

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
(17, 5, 6, '09:00:00', '13:00:00', 60, 1, 1, '2026-09-09 16:39:44', '2026-09-09 16:39:44');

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
('05vMexHhfois4nRW3SPPBDlXu9uCNIOVedEH0I4i', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0FOTHVkdHk5cFFubUlFVzVmTnBRME84b3hkZWNFSkdhRDl6SHI2eSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTEwOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PU1vaXN0dXJpemVycyZwYWdlPTEmcGVyX3BhZ2U9MTImc29ydF9ieT1jcmVhdGVkX2F0JnNvcnRfb3JkZXI9ZGVzYyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973325),
('0JjtHUtkXaMSWAoP0UDQEOmJZkbcC9EYLfL4Ojlc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRThNWWw5R21kZWRiUjMyNjczN2Q2eXhlYjNxT1VQd0ROZDVzWThyWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYW5hbHl0aWNzL2NvbnN1bHRhdGlvbnMvdHJlbmRzP2RheXM9MzAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972025),
('0JXSawPP7o2lexdZbSNBAm5gKdWjL4aqXYamWZd9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWJpMmtRbndMVFhiNFA1ZnV1NHBWZTFaRFJBUE05QXdDUVVVMVN2SCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973880),
('0Oj1RZmNd1FHs3CKKr93pcFdipYxyT97B7kMJgrH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRG1UaDk0S29FVTVVQzVUMjkxczl2amRKQ1lzNWxwdHBDTjRYUlBRYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968481),
('0PAxNkM46SWZjaOHOZQT7kv2Oed1pYSweczOHUWf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib3F6U3ZxYmdPeDJ3eDlJVWFFN29wNHV4T2R2OFAzYXY0ajhyNEU1RSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971643),
('0RjdwBVihy209v4Ewg5KbVhLGwt7alosmKpblKrF', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGdBeEhCdWRmZTZ1djBZS1pWSG44b0g1YXlEMWNHejJDNGk3c0YxayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA0OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PVNlcnVtcyZwYWdlPTEmcGVyX3BhZ2U9MTImc29ydF9ieT1jcmVhdGVkX2F0JnNvcnRfb3JkZXI9ZGVzYyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973329),
('0S0elVsTz616jgl0vTh5FzFijzdPRQlb1aiq3NXi', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZk85SVR2c1d3ODZsazEyTjIzZzc2algzekJrQmcwbjQwTnRWeHVSdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972844),
('0tbzOLeMDcLqCzHQQFpGvltyRFtOyGrX78j4kwyi', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiekVTTlBtNWNhQTc4WGt3dmo2SWh2d1NUajBBcmNlVlZ2Z2dDSDQ5SSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973353),
('0uIPnPw2lwXP6YZGlc1405ip77NkbooLmuePBOLu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3BWTG5pT2ZEbkdVNEg2V1pHMXREWGVYTDlIZ2ZYUDdjMjZuMVpoRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973521),
('15NJHEu2RjygcDlLrQSp6x5tliSnMTrU8DI7u95L', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ1pRc3ZrVmpLM0duQlN1RWNsZVlDaDFHZzRzenFaUmFVazFCQW04VSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970347),
('16lHaADZVdTHNnbI2ZoJgPU8cdhcWt3ZBWS8Ri0P', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidGhvWkx3ZldYQUpPNVB3M09RMmhHUXU5ZUhWMU53dUZOTEQ2U0dqaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970822),
('1cpXSJgOupym9NrzijGC2pE9VsjqO1oGhFcU5qMr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMUtJb1cyNHBWUkMxcDRIRGtaemZzYzBIQUNKcHlCMGQ5VnZzZzFBUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967701),
('1cXRcg0NnToiffQ02lY6vrkyCtw31uHC6y8Z5jsv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWpYS0dZMjZiWVBnaUJNOUk4eHdVRTdTNTNkU1g2UHNMWkQzaEw4MSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYW5hbHl0aWNzL3JldmVudWUvdHJlbmRzP2RheXM9MzAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972025),
('1FPFUbd9UrdwdF28kZhS5Sbp6ZJQJoZxOwbgSyZc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVFRZzk0MWVrbVhPQ3RrNnZzUmtwb25WRUxRekpaR0lRdEpxYU1GWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972393),
('1hYER5dCQoh0W9wqXZ7uZBEOzJhXbtTU64NEK5MQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVkE0ZVY5WDA4YmswMjJvZFJmdXRVbG5xWmRGOVVFaGZXdlBxME1NNiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971605),
('1Q1ghRRuUNhGXZuXpJaXyGHzlk0fQ2lbi41nWmOH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSjFkSUFKRGFpQjRXOEJRZkFPTWxkUjJ4U3VjOHlXNkF2Nko3T09NVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968608),
('1QDgV7TqbKp0ko29Zi4I1PWISKs6PkEN53A9pFnu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoickpKcnp2WXp5WW5PT2ZjUWVZamxVUjQ5ZWZLdW15RG5jNU16NEJkRSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971951),
('1XBII790nfoLpfAfOkwgO8gJyH9HFNNOaLKabUCp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibHMxYXEyZFNxZTRUUWZPSkxsT3BZeWJIZldkSjFDV0xPTW5hTElpeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971259),
('1yM0zJB242TvszlLDf5BtIN5H4mju4LHiAki44IE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidVVpNnhKOUhraHFxRmNTdUZEQzNPV280VUtDZlF1TFZhUWU3TUcyUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968668),
('2418jrhxVMBXjY85U396DMYO1NPp9rTSHmLmIY3x', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicVVReDBZNmhXRkpkcnBVdnJiSnpXVldoR3RkaFNDZWU4TW1IWUVuMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971283),
('25lAbtO8kYQEP5MVMLVB60U93UT4aJIkG84EG0P1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidXRzdklQSHJqZ0twaUpmeHZtOUYzY2hDa3FZcmF5MnBrRHRwbVJKYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYW5hbHl0aWNzL29yZGVycy9kaXN0cmlidXRpb24iO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973499),
('2AWAMsInqtQP9IIYPCTLTZEMwg9rSPKN0X7P3VHQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTEVES0RPeUI5VElaY0RWdmVmb2hSV3RadXpOVW9LU2psQzJ5NEx3MCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvMi9ibG9ja2VkLWRhdGVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788967790),
('2er28Q7Tck8jeebA63ev8rWI1IPANDsmQbI33zIS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVVRiZjRsd29nak1mMks3cmRndllOVE9xWDM4VEZRWkNJRHhhQ0V1VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968007),
('2opTPMffduyCh0fO6u4m46sb7D3jdNNcpNrwS2AC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicTk5OGlMMFhUd2NBVTRUdmtuWHJBMld0aVo2SVQxd3dUbTFkQ3oxVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967739),
('2TNkzOuFO7axy9C9u4v0aZfyLTOFAANFXuBkTS5F', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZFp5RFVKMFBYYkJIa3hkVGxGeVF2WlBLSzJUa3ZEMzJ1djVRWDUyTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvOSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973092),
('2v6gf11o0pExgZNZCjWOcFdbpItbafvs2oO1P6jQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHF0bHlXczFpbFlPZE1jMXRXWXF6TldmempZcXdiREREc3p3OW5iayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969507),
('2yAulrvfch77G6LgWPRV3gljCfYEfGywYBrmfdL5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYkFibHdpa0w5QlRvbnJKVGNvdWJVMFU0R0Z1MHNFcTQ3ck5sdXJzbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969808),
('3bBS6zU2JGs5z9gvcRT92fBem2PxnR0ocW0dOkw2', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1V4UG9pN1Jwa1g3Nm45YU43aXRNU0VFb0hDbTJBWXJUVkgwNkdZMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972556),
('3bRJ59lSbAYWSERMNdl1Pjk6a0UIeVedgiDUUJc7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjJ5OEJDZVlkTmR2RmxwdzhuS09YeWoxMFdtTGFZSGpZRkdCbUJBcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971606),
('3dJvVyF0Tlsv3QGqluPkYeqKLfBVZxA26dvlGZ6z', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTlNFTnEyR1lNQjhuR3dacEFIRXBPRXFKTVVhdzdoSXVLdERxVU1ZaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970731),
('3DZAxVLHIs6hbMO2sH34vHU5kHOvA9Gzt2wgwoDV', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibDhNZnplejRleGs3eTd5YW12NmdUaWo0Rk5xTGsyWEhkTkxZRFQyRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9wcm9maWxlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972978),
('3fu7RHHjwJdUUWatMMMdvnGrIcpkvP4xqwZbQ60Q', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWlrT3d5WFo4NTRNejNDY1N0MUozaXRmVnNURXpFRzBqQzFZVTlEVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973268),
('3IoFltUpVzLZckqdjnFnFIXKqjarCPEMNAQaqnt6', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHhXVURhVG94S1RKc3RCbHplTmh6SGk3QmpiSjlmR2VDOEhtalFkYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9wcm9maWxlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973439),
('3q9j8kabW5wTdiNNBQcKYVRZuvrEh7N18f9d4F5Q', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWjFUUEVEY2I0ejBDZmZ0RXZoenJab0h1QUtvY2Y2dkJWb3U4YVBDbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTAzOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PU1hc2tzJnBhZ2U9MSZwZXJfcGFnZT0xMiZzb3J0X2J5PWNyZWF0ZWRfYXQmc29ydF9vcmRlcj1kZXNjIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973332),
('3Qld78v9DXOY8Y2vcGhTtNSWjphXJHiKaKqKRLbE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoielNwWFA2Wk1vclp0VXBKeVdubEtNQjNaMDIxTWl2WHpDaFFDejNJdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974150),
('3uhrH8Z77wgNXiJycK9IahWMliHJJUHLFFOjSzVa', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaHBZOXlFTGhKNDFodGlIdEVhcE5lTWhBZWttUDBHNUtXY0tLbW96OSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967288),
('3v2PKz0kkSTcx8ggMxhaeZUCKKLHwZ0jQknMoIsq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVzlNRGs1T1FHVlY5WHg1NXFPZE9GNUM2NGRuNXBqbmR5NzdVS2NaViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972245),
('47yWFtUkl8i3xQoUHyMENJJAh2A3j1V1ATnWAtku', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTTdBdnd6cEpYVmk4anJqc3dSN3ZkYUpsZXI2c1o2R0lRdVRmUlFodiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYW5hbHl0aWNzL29yZGVycy9kaXN0cmlidXRpb24iO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972026),
('4cw0bt0BtMcbPHfzmPkQJWLVX4EO1J6V6TZr14uC', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlNWQnltNjJwTTN5MFREdFg5bDQ0cTdEd3BuQUxWS3lHbmZrVW15QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973113),
('4dSfRYpTEWeB6WXvdrMxxXCqkW6qSjfhJ4gSdfHJ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHUyT1hsVlZyckpZeFZBYUVmVURTNkR2aFc0QzdOa2hKaE9mekZYNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972723),
('4elSUWqFOljNIUYSNBLuUBYt2NIw1Qm5wH7jiTmz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiOW5OMDFIS0FkQnRLd1FnZXpkWjBDd2YyeVpidTkyaGVkbkVXdnp3TSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972618),
('4HS85Fe2pompvi4FrbgT6SW6KhyFFW60nTggsZB3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYllnbnJvUjlwMVpLSGtLcHRtc2lWQmFYRTJ2Q3lDb1plRDU4dGRSNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972363),
('4k8UiVqnqeNBcJBgKKCHa8fAQ1OjqWLsl26TvwvK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjV3VTNTZG5oUEd0cDZUdTNUNFV1R01GMVNjS2JrdjdwTXNMYTRlayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967348),
('4OUASGC8KG3LNkzPalSCDwhg7BOhGSxjpwqLK6ku', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNnRuS1FmRUIwSkliSXZha0h3U3FaOVZxWWhDTFd1VXJXdjhkZFFucSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974030),
('4vlQvwQJWmHJ0iehy12exRyI0LwPC1IkjZmHvc4i', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMFFqZ3ZOa2tBcTJ4UTBXUk02UE10T3RLd1VnenZWY3FhcXI5UVVYaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTEyJnNvcnRfYnk9Y3JlYXRlZF9hdCZzb3J0X29yZGVyPWRlc2MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973305),
('4XY2DSTrlUSQ39VHu9sBXuk0QFeiuWDm5SjiyKBM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZkJXVGFvNW93NUtrZVY3MWtUN20zNzRocFZHSUY0U0tCT0MwcFVWMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967821),
('4YCZjQFVhzI3ThyQKBd9pf4eNbATTwrC2FoJdulR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSXNQSW9DbXkxVFhuWFVxSW1UdlYxVzE1Wnc5dm1WUWsySEJkQVFUVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971313),
('4yW31vd3PGSbjt2hoMFYYO4weexADxFxklK9gAXN', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3FIRTZOcmx4aTBiV3RZQ1F5MVhRc1ZnVjhqU2xabWNkNjZOOUZPcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971375),
('4zx05rPuACYvxTAjku0aLLmV1tG1LTeYHVzJpii3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0cwMXRyVzh4bGFOQUxHUnhlaFdaTHQzdElKd2pkZXV6c3FuUE1oMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971313),
('59jHLPGtaWRFSwL2nWohlbOjGJ03fxrHvJ2wV9w2', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaXY1Y1Y1eHNTcVhiVGRhemtUSVd5WVJpWFVnMHZpOWRiMURTNVJaQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973043),
('5MH4OfpIj608uANTtvdxyMj5sYwudXeGoMjN0lw2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVDFBYW1ZeTF0SzlKeGU3TXZUbER6OURDQUZ4YmpDV1BkOGNZSGgxNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvNS9ibG9ja2VkLWRhdGVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971959),
('5MQ4Wem2cNql3wsaPnVUl7UrtxcEh7njkqjHQSio', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUdBaXNkODZvWnpjOTg1M1hWeFdmRHZUSXVwUkg3bDNQSmJkdTdQcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974060),
('5qNpZxODyC6TDd64X7xMkmjBukwOtqwIEx03ejQ1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjZ6eU1XVXNyN2tpSkt5dXBwOGFpTWZOZEZ2emdidXJCWHk0aEZNSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971553),
('5YB3iHwJ0KXUOCCSFjCdjf9cr2YqUXYS47Hrzu3c', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVo4MmJaNGd2OFg0R0FudFJOSEkzY0d5blc0RXlNUHl6ck45Q3hWZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972619),
('5zw41euC5OEA6sTgFg12nwCTAsHQ3Wvqlju60DPu', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmNtTm5KM1I0bzNJbTlJM0pCajByYWpxMjNiSE5Jalozb1p6N0tqVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973451),
('662yGQuRDVoEKpO6FaUlW520u7EsJN3WnI5t5aaI', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTG1aajQzdDRxOFZkMlNOVkU4OGZKcmhlOHV5ZzRXSXlEUnBwakxpdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973580),
('67GT1HYfaM7oeRhE6PGcfJUC3zQOV2fiPJCehqs9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3JlcnNGYjF6OU00NWplRTVPcm11dEF2ajVSMkl4Wk50VkJyNHpKZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971823),
('6cVsE9cbsKduuGNNucdDdQ74MhTCQhgHewBB347N', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1RocmFrcGpmTkhTSmE1bHFQN3V4VFR4VDRPdW13TDBiYnZIdFlWWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972635),
('6DffPRAXJygZghpxxlWZ8Y0Q35QIXW99WnkjtKkH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaXRVekQ1Zld6ZEF1SVBXdXpSZlE3YWt6RTQzaDl6cWlBaTl0QnNQZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971291),
('6gs4U1KrO7Sg2UnyMpXlhgU6dnlf5QOnQ5MSZGya', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiY3FMaHU2MHp1dFQ1R0hOYW1nQU5Ea1JwNFc4VnB2dlAyajl0TkpkeiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972579),
('6HRFoAnuGM7O83MWQupTIirIJyHtTaxj7fUE2RW2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic3lFZmVwQ0lxZ2phNkU1MnZrOFdMODg1RHMzRlRLVWJ6VDU0Y3ZMUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971588),
('6NVyknFFKMoIGQdfsLpjRsVCCLZA3c0qbk12wYKo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM1B6MDJ5QkszVHlPVllWU1pXc0xXZE1DM1prRG5sVU1JaVZ3ZEwzViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvMS9ibG9ja2VkLWRhdGVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788967595),
('72scq1kIjqvcMsYOwTnUdtBgLvglPQqipPf4X62u', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclVMZXVBUTlETG5BUkdianRwV0F6Q3dhT09VVWh0T2prTG9rVmtrYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968152),
('7BAVJDURyWFgU1GCuJhuPT4RXT8EEerxF3GmKa7v', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNHBvZE9YNjVJYmxZeVJMd2htSTNGWnFkeWVCM3IwMzhXdG9FYnpTMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788968332),
('7BfNTsuk6cVzR50V4ZeowbNWSEKVbweLrOVUOvkF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNXhvV1hXS0RQSVFQakhPYTNyT0ZJa2xRbENSSERpWFZGUkVseG5EYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967524),
('7CPTc4a0WFQvDHNegEWoXhQztVD55Cptc9jGfgVR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicFBCY1o4SG51dzN2NDNCU2l4SnRvdk40QU1iV2FiQW12dlA1bml4WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971973),
('7drNbmJUg3Now758Wwn7fG8cuhtQbBdxOw4yf8JI', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3pHVVJmeGV3YVVMWEFxSmFmVGZBaGJyN01RZEx1SlVTeFlXYzZiYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZHNzL3JlY29tbWVuZGF0aW9ucz9saW1pdD04JnR5cGU9YWxsIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973347),
('7Ij28HO9LOUQxZTjQxXtPBulJy9nGrUKUdKyPHOm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWE1xdUdZckJzY21YYVpSZzlzTHVBQml1V2l6UktQakg5cWNjcVJmRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971989),
('7L527dh5tSxEGqFxvr25RaV3bvL80q3P1KqijZIi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiamVDd2xLdzVUNXBMSEh1VGdyc0I0TmxYUUNQVVZ6ZzJUbzRaZEh4SyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969987),
('7NdtPBVv9hez4pYlNWGTqgsRXq5en3CQcsKHYn9K', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiamNvRDhzZHlaSFJjWTM4QnJxc21RRGdLWnJkektJY1BmS2J6MnRaWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971283),
('7o1N96BE7EaF2W4dgCux23Xuk8a7Ln7RpPJ7UU6v', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVmVZblo1Q2pmVVFPM3JzQ1ZuRFRQRkJ2T0RDS1FGTFlxdjBNZ3VqZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972031),
('7Vrl50ll9S1FuuyOfFHz7PAihsnEeaCG4Ag9hSsF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1MwN01STWU3TGRyeklnWmF0UFlCd05CSjIwUWVXTjNHUDJBNzJjVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967611),
('7WJBBLptr2LDJec2hrY0fJ1WXGOUFtkM2bvHNDS2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWW9TcW5rR0diY281TDc3ZThXRXg5TWRnOU15QnYwMEhCcW1IcGRnNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971291),
('89EHZsgjlToh3rXPbfBz1fCbOGCzdOrKv4rQio7E', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHpMZ1kzVlpHNmo0Rm4xVEd5YmRFZGFPYWM0ZEJvczRWZnZzMkV0UiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudHMvZGlhZ25vc2VzP3BhZ2U9MSZwZXJfcGFnZT0xMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973361),
('8k6H7YZpUgIw1Em3s9O1V3sdWQqFTBuOtxiXtBYA', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRE03ZVhJa1AwYW9MU3FwMHlYT3VBeUpRRVNacHBDaTFHeHU5aXp0NiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvOS9yZXZpZXdzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973455),
('8klJHR4pQf97ZP9sBD0moLnk7MZq271e4TXfshRg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWlNidlNpVzV1dk8ybTFGY0tHcWQ5enloS3N5SDljSkxBN0p3aGRLNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967377),
('8uPaowhW7phbTJhhISwjnZbPp4QLvOydmacFNVmq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieURtV2xQZjZDQU1hWTZJTDA2VWdqVjFYcXRiSjg5aGJDa1hUN004SCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972343),
('8w1b86ZjXUGoMmx7dKrDYciAUXzMFRouoAlhETsG', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMnVPN1dYQUVyUzJmM1NSU0xRdG5iTldadlo5OVFpTFFZVUtEV0k1MiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvOSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973454),
('8y3WZ0WP8icjUmqJVqqLHVtPfFcIhqjcNmO8hTJG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicks5NXExaE42RjJtNE1BZzFYZTlZV1FvNExxRFRNSXZDSmlLZHVhVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3B1cmNoYXNlLW9yZGVycz9wZXJfcGFnZT0xJnN0YXR1cz1hcHByb3ZlZCI7czo1OiJyb3V0ZSI7czoyMToicHVyY2hhc2Utb3JkZXJzLmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973721),
('95MC7BN2q851nCz0P90fLctjsWFaPjA8oXkmHhid', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiTTN5OEpkaWhYZVhOM1d6QVN1bnhKWmY4dERWaDhjVnUwMGYxYVVwVSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971984),
('98aaCOHgoEfE7RlZ83rJ1Trr4LobRXkOIgnIDpKl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVBOaHFiRUNRUVNYc2tiRm96R2w0ZDBRd0Z1aEtGUmk5bHZQMzBHdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967624),
('9BEv6x4FLTs1kCW8eOcaemmiKlJ1kSJ8RFcLdKt0', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0NwWElFTFprdDc5UWFBeHJMczNNY242Sm15dktuNk1OVE0zeEd2aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973017),
('9D1ef4x0e9PAPL9Ee6zVPE361n3DQ8suTmvTwlIv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWXhUdHU2NkU2VUEzVjV5V250YkI3aFZtUXNrWkF6Y0JtYTRSQXN5YSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972244),
('9fJdwA0LmsipZoOo4N23zIv2QxHk28zEQJb9oldk', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZkpNWWtETWQ1MEl4bkxaWHRKakt1UjdPaEJuRExXTDNTSksybmU5QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973611),
('9hiXLT756JgNxpALmfUl71UqjgohYRl1cAayrBdU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGFqY0tFTmVJVmhHa3hNbGEwMjhidDJma25HYkZQa1Zad2tOckRtMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973979),
('9mIy2R52dQgtWr6gUcCcEuSkD5vwtAGx859MNFhP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUTRkeEFPNnRITjdTVmlHQThRVUlaVGNtQ0Excmh5eVVTeXFTbEFwVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972584),
('9RwT6NUzQc7nNjLkzuiMq2IitjcVtD06tEEWHCRb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2dtTkxMTmNzTWVDTEJJbGViOXhwODA5TlhRaEhJMFBZVzZKeTZsZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968787),
('9tv51TbePEXvpxgRuOjKLNpt7vTsMS0gGQeZBStv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmRTSGV3eWl1RDdxdjAzVkpORUNmclVia0tsc29pQlNHdlhabWJmTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973940),
('9VEUP0hCQuEjvl3shA6zGk25SwirR6nCk49I7tUk', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXljUjRJRTFSSlRKeVE0ZExmZkI0SEhJamh1Q2kzR3pCSW9CRkk2cCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788967593),
('9Zhmmp2XDFXTZNWUQc8RTkS15HquqDKHIl1jD6yi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZmk4VUJ4OGNCeHp0bDF6RmNMV1lTaUVYYTE4TWNRaEo1NFEyU294SCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974240),
('a2hblLxoGPQneArCDYQhI0Hc8wHRbPJKwjFz9JjA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibWhtaDFXbmxEaVh1Yk5PeldmaWV3T3cyUG5TN1pPVU9sOExsN2FKaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967553),
('a3oeyA3hyQXYoUFCOPglhpvfaREJdFEnZddlmKyY', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibEJKb3pIMjVuQUtieW9wY3dCSGE4dWx3WWhKNmp1bEZocHZzTVNyRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967168),
('a6CqSpVnBWLs7I5odrkgNAtjBIn3yCiAwHZo8Fyf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMXJ4MFdLVm52NllZR0hkWmgwWFdyU3JWdXZSdXJvRFZ1Y2RoQjN3SyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967227),
('ABBNCEIdmfDg2h8R59cTUoy1a3alzxKbidRBqV8n', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM1dFSDhmazlFS0cyUlFMTzc0MWJoZGZHQWhTYjhEamxUdTU5bWdYOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974240),
('acbKHasLd9QOiT7UyLDlD9mjQejU6EIIJoiP8D5p', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2FlTzJFOVlXRm1JQkkwa2ptM1NrcGZkNWg2S1hWZG1BdEl2UEM1VSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973491),
('ACwL4HUcVu6uP9XzmCwUUByGRJfGiWlI45yMBxLX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0h3U09aM1pXQmtRVWhVNzBQa1hHRmUxMkVERzRGdjE1RGtQVGVubyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYW5hbHl0aWNzL2NvbnN1bHRhdGlvbnMvZGlzdHJpYnV0aW9uIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972025),
('AETNFVSQe7o68wzPY7J2PXGLUJMBWnRcGYgKLQyU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMUJsQ1dzTEhVMVV6V3NXNWZWWXoxeWh5cmNjWjVLSmxZcDhLUlF2RSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971426),
('AG4WRm8bOLjTF3j9QSWrvFd4bVjXt3R4S1zXdeCK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU2IwNFVSQ2VNUnZpNWh0TDY3eFR3clpMRVlxR3pid3d6dkJhVXdBTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974030),
('ajMbUGpLooZGjd7Yqle8dgRCleOXnm3wVwsRoFeZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSEpFTjg3YVJzdElEMXNVcHAwa3BVZ0wxVzNvQVhvbFI1WVRRVzFwRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970408),
('aOXgVtUdd64qSIvKltN2BqOiwoSnVPLL0JUYowhl', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNWp1YlhGRGpCdVFvTWdaR2dIdmpLMlQ1ZFJXbFJwZlVmNFNYRElxdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972753),
('aqPCg7LgIMZ27wGKf9lYAXqonVVO2NoPyK5Wkv8f', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUlPdmlIcGwzdk1kU3VHYmNJUDRiRGJjeGI3c1NnNDJldlBCbXZRVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967887),
('ArO9uwleaSOMv5aH4FBWD8KEvz1KsJl5ACrBV3Ru', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGwwQmtrbGRmeFFsa3IweTRpVmk2MXhGZ01hTHVBMExXNFpRRmhMeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971403);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('As0LjlSfPhFBvVjBNNFod4sTD4DxTP8NNXVCq3qH', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYmlMV2ZGMXhjTURZN1pMa0pIWHFhcHJzd2R3Znl0Yjl2VEtISG5OTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA5OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PUV4Zm9saWF0b3JzJnBhZ2U9MSZwZXJfcGFnZT0xMiZzb3J0X2J5PWNyZWF0ZWRfYXQmc29ydF9vcmRlcj1kZXNjIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973335),
('AVzPjs4mAJsV9NClBHI2mzIFfECkspg3K2oUE1gF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWVZvRmdkRGRMazJLbmxMN0ZwcHNRTmtkOUowVUU3Y2NFZk9lMzhLcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968361),
('AwlyIltnUSlvi5kwqh58eyYE8ZtU0TrLHkvWpmP2', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOERrdnhPSnBHSGRSQWt3TmFiZEtRUnVQTDJ2U2NSeTd4dm5obWlzbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972933),
('awQL5xbKXJudx0y30D2MrUZWYmimblCoPbujBTVd', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicTVwTWwxR2x4c05xbDBxRFJ0Q3VWU2RHYmVQbTZMRXRLUlRhRm9rbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970671),
('ayadUEQI31IuNxrI8sMeanhbR3q4uR7dcq0ik9Oy', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOWpzU1QyQUIyY0k4QldIUVJZUm5WQjNIZGhPOVFwUkQ3a1JDbmdjVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972873),
('AYngUEFfX694q9BuKwIrbGYsojWuyF16hBM3YvJG', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUHJ5cEVhSHVJcXZSN0NGNWJaZEw2Zk5FTU9VSWNLZHNSNEFLUFVIYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972635),
('b3xewTi8fCmB99K3U0U7HftaLNNjJn9eB1up61T1', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieVJZWWpkYmRrUHZCbWpGeWhwRzZxVVdyMm1OeG5wdm5pbjNrcXM4MyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973267),
('B5d76CblbtLfMqyPF8Cwe0IIK43iOofNu87zbjHG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoidEdaVlVqaFdDQVcwdFN0dlVjYlNOamF0eUh3bUVsdnh5NkZCMTdaViI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788968330),
('b7SqXjYrJWoG1JunCgjNR4ayI1RW6aVUk4Xrdz9s', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidW5GUmp2TTBoYTBYT1VtdGY0WmlFNzNaS29TRXpsYXp6RjlsNVlmbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971823),
('b8S0YlwtUTfZXBkntB4SF6NeS1v3F7B1nc3No9w2', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicUdnVjJzTGJlQXQxZ1pESHM0cXJXZzlwMnBSQ1RJbTdxTVpoUFQxayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972813),
('Bb1eQbcXIPqrLp25Wi2Ev6jdmnBOFTVRGVJAL0DJ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFp0RG9oVDJFVW40TGFha1JYaERRdXVJVlczeGJQM0V6RWJyYzR0WCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYXV0aC9tZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972552),
('bBcCsUqBUsA87IfGO4ZFxUeoGsidA6V0t2pzXyIX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHE2cWF5UGo0T2xIMnNBRG9DNk9JUGxTbGFHdWI5ZThZY2doZHVnZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971403),
('bcFORSaAhrFWI4Bi7TRxfKGZvKxSAOjYPIS4p8nA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiUlMyU1Y4R0xWWVB2aVl1T2c2M0k2am5YdkRtbUF5aTZtdmhSZm5IMSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967593),
('BCO7XSUImiAEvMXvwUmEf12Msj93EqSvpOqzrpHU', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoielFvWXJwMnUxMHpDRDRzcDBRSXFLR0JqQ0RObzZVbkRBbWI2ZGwyTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRkcmVzc2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973441),
('bCsDel2kEuSHSoGrdnZfhHVG4p66Z25DPZGZ9TCJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYkJ2c0dhaEQ1ZlJqVlFoMFZHejhLNXo2Z0JTREpJMGJnMnZwdGk3NSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3B1cmNoYXNlLW9yZGVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MjE6InB1cmNoYXNlLW9yZGVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974331),
('BCvNQqdD8UnnJP0uuWwdAmXS6m9yR8jDYpurKvky', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicTBYU2hCaU5EOTMyNWZORW5tOERzb290ZVZrQ05uTVpUQjFqa1NNeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970587),
('bEhA6MB2q2UHmXBMSbOTS1Eah7MSx67l4QwjCJVC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidE9Jb2RQMExudmVESkdpQ2haYlBZUUVObDdLRDk1eTN5c25UVEk3bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788967738),
('bFZi6eEQYKC7VsTdemfBT9jPbaGF4v91u4xT8VFT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiUk9aWnh5NU0wWERnS1Jib210ZUR5OUc3R1JnYlhyNXlhVTl6VlRIRiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788970750),
('BHRjdk5eQGlhwTf433iR3Gvulb9MOrfLmpB1KKsK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3FtUTh0aFdhSFBrazVaek5paWFDZ3prNTYzZVV4MG1UdXBNTTM1QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967791),
('bLz3d8pkutzMmtDhEEkuUsjlCipytfOpTB2yyeo8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicW1ONHNHRklaSzVSMnNzQjc0dnpTRGR4QWFpUTEzZHY3ZFRxTm9VYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969327),
('bmoh47KlndPTT9WDhSugUNdaXt3lGQy4vpy6mJtL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiblJxVXpVU1dzazBUR01vODVQVzVIMUdRNkFOVWZmNGxCcTlUN1l4TCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972122),
('bnA8S8dYibdEkI4NFXnCrKM0cwbuwUdDnVZ8nQhj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUzQwTzFsNHZucTdud2lWMlp1YktHeWRsNmZjTFo4MWxYbGNXMzNQaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N1cHBsaWVycz9wZXJfcGFnZT0xMDAiO3M6NToicm91dGUiO3M6MTU6InN1cHBsaWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973711),
('bQYyBIunPG4BgoA2VAfX7w5BL9wYuPSC96aD7GN8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0IzblJLTWUwWmowSzhhblZSRjJTdGNzVjZYWWljRndKUnJnWXRpOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971356),
('BrVLKCHERlXcmgebp2MZ5Xbe42YEAbj7QCFD9yrF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRTE5Y0RydXVOMWpZWGNiV2dKZVZJZ0phYWNyUG1DWk8wTGpVWVZPSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969087),
('BSEipjnKz6OwbvVZoOc5F14biVICgOADkCsLmXQb', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2ZNRk95d3NWak9sWnBWeHp1dVBueDgyVXE1T052V05welRKUkRhVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA4OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PVRyZWF0bWVudHMmcGFnZT0xJnBlcl9wYWdlPTEyJnNvcnRfYnk9Y3JlYXRlZF9hdCZzb3J0X29yZGVyPWRlc2MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973331),
('BUiQCt2yhwgFwcBsrmVHJBlWvpCU9OsDZOX3GiG4', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiRE9WNk55d1lzUEZybG9wcTJtcmRiT0FQa0xFaEtXUGFCSWNvODczYiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973084),
('BwqrKqExngcLkvv3SO8jC6OOnbHi9ORDVA0EJYiG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUHJnMG1YQ3ZETjZLY21xNFkweGlhRE9iOEpmNFdTVE54djU3a3AyNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788967788),
('Bx6u1F7sBXETlRlEgHhGQEjP8N1DaWhzryYbYVJg', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYjZPOHRlekJOb0pncVFIWjg1Vm5maXE3Y3VNYXFMZnR1RVc2dXVkOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973090),
('c540Gi1SRB9mgpnwdcILkeXbw2Ox05ncKu2QR2xx', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHhrb2hmUjJCUEZWanluRm9wRG5uQVQ2enpTZ1pOYzI4eGVuZnplUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968511),
('c6xMIjPADtLaCbG8YVQdO4CbKtFOIGlEzwcdS5pV', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVElYQ3hud0k4cG5lVkl4ZHZQNldseDlCbmVIZlRINlVLYVBSNW03NSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973460),
('caNYyEvpHSk34AnGThu1pZzl5pE3zfNY3ym54m4C', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicFE5emxoRTd5ZVp1R1RwUjJDdjYyNnBudlpySDd0N1hGUXkxS3lkWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973346),
('caRmXXllbcBOCEnkNE7Qk7JrRqBswosBsUmI4Dig', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0RLenRTN3NjV2xnSlI4WDhiMXlkVE5tdHhxVkM1bnRqV1psMElwcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973174),
('CB52z2Pa4Mnf1Brw5ECmATsdfa2xPH9uP7WXcyVP', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidldKU2Y2a3BtSGl3QmxSakVZYzJuNnNmUjBnZWRjRHVLOGlTYk1jbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973451),
('CBeI46Jx4Uvxjuy9sDGELdLtFbO2nRzh8PbG3WZo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUURieFZJQ2Vhd2FMMVBXdm8yaEplUWV0SDk4cXR4dHJuSFUxZXRvRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970761),
('cc4kNfsYwVinfWMsPXcFiEP97Y2fX0uDhutueQDH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT0xPbkNPSlBaaGh2aXlBSkhmRWI1OUZuc2lYa3VjRjhRSHdEY2VoWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N0b2NrLW1vdmVtZW50cz9wZXJfcGFnZT0xMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973722),
('cFlGDreXZRSPQb4pdZ5BMR628jitXU3q7cTkDBUG', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia1RTNTVHRnJnUlZLWXJFZlZ4eEVxcDk2UGhYZ1JoUlRpTllKa2JxYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973364),
('CM42bt1UE9rJ6WjEwMdDiCBmxekxP1bmFXHXbrOO', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRE1rS3JKY3RJOXJ6ZG5BdVg0SmkzeU1PNlhFUm02OHFPbGtscmZ4bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NoZWR1bGUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972134),
('CMDX3GmheTNCu0h6nX2cXyxITAmIOwP4cHNQn3Ng', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWFVlTmpxUk4zQlJmemNVS2htaHk0SGlFUTdUTFVucGtobDNpS3VsZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973017),
('Cn6iN3lvsARLocvXF888nLRvcs3YWlrKwEhFgipC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRWhwRndzZ2NNSkE5cW5veVc3OXlhWEhVQlFwTkVyNGFMNGo1TG13MiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvMS9zY2hlZHVsZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967561),
('COCF4uBJslDJAexAUJJdbbtC4fnVkp1xSjTxvcXW', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicVRvcTlHRDhNT2lGZ1JLR3d3eWZUcWRnM3cwUWl3bmduSGlVYTdqcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973323),
('COfQPkHfKBbmdeEuFRMK7OtQSdQSLZVd7hECkbof', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUldicnBoeEZ3UXNOWHZFdHJDOU1QcTdhUjZBUUJ4T1VjU2hmZzhPMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N1cHBsaWVycz9pc19hY3RpdmU9MCZwYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MTU6InN1cHBsaWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974284),
('cOhYnu8fSk4yw2lTMGyOaCW28VNVl43MHwsdUjqU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidlpTS3NkdG5tRGdINTlicUhzOGdFT3BVaFE3NkZvakVBbG1QMUgyVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971673),
('CQOGxm3EEJiW4mxvdAlafJbHY4Vk7YhqsnVu9rFq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT2psTWQ4OG80ZUJnTmNOYXI3R2lvQnVaMHhYMWozWVlzRjVuNHlzNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970348),
('cskNvbNNHFH9KtpPAorjfTZwkXHjjEGfSmVKrttT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiekVyZVE0TVM5dGtkOERuUk5oeXdaOGhOd0tPRWpzbXI0eDRmSnlWayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968243),
('csXtijSYybnzYpZV0KP3zqTENk24DeGmm5CcK8Pt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSjhmZ2ZjUW9WS1U1YmhyVkFEcU1vTlFHQmlsdUhXSDhFN2RmU0hQRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973641),
('CtUb9k5kNlA4jWu8dHGS7A6EWgwQ2SbxkMg2i2JS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWd3ZjVoVzhmQlhyNEpqb0FoWUFMSm9lTklKSVZmQm1aMUoycnozeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967551),
('cU7dmYSiGVA8TUUKg9r6CSaFipBVsWwqW8fbsw89', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWl2RlhJV1dyNkQ5ZXlldEo3VjJ4RDA2cklpT1hwVHh2b0o3Q2plZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N1cHBsaWVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MTU6InN1cHBsaWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974285),
('cYmWMn7L6WmgP6JDpvpgqc1Cq0Iypx2nP1r6dNUZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRVVoSnhwd3k3TUR2c3RVUTFiNFBXdkQ5VTBVMjZIaEhENzFSeWx5MiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969328),
('d2Cpnedp4KR9G6Nrlo8XzrYDZgrPplRmddqUa2LG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS0ptRHBvRk5sWGlnWmlBZXJBMXFIcnpQamJVd1lrRFo5WDBVcFk1OSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972153),
('d2rBy7tWMdStzueatNHM5KBG0fKLjCaNA2MumCyR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0pLdDZ4NUtBckl1NkxjZUZlWlQydU1zVEFZVThjSmU0cTZWYkJtWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971373),
('D3rETV337k6fCGlKvAVeRyHRHZhTBmAbBXCJ5hWV', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiejlMSXN1b3VzUlpxaHpFRndOckpUeUtDU3I2Qk9xTVp6RUU5WkoxciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970048),
('d4qRWs2oqo5KDPH5XQvPa6ldENWlyFusHl0o3mn2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWVVM0hvdnU3UE5hdUYxS0JFYjFrN2I0QVl2bUptQTJ5T2ZCQXpJWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968128),
('dfQJ3SlTkO3puDD0WxYEdVIniwSBrI2nN7g4DBEu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT25MclU1MG02RTV0NkRvbnVnbWhnclo4WmR2cGRveTBkeFN3aG51eCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971493),
('dkhDwOGVCGVCPUkX5hDMfJ4h0yp0I6O5UxxHfLhF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiRThnaTRSY2tZMlpIMnVnUFlJa0pXNHdSb084NFRRZU91ZW5kcU00RiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971425),
('DNJpPIGyMBodKUDz7l6TAe7z6MpLXJU9WeaatWnB', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjRNNHppSmg3VzV6d01yTjliRERRZ3FFelZQZlE3dW1ucW5TdWt6MSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTEyJnNvcnRfYnk9Y3JlYXRlZF9hdCZzb3J0X29yZGVyPWRlc2MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973311),
('dRwtNQ0RYUoQBUeC7l6tRFGE64q5CiBienrzTnt9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0FqdnlzMGU3RlpaVWdYakFzQkpxSUhQeFNGSE9qVThSd3BneEs0VSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969748),
('dtZdqFlmZUHBq2MCKbpjoZc9pRNS3WozIcNLKiP7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUm5jRGhtU3RlR1d2OXdNTk4wZkNpenhnT0xzZHBlazIxOUdQcUFtMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971703),
('dvHweFVFL1EIYtG0WNroY9yQXfBfBnp1OkIoZ2Ba', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidjA1aTA0WHFzZkZVa3U1amw5cENOZGNTRjNpOWRMUk9lTVY2cFE3ZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZHNzL3JlY29tbWVuZGF0aW9ucz9saW1pdD04JnR5cGU9YWxsIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973451),
('dWjidGCH9hQdoTvcTbEAmC20pHuqlPORe22GV3oE', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRmFGSFBIYVJYaElSeTVEekJlcmROS0dEa2l0SzlUVHdldU1ZM0ZNOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972814),
('DzEQ60jx5pqkkaYYdDKMCHzLAsJ0ubTCFq6fSZHg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicUMxSDJ5QUo1eFRGY0NVM1pIdGVTaTVkNGhyZ0dxNnRqdVAzWHI4cyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971433),
('DZFAexpgYuih48N0E7ck0Nc3azVbw0qoWT2S2psu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWxKRDUwMGlhY1JFOVlhelNHU0QwUnFzQ3dOVVFUbEZOZXRYRHJBNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974270),
('E1wsz98pV0Vn2fs5oqVf81P7DP6d9OlIXK8DCHpe', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidW9raGlUQjNLNUtqOFZkemVHRkpHbXQxRW10VEZ2SGxxVGluYTI5ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973450),
('e3ep3l2o4LYXpKr6OtaVmOsYyaxVWPMpKhrBQpGK', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQXZIQmVRT3ZrSXlWNldaVXpLT1d0d3VoNlpsSmJySU9aeFNYTTFNNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvOC9yZXZpZXdzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973159),
('E7AnbKMO2YPbEMc0QskGLYqipbxwV1I9R4hJBWJq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZGZmSDU3QjVSUEhZZlF1SElKbWRMWTZvTk15OEowMTE1NnphNzQ2eiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968151),
('EAUclU2YhjGPKkOiFa4UFaAPweXeMlxW3IygVANT', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWURGemRqaUR0WlEwTlBhNHJkQVhuMTBUTTFOTldVOGc3aThkeWJUUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972903),
('Eb7maCHi8QZThEfQTvW3ucShOVmkusLx9ceLZ8nF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTExHdzZERWhZUVVORGRIWklFRnRxd2VyblVTcHd2RDFvb25KZnZ4SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971523),
('eBZOCqUoTVBSXdDr6VKixltnxOk0JdxT4Lsi2lFe', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUDlIWXNIeDJSRG4xcFZxZTk4bjBvQzZib0VZT29DWm9oeHhWZXdZeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9wcm9maWxlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973374),
('Ec3ueX5SMdA7OrPcmwkwUhFYk7u2TZPxswuLFGxx', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS3JMZFZsNmoyMXY5RllkN01wVGl0RVphY1RlRmtJV2pTTnZhTkdTVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N1cHBsaWVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MTU6InN1cHBsaWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974291),
('ecB3bsKFCXIAorTNzOkQ5wRSztFx9tLWADJuiJUp', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoieFpmc2tKMXV5VTdVa3B3UGExYTNFcHQ0OTRDM2Z2cktFRERJU0dGQSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972956),
('EfKZii4NfDdplskso6epI5y4pjWmKwegzPEMRFbZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUGY0YVI3eDZGcDdBUHQxWThrUGM2dG52anFuV0dQTDk5SWVKNHUweSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969387),
('ek2b9d83beuu7Irfnt9tMZmngcnN8FjIXtKqr1nH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUVMSGJrdlJtMXZ3NGowcE11NTBBU3pWcDZNTkN3dVlqWHZEQ2RrdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969447),
('eLFvLagFmGRkfHags1OO4nyCiWl1Ur9vwvwGs487', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmF3MkxUYnFyajl2UWxTQUlsUndsVHpSa3EySTBDT3lFSmRZaUVGUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972556),
('entmMr5c4GNOmkWbe1z0h2pUG26k3WbCGhkt4OYZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib25jZ045b2xUbWl4MkJCOU9DNWdVaTJnVVprY0o3MVNXSEN0WVN4bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974300),
('eqm0W1nhe3TVqiERvjh5g4A28w3CGBP2mnCZmBE6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ2pkSmxPRDRzMjhpeE5kZWphQ1NETWZiQldkYjRVR1I2RFZHNVQ4ViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGVyX3BhZ2U9MjAwIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788974301),
('ERPuE1MVRDTefp4X4Z9p8RWMKR28aAveCvEwu5Md', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXRPZU40bkZSUnprVFZKZFBSSE9PYXR3MkRZWjR3aVdjWVBadTlYbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973850),
('ERRnTNOk0DdKGZr5T8f8I3tyt12VLOxEX3HBF5bm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTzZkS1JvWEtZZDVpODNSNkl6VG5XdTJ1VEtucVpHUFZBRGFFTENNaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967626),
('eS3ZeQv9CBWgdSRNIgADVfTgKRNL3fy82ugTmGDP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzNWSjFWaTdyQjJrcE9BZkI4T3VlSXh5djNrbjVZNjB0VmJVNVpVWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973702),
('esoxnjf5UDl8TTAU6SGBfmbAXUYC0bXHIz2KxKgf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZVBsaXFmbWFQM0tycnNjQXlpZmN6akh2YmtQSlFoSGVRd2oxaDAxcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968391),
('evnTJvrTztzeJCQRWXZMJkfQJmVVDq1aQXERNjV4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2prWFUzazBYMlV6MVl1MmtSRnhITFFhSWFjbUhsZEdpR2l4dTVRNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvOSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972587),
('eWkJgn2XhtiBjN81RyGiP1HCqHx6eNYRPZGAtoW2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1F6WTZ1MmNmU1I0ZVMxVFdMU3V4bW5XNWdyNVh1eU9pYXBrczIybCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973910),
('f6ekWWCvp1TmRHf5aY4MMrIiN3f0Hr9a3ByZCrF2', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaE56MkxxRmc2VWxLcGJ0THhEQ1NuU0Z0dTVOb3lSaENGd05SVE9hQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973042),
('FbSXlM0AO0PPP12DNKuweQSuwwKZmJYAaLek4piD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTTNwbXZscWZoOWdpR21jMXdIMTA4WTNDenhDSkQ1WXJWQmJ0aHBTSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970167),
('fbvbwfs3K0ptTvvjaCwP4QDoFK5aJ4yGxEmgYnqS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnRqN20zZ3pNOEtJNDVOSGZ4Z1Y2VW5NZjN3SGh3WldEZlRXcXNtciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967467),
('FC7g2GGXU7PefEO5MHyq0ppKhEESMk1viZZkjS2R', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic01lMHhhTXdCZU5pTFl4UXJEU2M1T0RIS3cwRjF6VlVXWDdLWGlQbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968511),
('ffiKZJ400ayhJUCmicqN7pPXflJyjhF5jnCX1Obo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMm95dnBrbnFyQXpHOFZVWDVRdmt4cnNyN09qZDdxOE1IcnBmd25ZOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972003),
('fjL35TEbprgJzUa1dWK8t92TpDnix8o1IgWd6dtQ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiN284aXF5QmpqMERrV1N5eUZ5cDJBOEdrVGNlVG1jMXNDY3NITDdJRyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967784),
('FmjMt1ithQSbs0NVywG5yweTJxXibLSzeGpSssos', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0JudDZEVjZKNjU4aVgyRUNVdnJ2bUthSmsxeDN5cTg2NEVyNnZ2byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788967553),
('fTmLduRS1SIBLYDGV97ZoNyCnTjndNQUyl9YrDd9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkZBa2lBOU03NW1YMWxLaHJFcjdBWUdRSHZ1a0xqeVEyNlRkeEs2eiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969088),
('FuYYY7hF50T5jiTwdrL7HTm9XxfzN3NJCIp6H9uM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVBsdnVrbHlaR09LcjZhdnc4dmpLd0lYak9DVWFXWXNqMlF0QnptNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972610),
('fv4IANMmZQK7CkIx8a0vM0Im2feWfK0WkOIfKy6e', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaERSOW02S3BUM3Uzc00wcm93WmxwMnZjckJHdWVDcm92REVYUTQ5eCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973850),
('fX8hHalHSkgwoGx2zqkHReAyslscsNdIIQz1ldNg', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUwzOGp2a3BDZ0lyR2RSRE82OUw3dGxSdGVLaGtvbGM1NWdaZEFiViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTEyJnNvcnRfYnk9Y3JlYXRlZF9hdCZzb3J0X29yZGVyPWRlc2MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973321),
('fZyGuOxx3CvijkUer3lzNFzKhCAcscXgILDZR4VU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibWMyVEFiamwxQXFtNEtWMWtKTVZnQzY5RXpBMHNnclVvSUphb0h4YiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967738),
('G4yQpYFFWMhRQ7giGgmTUMEVALCdHm9RonE20a45', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiekNNeUFXRkJmUXNDYjhOVHR6NDlJaTFDSTVLNW9sSTlYc3RTV3c3ayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYW5hbHl0aWNzL2NvbnN1bHRhdGlvbnMvdHJlbmRzP2RheXM9MzAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973498),
('G6I50uFbvOlwlfrfEiJWKa7VKbUpQ44v6ccJa92J', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMXQ3U1dLRXdPWUZjUlFCYll4clFiUWRyMUtwY1JvbTgzMHZzOTFMTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970527),
('G9RwnyI6DkcHUH8Y8yDm7HYeoCXaps9ndpKCXc4j', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0t6VlVWWVBZdWZMVElyc0xydmhNdlRKQ0c3SEF0eVRFYUk5UjFERSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973113),
('g9tCHuoj7S7myanwpDMFyqQL0lkprdLnXTKNUhqg', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVEVMbFZUb0FkeFRSMDFkUDEwbHI1UjZGYVpPekEzcTV5N1BSREFwOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973089),
('GAg7urdT5hGggq7UM9l9cpD4h2PR5sNzy51Wi93w', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHpGZzNSMEdha1hvWmdHMFJ3YlNscHc1ejV3ZTdQWnJldEZZUTNseSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971463),
('GI9bxPF2golR7zTb0M5q1HKZGoEiocT3Q4GlOR5O', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNktpekJ3WVFaU1JSbk5acE5lZWd0OVdWZVc2MlU0MElLM3BuMEhabCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudHMvZGlhZ25vc2VzP3BhZ2U9MSZwZXJfcGFnZT0xMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973438),
('GiCpR0ebbBn5BHWei8hUOSLDxCQheAPUC1GD48hm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUFJalhwUmtYUkZnSFkxaTBCZjlSWDdwbkhXbFBTakxBUWRMMnZUbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971375),
('glDn8LkKBUXABrz2aEr9ILAFFOkQalF7eHcvvMEX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY1FVV1h0YWx2ZkFQVFV0RVBmZVg1MWljczlZTDlyY3g5b0VkZDVqQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973820),
('GOLLMVBqL6Sb7HCYh12f26oWvse1Y9UUXimQpXcp', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT2l5ekVzZ1FzNWlpV0VWem5JU0V6bTFUM1Z0MnZXU3NwczM0RmQ0SCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972843),
('GParOV6oeYfaHs43eMvB7657RpX8RzeEh2ljkJEP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHk3V3IzYXUzZlFzQ0JTQXhjdEo1a1ZVd0lhdmZQM2dJaDRGUHp0aCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971643),
('gTQYgdJKrO2GGVPDigacKnf9NyihAeqE4w4AbZGu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZU9ERXNzb3plSEF4OWdsTjFnZjB1ZXZ3b2JDUUF2SThZM00xZFdzbyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971955);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('gUgr4CYSswOzt6DBCLcBNoC1T6mj5JPT6pflkrIw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYUYxRkszdHhwckZqaEl2eGVGWEI4aFVtY0FMVXVsdVpSbExGUThYMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974120),
('gvlXpVY08SkrJp43btXArmbhlOxJJSAdRRW20nWl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclhGR2Qwb3ZPVjFQbm1GdTJKQjJFbndlU1ZUUElydDBiU3lzUWlEMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973581),
('Gw8SLy6GHWv8K5AEVJOXmQZUr224jspjxj9xo2Qm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0hMUDNETTFTOWJIV2FsNDFMQnJGalBwRnpubDVnU3pVcWhrWVZ4YSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974090),
('GzbyWA7E17QbWxBv9X2Y4pFLxqDIPHLLQ8VDcTAu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlY4djZhTDRQZjBnMWI4ZDljOGdhTWYxV2RCOXhoY3k5eVpMYkxWRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3B1cmNoYXNlLW9yZGVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MjE6InB1cmNoYXNlLW9yZGVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973718),
('H2b6HstcQVpXB34WfFaReN38YUMjwpb0VD8vtR46', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaHJMbUVWTERteWxSSmFYV0g2T1BuY1pnQlk0SlZIckhPSThXUWJSbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9wcm9maWxlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973020),
('h2nnEofEX2ltaHEin221hcU8VuW4uHnJ5q8km8yl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFkyNDFWS2tqdDdVMzRCUlNHT0V5ckUyRTJuaFlIT2tEbTVLWTRPNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N1cHBsaWVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MTU6InN1cHBsaWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974267),
('H9nJY1vgonvoT8aF5RYIOuRK4I2DTyvKHFUaXInq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkJNdGs5bE1vTW54b2htenBZdjJHUnpqa3R6WklSNHhWTmFYZDJNayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvMi9ibG9ja2VkLWRhdGVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788967740),
('HbLSbxTIThykkSnO48oynLdlesyrvNYDDq69JZRl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRllDa044QTBkOEdXQUpqZFByaVg2YVE1bExjd3B0RGhHOGZNOGJQeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvMSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967570),
('HctqqAzRmLvggagFmyOoO5pgHWEfC713Ghxll9JI', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRm5QOGRHdWFTbGt2VG0zYzZWMUlKU1dRcTE2N29EUXNjMG13MGNpbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTEyJnNvcnRfYnk9cHJpY2Umc29ydF9vcmRlcj1kZXNjIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973314),
('HDHmntgZmK7XKrpPgrQ7Wh3OvaZgbEWDKA2GgJo5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0RxeUVONGRlNnJBODVPeW5xNjFOZUFEYWdXYnJyTkFNbmpTZGpvMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968451),
('hDon34v3IBzozvVgfikKztoImDUiIPRCmkFZHxDp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYnBQTmtOaDVZb3ZQcFVKZkV3cWFlUWMyV1p1cjBFRWMxMjlETURWcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972064),
('HFADP2VhbTprpXjtRMbwO7FEBQnFEBd9c81jDcn8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWxwUW1xcHN2T29BazU3WHFEZmJEYmZ2ZVhIbWV6VzRYSUx3bEtYMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971763),
('HfwS75TYxI9ain1IOmdXd9scOltmoDpFwQLoT1Ng', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiUEhhOGFwNlI5QUM1bUdnamJ0VXV5cnpWSjlMTnRGcFQxQ1pCSHc1ZSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972632),
('hg3fJ04fOnen4q3Atf4mLDkwF6iz9deNuKckf6Tp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWlg1d084ejBXN3I2YVZqMVFyMGhBU0d1a2R3OUNDT2V6NkNSUlkxZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971260),
('HGLt96Hh9OdBLxzwyopyqAdAOsUrmwNRH3TWZmGo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlZ0d2xxRVZvOFY3VXV1YWh4VDVOeEkxQldqUlc3UXoxUm1PZ2QzZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971793),
('hGRVTiMKhIAGju85Wa6dnkvRu9p6p7O5t7QVYBCl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVJMazYwRnRUWlRLYm9RMHlaanpYOUJSTHkyaTJzTzdkeTZNR2JVViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969267),
('HJ0NIV0Rwxi0JXAjmPBHtjUZHLrrswoU9AqVyfEq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2tzTU9WZkUzbzI4VTVJSGppTXVjZlh6cU92ZzZpMFFDZDNMZ2k2VSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vb3JkZXJzL3N0YXRpc3RpY3MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972348),
('hJ5PMRiNGEXNNyBStZENfvjGMYfh8lnf2cZHNUfw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYTdTYlFvbkpYY201T1VvSWNndzZSSVZCbnhpV3R4eU5EUGt3ZFJnSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971588),
('hM85zmmgL7Ycu2o9FeLL7ucRJDu8xv7AAk7ur5Pt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3hVb015aFByZFdIcWFUQmdEdUJRam1MbDlNcDNzZ1NoSHZuSVBwciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973880),
('hNDkGbGrJ97yCfZ0GyZCDl11Hrxw7IuCQSAsszzq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieDdpN1paTEU2ZkVKU3NVR2pVYzdtdWd0UnB0dzBTYWNSaWJZUmVZaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9wcm9maWxlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973054),
('hQgBp9Yycw3LT2PbundjbzzILZaOugkxAUNEO46o', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoickVMdjVmVklOdEVQSW1RWTRicXBjaHN2Q1dBeHhSUGdZNFpNVU9xMCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967792),
('htoeBMCV0nmZOLHXBNtA4o4LesZ8T0ep9jdq03hZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmdOTURWQWcxMnNRWWJoN3Y5WFNLZXR3Zlc2a2lBWXd6ZEJqbWZNeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971613),
('Hz3eIHKk1QSzP21YRNJJHsSPBbK2DMD6KDUdIYbE', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicldxaUJRZGtxblZ4SkJyb0JtUWd3WXJIWUEzVERhd2RpTUZFQUwwUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974090),
('I0GW1G9dUNeimWrQTKS4FT2LaRkpnM6FqNitAqSr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZ1NJVkNkUkRONVZwWUI0WEdqekN5SEU3QkVLcVJtTXJ1TDF5T3NiZCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971407),
('I0Ju22zhWQfdkqacDXTv5nbpFH2uWcFcCqBu5pjG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2hNUDFZQ3MyOG1pMlN0TVRkYUlUZWNHc1FObTNmTWtwajRFaWZRTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973520),
('I176B1ek8Jp4HznJVM3VUMuc16Gtkytlrzx9UR4D', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjN6SHkzaHUweVQ5OWNnVzVVM1A0NHdIbms1R0hiMnNLSmxheXREciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967167),
('I1p1jVNMUXWLVS8ZjPV8PNeS73ZS8wXbtEUb9gQm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2dWSXpvNmU2WVYyWnlwSVJpUU14TmYxMkJ1VXBYZnB3d0VxdGpQeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N1cHBsaWVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MTU6InN1cHBsaWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974297),
('I2dDQKaRLocKmxBUwlmrwz77dGQwiyEESkBO3QFP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUZnQ2RrYk5qQk9kd3UwcUY3NFFOV25xcmlwMFVwOGxsQUNVdld6biI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968607),
('I4OZeL3ruwWMYwMnb1jWZYRsIMpjweNQCHjEXZU0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGFYelNpWTF3OENGUExDOTV2VWpXSk00T3JKMXZLVDUzR2ZocHU0OCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974270),
('i4tUmPXP866kTXHo4mEWauZAJOI93AieB1sjjaNW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUcwUEtGVnFPYTFSOGhtdkRCWnIxQ0pldkVHc3N2Mm85d0RWYjd2dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968847),
('i5eEH9F8BW06drL7rL6TCXH8YB4q9UCKaNMi8P0Y', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXA0aG5XdGd3Z3pZZGViRjRHdGZUWWtLQjRLWk1BamdTWWw3a0R3ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRkcmVzc2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972976),
('i86Fogp2KKe7isnHSsUAhZI7c5JWJTcYGSS0eqWp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGs5QmpTTXZNZTd4eDdlV3NqcEdZRWRKczNXTWkxb20wTTBCYnNVMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968336),
('Ic1GuMaDe3hpmipeGasNlNeDmDDm0zWu1knzVMD1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoianFqcll1VEt6emx0MjB3UzdhdzNxZFJreWNDRFgwaFNFQjdITWVKbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972610),
('IcJGOsjNZLIJjokj5g1peUvsJzifs6gZqt2t6Jb7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3QyUDJ4eWxuR2NsdDJPUXlBVTNHdDJDVm51WHp4MlF3b29TQm5hTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973730),
('iCUEDmKIBw4h99SraMx5zmJCpPibSwrWLEhtQjHo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0tXNkpqR0NlUHV3SndJTDRTMlJiZnVpMmJoM2YweUZKTVViUmNndiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvMi9zY2hlZHVsZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967790),
('ifEnmFowA1GUgNYEti31nDpMoCLGPipuDMUuz0yO', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQUdHeTJYd0htMWZGYjRtaDlDVElWbGZSYllHbjB3NkZ1R09acEM5aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974330),
('igkz5uAvbHsF6pSTMCdP0ZD20u2j3VmYOvMas3BZ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmdQa29aTnFhUFlZVkdodDZTSHpXMU02WkdUNWJ3ejgyRTRDTGZEUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973443),
('ik9wdtLzS3a27fUV0sV4NSQvuzKblTNV8pAR4Nfk', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNU1nRjczWXNhUFhmZmllZ2VNd1MyQWFhSGFJdHZ5bkRUTmJPTWxMdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973143),
('iLDJvAVgASnhJLp0VLvABTYdtilKp4dRtxuP9P5Z', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2hETG43Umc4eXNuMnQ0SHV0WmI5cFYyN3FWTm1Cck5PYlRKS1NISiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973820),
('ImDo5nat4p8m81EjFh8Dl8utiSxYRKJfGUlGD5Rp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWRzZVNuWkE5RHdXeFdyM0hGY3Z1QjJrcjN4YXQ0MGhUaDBuV1FQTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971956),
('Ins0meqIlSXGeu5rXoXD74jhCr0klwSJsraxHjfm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia0h4WFc4cEVlVjI2QThNTHZvNnh6OVh6QXUwMWVYOUJOdU55YTRzcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972031),
('io6nHu5PrtxVbje83PpKEFYobcO6jHfCYRRKOq9F', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRlJRZGxVanROSkNnM2NGTWpVZHVxR094QzdwTkcxaTFmdmgwSmlTbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973346),
('iPd9bMmTmQ4wp5YY9pLLdL7ZEDQYIEzHifp0nmIn', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWlZhTUloNDZiSEVMWlI5QTF6U2JjeHpCcFJFVGUySkpLSjRCaUd1bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973173),
('iQK5mOdR8C49UsBSGKhXMIz6QeAXgDhERrdy2QAq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUlMM2VRTUlVajk0SEhWSkw2N0xEMjM4TUY0azNxdExVQ1U5MGlYdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvMyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788970754),
('iSstBXDcwOB2SniYvVpeJSqEImDAFiunBqdyU8xw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRGtuR0lNY2JsNVBTbzBmUzlIcnRobks4MjN1dWZoeVlvSEhWWjQ5WCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvMy9ibG9ja2VkLWRhdGVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971377),
('Ivb9QZ0ahBi70jngHF8xt9Airt9jTPYPFVEuCiVH', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3pjbURBRlJIWE5vb3MwbFBiYjQwVDdJaFVhdjNnSHhUdmRiQ2NFUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969028),
('IVSuhUn9f6YVdnv9O5RKfAGNz7gIHYVk3KBfzeV3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRnBkVnZaRFJObmZ5eGxPQWdIM0c1QzZOSERHNzR2Sm9zNXhXTUk5SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Nzk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9hcHBvaW50bWVudHM/cGFnZT0xJnBlcl9wYWdlPTE1JnR5cGU9dXBjb21pbmciO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973360),
('Iw0ImvinEBoED00KYO7hZDMKeVRIddgJkSCQP0oQ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmhXWFZNTmR1RGRvcUpLYkg0M1N0UzRXT3phNkRlMFVEcUdpdGEweCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZHNzL3JlY29tbWVuZGF0aW9ucz9saW1pdD04JnR5cGU9YWxsIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973043),
('IyB2TUfh3cFCBkZaNI3oQwJOOvFjcXMqsjdMJMIR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXhibmljcEJQSXJvZERXN21JRXhTT0M5bDBTVzlxMDgxMlNMRzdqYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970287),
('IYFQVzNsHyhhoFgkh2wjEMoZJ7GL7fmsqkhndCeu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHNqWFZIZVhqcU0xU0dXVmlONWl1OHFLbHFLZFlJMjlvaVhJcVRqRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968304),
('iymFCIq2HVHAklGOiUXb4KmpXlaPG0CKehL9xjjM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVGY3a2tlSkJackhPbjdPOWpWS0Fza1RVcU1KeVRxcDBaNjA0R1ExWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967287),
('izB1ZeJktCSOhv3eXO4VKiacy0JmibQVYPS9zAC4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVGRCNk5rYmZ2RzZJYmpLbFVhMUtUSUxoZjNKZzhhNnNhV3NtVTdENSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969568),
('j9WAqPxHnllrzWgHNb1OsPUUWoCE1LAs5zfsOt1m', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXhGcUtNMTBITmlmYVdCN25LV0x1MVFIRUE4NmM1MW1YVFVLSEdyTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971989),
('jBbm1XWkQFgTklscMvJCYiBJ926yRI2h7wCTBzmH', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWFOZTZ0emRpVlJDeXQ0YnJuMWlEbWFjaXp0QXhiWnNVVGg4MU41TCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTEyJnNvcnRfYnk9cHJpY2Umc29ydF9vcmRlcj1hc2MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973307),
('jEWHo6E6JI4Upph3Gnb0Z6pSYEHKGzH1QKAnX45O', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjZHamUyelhUa0RQQjFPZTViQm1KT0VHd0trc01sYWdHb1FxNjNBVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974000),
('jHKP7quV5D1tuqgmD6gYizhUj9ovY6uWwvumS3i6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlNUZVE1dW1FQ2l3dm1nRGZXczhOVUI3RXo2WlBTS203Q3lCQWZZeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972363),
('jioZZJvytl8x7BEJs1sLXiN1SppLKrHwVGHwztzr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZHZsYnpxSVh3ejBjQkw2b0pSQTNEQjE3WGhneEs2eExXVmlJQndKRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967611),
('JjvkPsNhoM2ssB7hLKy4KMDMQftE7euMgr8LTOe6', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNU9zSWdvdFRyb2lROXg2b0g1VEI0SDQ2NHJkMzE3aFpka1FlbzBLWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973166),
('jkbCsFVkw8I36HwDEuHhcvBoNToC506sNnU4uFZe', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWVzN3I5cXdlZ3FEZWNwRGwyUkZJRGx5VGlCdzJoQ0ZkY0FGd04zYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968391),
('jKYdFiEbHYUbaQP1WeXQRTBZVh1cepiFrQAfiokn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSm5rcExnSk9VR1h3OWFFanlxUmRlaW5CQ0pLUkZGR2VlWUFLSnZIayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968350),
('Jl2TESRMRJ8fdO6YNISY5OwBVh9KBtE96r8BwjJF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSTNUM3c5T0cybzZUZnBpRFlsMVQ0MG9PbVA2S0xWU2NMRlduT1JkZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970473),
('JNJk4JHY7Y0Hgfrt7forfD9shTj1GwbWghcPgls6', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidzZlamRMOWJlcEwyNzFoelJXd3JZaVp3Y3Q5MUpFYmFXUGx3cVR2MSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973157),
('JNlkxgcqyf5jvlwHLCzl5EeC0wD3rFdDMHY5YR05', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXRtanJFTThkbDNicXR2b0trdHJzTGVTN21nWDZkYUtyaENBR3lUbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972694),
('JPxALs0npyDWzu1xdE6wlp13cf0InGIBN8u9jMQv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidTFCSVBQdjF3bklnV2FHMmxqSVdNMHZ2OFdvbUd3Y0JnaGhSMktldCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968542),
('Jq4NpI4FUFPfYzL1SPM79LyioicIqpW7sh8DcRDd', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3FTUldGMXpaaVl0alhtR0JFQldzN1BQTzFVcFVnYXUyZEMwcUk1UiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969928),
('jRRuWzWRt6pWIVLjEXaJXQIs2VfHtBL6lqnUAsof', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZU96YjZBckpCMkp1S1NHeVlmbFE5dW1LM0Nnb01SUzNUajJtbEkzWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971741),
('JsQ5IHek02qMsWnxk7av9o2uyepZoot3J5HkQC7I', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibVdKODFQdG1zRnpxT3JlckJ4WTVTTWVNVVR0b0xwNEJ6TVJwUTFxVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973203),
('Jt7zLfbzj835PhIC2MI3XNWpEamAo84d38uj4FXA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUENibDZ2NkptVmVURm5GZEI3cmRBaGplSk1POWpKMm5sUDJEUkFoQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967560),
('JtgwyMAvKiSr7rw3doWFl4CBfxJjKS7cQyx1wSCf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiakxnY2JTZ0d3UVo5MkZsTzZpeTZtTkMydzkxQXN2VnRBSVJqSjJTOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971583),
('jTScpdYKIdu0hOoXlOAlnwWIk3o3ghDAbMAzeyMt', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVWFIQVhuQWJNc29zaDlTZDVRd0R1bExOS0lyZkU4VlpUbW42R2o5aSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972866),
('k6000Oxj2yPaA4CLCDgS0uTGXzkcdy3DFbWoOUJF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiMDFPUTA4S1E1Y0JTbVVUNG9YMmlINDIxUGVqVEtSRWp6NWdMMkZ3SiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971660),
('K7nvWrZeAWOvC1x5WKXmGWev2dLKXR2c4EWzWajB', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM2hlN09NbUtnRDY5SVZqSVVhZmNId0lqWU45Um1Gc0ZYYTgxd3BsRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972783),
('K8DTgLXN5X5VW3vsxYoobLlT5tkAGLr2n0OEL5q8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWXBPNjNZbjFINXpKY3B3QUdTeWRFYlkwSkc4ZW9pT3pGenlNWjQ0ZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971368),
('K9xzFJZbScbvcgVKhLDZ5iDHWzq9ByUftnS4N2T4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidmR1dDREVWpzdHJoR3g4TVZ2QlJNUG13YVNON0dNTjFSTGpjQ3ZPOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969567),
('kbuGCeDYswNPIEdwch7MQDaRVbxt3M34i8K2OQUx', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSkZiN0YwdEcwY2JDaGcwaldCRVRrakZTSVhpTjNjTHQxNHJUQjFWTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967347),
('kcdUhNP4pCCpWj5jccHz828vdNTppExAPSn90nO3', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlZGNm1rZUNzSW9vYU9xM0xvR1RWN21XYVZ0M0c1VkpacmRRQ2RYQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967641),
('kd14zByCJAlOGRLqyIuIBBSHJVlnbckYI0iDLS6T', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieWZNb1BwZEJ5ZWZvSFMwRmpESzN2ZUlocmlOUDM2bkF0NnptWGhHYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvNCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971591),
('KEdNqJ6ZDeOf4rOYJe0OdkliSnNJtaKMXD1ArO6z', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVHQ5a3lyM3p5aHA0NlQ2UjFJODYzNmFlM2s5aWNHT05ySnRMcnJraCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973671),
('kfgRtHKcWAF7M9ywJr58j3uGmf32OrWSOxz4ekdR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoialJQVzVLaEkwbFJwbUg0YUJlcXdleTFlS0hvalZJTGhuQUdFTldTOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970852),
('kFQuRyeNiy64KGiPVpPGaK3XaLl28u1NX9SUnGDl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0NkRDBSTzA0VWNaNnFKT1oxOTZ6amp0V1V1YkZkejZiZUNkTmtZVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGVyX3BhZ2U9MTAwIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973721),
('KiDBNwO68A6Yzx44HIcSazyrnR167BzY8vtozpiB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnQ5SWllU0tSZnhuZEVWdmhpQVBZVnp5MnRBU3JNTldGOXRibUkzUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974151),
('kiL6oUoXVoTn4LCod4fZzKw02TNTCbx0pf7HKuQa', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWk1UaEZBVnFaNjVsc2h1OGVEd2Y0aDlhZnJSdUVoSTlsRFJ3UW45VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969147),
('kJpK7SrOnMgDGGWBwL2rolpfePCU8WjKOxKjetff', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDdPQjRWaFJ2UVk4SzhYSnExeW1EWERhZmJmbUJzb3hIUVpZc1hQciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968907),
('KleoAusHRXvxLXG7RvQjkxg58O2yUfpOQ56SGE0O', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTW1ZV1phTjg5WWhHWEFpUWdWV2RHeTFKbm5pZkdWNEZMZldNTXFpMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973023),
('klGTnA2tYNM5fL68A11GVevN2cw83QPET5ZNIQQn', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTE41dUFUQzMxTmhOSVpJRjh1RlRXbmhYWWpnVWtVNDhSMWtCTGJCUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvOS9yZXZpZXdzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973092),
('knnfnoDihYFEW4qwigaOXYWernPHOU5iZfpKiTzT', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiREVsY2tLQTZtVmJEY1lsaU5ZYVBXT0JuRU1iUEZoS0o3dFJmbE5UdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973043),
('kOftsLqfOs2ySTG1z6g0uq0NSGtmndeBWivRShVW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWVUU1hqSUwyczZydDVETmVaeG5EQlNza2s3d1ladUY0d2Rqd1YzNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972184),
('KOp6gcbaxCTVF2LnYpYr6qfiY6qTSBril4Wr9UGB', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiaENJWnUzT213UkNLVGN4Zlppc1RkOWRUWUFIUnlVV0VtUXM2MzlUNCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972575),
('kR6atmot43tCKRk2iDlNnFcAamZfG4VCUgkmb1Nv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQlNUVjVxeUhxa255SEttVzdybmdoeWtKcHc3RzlDYWVKSlhYMW42cCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971663),
('KW4IFS08fSlzTcdeek3FH49oQjhLN3nXwlQKzUQp', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXc4NmJHRm9mc3VTYXJkQjdmSFpiYUJjd0kxZU42N2ltNDNBUVlnNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972866),
('kwRBLA8sKXHBnFbGtp2H0rbwgnYeXwz1WmlYtTtS', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0pWVERVMEljbmN4cUFMd1F6bGV0Zmh6UkJiMktTcGlMeEl3dDRSMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972933),
('Kx5AHRy0MlvhC4bzpCvWQ6TY3jnQywd8NBGeeqkG', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQXlWVEFPeW1ISlZLZldWTlVjZ2puTGFqcUNFSWU0UmtHVU95YnNLbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973233),
('kXVwuanRtZJ2MmgJjxtDgGUT7zpRJNAmijlTgymt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWVxNDIyVDB2dEtnS3MwcUhVcVNKa3c1dkdZaXhROVhScnJiOUhpQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972133),
('KzM8NR3GvQQcwVSoVMEZrjTdb7O2SJvMSg2yzgjO', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDFibGIxYkdnT3I5T0hpT283Q1VibVV0TFc5UXBUV2JLQmp2czhpWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvMy9zY2hlZHVsZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971376),
('lbAr8Vb3J7rOAf9j7EPEK6kIg2ayaoQbyX2Jj6Ns', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUnpBU1hxSDgxOUdyaEpYRVJDb1lxMGl2ekpKb1NXZ0hERVkweWNHeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969388),
('Lec8w2iGhobV3eA6rRoo7y2fEwCkR2rZk5zMrvMc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNjRITUxyTDlBSzF6TnNpbkhCV1J6ejd3OGlrcUtLOWNPZDhuU05wUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788968348),
('lh6mk3HFrOCg2kFFe3mnxwUoEnpTZgCLTQXhdw5j', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicXBBNXlTWERTaVNIVEhDZzZ0N1RSYXJ5MHV4T2d0bHp1MFhiblNjUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971493),
('LICR3v8cX3C4DhRaHIZamIYsStivmouvIiNPFFZZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVGZHSjJFZWdOU2tPOVlHcmxnak1hU1RaMjIxWVJsMThxcXdVZDFTNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969628),
('LkgUiFG61qw80KDWlzdT7q6KkhA7qjQAm7M72efm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQm43OFFZYjdXMkhyS3FweDJlTldvNlVQaHVXdXA4SEhvOUVVYU1CQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967377),
('lkrCKGA9Nn6z7nNzoZlL83DzUpdye2yepnlRu3Xv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiYmc5UlZwV0k3MllJdFJGVWl5ODNWUkJ1T2RVaFM5U3lCbXp0ckZwRSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788974103),
('lkwEYBQKwFAy0eeIyfQiuhJ8Yu1WJz11qJzPhIly', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYTlnYkdETGQ1TVBiZGNXOVZuY05GeHlXMXRPWW9tdURYVEpjcllNUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971883),
('LLMaLhGcLaENhwQkHgfwqOJKvQ0PzhbqA8hAdsKv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1BkSFY4NWVNM3lwVk9uQ3ZyZk51cE5OdFVxVDZLSGVtUm1iOFpXMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971463),
('LmHEHKVG34iuU7HdB9NcpXHOtzrBjWME9zqzG1bG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWJUdlByZ0FrVGpGTzZHamNZUnEyWXJrYVYybG5GNjNrbHV6RzBkMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971913);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('LnPok3t4YGpMnZigmqotld0qio6b5fX2E9M3VzRp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWlZVjM4bFZodUc1bXc3SVMwYjR1cjUyeDc0bU5Gc1FFNjVFeEk1RyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973490),
('LOd7JxlH0iU4snBj4OZxCzVIzEbmaRIwsJkVIQSn', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUlheW9iOFNxVm9waFNmVHBtZXdHd0h2TWxEQURZWUpFN0p5d1N2NiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA4OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PVN1bnNjcmVlbnMmcGFnZT0xJnBlcl9wYWdlPTEyJnNvcnRfYnk9Y3JlYXRlZF9hdCZzb3J0X29yZGVyPWRlc2MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973327),
('lPUsfBxoBStVyrqLXfvvypwt7o2MZXplgFeZRE2Q', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTHFrVGZEYkZRSHRpbXZYSWtEZkMyVDZsQ0xkcXY5SzBxOGF0elI3OCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970473),
('Lqd8LlQycnXqe0L2Toa4yEAZeVRS0dfhY1nooiya', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWWY4VHh1WWV4R2FyOExVb1Z0TzIyalZYZlR5azVYbkE2aFJJZzVETSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvMS9zY2hlZHVsZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967595),
('lRG19q6bocz8xG1SrSznENuigOZRa4E89vYC7oLu', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkQzYWc1Zm1vRkxyVUFDT25hVm5GbGpXZFRZZktUdUNsUW8xMjI4WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972634),
('lsqJdlXBSwXb86kkT3OnPIcVJwwgpDcJ9N6nZg3R', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTTNyQXNFWjUyMmVOQnVIS3dCb0tpMzFOSnNwVXBxcmVFbGVGcW0xSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968788),
('LSvjFTJeQNe3CuoYU3amSZ42RNNXbtnqLMgkWMMX', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoidTBmajlYYmVnTFdWUzZlV2VWNmg1YUdRRVQ2WkwwZ0Zmb0o3eTZCZSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971583),
('lU6xLQZXJYLQxdqCgp9DFbIHY0awkCYam80nGvw8', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDVMU01zNm9xNU1McGZQcGFOQmRlYUhPNlMzVjZ6NkdMekJvaFhBQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973166),
('lvUDPB5XRO7tgVGIFZfgZGyMHZJxvv7AAAaRmSZr', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOTZIWjhaREV2ekNSblZYc1Bqcnh1cE11UTNlNmhUOGJsbmhEVGtwbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971426),
('lwhLIQNsHd7UUgGLMQtqlXd1drCLITVG4IoG7Pa5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0hyYnAzYTQyNjRKNUFQTFRIemNlWjl4WWpRWFg3a2VJV0UwaXRoaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973730),
('MBdP9tmXjpaFOITdvUTBzF9b00miPbkeUsJuotUS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic3pYUVdLY01wdjV4TVdvQmNLdG1GNFh6QjhmRU9icno4bDZ1cFNaNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788967569),
('MBH7wAftOWgXmXZYHHhIjjh4O2OF6ZB3GWgHCrJJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidHQ4MEZMeTh2U3FhMWRnMGIwR3ByU1RVSDFzYU1yY0NXc2wwY0s0MiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vYXBwb2ludG1lbnRzL3N0YXRpc3RpY3MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972137),
('mBKhqyTkSZSuhzbrtJFuU9Q79smNWAlvB7VIKdxg', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRTl0RVowM0h1Q0lYZ3dxVkY2MDh1SldQeFJpemswek9hTWpvS1pvYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973324),
('mCFFPmGxn7onA3pv8HSEZPPkPFNMJal9C3US0S40', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUEpLR3I4c090cllVRjlOM09QOVJjY3lQQmlXU0xkRDVEZ2FjWk5zUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968421),
('MD8Gg56aZ67pmAnj66PWLSoZdmIAJ9PYJ6fwkCVq', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVnlIakh2dHdPQWdIc1BLV1VQanVWS0F3Y1ZhUlhJb0R4d0hjS0NneiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973353),
('Ml7axtSJNjAPyCIMInNJ1BWj2G2Xr6EVZK3uKeUg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVWpLcW5jTDk2TWpOcVZKcHdnQW9QbXpPTWxmQVBadmY3NmhMRFFINSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970047),
('Mmroqtj4O6VASpxCBC2InWkbIypjiDTp3QKvnDx6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQVJ2cTRtRUNuMHY4a2t2RFQzazJGeGJlWmZheTFwQ1hKZWtVaUx1SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971662),
('mMYCSw0D19c5SG2JLb3ujt4R2dQHPqBlwJm0uHYN', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOXlPcU1JV0doU2dONno2cVVoaE9rRUtUOEd4M3M4bGQ2emh0QnlQWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZHNzL3JlY29tbWVuZGF0aW9ucz9saW1pdD04JnR5cGU9YWxsIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973158),
('MNssPHfhAM6HEAwxTMfw1aNNhQAL0TPRvl8EBaC1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiek1FeTBCMlE4WmZKRXVxQ1R3MTJoZ0xRWWhLNmxNOG5aWkR2QWsxayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967468),
('mPafqb9wLop7NMsHAKkuI4oa7Z8S2VkbhzCvRuzM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSlNFZXRHYzFyazBWeDloY0JrSTNOcHQySm1ZWHN1U3RZRmtLb25BaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972393),
('Mu7Jyeud13Q8TfncZSLVZOiqihMzPiCldUgJMaUw', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWtna1FLeVczWUg5Z2JHZHNKcnNzOXJyRXRwb2laeWlLc1ZWZXdYeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973023),
('MubEXPLPcZDc57NZVzJzhln3XKno3lL2vzBRhjQU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidk5QV3FLdlVHUFVrdzJQQlZMcDVXb2RVU1dWb01yZE16MG9zT2JWayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971413),
('MXU0ThJUzIYtvblho4OLIbw6MerSrD39UUqoNERQ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaFp2ekpmajBtbXM0c3VPMzVsR29xT2pDaWpWckNmWnZjeWVZOG9NNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972555),
('my0idzt0onAgrzquJs7N3XpqnVyoOR7mh7IGBtWb', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS0pWTk0yRE5OU01JdGN6MEozNU5wWnRaTFUzUnVIVE1lT00yZGdTTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973083),
('n0NgtfXjeuNzKbNPSPuXiXGMbBjZfYnJYmB9O1fI', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSnpmUkFKOXBoTEQ0ZTE5ZHFrT0NrVEtmUkJ4ajg3Q1Ezd2FBbzE1bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973413),
('n6iWyYPb6ns2zRLOab3CHY2Tw8YY1RAU1p2L53lZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnVTT0NUSWpBYXVWYWx4VmE3OUowekxYTk45S3UwMDBLT2pzTDFOTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974060),
('N7nHoRamofGTC5qm7L3DA88tOm3cAZQkoHMD8WKI', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRks3Qk9QN2hhSHhwb0xtR015Y050cFk1QkRFMUtHTEJ2STlRNXdjUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971523),
('nB3FxGelIjT6T3lgc7WxgnhjcdhghSzwb46fjFKZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidmdWQ0tIck9DUXN2MVJpRnlpRTJpbGNVZGhCdFVCc1VVZ3hmWGdCdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971413),
('ncCQdDFeyMjfBWwIy68c0llyBdCoUBV0OhFSDBrc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWTV3SElVU3JpcnVneTlqdGN4alhFS2hGU0JtTVdyeWkwZDQ5SUZSNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974120),
('ndNcFSWpP3ERV5KVyKMeQCR6jOLVQOSdTRNcctaW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFZ1UGFGM0I5d09ncmF3RFZJZzVSRXRrelk3Y2FpdU9oRjBRZFpnMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970228),
('NDQtvpbrfcGnW8UjRgUJ53rNqZr4hC4brQkiyqz8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWFVyWmxidkZyU1dWS21yOUw0bFEyQ1UxaVBBUnN2MFpPTjhxMDRaYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971763),
('neZdh2IGJT5AcZiSX15HgUisvVP4Oo9XOhXK2ebN', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUdYRWY0UExUTjNncGhid2l5VkF2c1lHY0s3S1NSU3RoVjNLSDk5dSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972634),
('NFKo1UtXipXWaJw5rLRlUhFEMPuWOuZW95u2Nykx', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWGhITnJzMUhyUUpCRVoyelVXNXZUanlHdHUwSm0zRWNpSHBVdXRrRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N1cHBsaWVycy8yIjtzOjU6InJvdXRlIjtzOjE0OiJzdXBwbGllcnMuc2hvdyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974295),
('Ngr7S6c0eCHsD33zxP72o4C6hdYyYkwovJVpdQdZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRzdjTVd0M2Y4RUNLQnVyZXJIZE81SlpGUkRmWHVXbWU3UVQ0b1gycCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTAyOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL2FkbWluL2FwcG9pbnRtZW50cz9kYXRlX2Zyb209JmRhdGVfdG89JnBhZ2U9MSZwZXJfcGFnZT0xNSZzZWFyY2g9JnN0YXR1cz1hbGwiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972137),
('ngyr97hHTpTitpzqTh9Cdueb9Ls8QiTWXEocOkii', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidGtsNVhwR0ZYak5uNHVMazR4c21yTFVqbmlUaEtzYWFYR2NESWVqZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969807),
('nk4t1DgRTyAG6w2vFSsVSMUkqenkZ9kajZvd3HqJ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRVpvMTlxbzllZ2RhNDJHcG9VWDBlSFdkSWZGSkQ3UHkydWdoVjdOayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZHNzL3JlY29tbWVuZGF0aW9ucz9saW1pdD04JnR5cGU9YWxsIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973167),
('nkxEri7SqvSpzQIXDPQPya1PtJ4fBL4OcGe1lZkY', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ3hOYlgwM0VKVWhzam1oWlFqRmI4N2Y0MDZ2cTluaUlxdEQxVTZkbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvMyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971422),
('Nn0TgE0gv0LAJaZ4bHY68sSwEGNHKd8wsO07X6QC', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmpaZXlVa0hZaDBxUnJvNkh1QmJFREM0M2xRMmxuMFNRQ3RlVlB5OSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972663),
('No3SOwdVSPaMIHBaZzBecm5rc4VudDgbgSNKuJ2h', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQW0wZ01UbzR5QVJPWWc1OHZBU1VmTzI2OHBQY0syWlhxdlFPMjZXayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973293),
('NpohMzyeycdKm59MiQrryZi0wrbdXDfIkZBCcwha', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZFZJREhrdFRnR2FNR0JpbUpTUm8xSkRQUUhsSXlGWVFxZlBmdlBPeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973941),
('NsGAs7y8req5czUxUIUJPDImMxHGFSxJnRQ41a6Q', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWXVQNnBrcFc4YU51aXR3YmhJbll6QzBLWmVGbzl1VThqbGJrUE94bSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969027),
('NSpDq1n6QhcOsogddxPk0EyYCWZZX2VXjDuQ560p', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicWlXTGhkbnhVS21Dd3JDV3NzcTBBelV3Qm0yTWUzMnJUYVlVUTFiWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968728),
('nsZezCdpr7mSnYVQJTphjNJ7M6vN5CHuhbHSROmO', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjFqdTBiSElSY2F0N3EwWFM2Nmo0ajJwaHNaUUlYaXBCYWw4Z2lNUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968481),
('nUZLsMngwORwWLuL2rjpohWgsa5AHO4sSHjgSsN6', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidnhJU0pBbmRQM2JCbWlmTGN1eUptQzA4NWZScTRCeWNGU2dHSWtMbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972754),
('O14zCeM28Hee2yXYpK50ZdOfcVZQL5wqN8yOkV2h', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQU9SQXRGbVJTenlJNlI5MXdaR3JIak52QWxPb2lnWWE4SFg5a1dKQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969688),
('o6N8fFf1SEGn1n3VR3UtwLAYeYMoOgkRUpt0HHF0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTnRWN05GdDdEVDlZcDNidFFpMUM4UTRrSzhYSko1dld3ZXRpZDBmciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971427),
('O7kYetB6KmCC1FPnInUj040uVtiZD03YfzwO8JCz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3dBNDcwUHNhdmNTY0E1aElwbFRKVGxLZGZQNVU5S1kyUVlyb0F1TyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972963),
('oaDCJa2sMegx3OftoFXsZgUBDnGtG04MuWzDxJmi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRFROekZ3cEphbW5BSG5ZbDdFYjhPZmlocmQ4VGpnU25qRENrbE54MyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973761),
('oALgZYBBeuhR5jN8YE8ARhxl024jNJx9cvArgqy4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY1Z0anM1SWdKZ2RYbE43SURtc0F3cm9yRHFYNVpDM1pWaTF1R21oNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972031),
('ObMuHjQi7lu19V0sWKwRfX8xqpIVMnh5MWSZSmkW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3FCWHdOV2xKNkJhbExvc3A5ZDVORGxmN2dGenVLVmdoMEg4bEZnOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973610),
('ocuHOMAihIvbvMNqGYLC7y6QLEOACDAZplT8jcH9', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFJFUXpiT0UxdGFUck51QW92ZnhSOFN0a0tXeWVNQ0lRTDg1QjJ2dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTEyJnNvcnRfYnk9Y3JlYXRlZF9hdCZzb3J0X29yZGVyPWRlc2MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973340),
('oddeUNIv37DhhUyJ9EgfIm5cgrhYYrtIL3r13lFj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzhkTGY1RkxhRlQ5YWhKcWJqUTlVZUI0azZjM3pxb25oVGlXaDVodSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvaHIvYXR0ZW5kYW5jZS9teS1zdGF0dXMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972127),
('oE33hbkzcEDdpXiUVObAu7VqEvDAK1ThNjwOCfeS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYzUzUVVJTW9FNUFxd25HZzFFZllBR3VKaFBOV01TUVZQaktJZGNQayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972122),
('OEIArb2z8KfDY7OWg7ihBj4MtbWliIETi3H0bxd7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZW1rMXJYZGlWQXN3Vm1GN2NWd2c0bzFDeTlNdTlDS1BKNUFaYkNuRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3B1cmNoYXNlLW9yZGVycz9wZXJfcGFnZT0yMCZzdXBwbGllcl9pZD0yIjtzOjU6InJvdXRlIjtzOjIxOiJwdXJjaGFzZS1vcmRlcnMuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788974295),
('OgjtmjrjMsTR9TUHs8Dj5A3PyCQmELz9Sp4ThtNx', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibVZ4dkx2d25jaDlwS3lpWVNMcUtzcHVhMm82NGxpVU0yaWtZNzRKUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvNC9zY2hlZHVsZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971607),
('oKzSY5Bj1iDwkTTMutnTe2PLG9Sws1gDnRj483El', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYXJWZ1VSQjJpZXJyZjZqUkNMRmpmZUhaYms4Qzd2WEFtTVlwVXo1TCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967852),
('ONE4r7iEEhzdQZwFleoNq8hHNtkCCkbSxvPsaZy0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVmVOYVZXczU4amxsSjRTVEF1aWtMTzFIRDFBajdUUWJUVko3a1M3NSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968182),
('oNNsj9igDkYS0Fny03CdPosiBSrafJMlIpzQfH8O', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicVpkdFNnQk5lczhmMTJqRWpoeXBLMVhKTlppU1dwcXR6dUJUVnVIWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA4OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PVN1bnNjcmVlbnMmcGFnZT0xJnBlcl9wYWdlPTEyJnNvcnRfYnk9Y3JlYXRlZF9hdCZzb3J0X29yZGVyPWRlc2MiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973337),
('oOOZOx7ij4YtsXME3PNpgBltRCtPUSxtlNDGnLyT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUMwMjNpd0djZkl0NGN2VDBOU3N6d1ZBZFdaRnZwTmtDRHFqYjB5ZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcmVmZXJyYWxzL2F2YWlsYWJsZS1kZXJtYXRvbG9naXN0cyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972133),
('oPqmLTjbbj9kJlEJANUJZ0UfEE1syHjbLLtU8tXd', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHJrV1NBZm9MSUpnN1locjd5WFpoYzJIMk9Na3NoWEVQN3EwMVh1ZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970701),
('oqJS18eAnihaaeGBJ9NwwS84TEbAI03qah9hVkl7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUp5S0MzRlNRbXQ4aEJETTRHOWlRcVEyZlNtSUlMeE9WMjFVTFBYayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973701),
('OqkwNEXbW7Cc11FQFXNErjwSTIECsrkvLPcscpW9', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTkdybWJpT1dDamhFU0pQMDRySUNxWmtrbG93bTZBbzNqalZVbjhMQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972981),
('os0obkItxF5RcGHlcsjv16syt7foWB48McwiXPWT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYUgzZ0J0WnR5R09pdmZTcVdkUEdOSk9QYmNNdE1Db2dwRVhsdUF1TSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970761),
('os5PUzBUwOA2UpekEKK8nzGduJONOZw1tG0GOhZ2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNjNXR3NsNkNyblZVeFJnS2VYVFN3ZXlvVDdiWk1TNVE0QXRTcmFBdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967594),
('OX9Vom1y7Z6slWJZ9KudBaQXL3jWhVbnE87jHFzt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3J0OVRlZzVjWWNwTFdRM1BZUjVMZTB0WGpNdHpzbW5XcURKWkZXQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971741),
('OxbAr8nz2LVGnx8B3WeDpyiELlwIWIbhwIbrMZwA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMjhhN2tSN293QzgzRlY5UjB2ODkwaFZSMzFqR3dQWHNKaDBiUTBLbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974300),
('OyJhwoiSx8R9DbLWZcZSmzAwyTumdMTOzw8sX4n7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia0NyTlZGdWhYMjhPUXNLQ3Q2MTQzdUpUWUk4cjlHVVVCd29QajFUUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972026),
('P0UaGRMotmgsytmAQMPlrwJlCaPbIu25mwZC5fNi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUnNPY3lIaG84dEhZTEtQbzJIc01GYlFPSktGZTloYTZkb01ZejBqZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972305),
('P3c7JGFms0C1aEhohnEcnTnNG9p441n4AgWG6DE2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYXo5cnpaVWtKSEEyQ2dBREl6M2xpUnpxNFdpdWJ0MmIxaDNSdkFXaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970107),
('p79WhWEROwSL08GD04YZVsVO1tNTE2iPc34bnQMG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY1hnanJ2Ym55NlBPWUp2YUdSYVFaVkZqbXhTRjYwZE1ON2h4Z3REbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970791),
('p85iIideiZg95IxxTpGpmyJ2sh3Apo5hOVEuENLb', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2cxYUhYTHZUeG91amE5NnlpZ1NzSVZrcW5tTjJROHdEcHpxeUY1NiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972635),
('PAbdrcQHWOuoHbowEiqHGb56ce8oV1AFPFf4ukZc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQTBZejZqY1hGejdmZVI4RW5wRGFvWVRVNjE1czNjNUlsS21ja05CciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973760),
('PcSDvTdmvIXofvVa3fgIUBU46o1WnRK3zERu8b44', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQUZZVVFPTEU1TkQyOHN1ZlZLTWtRb1hRY3VIR0RpNmpIWk0xNDVPayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971553),
('peF1h8UpMcR4W7xrV7y5OclLTxD9TjrpxhTMBTot', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ2JsRXlTbXpzQVBmVlVZZEVVRXc4dDM0dDB2alkzSnJhYXVaZGpITyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvMi9zY2hlZHVsZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967740),
('PfNbih8SqYwiwQqEUpQJYut0Yc4BQrMTlVUW7sTj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlRhWlZEWnVleWk2bldidnp5RmF6eFpaMjc1eDU4M0d2azhPRUMzRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967581),
('PgB2qQ8CrAIv8e2jh9LHtZOzj6r0p299i82yl27a', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiRk1ySFpCZndJSVBQaW5wUXBsSDNmaW9hTjZDb2cycDZMa2ZCWldsaSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788974266),
('Phooz9PDjwDGCCxwpJJ1iL6I6G6iI72Ieo0UUWT7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWZUWDNrajNEcXV2Q2tRbUQyaU85Qmt0RUlBV1lLeEhGUTNIQUU5dyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788968348),
('pmGNY6PxdsmrP4GMcgwOIHSp1LkwldGR0dUK6lDh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZGhqaVM2MU9PakpsSlpZYVZGYmtrTEJOR28wU2twTWJLaFlkQWlaZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYW5hbHl0aWNzL2NvbnN1bHRhdGlvbnMvZGlzdHJpYnV0aW9uIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973498),
('pNLQAUJjOozMQCYJNm52oKSw9FecHMvgFQZSRvbp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU1RiMGFybTF3QlRXNUQyNmlXSGpqdTBBRkM2Z09wT1VoaHZKcjRHbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970588),
('PNnWDHsF837eRovZAQ1kb8VVkl86TGsa14ljZRFU', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNzJSVTVRV3hBajY3eWtUbUVMV0FLTEdIbVRxbkJRRVpQa1BwTmswQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972963),
('Ppx7YtDMHJMClUMhgXOcGNiBI1JfUYrsV49boHm0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiajZWSnFMS3hqTmM5bmNRcGRFU0R3VEJ2N0RhakdnRm92eXRMcnV0NCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967822),
('pRfcWEPA0ZydieJHpO0kN1pbgQULstCMnAQuum58', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTFFoSXJhZmFwbGNXMDJ2cHV2MElsR2gzWnNqTzJUYWQ5Q05JVnRPWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvNC9zY2hlZHVsZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971586),
('pTEyuiIrKegWtv68nSn5YKwjNtEBOMfa7jyjhvze', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQUxMNmptUGJBMzNwaFZNOWIwVkpkNkQ4cDUwVHpsT2tsS2hmUjZ4MiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972351),
('pTfgh0raaGH9YVQ3xnWo4OXjRMOLIKEBMLzQOHQt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibU0ybGNUUE5XSzhZaUU5OWR2Ym9OWVdBVVJpU2FoOGREWjhYNHBMZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N1cHBsaWVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MTU6InN1cHBsaWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973727),
('PutBlrHlLXZ50LfwSBITNOapv1ugUn5aNgj4ivNg', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRW9iU3h2aUtiY0c3WXdncllKcjBhY0FlcE1pMXFrRmdpa0Y1aTJ5RCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9wcm9maWxlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972884),
('pvT6F89nkqcs5BimEieEtPEPUjHzk2K71A5rtQLo', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiUmo5c3lFNnlMUjBvY3kyT3JzUzRPaXpWVlRFVmRub2JhUElqQ1o3aiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972531),
('PwBeSuMIi6562yEKpM6BCFb2Z0JAI32zavWS5edf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRzVRbmZQVk93Y3BuV0xQUWZGM3pYUmxqM3N5WXJtTWppaGdCM0tWRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3B1cmNoYXNlLW9yZGVycz9wZXJfcGFnZT0yMCZzdXBwbGllcl9pZD0yIjtzOjU6InJvdXRlIjtzOjIxOiJwdXJjaGFzZS1vcmRlcnMuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788974287),
('pYFInMpIyzC9IMutnx2kTeoZIY4EIU4HuzJJbJZ0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS3NOUXprU0NRZFBGWDVzemFZNmxNR1hMUGVYc29peVN1TTZEdFUyYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974203),
('Pyo1MJog8zzfRFGMOfb1eTHthgPhdHJBxuYZRMwI', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU2VUQ0hCdXdvcUdQSFZDODVmRFR4N1pzbTBJcTNmTnJodUp0T2M0byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968361),
('pzZhMnlvErGhQ6c6Cq2cOjEYBtwWt0lIMNxdApou', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjZoZzBvQzBUaDJpNXMwY3ZtaVhrYVAwdHIwWE1aclJMb295T3JRaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972903),
('q40TrHJKqxEKuwVsHGCUllvh5ub9DaS9U9blqt96', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQUxvUHhQcWZNVnVOem9aN2duZFBwVXZWT01VVjlJVWRYZUkwQkY5MCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973790),
('q6Jir0n0CHGI8RWAnElVtID5hI7OCvfADBy1Hj11', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGFFOVlFS2hnbUVwWURScEphVkY0UEYzb1RMOENFcmk2OHcxbWxKVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970647),
('qBLh2szM3nnYsyq0p29YPXReeQwQ2bwUPMNyzfhQ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRmtPRlJ3OEc3U2tjeGNiSERJVDhlT2dVdFlqSEtCZWhtQUU0N1VGQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972693),
('QcdFh7kYhz0vZ99BYShbeVhoncZq7RHAhHSJLaKu', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRUVNT3prSkNWZjBXSTBwNTBiY2I0NTlkTGVnczlMdTlPaGxXa0pTQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973204),
('QCwL3LfNcGpEK7oJgimd214aNFDYfb8R7L3TT5BK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS09Wb1ROVElFVktPcEx5WjA1dUJ6dnVIQ1Z6ZUg4RkdaOXlQdlhBMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971343),
('qFeqTHvLIv1P99tyYkJNQr32bTnOQvYVwgYcuJJC', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmhzNGx1aGdOTWR1ZzRPeDdwR2p4VkV4bHY2ak1GZ1NVY3VUdUp5RyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972306),
('QFtAmxTOxg9zO3ktiyCVwl6ijSFLIsiPYn5d0v9G', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRmJTMHJyM2xXQ2RPMVhTMW5CenN3U0drVGNqaFhmQnhnYkVlQ1hvdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968331),
('QGYU2q1ZAFDdJ1FtuNEOZFoGjRNREBkfgrzp4T1j', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFBaQWpjM0x4RDhOeGdXMXZDUXp0NkNWV2pQWFpYRHJTZ0dKQlFhYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971853),
('qIZPPnPQR8MjDSs606wB0Eed0f9xbnWV6rb6CWxi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVk0xMFRmOGtWU3p1NW44Q3g4cHh4N1lHTGRxY0NMcmlIVlh2U2tmNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971973),
('qLAjdKAg0Kz9T1hiYvfoZVoTxic7Za5Iq1CG31Cj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2NtZWxLOHN3WHBOOWZsTHNVODhVUTZ0ZXhIRGZBMFNpNjc5TUVxZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969687),
('qLTZEqR5t80x4WZXtkyn4Q4W0nNVNKizIeoXAE2E', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoielVHSlRKWU0zRlBOVW5KTUNiZnNCVFc4S1dvS0hyS0FvQzQ0cmVPWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971853);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('qmbmygNAjnbPSDK7h1Fzh4kcw0x43jkCP3QSXNAb', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3ZnZkRBdWtFcjF0a1gzYk03S0pGOUd4dHg0dG90YlRCQm9qSFdJMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970407),
('QRHJHJxs81Am267ROf5rzAMBBNfqo1iFWzwpxf5O', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicUdtQzVtZURzTFRTeEplUU9zYTVPS0h0cXM5MnlwbEQxYmZkZFFJNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973234),
('qx9yhWNivIYHHOxpXGdKNEpqgTehNhLu5hesKROn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWDlZUmVxV1JvQ0pVWGt2OGhHTm1zTkw0ajBUZ1dhbWVwWEZ5eTF0aCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968541),
('QypxLmzKBLAcMy8lSMkrokPGcbPvbML7BrTVJ2hP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVU5HUXdtQVdFWE5XN1VHSnY2R1VXbTV1NkxIVnRJOVpjVXY4MVlLWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968572),
('QYSXiFmNlNXxNCXKlO0aBJCl8FgHFcOPsjjJz1D8', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUVlamZQUUxCNmhVYzdwZlhmeEsya0pqSnMwR0hRR3VPSDFVNVpzbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA3OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PUNsZWFuc2VycyZwYWdlPTEmcGVyX3BhZ2U9MTImc29ydF9ieT1jcmVhdGVkX2F0JnNvcnRfb3JkZXI9ZGVzYyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973323),
('qzjCzXccPBeThqFhCqtceHD1exnOUmpCxecj5CZy', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOXN0NERFRm5iMFB6SUpxbFpHRENxWUN0V0s0V29YVFBhWEloSEdiMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969207),
('qzv39aaCoU2Za26dtbUDkm6YH4ZNAcHzDLTnFp7H', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibEExZHc5TzVaYU1rOXduOWN1dUJSVmFKSFF6dHY4dUx6MUJZa21HbSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973040),
('R5N89QXlVsSDso8nX8vkrX7AC5ukEIKZCePGmXcT', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoid2o5TW8wV3ZoczVaWlo2NENtRzUxeEpzUzRNWVJjd3pzbmYwN1Y3QSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973489),
('r6N95sdKRy3qWUlM4JwsH6OfmJ6Oo7H9K1qSXl1g', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVTAxaUN2YXh2QnlwRkJtSVpsdmRIWXdES0l2REwwNUhUTW5RRERaOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973083),
('R6opLKbnbwUBeoTaOh2AaIOViYoX79TO44lciuHX', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidFZaQWxqdkVnNU5mdEl4SGVZbWJ4c0JKZ3VkWnZpVG1FeVhzQXlxVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9wcm9maWxlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973432),
('R7wzkQm5dS8u81Mh36lQ3d8NxRHeGn69fNkUMCTZ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicDNyY1d3NzhKRTVEOXd0R2tvS1hUb0JZWWVUOGJoYko4WGtaZ1FDNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967641),
('R9WtE3Lww91ZJnKBJaKorYRVE7WnY9qmmSXlxlp0', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVzNSN3E0dDlnem9wcDg1SnViZURjRjZrbm11bWp1V1BQMlY1Y2N4WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973346),
('Rc3sLb0lU6BTAPSTZ2KchDdyjOnScSCRtej5o7Zo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlpyc25qMUpzUG1YenBmV0pTWE9ENU14eHZobTJ0Njc4UkNBZkNWZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972183),
('rDq3zatohusDoB2EG5gcgk0y6IrEsJLNWDD7IJHM', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWGxrZ3RuM0NSVlc3MU5nMk16NTZ3UmFrMjVlRDdFdHY1V1Z1Y2NkWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973383),
('RG6TvlJ1BuMkLeWvw6fhxZYiEQIk9Q3GVys2UxSg', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYVdTMGV1aDRBbWdpZnBTdFlBTXlGSXYyMXhTbVBaRk93N2RBbGY3VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9wcm9maWxlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972983),
('RIvYF3uf63L1UMkzYKmUQxJsoNMdmfnZ3Kls90Ty', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUhXVzg1Q1VMTVJSWjZCSmN0dGdFVkFzYm1MNlVjYm5PZ3ZhV2RKWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972993),
('rlZmbi2GIvwr5pwwcD8OWPSXSEda3F9NkFnvlOZ0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicDhpZ2JyY29lWXExY1cyWEljdm13bFZyRnNoYXhjYjRWbFVhaUoxMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972580),
('rPRy3Z4HSXlJ5W0szppNbYK8TIpwtV0cKdeeFOXP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiNGVUYnRTYWFyQ0pNckd4N3ZKa3NrVVk2TjZnWkkyMDVic0FwalJzNiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967619),
('rqAZ5VqDerEodd96CV4a0Et4Wj4SJRoHCwOLDuMR', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclpkWFdrNWVYdlV0ZDdEQkVJTzJjMXFnanlQM3phWlBRUWN5WThBZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968068),
('Rs60mWQYRzQhyYRKTrZAi1tckEwjvMxNzxl8PBPc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQXZ5dkw2V3VBeWxVV1V6T1BVRTBnSnh5VWdXaE9oU1hDRG1KQ2Q3eSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970701),
('rsiIWxmotHrb56IDZ1CIc1mK0IT9S3VqtDkRFSR9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNFVTUWFhMXRuMjlsUUhlbU9KN1VlNzZoYmpTb01WWnlZSG9aQVRGSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967947),
('rVYpMO2W2BrilQVyhfLccCMobcFWpWwSuAK7VQyk', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0xveUV2aEdvRnZJY0RVek9GeUpGU2UxM1A2RjJEaUVONDByeUJaWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973670),
('RW7i1jT6ANwSRydY7kpiKSWhSI7JLI19vGHtN18q', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia291a3d3V3ZpTk9RMTYxSTVBTWpMc2d6Wk9HOTR3S2pESG42VlV4eiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788970751),
('rwTpSvmcyO1qEenF9bdAl9H4tCFK8f3QTCY8VwUj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid1lUMWN4VFJjWU10MGZETVR6UUhkVG1VNXVJMTY3RWlQSUFnRHhtSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGVyX3BhZ2U9MjAwIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973709),
('rxaj3cFJC9plmyRUdzZdMTz4jRrmUt3oon437kaf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibWdJbHRvVW9kTHNaamVvSVBoT2NXRXE2QzFOU1RBMGNrbGlHc2RhZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967851),
('rxti1fZ6tP1DfO63WrwfzjWzwHGgcQMyAYEMjldF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRGlFb2hsajFhM3BWelZ1VWxoM0lpcVZpVW5FcVZ2MDJnVDBJc3FmQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972003),
('s1VotXf9dvIVSbllCvlCjuB3nU4g7JdhwXBQtWSt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicnFwc0U5dE9mWUZ2NWZPbFVPa2VJYVpuVGhrYWZRcnc2MWhwVGlqVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971356),
('S54mLIU7cTsjMIBHDeG3uNhjofNa01QFJUwvKUAT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGt3ZHN5dUpZM2VVWVRxOG9jMU9MZXg2M3RkbDVyVU5RN1RsOXNvRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968331),
('s9dmAyma8x8PP7DAUbzAZBkuCU34UBQJm9tu5H7g', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUpTZTJ5RDlIQzFVUmV3RGtnamtrS3J3b3h0RlFNbjVSeDV4ODdFeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970528),
('S9fg8mKXmqZE0MrdRHUUMrNLfJ94Y0JVWeiCtotu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiTTQxdEl3WncxWXdFUlRzdEY1RzNZYWlkR3FBWkEwQzVVcWJicEhWYyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972628),
('Sb3qkYP791i9nm7iaNrt8Qy9oNgbin8xMf7HTcYL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiazQ3N1FLOXRERGRLcjFrYk1SZ3JzODFwS3F6dEUzWmFOV3JOM1VQTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYW5hbHl0aWNzL3JldmVudWUvdHJlbmRzP2RheXM9MzAiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973498),
('SbPGIwJhARheM1R3SnxVbbPhQXqHtEWyebcrREWO', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicE9zbW55NUNWNnliR3BZdElGd3pBdUJzMzFyWWd0RFNvT3puTkFqMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971373),
('sDgw0oWPg7cP9xj3oq07Iv6Jlx6tOaQ6bxRKQDlu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVHFjSUo3VW1DbGRJdXRBVEprQ0VVTlZzUjBJRUtsM0dIQUZXcnVKcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970792),
('sefp4tu7pn7Aat7NngJz0p6FxQW5wVDR06XYeieo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibVd1Z291UHJPaXhwVVBENk1wVlpNQXFDbmVPRExMaXhrdXZzUTZKQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972581),
('Sfa1b7rtqmEuJyblFbuHSzm5p3SHAs5oq9Votyey', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNDNickVPUWFtZ2l2bW5CUFh1TFJFbXc1T0xFd3FqdWJCODZ5WUxSNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967671),
('SNnDuRoOwL7dx7IGEuGDgWRwcrdzvgfDdHX9gbN5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOHZHSDUxWk8wZHNMT0Vta3RaYnY3Q285S0xSTkxDQXpuSVZBVXh6RSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967701),
('sP8edJ42vHdeVoRrptSrQUKPit0cMDhXV9ObQOUj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVWRGQ2Q0UDJVY0c0aGhUcmtNZmowbWlFeVpMZ2pXYVNxcWRXZjVpQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970108),
('ssCh4P0oKpTmmHnsp6axWsccnOZfirKIwAqy0cvv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiSWFiMXBUUHNKUEJSbEk1WTRiQlBVbjBqMTFrUmNIS3FpV0NHY3VtRSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972404),
('SueEBwWEEUOowPshD2juSWO0xFN63M78VbynS2j9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUdJQW1CUkFOWnJEUmd6RmZkNHdqS1lYYkNUZFltM1NJQzlwSDRQYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967731),
('SUx2PWEIN9Uhsh0udGwvOpOGGVNzzzxDyGBbnAom', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieFpMYXlnWkZvR3Frbk44ZGtOWVlCREprc1RZaVF1dGdOU1RHT05vOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974330),
('SvSny3jr6tqbrYfqYPVHBFjfxy8FgZ75hJBz80iw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoielBMNklzZ1pGU3p5cWlVQlNlaGswY2RJZWFMUHJoMlpJcWF3Y2dVUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967569),
('sxUUjtv2OwcMzBCht6TrcuaI0jo8OwZ2GnJYdUuk', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoianY0QTFWYXVsUXZkTkJGZXQwY3pmdVhvN2U3M3ZWV2t6MzFkdFZUciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969868),
('sYIfSiBNAPCS7rPnc9f3DGE4cdWzj2xsa64Q4PUO', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM2N4NjBzVjFITEdsbWxvRjQ5Wll4MjZySGU3V0l3MFQxZ1VOaHRpRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973383),
('szQl8nfM0r9HZ3rivwUnuOy7s4DyKyQd2hU96vu8', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic2RucTkxRUFjUXpjV2FYUHdYRFBXZlJubUJtY2tIN0VGUUZ1R3pYQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972981),
('SZRViDJCyFkKf6hw28kNgTHewIDrjGgCe2UaaNhf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2NlN0h5eUlDd3NkWHZyYmhSamJwbkIwR0pUUVFIYWJNYU0ydkVKRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvMyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971264),
('t2KPfrhUJAutgjy2xjI7uANUQPZj1etUcEII0PXW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidzc2ZHZZUVpvb1hLTGpkbmhiZGFEVEVVV25PMUJ3QXpEdGpOZlg2WSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972034),
('T9fKLqao1C9DfLJPMDEYOcytVXVMAJLcHDWhoYMv', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieUFKSTVBbmVDTzF1dXhqZTl4Tjd0QmM1V2RSVzlUeTRFTmJvT01iViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968242),
('tBSzhMhAJS2Ie812319vAWeSX5Wi40OOkyELq86v', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVU8wU1RIVVFTRWRqMXpuQ0x4blZzUmdqbDYyaGR2Mnl6VFFxRGlrRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTA0OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL3Byb2R1Y3RzP2NhdGVnb3J5PVRvbmVycyZwYWdlPTEmcGVyX3BhZ2U9MTImc29ydF9ieT1jcmVhdGVkX2F0JnNvcnRfb3JkZXI9ZGVzYyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973334),
('TgrXjtdrNqrSD5YujSaGxEY9EJfk9dZtmvS5q8fS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOFZqZnRwbGlpSlZFYXhBUDZIZUg3ckZpalhZRDRKcXV5WjVsb0VTaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYW5hbHl0aWNzL3N1bW1hcnk/ZGF5cz0zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972025),
('tgYMUo7DEuEHzu3y1T7eJsWQlB2NR60Ztc1dCdnL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibDlNQzUxRHdtQXV6SkV2VnB1RFJJVURxQ082WTFiTU9NY1BRakFudCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971956),
('TIuTggFddLmq0LCjn8vUjUAJnbkyCtyFzsZbNcLM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNHhyMjRPU3YzUFZheXNiRTQzZFJNcUZPTGUxalcxR1VpNXN0cmZYSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N1cHBsaWVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MTU6InN1cHBsaWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974021),
('TMZM5ZeVztSFRSo0VJPilLSzVCRyKeewDChYTEF7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR1lVcGp1eWhVRUp3b1ZzNmQ3czBoOTcwaWgwY2U3NTJ1WGtDenMwZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967888),
('TN4uue4WcTHncYAMHD7o6jjq7XY6tG5Z91mrCDoT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRmt5aVYyNFFxM051eTZ0N0pJUVNpSGVwVWxvYzcyWjZ4ZjJUTjV2UyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967401),
('Tn8UuPJK70dU3z4eAk0lNu4Bcm3X8jM1hF28CPG2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1ltUk40ZmFUQmhzc0lnak9EVWd5a3ZWeXhjeGVaMW9VREhqaVVrQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967432),
('TNji0RrLYRivJV7cTsiLdwXmC8yHTvwsI442Hfy3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidnhTMWt0a2U1RVp3ODZlSGlMcWZWaGpEMDRZVk9xVWxWOUNRdUxhNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973053),
('tnyuBr9pYcZVgGTmcKTzK6aN3rhAGmv3pYdbN6mq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWtDb0dSQXVYa3VUTjJzdGZCNWZwSDdvNnNJeVhSblNRRFJ0VFFyMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968451),
('tUCchvpb7jWfnOaU2TPcjXVQCtSlj944UrMoRQ3f', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVJmcUJGbXVVckJtYXJZZGpmNDlwNm1pS0xGaWJqYkhxNnNIVUVOdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969747),
('TvqWyHebX2qWvkwEDcOXP7YwZPNna8QIGMi8VIMK', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3AzbU9zS05lMGVsdmt3VmxSdDFaU2Rvb2hzRFlpWlVlVGI0MHNhNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973443),
('tx68UQYsjlbaNkVHghVsnSqAUbs0KuuxNhqKYhLL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiajUzMGx0VmpEYWJQM0VDM3N5M1Iyd25xbFJGeTE5R3haOFhiT2pKSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974203),
('TziuDzYExtHEmn0etd16kNUS5toVEj8KflcUAJG0', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiSlZOcmZYekhZYnhYUENnTmdHVzhuNW1tV2I2eFV0SWhmMlA2VVNsSiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788974021),
('u1mKjruh17WbAHEO7HeF13ITOrQa2cC8KYVXZL9D', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidVBtclBjVW1TNWc2Rm5VbW54aTdzVDQ5V1E3MnlQMGpqeFl3RzlrTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968067),
('u3g6VyzkMppKVE4dt8vpxVXdoJdevSRzUSpDRjxe', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUluYTNVVzA4SVVIczg5UzRLT1JhUDI3UndDSDVnVXk3SFFrd0pwdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972033),
('u6k3W5RRpqmZhXHuv15IyklUi1IBWTxRTLFgxNF3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZEI1aGtSUllCY2ozWjZDalZHZTZiSGt2cG9sVXZuRG5LdWQ0U05LeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972664),
('U7cWeUrIbxVQNB3SYJkjYDLx8GSkQi9YHkrumUTp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmhyeHN0R2N0Q2RucEttWXp4NnIwYXR0bm11RzZTR1NRQjR4cFNUZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967431),
('U9KwlRQvlLCWrV4CoABwNBKAGyGIpkDZsSZzxBe5', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmNBcHZHSE1kRlRPNVcyZjVUSncyNmY5QWk5SWdUdHVPTGNXVjJCeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973017),
('uAZtflcQFK4jzXthyPrFDqNYdr1N2xeKvwaTDDBS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ0NpZkFVTXd2MHNBV1hPWktad2NwNkR3MUpXWkNpS3NZTzl3VjRuRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYWRtaW4vb3JkZXJzP3BhZ2U9MSZwZXJfcGFnZT0xNSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972348),
('UbJne4klBINVPtQyThxkMCfnuMzuG4l5fna7dras', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUDBZMXRTSFNQSVNWQlNzcFZlY25XMFBSaFZZdzAxQktDbEh0M0dpOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967551),
('UDeXMyoh6M9kE5H1Yjxah67EEbC8LQcgR3iEv6RA', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieFl4QXNrY3IxZzVEaXo4SkxJYnkzWDJnNzFtVjFiM2JVc3NGc2swSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971262),
('ueCws3T1QzMGN2kXgVePejekJAA3lfCw2qFz8Xfm', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2htd2tLcUZEVTJaYTBFYWI3TGg2R2VqdlVaRHduUnZBeWtCYjh2dyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3JlcG9ydHMvbG93LXN0b2NrLXN1bW1hcnkiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973711),
('uEQ7fMXWTvRMIPEQdA1YeC4BERXijkfnqi6RMOAw', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU2lETGgyTHlGMGY3NEkwQ0phd0x6S1VFOHo4WFpCVFBVcTRFMjg4MyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969508),
('uetiu6qNxgMUEvw0Lz0M9lp9kTVXrODa7DIwqkfW', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUExHa3B6ODRqOWZZOUY4N3lkSTFIb0RBN2pKaGpUM2k2VDRvazVEUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970851),
('UflkekXpPMaZkBSqzS9DxnbwDOSlNgblkQYZKoZB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGxKcUhDQTk5RU03TVExZ0VqZHFWS0R3T3VidUQ2MDNFZ2NYRDRpdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971606),
('uG6CVmK3pgRqswz24stsj9WXSLpKvrb8eWKZzoYY', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0FSOUdmdllKR0s1WjdDbXpFRGZtNXRvR2FXcGVjSVhVVXR5MlhjNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967731),
('UHb2XDZ0LuyLkLMMUdkrAIZQUNLE3FKLWSSGY3oj', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2VqNUoyS3o5c2N1empMOExQT2RMT1BuWXF0YWNGb1NXQTBxTnVQeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970821),
('Uhv19rrzn0b5xUl0JfWc32H0mCvYaeVDTmqxGFm7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZlVlMFBqbmFRdHBIYXhSRUJsS25XUjd6bWFoVm5nQUdWZlptU3VDOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969448),
('ulpJuhfDIkfFzvwZccNxubfmjC5XIRyhshaQ127i', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWtrYUlkclVOWVk4MUxnaWlzV2EzVEprU2xiYVdOYkFDNmZ6YjQ1dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968127),
('uLum67HARX2WjS0qxkOpA7pBuaAhoBpAxiz6foBD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOTZ5Sk1XdkNsd3dFYlVUSlZZYXE5dnV3eTVQTXBMdjRFU21GS1IyNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970288),
('UnskWnQ6dSxAExSmKCAXfsWF06Vfh5rMTa8JCwtD', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiQ09EZmJOanFaNmpOclNYM2RQSTdjN2ZBYk9sNXNrVGxncU53U29uWSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967559),
('UnusGagfpJHzgW8NbpSJIJGARhhUgxSpuB081LJc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiSG9Jb1diRHdGSlJIMURiWXZBSE5RT2liYk56WXdVeU9uSWtpcHdVNyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971290),
('uOMdciWm4NVNOFa9YvAZtmuHjzpvodMN6WRraW04', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNTdMMmtpUnhONlVndVBLZGZ3OHhIZjNXMjcxSkdsRFg1bkpIdk5mciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971690),
('UTXAZtKJVccvB8wGV6zW5Bo9RaehrB1k2ZDZqY20', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWVmWEludjZTdU84ZEZYZm1NNWszMFVwcEh2emo0ZkJnbTVMczB5byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970671),
('uZ6wcOktnXgZnMFpt9K5DEiWaACCUeOaA78GzirJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRGNsT1RKMG1nVHRYdGxXMHVWa3AxWmtTenMyb21SU25IQm1oQVVEYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969988),
('V2E2jniAgJBODOS3fMgU1wXzA7wpYvAOY9jQHC8C', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVEJjdEFSaDBBSk9GUllVUnlEQU11b3VHWHJLd09kVFhBU1YyOWdBRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970731),
('V2o7uDYmN1u9P3h9GLTkyFR39HqHIVp7X8y3YLF4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOHVzOEZaNWJKZG1mWkp2UmdST3RNZG51aWE0RENHRE5DUzJ4aEFUNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967402),
('V4bpUVkZBMaeeCcvt5qL6BumEKEolQz0Kp2Wisap', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWljWW5neHBIM2pRVmxKaDVZeVVJNEpDZXpuYUdNUXFEczRXczhvYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788967623),
('v5BxxgbX3CqX0TRTZmq4Muf2Y0cabBBFwM0ebEsl', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3owMXVpZHZOcFpxTEF2bEVlVERVTGFMSVNsaUtyeVp6djNyd1U1SCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974210),
('V7aYaXB9rKfr19ly7tLyk2c1thMxXQT8auvJ3F2s', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2piSlZCbVNsbm5Uak14NDg5djlsSFpGTWdDZmNPS0ZPcXAzWmlTMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2xpbmljcy9hY3RpdmUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973364),
('v8qpEOzLHIbueocxDThVWTq5kzeT0jEFwWe8CZEn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1NVMHhTMmhJYVhtTmhNMlhZekpTNndFSDZGOWFaVkRPM1BWUVRveSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969268),
('VaJpbG5fIEWdnXGZWv9coCJ9VNjVl6n6dHHNgy01', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFJVb0w5MjAxNFFyenQ3Rlg3WG5ubmlFV0p4TWp1bWFzS0lsbkJDVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968908),
('VG57HNKw0hJUr065qZCxwcTSmT9cOICufDF6xQc7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRFE5NUNROFdqVVJnVE1GUE93ZHVCMWFmSE9LdVdzWkhiWnJCbmtyYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973640),
('vgiS4pSny9vxzSMOIv2DesUkEPHHGg5fjV9XSWft', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidU1rVnVISWdBTkdtcEMxNFNBVXoxc293UWVpaGc5VVJVUFVnQ1hHWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972557),
('vhNsHAnhkT6A0ECOKG76DIlkVRAr93ZBgOkXBo5z', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiellSN3Y2U0Mwa1RlM0VwSHlMdHdCa3JVNGtiWWhCd09XV3c2RHhmYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967228),
('Vi9Oibf36HWeRhgN8aqBjmap03dSAGhtvE20dpii', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidG1yT0xUeGpzUEpiV1dscm9RRmZTMldsVGJXUFg0Q3NXNGVsekZkZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972584),
('viv1GSFN4YLejQl5FJyGENzNnEEnLvaWgf5YiPaG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibzg5R0duQnpKM0ZVRDhHRWhSdWxqaGlHWkU3Rm1INnNpbWNvV201dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969208),
('vn0TNOgBshk5boXOoQDDNgzJTqCHyN4wnTasRmQz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTEk5TEw1bFhHcnhpSGRHMU94cE5LR0wzcWtWZlVTdjFWalh6a3I1SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973490),
('vokGuPcZIV4skvR2nJ3AO3SDcpwHQoQR4GMF0fDT', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXdSaG4zY3R2SFo0Mk13bWlDczQzdlNKQmVqSGNVa1V0ME9ScVFYcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972993),
('vqdlhv4nJUBcp4cpKzgLUwxG5wiwBWS2DSv9q03G', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmh6OTlwRGlWdXo1MkxUVWJycWJQTklkRVhkMFRKaWpFVDRWdlNyZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973791),
('vQtX8pkPphu1rAwePn86TAsVvGg9ZJsRCfEgKDuY', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmNjWFphTGJvNjY2NmpTa2E5UldJazczNnlXdm85N2JKUk1wOU5ucSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973143),
('vtgP1tLJ8wIr8Ml2o4Rju2TyAEzoQN77P3oGoHqu', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUDF2ekpMWEdNTUlQWXRQWVRUdHYwcUFvZkk1NEVhTUZjbVdwNzc3dyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972784),
('vTKhPiRON0AfZ3ts1EOQoeSTP0tj6HuPsPMf4Y2W', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQjRJWG56ZWhuckZHTktNMWJQaHJkdEVMdERlcTRoN2hsd2FsVW44QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972154),
('vtZ7kFJ5B1koTb2LhIzyQ8lnQZ5E9ICY2zAZhJ5n', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic2RTNEZMRXVBTEVtZUlMdDl4M0p4Zm9xZVVrVmFYd2FCOFRoa0Y4SSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971613),
('VwRWoO251zRktuFtvxpH1C3AUWqJcrt4ZhXe25Z5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidzl3YjVLYkNNbnpqVUs3UVB4WmloVDJBNTY4R1VETWFLZzdsRmNrRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969927),
('vxAD3sYyXgKGgkV3HFAfMohtXMr2yVNhTIx18CEt', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidEN5V09salZHRGw1cTJWUGNCSEs3RjMxTGdoN1Y5ampLWmpvaEJPNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9jb25zdWx0YXRpb25zP3BhZ2U9MSZwZXJfcGFnZT0yMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973359);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('VxuXqeZ5y1SmYonmA1o0yjaRG03e2bdX81QzB7Rc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiemxuRUE4VHY1Z2kzVUZrOTNqOVdZR0h1SEpBcnlCbG9wQkl0aTdMWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974000),
('vyg4wlAu1Ya6WHUcBWyjamkCrjqIRSwPPTTTkMYn', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMG1pdFVoOWdVYXRLclAxekwyY2pUaEJ3SjBkbm4wTU1oYTM2Q3FiYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3B1cmNoYXNlLW9yZGVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MjE6InB1cmNoYXNlLW9yZGVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974299),
('VYXq9edrkwMfg1q0iarF36maZiL541VMOt9uMpdg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0FOVkRRSVE5aUl2b1dwUmt2OHZuMTA0QjltQ1AySFF2QXFPTmlQdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvNC9ibG9ja2VkLWRhdGVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971586),
('VyywIVmffQRMJrAY3t3TCHZpsfv1iTRnZOJK8XmU', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidW0wZXBmWjRDcDNER3RYRGl2WnpLR0k4SmNybjZ2aXdSWU0wRjZRYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971943),
('Vz0zwADaRjPtEx75xbdNUfSvCB4Ygv0l9z6xcMrz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUnI1ZUlMbjByeGlHU0JGRkNEVEsyelVxeU1aeTh5ZDRTOVlPZ2N1UiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973089),
('VzoO04wVUb35xCwuOqIMK0jieE9ZK8r3qu1apawp', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNkJYSkRyaXIxVjRmRVZBS3VuSFVFanAzWHl0b0h0MUFMdHhtQThXdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYXV0aC9tZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972542),
('W2x33OUAyi3jSiNCeXWludc0B336jI5jKWTOGsfV', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGxRaUNUUnhiSDBENW9BZEFXSGFUa1pZMk9IZWxYVTZmTjR2bFV0TCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9wcm9maWxlIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972859),
('waRUpvs59LYB2QX90KLMHclH01EQeYnX6I5GjcW8', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibm1HeEtnbXFzTHVoS2tFaVl5bkJqOHZqMEFTb3Q5a1M3Mm52eHM3ZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972873),
('WF5JjtV1evFjHI9tLfHyAgES4TIHe829BHEdrRnW', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlB3cFZRY1IxdFVEOFRHbm1HbTdtcTZycWpwN3ZaUHVrazg0NXNSTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972634),
('wgoEjh7dWdPdUsFNebrFzszhZAZlYKrJocsxNxEs', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHZJVTRTUkNLcEhZVzR5OXBqTGdVV2F4OE1NbllGM3NFenNqMDZ1TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971943),
('whwm84sCFoVfYZREuY9Lcb89eJI2v2CEtBCmSMT8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYm9oWjVrQ2kyRkZ5VlEyeDNvNlRGeHFzU3ltV0Y1UGtkb0FkdVc0USI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974210),
('wjMa0VqMXGHFRWa0uWuAvrs1hl2aublKrqTDcU9N', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibWpnMzZPNWZMaUYzOWtvd3NLVnZjdGxncVI0ZXh3UzNvVHlreW85ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968848),
('WMQ3p7hUoxjZeJ6d2YhevtX5PQPyD4AR27tLQB8c', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMEtIalhXVTM1MzVmdUFDUGp1UEJtU3BFZ3p4aVZZR1RoVm5RaFBKMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969867),
('wmsINmilxexDmVdeIt1Xq2ExmgAF72MSJvc94sST', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVmY1Y01QSDBndUxJekdZVk1VZzdkc09LZU5DcGxJcGpKNGtjakVKbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970227),
('wNZq2KwpxWQxBvcDnfSQE5ueGH37LNNTKwp436Ov', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWGt4alZGeDM5SU1hblppWVdEMjdTSWxZOHRtVHZ5RUt6OEluTHlHUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967791),
('wP8WBY5X9w3Z3Ucwi0YUQFhY1hmQh9zUvSNhNfd3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFZSWTBrVmMycmI0dFhOb3IzWm9MQUlWVmNqR1JXMnZQdVlQODVadyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlcnMvcHJvZmlsZS9zZXNzaW9ucyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973406),
('Wptits2q1QRDSYp3h8pBqhAy7jFmTqo253Tm0b7n', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGFxZWNuODJVdUV4YlByd2xETUszNklwcnlBdmJMVGlmckhPSkdnZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvNC9ibG9ja2VkLWRhdGVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971608),
('WQNbC4PlXqLGQjGVWngpslWlZZZucEQ0e1LLbTmf', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVU5keURsOHB2MDJteHV6bnNYbzdMN0hRNjlzMkhNUFM1Q2NTeGFsRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971262),
('WRDvwieVwGtA5UxvhuCjpkbSdMtmlX0uEFNOXk5X', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVVkya0F4aFRFYmJxNmVEM1VKQUxtbzh0aUtWY3hEUmUyT1FyREtyaCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973397),
('wRiXa8VnydOyoWM7Xfm78fG2khFVmER85f5H6tQq', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic21oVDRNZTRPN29VVEtKRVdTUEZ2alp2NFk1c2gwaW1iV0Q3aEx0aSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972350),
('WSE5yBptuyYW8mZ0uoFWI6x9CSbmpsvEL8JOXdBS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidzJWMFRIUzhVNTJjaVFOSkVETnh0YWVmbmpmenJJYnhYRG5CeENoNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972130),
('wtRPLUPCEIORVSrSed7aCht4Bv81MTb9w4tZVJSP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFNGbmg3clVwZTJFNXBZemV3V0N2dDJOYUEzaTFqUjJVSTUzaTNTcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788970751),
('WVqSedREKoMooYl8pZfgnYsCw2aAiT3J5W25fABT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaHhQdkVhWElST2EwR1JxRjFPSEhCV0RVNDZnUjZXR1dMWDE2dER0ZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968303),
('wy1JMB8tLok9GEy3mghDqWTg3KfxLaQ0bhAuus5b', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVR5WTF5WFlIQjl3TURXMWJnUkhHRHRqM2l1MXQzcm5iU045M1hOWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N0b2NrLW1vdmVtZW50cz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973709),
('WyTasIePF9YG9wZv8vRM1L3157HjKdg93rs6ShEN', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGx4ZHliVXhKbkZRRmtnNHRSU3RBbWkyZFlWVHI2cnE1eDI4cDhhZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972343),
('wYw0hMIDjXsW8Ie9srbGRaqXWS7u3x8nzzr52C47', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibFNUa1lMTzRJemlOcTQ0a1RlRXRockQ1cHpaaGdMVTJNYjB6Q3dOOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972556),
('wyyv2W8ruI35p3X50pU4zV8UuP1Oy1zqG3kYilgM', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNlVlVVlMQ3lHRm1mN3loN1JYSFNOMkFyMUNsRHRxUDB0bXVjWnVMdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968727),
('x0Iqt74XZUt25yBR91mgum3k1jcpu7FBpzJQSuDz', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHdDN09Rc2JRRFN0Rk9wdEVmV3NFVVhRbkdWUlJ3SEczV2Y5ZVhmNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973550),
('x0WHd0ddNVeiKl3EAN74xfulDZQwE1YvQDJSgiv5', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQmR1TmhieFM1cUdRMDNNT3JaTWJlNU5sQ0ZCTDFUNmFLUDkxNkZPYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973293),
('x1fhp7qDuRgcZnkiaXhA2Qu9SQFVaWIOxrAQiFH2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHF0Z2dPcjhkQVFhQVJyWEV4UlN5NmhmY0RPT1drOFIwSlE4OVNNcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971584),
('X2zJgiTGd90Ea3mPMHwqFw9GOjRVrwl4ROmcVLMo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOXhJQU9Jam82VU1sWHN4Q1M4NTEyTWZsYURjZHdBZTNjNE5nWlJLQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971793),
('x3RhwLfFflwS0pvXUaupMADV8X6Ri67v5Qz8fF2d', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRTVQalRGNnQwY05wYUN3WEdyeHNhYkgzMVdNSUhjSEo4V0NlRHV2aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788971355),
('X63VO41p2cw3MRwyvB52g4kEDRm1KeJ4oc1qoPO3', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSXV4MzhLd2NJRUlFNXM1VE5UVDU5dUx5cGJ1alEySm9GeWxZVWZVNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY2FydCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973363),
('XaedYJe4Q20cchn32uDVQ5a33I6xOQQCG9biIKq8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYzdCMWRzWlpGMGFqZWR3WmJFb05BSGprT3ZEWE4wczhPblZzNlpvQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968421),
('xGeTxNUKVDTCC7X1rnrUzPrpqImgweNwRP0sloCG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ1V2dm1TaGphTWROa0dsYW5zdlJ5SVdtS1FSU1BGOG9oYzJOcllNdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967761),
('XHlLBf2A3mSYSkBvrcGP82x4l9pag4ZytwEoRdd5', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiME9vQXpEanFEc0V2YTZLUzJoUTRDMEhqeHhJTE10MVpXWWhTSmdqViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N1cHBsaWVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MTU6InN1cHBsaWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973718),
('XlE3poXIyjQZEFmJZeqUyoiEtzDnTqSZWtzhWxOQ', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXFjWXdtdVBjZHdTTjJYdGsxYnVuYzZnWGpBV29GZVVVaDl3dEV3SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972867),
('XLsIIAuKzbBRYqaLnQ1MJCCkaWpFuIIjO54Fn51S', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVVppVmxXMHRBUlI4NEg5Qm5BcVBGaEdZMTJHQ2hJdk5QMUszWGY0QSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971673),
('XlVEZXzeNfvzTq6OxSCc5mNo2kBIrAKANTPWIvTg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiODRVaDBxWmh0UnpKZEF4NFEzV3FZdEhLYWJBSDRXenNWMkJ3S3dKdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970168),
('Xtky8wCrDR4jrCn33sBcekMBWcYSS1tgZhB7K2fT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMTBmZ3JqcW8ySFAyZXJTMllDZVFYRVlCcFlnQTV0N05SbTltbnNrNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N1cHBsaWVycz9pc19hY3RpdmU9MSZwZXJfcGFnZT0xMDAiO3M6NToicm91dGUiO3M6MTU6InN1cHBsaWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974301),
('XV3gyUhcVXjdkkcLZyFqmnSjQWuI2RWSR484A638', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTFMxZUNHakFxckJMZkhvSzhqTFhtU3VnTEFGOG9CVEJkYmpuTGVTSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZHNzL3JlY29tbWVuZGF0aW9ucz9saW1pdD04JnR5cGU9YWxsIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973090),
('xVr1p4eqZITHInf5t7uUSDSxoFsVwIupW426Y7uV', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN0RUeEx1ZzhTTFhLa2JOM3RONmRBWWUwZWZaZk9BdmJnQzM3SmJreiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968968),
('Y4eD4k3XOqLAlNR6STPAChKvfnaopwgKBZgmAs9z', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVk1ONXI2YThWMlFPVWxxa0NNVHlEamtteUFFQ3RXVnY0aFB1V1o2TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972619),
('y7VVUrbCGFFV6ZOdQZUNfLic9PPXaH8uEwY43jW6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU1hOckhjVFRLalhTWVh2RHl2dFhqSnJCUjZ1dUxlWFdlZVFKb1djWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971703),
('Y9OjBHCFtGOKqoAlAaFRc2xMgaR9LF8viR48PX9g', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGpadW1TZFpVS0F5OUpUOUVqWHpsaFdscmQ3WWcyRWhnSjFqTXpYOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3B1cmNoYXNlLW9yZGVycz9wZXJfcGFnZT0xJnN0YXR1cz1zdWJtaXR0ZWQiO3M6NToicm91dGUiO3M6MjE6InB1cmNoYXNlLW9yZGVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973721),
('ya45J4YIgQVgMFjv5LDifADCEYax8X884G4Vm3so', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3FwNW5CcHBWVXZJSFBTWllyS3pZVU1tMlRxbE9Cb2FQS1Z1SVNzdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968667),
('ybhVYv20B6qNbt06uNegWsTvsYlpChB0hYVOuEFt', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibTlYTGtOWjNZTzVYVTd4Z015QTlsZ1Q4RlN6aDltaUtaQ2xUNlUyeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHMvOCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973159),
('YEgaLs9IFm8WEkX2ZPcLMdEkAM3j24lDt6N7x3sb', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS3RsVnVZQWpPV2R6b1pZWGZvNzdpUmkyUE5HWVR2QmNVSzJHWWhWaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973166),
('YF0h7LKJYQaEfngapVXjO6MrnDhVjhiLyGmy2RRJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZGxrUnd4Y1VpZkkxWFpuWmE3RURSMzlONGV2eEc2RHBjS2pGUVh1dSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971584),
('YI8H1nJRVRI1JjU7nhU0Eu56gnToK5p2diEw5XuJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWx3SDJHbk5SR1pocDV2UlY0dHQ0OHhINmhkM3hJeFZ5a0NVMXBCMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYW5hbHl0aWNzL3N1bW1hcnk/ZGF5cz0zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973498),
('YIKb1HAKf31pQVrzT5fMFlWI1qothJW8d33JbOAk', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGFVVExJdUQxZnQ4SGVIeEdncmhsaHA5ZTdza1U1aTZmdHYzQm1lSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969148),
('yKAE3Wavcx6XrXfRngKNWlDYnh45wbiYxy3ihBJV', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOHBoUXN0VTQ1NEl3T0FQSGxPcFNRYkttTmVtR1V4R3IwWXlodURSSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvMS9ibG9ja2VkLWRhdGVzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788967562),
('yLHBqJLMkvCEobzV3W283OUrofPEJvn88RMWB20A', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNzhFUjBYenN4YU9ySWhvM0dXTFRCRUZtUk43RktrWUJSWHFhN1VVVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N1cHBsaWVycz9wYWdlPTEmcGVyX3BhZ2U9MTUiO3M6NToicm91dGUiO3M6MTU6InN1cHBsaWVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974104),
('ylSKESOjhV9HlbcZngy8OSCodPgIxGCVBffBKGfG', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMXpoa1ZSTkJuZTRmRVAzUW9BV1p4b1cyY0J6VE9JeEswSTNha0tRMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973413),
('yp7pfjyYtk21czgMskzLw1eVv3MSBzJQ7vne7phJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV2Y4dnJNb0ExcXFORG9sVGlCRldpa293R3dvQ0swU0hkM3luWklsUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788972063),
('yPSq76G0Lmia2uW8jR6l9mrnOPTqDdsKJWwrm9Tt', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMTBpdVliN3dDZDNJN1oxb0EzY0tyTWJmMUpHZ1pGcXgyUnRKRjZTRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973157),
('yqLvGyFzNONQB4pvNlprRfYrh87AsUEAErie0j8n', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR01hTlJlZnNWTndJRkZYTWxEbDRUSktRVEN3aXNMa1A1ZGpQRjZ5UyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968008),
('ysJyJ58ux6mjYY0x7QDTquemkmskhBavznJV2itL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMEFMcVR2TDd1T1BrWkM3M05DQWNUZkZpb093UDRaMEJ4Z1MyY216OCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971883),
('ytskx7DOAFvcn2TrPNPYYu6kb3ja6TlpKYxWqLq6', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieW1vVW9PNDNpTFp1WXlhQzZkTzZSVTlTVFpteVJweDBaZ2NwUldpciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGVybWF0b2xvZ2lzdHM/cGVyX3BhZ2U9NiZzb3J0PXJhdGluZyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972981),
('YUvccUDVhBYZTsz94Qqy5KOc61XmmEozu8H6pSG9', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaTRaWjFIZjZnUHhkTHJBbnc4ajhHeUtBSVJVNUp1MzYyTm5zODlCUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788970648),
('yzGehFmR0sIuAedabwbe6695QBKAqzjpP5D47njT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVGdvZnBPWVVreDdVck1EN0Z4NDFSelEwMFMyVTc1ZUpnTWVKbEJ5TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968571),
('z25rt5JVEX8Bsu2nVgAhNk7T33s1nBSFgivIHhMT', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUJOeG1XN0RRR3JwZG9heHBRN2NCM1JUUGk5TWNFemZESXBLY2FzbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967581),
('Z4pLre97104NSybq3afZ49sUVxyFKG0m7EMDAz0w', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSElpdFNGdkI2c0pJcjJianZwY2hjMmpJTDg0ZlZ0c2NLelVBdmNOWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788973054),
('z5jP9VeUx3OAa6eXhTql0QSe2t16ee5cdxCOxiDi', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWm5ycUpPajNRN0JJd0JLUG1IUmNuZTg2RW1RT0NZOXgzVjFEcEtPayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971913),
('z5vPDfY3D5M512UiktvDqYneXDWebUhkyDPYSEwc', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXEyYjJDRlBHRUVQWWJFR1pXQzEzbGRORjBtMEhOYXhUSjZ2ZlI3RSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788969627),
('Z98uxaOS48pEUVyIBosGTcW7wVNhKO4p6oVWUs4r', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzRuckNhMVJGQ1pSc2Z2YXBCVEZCemlxOUhLY1hCRGF4S2NhOXA5NCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcHJvZHVjdHM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9OCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788972555),
('ZAoEnVPQlSYngP3Py6MrGSWBO5hMo8kTPL1S7iUx', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoic0h3SW9IUVZNUFg4NGVpMzVWU3k0dmxRVkZrek43RjFKbHlITTRSNCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973012),
('Zb41J2fZnqUdgz64hhz3ZCy8AL6azC0WzGU6xoL8', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjMzZWlKWTQ5SzNHcmhObkJlVTVOTDJuRjJ5dXVsZEFXRHdWaFhZQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968181),
('zb73O2EMmySUI9qZDBHlH25iQ2S1n211XN17v8wo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlFvb3Y2eVVaRUR1UE9wOTFSNUpDRW1tNGprMU1KQ0JyaXlTWGFtbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788968967),
('zbNWDnHMTDkkKFxWiZKHdfBA5YEu28jJSnch8BrK', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicWtXdDZQMkNwMUV6ZDE5dmc1ZFkzQ0lFOU84WmVxOWFZOFl2RDdKeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvNS9zY2hlZHVsZSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788971958),
('ZbpWEvyslrGVlRKvpyh5o1W3WJetpl4ccoo1XCQL', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3JzR3VwTWJzNmU2WGEyWkk3a0xNblNUWHdhaXpRUnVsZ0c2WjJzUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967671),
('Zcu64WIBZQ72Zr7gc6Z1ZNr5mVG07FuroO1PoCt2', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidGExbGVWcU1kRUg3ZVRXZVA4RjN2TEhmamNPOHVORTVHdWNpZFdsTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973979),
('ZCZZVuKAN7A2kZPE4dhkQomF1S9Y4791EuFWRgCp', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS0t4SGNpTEMyWjc3MmZIWGZlSmpWTm1XVXFXYzNqQjlxM1ZUc3RtMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971583),
('zE2jtMePUYGLKmpVlIgtB7cGFJGkCrDs1ZRhbEOS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOEZjSm9saVVycG9tYzZpcjloeW14S0dhd2swZjBtWVVLUXUwOUFVYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971433),
('ZECo4ETZlJj9dMoR8Vaol12hVviyFWnzWlgdWz5t', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicm5lUFpYSFJrdHo4YWVkVFJmWHZScko0Qng1bUdBOU92TWh2MFU3MyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvMSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788967554),
('zIUHkfItFQlSWFDKEGxRy0fN5RLCaBauIJTQ7R2p', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOUR0Q1ZXQldGYlA2cGpVTEpoYmdaMWZ6WGRkcDdEdkoyV0ZianE1SSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvcGF0aWVudC9zdXBwb3J0L2NvbnZlcnNhdGlvbnMvdW5yZWFkLWNvdW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972724),
('zjHNjdSFgWO1omWAqYG6kpLiKaVeKcIAv8RYiVHI', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTEtMbmhaU3NBbEFMcVRMTGVjZTlRd3FncWlVYUdqYlVFS0R0ZmlpTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967524),
('ZKBPga5dS33cuD1g50JlFq13euTga5MBKlgIb6EJ', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGxuNHpQMzdqUE9wdm5nV0VUZHFtSWZORWJYQ29Pc1hxSWFiQVBwbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXMvY2F0ZWdvcmllcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788968332),
('ZLIa3P5cUxEtp6RWaUCkbJ4AEgnYyq01colNhS7p', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZTNnSGt6NEJSaWhZZjJRUlVZZzJlSnNrU3pEa3BySFp4UkowRlQ1YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2NtL3N1cHBsaWVycy8yIjtzOjU6InJvdXRlIjtzOjE0OiJzdXBwbGllcnMuc2hvdyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788974287),
('zMMIEaPu9Dx5JYeAYSHDKDkqOxCicKQS6AoQ53VP', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNjlaYkxPOFpLYTQ1akw4ZktucHFDN2x1ck4wNmRTek1LNXFsZFhxUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/aXNfYWN0aXZlPXRydWUmcGVyX3BhZ2U9NiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1788973157),
('zOzf6qw7P3wxlaVGcX4kfIrVHit0W5KydZmpqDx1', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTDMzRGtodTg2SkVYVEZseDc2VUN6YnhZSEJYMG54TDYwaUFaZGJ4NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788972580),
('zPA641MGXJThVDjYDoB3w7ClAeC8uk1gXpOOFX9o', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1NCM2VzSmxMQ0wxRmEzNHlUOUV2Z3VZWGhhYkJCU1laZXJOcTZkViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971260),
('ZroXhJrQ8zmQOx6X0K7VzMFv5i6ix7XyzJdaaRY6', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOEx1aG9VNUkySnYyRVNDbGVZQUVDNms2aTlpN2k3a3M5ZzRlODQ3diI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvbm90aWZpY2F0aW9ucy91bnJlYWQtY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788971343),
('Zudf16H94hW6YSdnS2ox2E27mvKIHxJIpVEc689v', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMFNxWHltRlBoVlgxUWJjS21idlVtZmt4YllNZXNYb0ZxczIyR1lodCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967761),
('ZwwTTSWxos0YdRZ83ARxnq44VxPg9h2YMoNBJ2tS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibTdkRm1xZVpGVFMwQ1BvaE1XWmVBdU9CZHhTQUFwRTZ5VVVzYVlmUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvc2VydmljZXM/cGFnZT0xJnBlcl9wYWdlPTE1IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1788967559),
('zxz0CNg6NccP5veBu81hHCr16azVwehRfDyzMuns', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGhEWEsyODdTU3k5M05PSXE0a0dhNUF5UVo2b21PZWNjeWZqYVJGdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788967948),
('ZyinJTukaOpUZIm0jnX8nGcM7Hw9uEStVXmtWu4L', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieGhoVlRCeGR6d2k4eWYwTHE1VllnbFM3Nm5VN3U2UWxodHpYcGQ0aSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973911),
('zZiSOftYuoO2aXig8qKA5sqYTMXXHMq3YmSieadh', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibEw0NDc4b0I2TndEUmpGRmJJRlFUVlRKaDRCVDJTTENSSVBLbW9EYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvY29uc3VsdGF0aW9ucy9uZXctY291bnQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1788973551);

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
(1, 'DermaCare Clinic', 'dermacare-clinic-oqeygl', 'Ychickolegaspi+DermaCare@gmail.com', 'free', NULL, NULL, NULL, 1, '2026-09-09 06:47:49', '2026-09-09 06:47:49', NULL);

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
(1, NULL, 'Platform Admin', 'admin@dermaapp.com', '2026-09-09 06:46:27', '$2y$12$DzT/WoE/L6qujzUTlkUvV.PEIwhnniSq9UiaWW0UNxEM/iOj/27xy', 'platform_admin', 0, 1, 'approved', NULL, NULL, '09123456789', NULL, NULL, 'active', NULL, NULL, 0, 'none', '2026-09-09 06:46:41', NULL, '2026-09-09 06:46:27', '2026-09-09 06:46:41', NULL),
(2, 1, 'Ychicko Frian T Legaspi', 'Ychickolegaspi@gmail.com', '2026-09-09 14:16:33', '$2y$12$Sbs4QRUihfjPoY3CtogRheeyuPsvvgrxKLxJzKnfqF3gWKXGBAIEG', 'owner', 1, 1, 'approved', NULL, NULL, '09179677648', NULL, NULL, 'active', NULL, NULL, 1, 'approved', '2026-09-09 17:04:49', NULL, '2026-09-09 06:47:01', '2026-09-09 17:04:49', NULL),
(3, NULL, 'Karen Angela Carullo', 'karencarullo00@gmail.com', '2026-09-09 16:49:10', '$2y$12$Pwe1xvwxAXW8sla4D/T2/uHsYx/tWnj8BLi1uqEiJxR.SdUCtojzC', 'patient', 1, 0, 'pending', NULL, NULL, '09913796477', '2005-04-28', 'female', 'active', NULL, NULL, 0, 'none', '2026-09-09 16:50:32', NULL, '2026-09-09 16:48:50', '2026-09-09 16:55:56', NULL);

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `clinic_holidays`
--
ALTER TABLE `clinic_holidays`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `clinic_invitations`
--
ALTER TABLE `clinic_invitations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `clinic_users`
--
ALTER TABLE `clinic_users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_departments`
--
ALTER TABLE `hr_departments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `hr_employees`
--
ALTER TABLE `hr_employees`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_leave_requests`
--
ALTER TABLE `hr_leave_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_leave_types`
--
ALTER TABLE `hr_leave_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `hr_payroll_approvals`
--
ALTER TABLE `hr_payroll_approvals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_payroll_configs`
--
ALTER TABLE `hr_payroll_configs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `hr_salary_components`
--
ALTER TABLE `hr_salary_components`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hr_work_schedule_days`
--
ALTER TABLE `hr_work_schedule_days`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `referrals`
--
ALTER TABLE `referrals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `service_blocked_dates`
--
ALTER TABLE `service_blocked_dates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `service_schedules`
--
ALTER TABLE `service_schedules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `tenants`
--
ALTER TABLE `tenants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tenant_subscriptions`
--
ALTER TABLE `tenant_subscriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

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
