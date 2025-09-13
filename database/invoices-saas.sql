-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Feb 20, 2025 at 11:34 AM
-- Server version: 8.3.0
-- PHP Version: 8.2.20

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `efacture Maroc`
--

-- --------------------------------------------------------

--
-- Table structure for table `accounts`
--

CREATE TABLE `accounts` (
  `id` bigint UNSIGNED NOT NULL,
  `holder_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bank_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_number` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `balance` double NOT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admin_currencies`
--

CREATE TABLE `admin_currencies` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_currencies`
--

INSERT INTO `admin_currencies` (`id`, `name`, `icon`, `code`, `created_at`, `updated_at`) VALUES
(1, 'Moroccan Dirham', 'د.م.', 'MAD', NULL, NULL);
(2, 'Euro', '€', 'EUR', NULL, NULL),
(3, 'Australian Dollar', '$', 'AUD', NULL, NULL),
(4, 'Indian Rupee', '₹', 'INR', NULL, NULL),
(5, 'US Dollar', '$', 'USD', NULL, NULL),
(6, 'Japanese Yen', '¥', 'JPY', NULL, NULL),
(7, 'British Pound Sterling', '£', 'GBP', NULL, NULL),
(8, 'Canadian Dollar', '$', 'CAD', NULL, NULL),
(9, 'Kenyan Shilling', 'Ksh', 'KES', NULL, NULL),


-- --------------------------------------------------------

--
-- Table structure for table `admin_payments`
--

CREATE TABLE `admin_payments` (
  `id` bigint UNSIGNED NOT NULL,
  `invoice_id` bigint UNSIGNED NOT NULL,
  `tenant_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` double(8,2) NOT NULL,
  `payment_mode` int NOT NULL,
  `payment_id` bigint UNSIGNED NOT NULL,
  `payment_date` date NOT NULL DEFAULT '2025-02-20',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admin_testimonials`
--

CREATE TABLE `admin_testimonials` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_testimonials`
--

INSERT INTO `admin_testimonials` (`id`, `name`, `position`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Yassine Benali', 'CEO, Efacture-Morocco', 'Efacture-Morocco has revolutionized the way we manage invoices and payments. With its intuitive interface and seamless integration, we’ve been able to significantly reduce manual errors and improve cash flow.', '2025-08-29 14:20:35', '2025-08-29 14:20:35'),
(2, 'Samira El-Kadi', 'Founder, Salma Creations', 'Since I started using Efacture-Morocco, my business has gained more control over invoicing and payment tracking. The platform is comprehensive, and I love how it adapts to my specific needs as a small business owner.', '2025-06-15 09:44:12', '2025-06-15 09:44:12'),
(3, 'Ali Rouhani', 'Co-Founder, GreenTech Solutions', 'Efacture-Morocco provides not just an invoicing tool, but a full suite of tools that streamline our financial operations. The level of professionalism and attention to detail in their service is top-notch.', '2025-05-10 11:02:55', '2025-05-10 11:02:55'),
(4, 'Rania Majd', 'Operations Director, Maroc Innov', 'Our transition to Efacture-Morocco was seamless. It has been a game changer for our invoicing processes, providing clear financial reports and real-time updates that are crucial for decision-making.', '2025-07-01 10:33:19', '2025-07-01 10:33:19'),
(5, 'Mohamed Zahir', 'CFO, Atlas Ventures', 'I have worked with several invoicing tools, but Efacture-Morocco stands out due to its exceptional customer service and the ability to integrate smoothly with our existing financial systems. Highly recommended!', '2025-07-08 16:20:40', '2025-07-08 16:20:40');


-- --------------------------------------------------------

--
-- Table structure for table `billings`
--

CREATE TABLE `billings` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency` int NOT NULL,
  `price` double NOT NULL,
  `frequency` int NOT NULL,
  `trial_days` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tenant_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(170) COLLATE utf8mb4_unicode_ci NOT NULL,
  `state_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`id`, `name`, `state_id`, `created_at`, `updated_at`) VALUES
(1, 'Casablanca', 1, NULL, NULL),
(2, 'Rabat', 1, NULL, NULL),
(3, 'Marrakech', 1, NULL, NULL),
(4, 'Fès', 1, NULL, NULL),
(5, 'Tanger', 1, NULL, NULL),
(6, 'Agadir', 1, NULL, NULL),
(7, 'Meknès', 1, NULL, NULL),
(8, 'Oujda', 1, NULL, NULL),
(9, 'Kenitra', 1, NULL, NULL),
(10, 'Tetouan', 1, NULL, NULL),
(11, 'Safi', 1, NULL, NULL),
(12, 'El Jadida', 1, NULL, NULL),
(13, 'Khouribga', 1, NULL, NULL),
(14, 'Beni Mellal', 1, NULL, NULL),
(15, 'Nador', 1, NULL, NULL),
(16, 'Taza', 1, NULL, NULL),
(17, 'Larache', 1, NULL, NULL),
(18, 'Ksar El Kebir', 1, NULL, NULL),
(19, 'Ouarzazate', 1, NULL, NULL),
(20, 'Errachidia', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `tenant_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_id` int UNSIGNED DEFAULT NULL,
  `state_id` int UNSIGNED DEFAULT NULL,
  `city_id` int UNSIGNED DEFAULT NULL,
  `postal_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `website` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vat_no` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `company_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` mediumtext COLLATE utf8mb4_unicode_ci,
  `is_password_set` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`id`, `user_id`, `tenant_id`, `country_id`, `state_id`, `city_id`, `postal_code`, `website`, `vat_no`, `address`, `company_name`, `note`, `is_password_set`, `created_at`, `updated_at`) VALUES
(1, 3, '86e51d53-10cd-4918-937a-c2aff34fb7d6', NULL, NULL, NULL, '20000', NULL, NULL, NULL, NULL, NULL, 0, '2025-02-20 11:33:11', '2025-02-20 11:33:11');

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(161) COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_code` varchar(161) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_code` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`id`, `name`, `short_code`, `phone_code`, `created_at`, `updated_at`) VALUES
(1, 'Afghanistan', 'AF', 93, NULL, NULL),
(2, 'Albania', 'AL', 355, NULL, NULL),
(3, 'Algeria', 'DZ', 213, NULL, NULL),
(4, 'American Samoa', 'AS', 1684, NULL, NULL),
(5, 'Andorra', 'AD', 376, NULL, NULL),
(6, 'Angola', 'AO', 244, NULL, NULL),
(7, 'Anguilla', 'AI', 1264, NULL, NULL),
(8, 'Antarctica', 'AQ', 0, NULL, NULL),
(9, 'Antigua And Barbuda', 'AG', 1268, NULL, NULL),
(10, 'Argentina', 'AR', 54, NULL, NULL),
(11, 'Armenia', 'AM', 374, NULL, NULL),
(12, 'Aruba', 'AW', 297, NULL, NULL),
(13, 'Australia', 'AU', 61, NULL, NULL),
(14, 'Austria', 'AT', 43, NULL, NULL),
(15, 'Azerbaijan', 'AZ', 994, NULL, NULL),
(16, 'Bahamas The', 'BS', 1242, NULL, NULL),
(17, 'Bahrain', 'BH', 973, NULL, NULL),
(18, 'Bangladesh', 'BD', 880, NULL, NULL),
(19, 'Barbados', 'BB', 1246, NULL, NULL),
(20, 'Belarus', 'BY', 375, NULL, NULL),
(21, 'Belgium', 'BE', 32, NULL, NULL),
(22, 'Belize', 'BZ', 501, NULL, NULL),
(23, 'Benin', 'BJ', 229, NULL, NULL),
(24, 'Bermuda', 'BM', 1441, NULL, NULL),
(25, 'Bhutan', 'BT', 975, NULL, NULL),
(26, 'Bolivia', 'BO', 591, NULL, NULL),
(27, 'Bosnia and Herzegovina', 'BA', 387, NULL, NULL),
(28, 'Botswana', 'BW', 267, NULL, NULL),
(29, 'Bouvet Island', 'BV', 0, NULL, NULL),
(30, 'Brazil', 'BR', 55, NULL, NULL),
(31, 'British Indian Ocean Territory', 'IO', 246, NULL, NULL),
(32, 'Brunei', 'BN', 673, NULL, NULL),
(33, 'Bulgaria', 'BG', 359, NULL, NULL),
(34, 'Burkina Faso', 'BF', 226, NULL, NULL),
(35, 'Burundi', 'BI', 257, NULL, NULL),
(36, 'Cambodia', 'KH', 855, NULL, NULL),
(37, 'Cameroon', 'CM', 237, NULL, NULL),
(38, 'Canada', 'CA', 1, NULL, NULL),
(39, 'Cape Verde', 'CV', 238, NULL, NULL),
(40, 'Cayman Islands', 'KY', 1345, NULL, NULL),
(41, 'Central African Republic', 'CF', 236, NULL, NULL),
(42, 'Chad', 'TD', 235, NULL, NULL),
(43, 'Chile', 'CL', 56, NULL, NULL),
(44, 'China', 'CN', 86, NULL, NULL),
(45, 'Christmas Island', 'CX', 61, NULL, NULL),
(46, 'Cocos (Keeling) Islands', 'CC', 672, NULL, NULL),
(47, 'Colombia', 'CO', 57, NULL, NULL),
(48, 'Comoros', 'KM', 269, NULL, NULL),
(49, 'Republic Of The Congo', 'CG', 242, NULL, NULL),
(50, 'Democratic Republic Of The Congo', 'CD', 242, NULL, NULL),
(51, 'Cook Islands', 'CK', 682, NULL, NULL),
(52, 'Costa Rica', 'CR', 506, NULL, NULL),
(53, 'Cote D\'\'Ivoire (Ivory Coast)', 'CI', 225, NULL, NULL),
(54, 'Croatia (Hrvatska)', 'HR', 385, NULL, NULL),
(55, 'Cuba', 'CU', 53, NULL, NULL),
(56, 'Cyprus', 'CY', 357, NULL, NULL),
(57, 'Czech Republic', 'CZ', 420, NULL, NULL),
(58, 'Denmark', 'DK', 45, NULL, NULL),
(59, 'Djibouti', 'DJ', 253, NULL, NULL),
(60, 'Dominica', 'DM', 1767, NULL, NULL),
(61, 'Dominican Republic', 'DO', 1809, NULL, NULL),
(62, 'East Timor', 'TP', 670, NULL, NULL),
(63, 'Ecuador', 'EC', 593, NULL, NULL),
(64, 'Egypt', 'EG', 20, NULL, NULL),
(65, 'El Salvador', 'SV', 503, NULL, NULL),
(66, 'Equatorial Guinea', 'GQ', 240, NULL, NULL),
(67, 'Eritrea', 'ER', 291, NULL, NULL),
(68, 'Estonia', 'EE', 372, NULL, NULL),
(69, 'Ethiopia', 'ET', 251, NULL, NULL),
(70, 'External Territories of Australia', 'XA', 61, NULL, NULL),
(71, 'Falkland Islands', 'FK', 500, NULL, NULL),
(72, 'Faroe Islands', 'FO', 298, NULL, NULL),
(73, 'Fiji Islands', 'FJ', 679, NULL, NULL),
(74, 'Finland', 'FI', 358, NULL, NULL),
(75, 'France', 'FR', 33, NULL, NULL),
(76, 'French Guiana', 'GF', 594, NULL, NULL),
(77, 'French Polynesia', 'PF', 689, NULL, NULL),
(78, 'French Southern Territories', 'TF', 0, NULL, NULL),
(79, 'Gabon', 'GA', 241, NULL, NULL),
(80, 'Gambia The', 'GM', 220, NULL, NULL),
(81, 'Georgia', 'GE', 995, NULL, NULL),
(82, 'Germany', 'DE', 49, NULL, NULL),
(83, 'Ghana', 'GH', 233, NULL, NULL),
(84, 'Gibraltar', 'GI', 350, NULL, NULL),
(85, 'Greece', 'GR', 30, NULL, NULL),
(86, 'Greenland', 'GL', 299, NULL, NULL),
(87, 'Grenada', 'GD', 1473, NULL, NULL),
(88, 'Guadeloupe', 'GP', 590, NULL, NULL),
(89, 'Guam', 'GU', 1671, NULL, NULL),
(90, 'Guatemala', 'GT', 502, NULL, NULL),
(91, 'Guernsey and Alderney', 'XU', 44, NULL, NULL),
(92, 'Guinea', 'GN', 224, NULL, NULL),
(93, 'Guinea-Bissau', 'GW', 245, NULL, NULL),
(94, 'Guyana', 'GY', 592, NULL, NULL),
(95, 'Haiti', 'HT', 509, NULL, NULL),
(96, 'Heard and McDonald Islands', 'HM', 0, NULL, NULL),
(97, 'Honduras', 'HN', 504, NULL, NULL),
(98, 'Hong Kong S.A.R.', 'HK', 852, NULL, NULL),
(99, 'Hungary', 'HU', 36, NULL, NULL),
(100, 'Iceland', 'IS', 354, NULL, NULL),
(101, 'India', 'IN', 91, NULL, NULL),
(102, 'Indonesia', 'ID', 62, NULL, NULL),
(103, 'Iran', 'IR', 98, NULL, NULL),
(104, 'Iraq', 'IQ', 964, NULL, NULL),
(105, 'Ireland', 'IE', 353, NULL, NULL),
(106, 'Israel', 'IL', 972, NULL, NULL),
(107, 'Italy', 'IT', 39, NULL, NULL),
(108, 'Jamaica', 'JM', 1876, NULL, NULL),
(109, 'Japan', 'JP', 81, NULL, NULL),
(110, 'Jersey', 'XJ', 44, NULL, NULL),
(111, 'Jordan', 'JO', 962, NULL, NULL),
(112, 'Kazakhstan', 'KZ', 7, NULL, NULL),
(113, 'Kenya', 'KE', 254, NULL, NULL),
(114, 'Kiribati', 'KI', 686, NULL, NULL),
(115, 'Korea North', 'KP', 850, NULL, NULL),
(116, 'Korea South', 'KR', 82, NULL, NULL),
(117, 'Kuwait', 'KW', 965, NULL, NULL),
(118, 'Kyrgyzstan', 'KG', 996, NULL, NULL),
(119, 'Laos', 'LA', 856, NULL, NULL),
(120, 'Latvia', 'LV', 371, NULL, NULL),
(121, 'Lebanon', 'LB', 961, NULL, NULL),
(122, 'Lesotho', 'LS', 266, NULL, NULL),
(123, 'Liberia', 'LR', 231, NULL, NULL),
(124, 'Libya', 'LY', 218, NULL, NULL),
(125, 'Liechtenstein', 'LI', 423, NULL, NULL),
(126, 'Lithuania', 'LT', 370, NULL, NULL),
(127, 'Luxembourg', 'LU', 352, NULL, NULL),
(128, 'Macau S.A.R.', 'MO', 853, NULL, NULL),
(129, 'Macedonia', 'MK', 389, NULL, NULL),
(130, 'Madagascar', 'MG', 261, NULL, NULL),
(131, 'Malawi', 'MW', 265, NULL, NULL),
(132, 'Malaysia', 'MY', 60, NULL, NULL),
(133, 'Maldives', 'MV', 960, NULL, NULL),
(134, 'Mali', 'ML', 223, NULL, NULL),
(135, 'Malta', 'MT', 356, NULL, NULL),
(136, 'Man (Isle of)', 'XM', 44, NULL, NULL),
(137, 'Marshall Islands', 'MH', 692, NULL, NULL),
(138, 'Martinique', 'MQ', 596, NULL, NULL),
(139, 'Mauritania', 'MR', 222, NULL, NULL),
(140, 'Mauritius', 'MU', 230, NULL, NULL),
(141, 'Mayotte', 'YT', 269, NULL, NULL),
(142, 'Mexico', 'MX', 52, NULL, NULL),
(143, 'Micronesia', 'FM', 691, NULL, NULL),
(144, 'Moldova', 'MD', 373, NULL, NULL),
(145, 'Monaco', 'MC', 377, NULL, NULL),
(146, 'Mongolia', 'MN', 976, NULL, NULL),
(147, 'Montserrat', 'MS', 1664, NULL, NULL),
(148, 'Morocco', 'MA', 212, NULL, NULL),
(149, 'Mozambique', 'MZ', 258, NULL, NULL),
(150, 'Myanmar', 'MM', 95, NULL, NULL),
(151, 'Namibia', 'NA', 264, NULL, NULL),
(152, 'Nauru', 'NR', 674, NULL, NULL),
(153, 'Nepal', 'NP', 977, NULL, NULL),
(154, 'Netherlands Antilles', 'AN', 599, NULL, NULL),
(155, 'Netherlands The', 'NL', 31, NULL, NULL),
(156, 'New Caledonia', 'NC', 687, NULL, NULL),
(157, 'New Zealand', 'NZ', 64, NULL, NULL),
(158, 'Nicaragua', 'NI', 505, NULL, NULL),
(159, 'Niger', 'NE', 227, NULL, NULL),
(160, 'Nigeria', 'NG', 234, NULL, NULL),
(161, 'Niue', 'NU', 683, NULL, NULL),
(162, 'Norfolk Island', 'NF', 672, NULL, NULL),
(163, 'Northern Mariana Islands', 'MP', 1670, NULL, NULL),
(164, 'Norway', 'NO', 47, NULL, NULL),
(165, 'Oman', 'OM', 968, NULL, NULL),
(166, 'Pakistan', 'PK', 92, NULL, NULL),
(167, 'Palau', 'PW', 680, NULL, NULL),
(168, 'Palestinian Territory Occupied', 'PS', 970, NULL, NULL),
(169, 'Panama', 'PA', 507, NULL, NULL),
(170, 'Papua new Guinea', 'PG', 675, NULL, NULL),
(171, 'Paraguay', 'PY', 595, NULL, NULL),
(172, 'Peru', 'PE', 51, NULL, NULL),
(173, 'Philippines', 'PH', 63, NULL, NULL),
(174, 'Pitcairn Island', 'PN', 0, NULL, NULL),
(175, 'Poland', 'PL', 48, NULL, NULL),
(176, 'Portugal', 'PT', 351, NULL, NULL),
(177, 'Puerto Rico', 'PR', 1787, NULL, NULL),
(178, 'Qatar', 'QA', 974, NULL, NULL),
(179, 'Reunion', 'RE', 262, NULL, NULL),
(180, 'Romania', 'RO', 40, NULL, NULL),
(181, 'Russia', 'RU', 70, NULL, NULL),
(182, 'Rwanda', 'RW', 250, NULL, NULL),
(183, 'Saint Helena', 'SH', 290, NULL, NULL),
(184, 'Saint Kitts And Nevis', 'KN', 1869, NULL, NULL),
(185, 'Saint Lucia', 'LC', 1758, NULL, NULL),
(186, 'Saint Pierre and Miquelon', 'PM', 508, NULL, NULL),
(187, 'Saint Vincent And The Grenadines', 'VC', 1784, NULL, NULL),
(188, 'Samoa', 'WS', 684, NULL, NULL),
(189, 'San Marino', 'SM', 378, NULL, NULL),
(190, 'Sao Tome and Principe', 'ST', 239, NULL, NULL),
(191, 'Saudi Arabia', 'SA', 966, NULL, NULL),
(192, 'Senegal', 'SN', 221, NULL, NULL),
(193, 'Serbia', 'RS', 381, NULL, NULL),
(194, 'Seychelles', 'SC', 248, NULL, NULL),
(195, 'Sierra Leone', 'SL', 232, NULL, NULL),
(196, 'Singapore', 'SG', 65, NULL, NULL),
(197, 'Slovakia', 'SK', 421, NULL, NULL),
(198, 'Slovenia', 'SI', 386, NULL, NULL),
(199, 'Smaller Territories of the UK', 'XG', 44, NULL, NULL),
(200, 'Solomon Islands', 'SB', 677, NULL, NULL),
(201, 'Somalia', 'SO', 252, NULL, NULL),
(202, 'South Africa', 'ZA', 27, NULL, NULL),
(203, 'South Georgia', 'GS', 0, NULL, NULL),
(204, 'South Sudan', 'SS', 211, NULL, NULL),
(205, 'Spain', 'ES', 34, NULL, NULL),
(206, 'Sri Lanka', 'LK', 94, NULL, NULL),
(207, 'Sudan', 'SD', 249, NULL, NULL),
(208, 'Suriname', 'SR', 597, NULL, NULL),
(209, 'Svalbard And Jan Mayen Islands', 'SJ', 47, NULL, NULL),
(210, 'Swaziland', 'SZ', 268, NULL, NULL),
(211, 'Sweden', 'SE', 46, NULL, NULL),
(212, 'Switzerland', 'CH', 41, NULL, NULL),
(213, 'Syria', 'SY', 963, NULL, NULL),
(214, 'Taiwan', 'TW', 886, NULL, NULL),
(215, 'Tajikistan', 'TJ', 992, NULL, NULL),
(216, 'Tanzania', 'TZ', 255, NULL, NULL),
(217, 'Thailand', 'TH', 66, NULL, NULL),
(218, 'Togo', 'TG', 228, NULL, NULL),
(219, 'Tokelau', 'TK', 690, NULL, NULL),
(220, 'Tonga', 'TO', 676, NULL, NULL),
(221, 'Trinidad And Tobago', 'TT', 1868, NULL, NULL),
(222, 'Tunisia', 'TN', 216, NULL, NULL),
(223, 'Turkey', 'TR', 90, NULL, NULL),
(224, 'Turkmenistan', 'TM', 7370, NULL, NULL),
(225, 'Turks And Caicos Islands', 'TC', 1649, NULL, NULL),
(226, 'Tuvalu', 'TV', 688, NULL, NULL),
(227, 'Uganda', 'UG', 256, NULL, NULL),
(228, 'Ukraine', 'UA', 380, NULL, NULL),
(229, 'United Arab Emirates', 'AE', 971, NULL, NULL),
(230, 'United Kingdom', 'GB', 44, NULL, NULL),
(231, 'United States', 'US', 1, NULL, NULL),
(232, 'United States Minor Outlying Islands', 'UM', 1, NULL, NULL),
(233, 'Uruguay', 'UY', 598, NULL, NULL),
(234, 'Uzbekistan', 'UZ', 998, NULL, NULL),
(235, 'Vanuatu', 'VU', 678, NULL, NULL),
(236, 'Vatican City State (Holy See)', 'VA', 39, NULL, NULL),
(237, 'Venezuela', 'VE', 58, NULL, NULL),
(238, 'Vietnam', 'VN', 84, NULL, NULL),
(239, 'Virgin Islands (British)', 'VG', 1284, NULL, NULL),
(240, 'Virgin Islands (US)', 'VI', 1340, NULL, NULL),
(241, 'Wallis And Futuna Islands', 'WF', 681, NULL, NULL),
(242, 'Western Sahara', 'EH', 212, NULL, NULL),
(243, 'Yemen', 'YE', 967, NULL, NULL),
(244, 'Yugoslavia', 'YU', 38, NULL, NULL),
(245, 'Zambia', 'ZM', 260, NULL, NULL),
(246, 'Zimbabwe', 'ZW', 26, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `currencies`
--

CREATE TABLE `currencies` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `currencies`
--

INSERT INTO `currencies` (`id`, `name`, `icon`, `code`, `created_at`, `updated_at`) VALUES
(1, 'Moroccan Dirham', 'د.م.', 'MAD', NULL, NULL);
(2, 'Euro', '€', 'EUR', NULL, NULL),
(3, 'Australian Dollar', '$', 'AUD', NULL, NULL),
(4, 'Indian Rupee', '₹', 'INR', NULL, NULL),
(5, 'US Dollar', '$', 'USD', NULL, NULL),
(6, 'Japanese Yen', '¥', 'JPY', NULL, NULL),
(7, 'British Pound Sterling', '£', 'GBP', NULL, NULL),
(8, 'Canadian Dollar', '$', 'CAD', NULL, NULL),
(9, 'Kenyan Shilling', 'Ksh', 'KES', NULL, NULL),

-- --------------------------------------------------------

--
-- Table structure for table `domains`
--

CREATE TABLE `domains` (
  `id` int UNSIGNED NOT NULL,
  `domain` varchar(161) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tenant_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(161) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint UNSIGNED NOT NULL,
  `question` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `answer` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `question`, `answer`, `created_at`, `updated_at`) VALUES
(1, 'Can I pull multiple expenses to an invoice?', 'Yes, you can. When you create an invoice, efacture Invoice will prompt all the unbilled expenses associated to the contact (as shown in the image below).', '2025-02-20 11:33:14', '2025-02-20 11:33:14'),
(2, 'How can I convert an estimate into an invoice?', 'To convert an estimate to an invoice, follow the below steps. Click on the Estimates tab on the left pane. Select the the estimate you want to convert to invoice. Click on Convert to invoice.', '2025-02-20 11:33:14', '2025-02-20 11:33:14'),
(3, 'How do I mark a draft as a sent invoice?', 'Once you send a drafted invoice through efacture Invoice, its status is automatically changes to ‘Sent’. Alternatively, you can manually change its delivery status by following these steps.', '2025-02-20 11:33:14', '2025-02-20 11:33:14'),
(4, 'Can I add a new category if needed?', 'Yes, you can. To add a new category, follow the steps mentioned below: Click on the Expenses module on the left sidebar. Click on the +New button.', '2025-02-20 11:33:14', '2025-02-20 11:33:14');

-- --------------------------------------------------------

--
-- Table structure for table `invoice-settings`
--

CREATE TABLE `invoice-settings` (
  `id` bigint UNSIGNED NOT NULL,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `template_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `template_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tenant_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoice-settings`
--

INSERT INTO `invoice-settings` (`id`, `key`, `template_name`, `template_color`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'MoroccoTemplate', 'Morocco', '#000000', '86e51d53-10cd-4918-937a-c2aff34fb7d6', NULL, NULL),
(2, 'newYorkTemplate', 'New York', '#000000', '86e51d53-10cd-4918-937a-c2aff34fb7d6', NULL, NULL),
(3, 'torontoTemplate', 'Toronto', '#000000', '86e51d53-10cd-4918-937a-c2aff34fb7d6', NULL, NULL),
(4, 'rioTemplate', 'Rio', '#000000', '86e51d53-10cd-4918-937a-c2aff34fb7d6', NULL, NULL),
(5, 'londonTemplate', 'London', '#000000', '86e51d53-10cd-4918-937a-c2aff34fb7d6', NULL, NULL),
(6, 'istanbulTemplate', 'Istanbul', '#000000', '86e51d53-10cd-4918-937a-c2aff34fb7d6', NULL, NULL),
(7, 'mumbaiTemplate', 'Mumbai', '#000000', '86e51d53-10cd-4918-937a-c2aff34fb7d6', NULL, NULL),
(8, 'hongKongTemplate', 'Hong Kong', '#000000', '86e51d53-10cd-4918-937a-c2aff34fb7d6', NULL, NULL),
(9, 'tokyoTemplate', 'Tokyo', '#000000', '86e51d53-10cd-4918-937a-c2aff34fb7d6', NULL, NULL),
(10, 'parisTemplate', 'Paris', '#000000', '86e51d53-10cd-4918-937a-c2aff34fb7d6', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` bigint UNSIGNED NOT NULL,
  `invoice_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` bigint UNSIGNED DEFAULT NULL,
  `client_id` bigint UNSIGNED NOT NULL,
  `tenant_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `invoice_date` date NOT NULL,
  `due_date` date NOT NULL,
  `amount` decimal(15,2) DEFAULT NULL,
  `final_amount` decimal(15,2) DEFAULT NULL,
  `discount_type` int NOT NULL DEFAULT '0',
  `discount` double(8,2) NOT NULL DEFAULT '0.00',
  `note` mediumtext COLLATE utf8mb4_unicode_ci,
  `term` mediumtext COLLATE utf8mb4_unicode_ci,
  `currency_id` bigint UNSIGNED DEFAULT NULL,
  `template_id` bigint UNSIGNED DEFAULT NULL,
  `payment_qr_code_id` bigint UNSIGNED DEFAULT NULL,
  `status` int NOT NULL,
  `recurring_status` tinyint(1) NOT NULL DEFAULT '0',
  `recurring_cycle` int DEFAULT NULL,
  `last_recurring_on` date DEFAULT NULL,
  `discount_before_tax` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_items`
--

CREATE TABLE `invoice_items` (
  `id` bigint UNSIGNED NOT NULL,
  `invoice_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED DEFAULT NULL,
  `product_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` double NOT NULL,
  `price` decimal(15,2) DEFAULT NULL,
  `total` decimal(15,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_item_taxes`
--

CREATE TABLE `invoice_item_taxes` (
  `id` bigint UNSIGNED NOT NULL,
  `invoice_item_id` bigint UNSIGNED NOT NULL,
  `tax_id` bigint UNSIGNED NOT NULL,
  `tax` double(8,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_taxes`
--

CREATE TABLE `invoice_taxes` (
  `id` bigint UNSIGNED NOT NULL,
  `invoice_id` bigint UNSIGNED DEFAULT NULL,
  `tax_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(161) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '(DC2Type:guid)',
  `collection_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disk` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `conversions_disk` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` bigint UNSIGNED NOT NULL,
  `manipulations` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `custom_properties` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `generated_conversions` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `responsive_images` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_column` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2025_07_15_000000_create_users_table', 1),
(2, '2025_07_15_000100_create_password_resets_table', 1),
(3, '2025_07_15_000200_create_failed_jobs_table', 1),
(4, '2025_07_15_000300_create_tenants_table', 1),
(5, '2025_07_15_000400_create_domains_table', 1),
(6, '2025_07_15_000500_create_media_table', 1),
(7, '2025_07_15_000600_create_permission_tables', 1),
(8, '2025_07_15_000700_create_categories_table', 1),
(9, '2025_07_15_000800_create_products_table', 1),
(10, '2025_07_15_000900_create_countries_table', 1),
(11, '2025_07_15_001000_create_states_table', 1),
(12, '2025_07_15_001100_create_cities_table', 1),
(13, '2025_07_15_001200_create_clients_table', 1),
(14, '2025_07_15_001300_create_invoices_table', 1),
(15, '2025_07_15_001400_create_invoice_items_table', 1),
(16, '2025_07_15_001500_create_settings_table', 1),
(17, '2025_07_15_001600_create_taxes_table', 1),
(18, '2025_07_15_001700_create_currencies_table', 1),
(19, '2025_07_15_001800_create_transactions_table', 1),
(20, '2025_07_15_001900_create_payments', 1),
(21, '2025_07_15_002000_create_notification', 1),
(22, '2025_07_15_002100_make_optional_field_on_clients_table', 1),
(23, '2025_07_15_002200_rename_transaction_table_stripe_column', 1),
(24, '2025_07_15_002300_invoice_settings', 1),
(25, '2025_07_15_002400_notes_size_increase_in_all_modules', 1),
(26, '2025_07_15_002500_add_template_id_field_in_invoice', 1),
(27, '2025_07_15_002600_change_invoice_template_id_default_value', 1),
(28, '2025_07_15_002700_add_currency_code', 1),
(29, '2025_07_15_002800_change_product_value_data_type', 1),
(30, '2025_07_15_002900_create_invoice_item_taxes_table', 1),
(31, '2025_07_15_003000_remove_tax_field_from_invoice_items_table', 1),
(32, '2025_07_15_003100_create_admin_payment_support', 1),
(33, '2025_07_15_003200_change_description_data_type_in_client_and_products_table', 1),
(34, '2025_07_15_003300_change_invoice_final_amount_float_size', 1),
(35, '2025_07_15_003400_add_dark_mode_field_on_users_table', 1),
(36, '2025_07_15_003500_add_tenant_username_field_on_tenants_table', 1),
(37, '2025_07_15_003600_add_tenant_id_field_on_users_table', 1),
(38, '2025_07_15_003700_add_tenant_id_field_on_clients', 1),
(39, '2025_07_15_003800_add_tenant_id_field_on_notifications', 1),
(40, '2025_07_15_003900_add_tenant_id_field_on_invoices', 1),
(41, '2025_07_15_004000_remove_client_id_filed_on_invoices', 1),
(42, '2025_07_15_004100_add_tenant_id_filed_on_transactions', 1),
(43, '2025_07_15_004200_add_tenant_id_field_on_settings', 1),
(44, '2025_07_15_004300_create_super_admin_settings_table', 1),
(45, '2025_07_15_004400_add_user_id_field_on_invoices', 1),
(46, '2025_07_15_004500_add_tenant_id_field_on_categories', 1),
(47, '2025_07_15_004600_add_tenant_id_field_on_taxes', 1),
(48, '2025_07_15_004700_add_tenant_id_field_on_products', 1),
(49, '2025_07_15_004800_create_billings_table', 1),
(50, '2025_07_15_004900_create_subscription_plans_table', 1),
(51, '2025_07_15_005000_add_tenant_id_filed_on_payments', 1),
(52, '2025_07_15_005100_add_tenant_id_field_on_admin_payments', 1),
(53, '2025_07_15_005200_add_tenant_id_field_on_invoice-settings', 1),
(54, '2025_07_15_005300_create_subscriptions_table', 1),
(55, '2025_07_15_005400_add_payment_mode_field_on_transactions', 1),
(56, '2025_07_15_005500_create_section_ones_table', 1),
(57, '2025_07_15_005600_create_section_twos_table', 1),
(58, '2025_07_15_005700_create_section_threes_table', 1),
(59, '2025_07_15_005800_create_faqs_table', 1),
(60, '2025_07_15_005900_create_admin_testimonials_table', 1),
(61, '2025_07_15_006000_create_super_admin_enquiries_table', 1),
(62, '2025_07_15_006100_create_subscribers_table', 1),
(63, '2025_07_15_006200_add_payment_settings', 1),
(64, '2025_07_15_006300_add_payment_setting_super_admin', 1),
(65, '2025_07_15_006400_add_region_code_field_super_admin_setting', 1),
(66, '2025_07_15_006500_refactor_tenant_id_on_all_tables', 1),
(67, '2025_07_15_006600_add_field_no_of_user_limit_on_subscription_plans', 1),
(68, '2025_07_15_006700_reduce_size_of_index_columns', 1),
(69, '2025_07_15_006800_reduce_length_of_index_column', 1),
(70, '2025_07_15_006900_reduce_unique_index_size', 1),
(71, '2025_07_15_007000_create_admin_currencies_table', 1),
(72, '2025_07_15_007100_add_is_manual_payment_to_transactions__table', 1),
(73, '2025_07_15_007200_add_currency_id_field_on_subscription_plans', 1),
(74, '2025_07_15_007300_add_home_page_support_link_to_super_admin_settings', 1),
(75, '2025_07_15_007400_change_email_and_password_to_users', 1),
(76, '2025_07_15_007500_add_currency_after_field_into_setting_table', 1),
(77, '2025_07_15_007600_add_is_approved_column_in_payments_table', 1),
(78, '2025_07_15_007700_add_auto_approved_setting_field', 1),
(79, '2025_07_15_007800_add_currency_position_key_in_super_admin_setting_table', 1),
(80, '2025_07_15_007900_add_invoice_no_prefix_suffix_field_setting', 1),
(81, '2025_07_15_008000_change_data_type_quantity_field_on_invoice_items', 1),
(82, '2025_07_15_008100_add_currency_id_field_in_invoices', 1),
(83, '2025_07_15_008200_create_quotes_table', 1),
(84, '2025_07_15_008300_create_quote_items', 1),
(85, '2025_07_15_008400_add_field_country_code_in_setting', 1),
(86, '2025_07_15_008500_add_recurring_field_in_invoices', 1),
(87, '2025_07_15_008600_create_tenant_wise_clients_table', 1),
(88, '2025_07_15_008700_move_clients_records_into_tenant_wise_clients_table', 1),
(89, '2025_07_15_008800_create_invoice_taxes_table', 1),
(90, '2025_07_15_008900_run_show_product_description_key_in_invoice_setting_seeder', 1),
(91, '2025_07_15_009000_change_payment_date_column_to_payments', 1),
(92, '2025_07_15_009100_payment_qr_codes', 1),
(93, '2025_07_15_009200_add_payment_qr_code_id_to_invoices_table', 1),
(94, '2025_07_15_009300_create_accounts_table', 1),
(95, '2025_07_15_009400_create_user_settings_table', 1),
(96, '2025_07_15_009500_change_data_type_quantity_field_on_quote_items', 1),
(97, '2025_07_15_009600_rename_password_resets_table', 1),
(98, '2025_07_15_009700_run_default_new_user_settings_table_seeder', 1),
(99, '2025_07_15_009800_add_is_pass_field_in_client_table', 1),
(100, '2025_07_15_009900_add_field_user_id_in_payment_qr_codes_table', 1),
(101, '2025_07_15_010000_run_add_vat_no_label_in_setting_seeder', 1),
(102, '2025_07_15_010100_add_vat_no_field_in_clients_table', 1),
(103, '2025_07_15_010200_run_default_role_seeder', 1),
(104, '2025_07_15_010300_run_default_subscription_plan_seeder', 1),
(105, '2025_07_15_010400_run_default_user_seeder', 1),
(106, '2025_07_15_010500_run_add_address_fields_in_setting_seeder', 1),
(107, '2025_07_15_010600_run_add_paystack_credentials_in_setting_seeder', 1),
(108, '2025_07_15_010700_change_some_fields_data_limit_size', 1),
(109, '2025_07_15_010800_run_default_cookie_warning_seeder', 1),
(110, '2025_07_15_010900_add_company_name_field_in_clients_table', 1),
(111, '2025_07_15_011000_run_invoice_remove_without_client_seeder', 1),
(112, '2025_07_15_011100_add_google_captch_seeder_at_super_admin_table', 1),
(113, '2025_07_15_011200_create_quote_item_taxes_table', 1),
(114, '2025_07_15_011300_create_quote_taxes_table', 1),
(115, '2025_07_15_011400_add_disount_before_tax_field_in_quotes_table', 1),
(116, '2025_07_15_011500_add_disount_before_tax_field_in_invoices_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(161) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(161) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(3, 'App\\Models\\User', 3);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint UNSIGNED NOT NULL,
  `type` int NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `tenant_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `text` text COLLATE utf8mb4_unicode_ci,
  `meta` text COLLATE utf8mb4_unicode_ci,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(161) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint UNSIGNED NOT NULL,
  `invoice_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `tenant_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_mode` int NOT NULL,
  `amount` double(8,2) NOT NULL,
  `payment_date` datetime NOT NULL DEFAULT '2025-02-20 00:00:00',
  `transaction_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` mediumtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_approved` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_qr_codes`
--

CREATE TABLE `payment_qr_codes` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `display_name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'manage_user', 'Manage User', 'web', '2025-07-20 11:33:12', '2025-07-20 11:33:12'),
(2, 'manage_roles', 'Manage Roles', 'web', '2025-07-20 11:33:12', '2025-07-20 11:33:12');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `tenant_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit_price` double NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quotes`
--

CREATE TABLE `quotes` (
  `id` bigint UNSIGNED NOT NULL,
  `quote_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_id` bigint UNSIGNED NOT NULL,
  `tenant_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quote_date` date NOT NULL,
  `due_date` date NOT NULL,
  `amount` decimal(15,2) DEFAULT NULL,
  `final_amount` decimal(15,2) DEFAULT NULL,
  `discount_type` int NOT NULL DEFAULT '0',
  `discount` double(8,2) NOT NULL DEFAULT '0.00',
  `note` text COLLATE utf8mb4_unicode_ci,
  `term` text COLLATE utf8mb4_unicode_ci,
  `template_id` bigint UNSIGNED DEFAULT NULL,
  `recurring` int NOT NULL DEFAULT '0',
  `status` int NOT NULL,
  `discount_before_tax` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quote_items`
--

CREATE TABLE `quote_items` (
  `id` bigint UNSIGNED NOT NULL,
  `quote_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED DEFAULT NULL,
  `product_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` double NOT NULL,
  `price` decimal(15,2) DEFAULT NULL,
  `total` decimal(15,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quote_item_taxes`
--

CREATE TABLE `quote_item_taxes` (
  `id` bigint UNSIGNED NOT NULL,
  `quote_item_id` bigint UNSIGNED DEFAULT NULL,
  `tax_id` bigint UNSIGNED NOT NULL,
  `tax` double(8,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quote_taxes`
--

CREATE TABLE `quote_taxes` (
  `id` bigint UNSIGNED NOT NULL,
  `quote_id` bigint UNSIGNED DEFAULT NULL,
  `tax_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `guard_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `display_name`, `is_default`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'super_admin', 'Super Admin', 1, 'web', '2025-07-20 11:33:10', '2025-07-20 11:33:10'),
(2, 'admin', 'Admin', 1, 'web', '2025-07-20 11:33:11', '2025-07-20 11:33:11'),
(3, 'client', 'Client', 1, 'web', '2025-07-20 11:33:11', '2025-07-20 11:33:11');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 2),
(2, 2);

-- --------------------------------------------------------

--
-- Table structure for table `section_ones`
--

CREATE TABLE `section_ones` (
  `id` bigint UNSIGNED NOT NULL,
  `text_main` varchar(45) COLLATE utf8mb4_unicode_ci NOT NULL,
  `text_secondary` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `img_url_one` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `section_ones`
--

INSERT INTO `section_ones` (`id`, `text_main`, `text_secondary`, `img_url_one`, `created_at`, `updated_at`) VALUES
(1, 'Free invoicing software for small businesses', 'Efacture-Morocco is an online invoicing software that helps you create professional invoices, send payment reminders, track your expenses, log your work hours, and get paid faster', '/landing-page/images/hero-image.png', '2025-08-29 14:20:35', '2025-08-29 14:20:35');


-- --------------------------------------------------------

--
-- Table structure for table `section_threes`
--

CREATE TABLE `section_threes` (
  `id` bigint UNSIGNED NOT NULL,
  `text_main` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `text_secondary` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `img_url` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `text_one` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `text_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `text_three` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `text_one_secondary` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `text_two_secondary` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `text_three_secondary` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `section_threes`
--

INSERT INTO `section_threes` (`id`, `text_main`, `text_secondary`, `img_url`, `text_one`, `text_two`, `text_three`, `text_one_secondary`, `text_two_secondary`, `text_three_secondary`, `created_at`, `updated_at`) VALUES
(1, 'APP FEATURES', 'Professional invoices', '/landing-page/images/app-features.png', 'Create multilingual and multicurrency invoices', 'Print and share invoice with ease', 'Get real-time invoice reports', 'Send invoices to your customers in their currency, make base currency adjustments, and easily analyze the revalued balances.', 'Sharing invoices is effortless using efacture Invoice—create clones, print out a copy, or simply email them.', 'Run real-time reports on your sales, expenses and tax summary.', '2025-07-20 11:33:14', '2025-07-20 11:33:14');

-- --------------------------------------------------------

--
-- Table structure for table `section_twos`
--

CREATE TABLE `section_twos` (
  `id` bigint UNSIGNED NOT NULL,
  `text_main` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `text_secondary` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_one_text` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_one_text_secondary` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_two_text` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_two_text_secondary` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_three_text` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_three_text_secondary` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_four_text` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_four_text_secondary` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_five_text` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_five_text_secondary` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_six_text` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_six_text_secondary` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `section_twos`
--

INSERT INTO `section_twos` (`id`, `text_main`, `text_secondary`, `card_one_text`, `card_one_text_secondary`, `card_two_text`, `card_two_text_secondary`, `card_three_text`, `card_three_text_secondary`, `card_four_text`, `card_four_text_secondary`, `card_five_text`, `card_five_text_secondary`, `card_six_text`, `card_six_text_secondary`, `created_at`, `updated_at`) VALUES
(1, 'Invoice, the smart way', 'Create professional invoices', 'Faster online invoice payments', 'Set up your preferred payment gateway, and start accepting card payments to instantly increase your cash flow.', '\nSend friendly payment reminders', 'Automate payment reminders and get paid on time. You can also send personalized thank you notes when you receive payments.', 'Manage credits, refund payments', 'Need to issue a refund or make adjustments for an overpaid invoice? No problem! Just create a credit note and apply.', 'Run online payment reports', 'Instantly find out which customer is slow to pay and which invoices have already been paid. Also run detailed reports.', '\nSend professional estimates', 'Choose your favorite theme from our template gallery, and make it your own before you send it to a client.', 'Invoice Template', 'We are supporting the beautiful invoice template, which is used when you print the invoice template. You can manage the downloaded invoice format by using this interface.', '2025-07-20 11:33:14', '2025-07-20 11:33:14');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint UNSIGNED NOT NULL,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `tenant_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'app_name', '', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(2, 'app_logo', '', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(3, 'company_name', '', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(5, 'date_format', 'Y.m.d', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(6, 'time_format', '0', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(7, 'time_zone', '', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(8, 'current_currency', '3', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(9, 'decimal_separator', '.', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(10, 'thousand_separator', ',', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(11, 'mail_notification', '1', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(12, 'company_address', '', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(13, 'company_phone', '', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(14, 'stripe_key', '', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(15, 'stripe_secret', '', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(16, 'paypal_client_id', '', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(17, 'paypal_secret', '', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(18, 'razorpay_key', '', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(19, 'razorpay_secret', '', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(20, 'stripe_enabled', '0', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(21, 'paypal_enabled', '0', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(22, 'razorpay_enabled', '0', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(23, 'favicon_icon', '', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(24, 'default_invoice_template', 'MoroccoTemplate', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(25, 'default_invoice_color', '#040404', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(26, 'show_product_description', '0', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(27, 'currency_after_amount', '1', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(28, 'payment_auto_approved', '1', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(29, 'invoice_no_prefix', NULL, '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(30, 'invoice_no_suffix', NULL, '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(31, 'country_code', 'MA', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(32, 'city', 'Casablanca', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(33, 'state', 'Casablanca-Settat', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(34, 'country', 'Maroc', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(35, 'zipcode', '20000', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(36, 'fax_no', '+212 5XXXXXXX', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(37, 'show_additional_address_in_invoice', '0', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(38, 'paystack_key', '', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(39, 'paystack_secret', '', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(40, 'paystack_enabled', '0', '86e51d53-10cd-4918-937a-c2aff34fb7d6', '2025-02-20 11:33:11', '2025-02-20 11:33:11');

-- --------------------------------------------------------

--
-- Table structure for table `states`
--

CREATE TABLE `states` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(170) COLLATE utf8mb4_unicode_ci NOT NULL,
  `country_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `states`
--

INSERT INTO `states` (`id`, `name`, `country_id`, `created_at`, `updated_at`) VALUES
(1, 'Andaman and Nicobar Islands', 101, NULL, NULL),


-- --------------------------------------------------------

--
-- Table structure for table `subscribers`
--

CREATE TABLE `subscribers` (
  `id` bigint UNSIGNED NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscriptions`
--

CREATE TABLE `subscriptions` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `subscription_plan_id` bigint UNSIGNED DEFAULT NULL,
  `transaction_id` bigint UNSIGNED DEFAULT NULL,
  `plan_amount` double(8,2) DEFAULT '0.00',
  `plan_frequency` int NOT NULL DEFAULT '1' COMMENT '1 = Month, 2 = Year',
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `trial_ends_at` datetime DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscriptions`
--

INSERT INTO `subscriptions` (`id`, `user_id`, `subscription_plan_id`, `transaction_id`, `plan_amount`, `plan_frequency`, `start_date`, `end_date`, `trial_ends_at`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 1, NULL, 10.00, 1, '2025-02-20 17:03:11', '2025-02-27 17:03:11', '2025-02-27 17:03:11', 1, '2025-02-20 11:33:11', '2025-02-20 11:33:11');

-- --------------------------------------------------------

--
-- Table structure for table `subscription_plans`
--

CREATE TABLE `subscription_plans` (
  `id` bigint UNSIGNED NOT NULL,
  `currency` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'usd',
  `currency_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` double(8,2) DEFAULT '0.00',
  `frequency` int NOT NULL DEFAULT '1' COMMENT '1 = Month, 2 = Year',
  `is_default` int NOT NULL DEFAULT '0',
  `trial_days` int NOT NULL DEFAULT '0' COMMENT 'Default validity will be 7 trial days',
  `client_limit` bigint NOT NULL DEFAULT '5',
  `invoice_limit` bigint NOT NULL DEFAULT '5',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscription_plans`
--

INSERT INTO `subscription_plans` (`id`, `currency`, `currency_id`, `name`, `price`, `frequency`, `is_default`, `trial_days`, `client_limit`, `invoice_limit`, `created_at`, `updated_at`) VALUES
(1, 'MAD', 4, 'Standard', 100.00, 1, 1, 7, 5, 5, '2025-02-20 11:33:11', '2025-02-20 11:33:11');

-- --------------------------------------------------------

--
-- Table structure for table `super_admin_enquiries`
--

CREATE TABLE `super_admin_enquiries` (
  `id` bigint UNSIGNED NOT NULL,
  `full_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `super_admin_settings`
--

CREATE TABLE `super_admin_settings` (
  `id` bigint UNSIGNED NOT NULL,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `super_admin_settings`
--

INSERT INTO `super_admin_settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'stripe_key', '', '2025-02-20 11:33:08', '2025-02-20 11:33:08'),
(2, 'stripe_secret', '', '2025-02-20 11:33:08', '2025-02-20 11:33:08'),
(3, 'paypal_client_id', '', '2025-02-20 11:33:08', '2025-02-20 11:33:08'),
(4, 'paypal_secret', '', '2025-02-20 11:33:08', '2025-02-20 11:33:08'),
(5, 'razorpay_key', '', '2025-02-20 11:33:08', '2025-02-20 11:33:08'),
(6, 'razorpay_secret', '', '2025-02-20 11:33:08', '2025-02-20 11:33:08'),
(7, 'stripe_enabled', '0', '2025-02-20 11:33:08', '2025-02-20 11:33:08'),
(8, 'paypal_enabled', '0', '2025-02-20 11:33:08', '2025-02-20 11:33:08'),
(9, 'razorpay_enabled', '0', '2025-02-20 11:33:08', '2025-02-20 11:33:08'),
(10, 'region_code', '91', '2025-02-20 11:33:08', '2025-02-20 11:33:08'),
(11, 'home_page_support_link', NULL, '2025-02-20 11:33:09', '2025-02-20 11:33:09'),
(12, 'currency_after_amount', '1', '2025-02-20 11:33:09', '2025-02-20 11:33:09'),
(13, 'vat_no_label', 'GSTIN', '2025-02-20 11:33:10', '2025-02-20 11:33:10'),
(14, 'paystack_key', '', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(15, 'paystack_secret', '', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(16, 'paystack_enabled', '0', '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(17, 'show_cookie', '1', '2025-02-20 11:33:12', '2025-02-20 11:33:12'),
(18, 'cookie_warning', 'Your experience on this site will be improved by allowing cookies.', '2025-02-20 11:33:12', '2025-02-20 11:33:12'),
(19, 'enable_google_recaptcha', '0', '2025-02-20 11:33:12', '2025-02-20 11:33:12'),
(20, 'google_captcha_key', NULL, '2025-02-20 11:33:12', '2025-02-20 11:33:12'),
(21, 'google_captcha_secret', NULL, '2025-02-20 11:33:12', '2025-02-20 11:33:12'),
(22, 'app_name', 'efacture Maroc', '2025-02-20 11:33:14', '2025-02-20 11:33:14'),
(23, 'app_logo', 'assets/images/efacture.png', '2025-02-20 11:33:14', '2025-02-20 11:33:14'),
(24, 'favicon_icon', 'images/favicon.png', '2025-02-20 11:33:14', '2025-02-20 11:33:14'),
(25, 'plan_expire_notification', '6', '2025-02-20 11:33:14', '2025-02-20 11:33:14'),
(26, 'footer_text', 'With over 10 years of experience and expertise across various technologies, we have consistently delivered scalable, high-quality products. Our focus is not only on building solutions for our clients but also on creating lasting value through innovation and precision.', '2025-02-20 11:33:14', '2025-02-20 11:33:14'),
(27, 'address', 'Rue Soumaya, Résidence Shehrazade 3, 5ᵉ étage, N° 22, Palmiers – Casablanca', '2025-02-20 11:33:14', '2025-02-20 11:33:14'),
(28, 'email', 'contact@efacture-maroc.com', '2025-02-20 11:33:14', '2025-02-20 11:33:14'),
(29, 'phone', '+212 222222222', '2025-02-20 11:33:14', '2025-02-20 11:33:14'),
(30, 'facebook_url', 'https://www.facebook.com/efacture-maroc/', '2025-02-20 11:33:14', '2025-02-20 11:33:14'),
(31, 'twitter_url', 'https://X.com/efacture-maroc?lang=en', '2025-02-20 11:33:14', '2025-02-20 11:33:14'),
(32, 'youtube_url', 'https://www.youtube.com/?hl=en', '2025-02-20 11:33:14', '2025-02-20 11:33:14'),
(33, 'linkedin_url', 'https://www.linkedin.com/organization-guest/company/efacture-maroc?);

-- --------------------------------------------------------

--
-- Table structure for table `taxes`
--

CREATE TABLE `taxes` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` double NOT NULL,
  `tenant_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tenants`
--

CREATE TABLE `tenants` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tenant_username` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `data` longtext COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tenants`
--

INSERT INTO `tenants` (`id`, `tenant_username`, `created_at`, `updated_at`, `data`) VALUES
('86e51d53-10cd-4918-937a-c2aff34fb7d6', '', '2025-02-20 11:33:11', '2025-02-20 11:33:11', '{\"tenant_username\":\"admin\"}'),
('8c96f16d-3075-4509-8878-ef1adc8268fa', '', '2025-02-20 11:33:11', '2025-02-20 11:33:11', '{\"tenant_username\":\"superadmin\"}'),
('baf33f7d-ef65-4997-b2ca-1d6233b9990b', '', '2025-02-20 11:33:11', '2025-02-20 11:33:11', '{\"tenant_username\":\"client\"}');

-- --------------------------------------------------------

--
-- Table structure for table `tenant_wise_clients`
--

CREATE TABLE `tenant_wise_clients` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `client_id` bigint UNSIGNED DEFAULT NULL,
  `tenant_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `transaction_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tenant_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_mode` int DEFAULT NULL,
  `amount` double(8,2) NOT NULL,
  `user_id` int NOT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_manual_payment` bigint UNSIGNED DEFAULT '0',
  `meta` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `first_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `region_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `language` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'en',
  `dark_mode` tinyint(1) NOT NULL DEFAULT '0',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tenant_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `email`, `contact`, `region_code`, `status`, `language`, `dark_mode`, `email_verified_at`, `password`, `tenant_id`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Super', 'Admin', 'superadmin@efacture-maroc.com', NULL, NULL, 1, 'en', 0, '2025-02-20 11:33:11', '$2y$10$gVxug8kNjbQOWlNBdbSgJeIuKwT85An21kE8v/NP5kNkRFTrUIqqG', '8c96f16d-3075-4509-8878-ef1adc8268fa', NULL, '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(2, 'Admin', 'Admin', 'admin@efacture-maroc.com', NULL, NULL, 1, 'en', 0, '2025-02-20 11:33:11', '$2y$10$vR9nBvr7gxdtKM1/.dfh0uvlR.nQl7YLgmhIhiFTDhy0qDrJ3cZiu', '86e51d53-10cd-4918-937a-c2aff34fb7d6', NULL, '2025-02-20 11:33:11', '2025-02-20 11:33:11'),
(3, 'Client', 'Invoice', 'client@efacture-maroc.com', NULL, NULL, 1, 'en', 0, '2025-02-20 11:33:11', '$2y$10$QxCRVqa1BCWxqDsdrjSLbOB8bi.dkyFQ8a1wIeoQs.1SKTdc6K2K2', 'baf33f7d-ef65-4997-b2ca-1d6233b9990b', NULL, '2025-02-20 11:33:11', '2025-02-20 11:33:11');

-- --------------------------------------------------------

--
-- Table structure for table `user_settings`
--

CREATE TABLE `user_settings` (
  `id` bigint UNSIGNED NOT NULL,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_settings`
--

INSERT INTO `user_settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'app_name', 'efacture', '2025-02-20 11:33:10', '2025-02-20 11:33:10'),
(2, 'app_logo', 'assets/images/efacture.png', '2025-02-20 11:33:10', '2025-02-20 11:33:10'),
(3, 'company_name', 'efacture-maroc', '2025-02-20 11:33:10', '2025-02-20 11:33:10'),
(4, 'country_code', 'MA', '2025-02-20 11:33:10', '2025-02-20 11:33:10'),
(5, 'company_phone', '6222222222', '2025-02-20 11:33:10', '2025-02-20 11:33:10'),
(6, 'date_format', 'Y.m.d', '2025-02-20 11:33:10', '2025-02-20 11:33:10'),
(7, 'time_zone', '', '2025-02-20 11:33:10', '2025-02-20 11:33:10'),
(8, 'favicon_icon', 'images/favicon.png', '2025-02-20 11:33:10', '2025-02-20 11:33:10');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin_currencies`
--
ALTER TABLE `admin_currencies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin_payments`
--
ALTER TABLE `admin_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `admin_payments_invoice_id_foreign` (`invoice_id`),
  ADD KEY `admin_payments_payment_id_foreign` (`payment_id`),
  ADD KEY `admin_payments_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `admin_testimonials`
--
ALTER TABLE `admin_testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `billings`
--
ALTER TABLE `billings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categories_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cities_state_id_foreign` (`state_id`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `clients_user_id_foreign` (`user_id`),
  ADD KEY `clients_country_id_foreign` (`country_id`),
  ADD KEY `clients_state_id_foreign` (`state_id`),
  ADD KEY `clients_city_id_foreign` (`city_id`),
  ADD KEY `clients_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `countries_name_unique` (`name`),
  ADD UNIQUE KEY `countries_short_code_unique` (`short_code`);

--
-- Indexes for table `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `domains`
--
ALTER TABLE `domains`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `domains_domain_unique` (`domain`),
  ADD KEY `domains_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `invoice-settings`
--
ALTER TABLE `invoice-settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_settings_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoices_template_id_foreign` (`template_id`),
  ADD KEY `invoices_tenant_id_foreign` (`tenant_id`),
  ADD KEY `invoices_client_id_foreign` (`client_id`),
  ADD KEY `invoices_currency_id_foreign` (`currency_id`),
  ADD KEY `invoices_parent_id_foreign` (`parent_id`),
  ADD KEY `invoices_payment_qr_code_id_foreign` (`payment_qr_code_id`);

--
-- Indexes for table `invoice_items`
--
ALTER TABLE `invoice_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_items_invoice_id_foreign` (`invoice_id`),
  ADD KEY `invoice_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `invoice_item_taxes`
--
ALTER TABLE `invoice_item_taxes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_item_taxes_invoice_item_id_foreign` (`invoice_item_id`);

--
-- Indexes for table `invoice_taxes`
--
ALTER TABLE `invoice_taxes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_taxes_invoice_id_foreign` (`invoice_id`),
  ADD KEY `invoice_taxes_tax_id_foreign` (`tax_id`);

--
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `media_uuid_unique` (`uuid`),
  ADD KEY `media_model_type_model_id_index` (`model_type`,`model_id`);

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
  ADD KEY `notifications_user_id_foreign` (`user_id`),
  ADD KEY `notifications_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payments_invoice_id_foreign` (`invoice_id`),
  ADD KEY `payments_user_id_foreign` (`user_id`),
  ADD KEY `payments_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `payment_qr_codes`
--
ALTER TABLE `payment_qr_codes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payment_qr_codes_user_id_foreign` (`user_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `quotes`
--
ALTER TABLE `quotes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quotes_client_id_foreign` (`client_id`),
  ADD KEY `quotes_tenant_id_foreign` (`tenant_id`),
  ADD KEY `quotes_template_id_foreign` (`template_id`);

--
-- Indexes for table `quote_items`
--
ALTER TABLE `quote_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quote_items_quote_id_foreign` (`quote_id`),
  ADD KEY `quote_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `quote_item_taxes`
--
ALTER TABLE `quote_item_taxes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quote_item_taxes_quote_item_id_foreign` (`quote_item_id`);

--
-- Indexes for table `quote_taxes`
--
ALTER TABLE `quote_taxes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quote_taxes_quote_id_foreign` (`quote_id`),
  ADD KEY `quote_taxes_tax_id_foreign` (`tax_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `section_ones`
--
ALTER TABLE `section_ones`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `section_threes`
--
ALTER TABLE `section_threes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `section_twos`
--
ALTER TABLE `section_twos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `settings_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `states`
--
ALTER TABLE `states`
  ADD PRIMARY KEY (`id`),
  ADD KEY `states_country_id_foreign` (`country_id`);

--
-- Indexes for table `subscribers`
--
ALTER TABLE `subscribers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subscriptions_user_id_foreign` (`user_id`),
  ADD KEY `subscriptions_subscription_plan_id_foreign` (`subscription_plan_id`),
  ADD KEY `subscriptions_transaction_id_foreign` (`transaction_id`);

--
-- Indexes for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subscription_plans_currency_id_foreign` (`currency_id`);

--
-- Indexes for table `super_admin_enquiries`
--
ALTER TABLE `super_admin_enquiries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `super_admin_settings`
--
ALTER TABLE `super_admin_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `taxes`
--
ALTER TABLE `taxes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `taxes_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `tenants`
--
ALTER TABLE `tenants`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tenant_wise_clients`
--
ALTER TABLE `tenant_wise_clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tenant_wise_clients_user_id_foreign` (`user_id`),
  ADD KEY `tenant_wise_clients_client_id_foreign` (`client_id`),
  ADD KEY `tenant_wise_clients_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `user_settings`
--
ALTER TABLE `user_settings`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `admin_currencies`
--
ALTER TABLE `admin_currencies`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `admin_payments`
--
ALTER TABLE `admin_payments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `admin_testimonials`
--
ALTER TABLE `admin_testimonials`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `billings`
--
ALTER TABLE `billings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48357;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=247;

--
-- AUTO_INCREMENT for table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `domains`
--
ALTER TABLE `domains`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `invoice-settings`
--
ALTER TABLE `invoice-settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoice_items`
--
ALTER TABLE `invoice_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoice_item_taxes`
--
ALTER TABLE `invoice_item_taxes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoice_taxes`
--
ALTER TABLE `invoice_taxes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=117;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payment_qr_codes`
--
ALTER TABLE `payment_qr_codes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quotes`
--
ALTER TABLE `quotes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quote_items`
--
ALTER TABLE `quote_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quote_item_taxes`
--
ALTER TABLE `quote_item_taxes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quote_taxes`
--
ALTER TABLE `quote_taxes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `section_ones`
--
ALTER TABLE `section_ones`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `section_threes`
--
ALTER TABLE `section_threes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `section_twos`
--
ALTER TABLE `section_twos`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `states`
--
ALTER TABLE `states`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4122;

--
-- AUTO_INCREMENT for table `subscribers`
--
ALTER TABLE `subscribers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscriptions`
--
ALTER TABLE `subscriptions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `super_admin_enquiries`
--
ALTER TABLE `super_admin_enquiries`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `super_admin_settings`
--
ALTER TABLE `super_admin_settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `taxes`
--
ALTER TABLE `taxes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tenant_wise_clients`
--
ALTER TABLE `tenant_wise_clients`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_settings`
--
ALTER TABLE `user_settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin_payments`
--
ALTER TABLE `admin_payments`
  ADD CONSTRAINT `admin_payments_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `admin_payments_payment_id_foreign` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `admin_payments_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `cities`
--
ALTER TABLE `cities`
  ADD CONSTRAINT `cities_state_id_foreign` FOREIGN KEY (`state_id`) REFERENCES `states` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `clients`
--
ALTER TABLE `clients`
  ADD CONSTRAINT `clients_city_id_foreign` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `clients_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `clients_state_id_foreign` FOREIGN KEY (`state_id`) REFERENCES `states` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `clients_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `clients_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `domains`
--
ALTER TABLE `domains`
  ADD CONSTRAINT `domains_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoice-settings`
--
ALTER TABLE `invoice-settings`
  ADD CONSTRAINT `invoice_settings_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `invoices_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `invoices` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  ADD CONSTRAINT `invoices_payment_qr_code_id_foreign` FOREIGN KEY (`payment_qr_code_id`) REFERENCES `payment_qr_codes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_template_id_foreign` FOREIGN KEY (`template_id`) REFERENCES `invoice-settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoice_items`
--
ALTER TABLE `invoice_items`
  ADD CONSTRAINT `invoice_items_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoice_item_taxes`
--
ALTER TABLE `invoice_item_taxes`
  ADD CONSTRAINT `invoice_item_taxes_invoice_item_id_foreign` FOREIGN KEY (`invoice_item_id`) REFERENCES `invoice_items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoice_taxes`
--
ALTER TABLE `invoice_taxes`
  ADD CONSTRAINT `invoice_taxes_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_taxes_tax_id_foreign` FOREIGN KEY (`tax_id`) REFERENCES `taxes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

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
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payment_qr_codes`
--
ALTER TABLE `payment_qr_codes`
  ADD CONSTRAINT `payment_qr_codes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `products_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `quotes`
--
ALTER TABLE `quotes`
  ADD CONSTRAINT `quotes_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `quotes_template_id_foreign` FOREIGN KEY (`template_id`) REFERENCES `invoice-settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `quotes_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `quote_items`
--
ALTER TABLE `quote_items`
  ADD CONSTRAINT `quote_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `quote_items_quote_id_foreign` FOREIGN KEY (`quote_id`) REFERENCES `quotes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `quote_item_taxes`
--
ALTER TABLE `quote_item_taxes`
  ADD CONSTRAINT `quote_item_taxes_quote_item_id_foreign` FOREIGN KEY (`quote_item_id`) REFERENCES `quote_items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `quote_taxes`
--
ALTER TABLE `quote_taxes`
  ADD CONSTRAINT `quote_taxes_quote_id_foreign` FOREIGN KEY (`quote_id`) REFERENCES `quotes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `quote_taxes_tax_id_foreign` FOREIGN KEY (`tax_id`) REFERENCES `taxes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `settings`
--
ALTER TABLE `settings`
  ADD CONSTRAINT `settings_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `states`
--
ALTER TABLE `states`
  ADD CONSTRAINT `states_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD CONSTRAINT `subscriptions_subscription_plan_id_foreign` FOREIGN KEY (`subscription_plan_id`) REFERENCES `subscription_plans` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `subscriptions_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `subscriptions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  ADD CONSTRAINT `subscription_plans_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `admin_currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `taxes`
--
ALTER TABLE `taxes`
  ADD CONSTRAINT `taxes_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tenant_wise_clients`
--
ALTER TABLE `tenant_wise_clients`
  ADD CONSTRAINT `tenant_wise_clients_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tenant_wise_clients_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tenant_wise_clients_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
