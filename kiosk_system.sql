-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 25, 2025 at 06:03 AM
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
-- Database: `kiosk_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_log`
--

CREATE TABLE `activity_log` (
  `log_id` int(11) NOT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `endpoint` varchar(255) NOT NULL,
  `details` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_log`
--

INSERT INTO `activity_log` (`log_id`, `staff_id`, `action`, `endpoint`, `details`, `created_at`) VALUES
(1, 1228, 'Login Success', 'login.php', '1228', '2025-09-27 03:59:36'),
(2, 1228, 'Order Received', 'receiveOrder.php', '{\"orders\":{\"Checkyn\":{\"quantity\":5,\"price\":10}},\"totalPrice\":50,\"paymentMethod\":\"CASH\"}', '2025-09-27 04:03:31'),
(3, 1228, 'Order Approved', 'processOrder.php', '{\"orderId\":47,\"status\":\"approved\"}', '2025-09-27 04:03:45'),
(4, 1228, 'Order Received', 'receiveOrder.php', '{\"orders\":{\"Peep See\":{\"quantity\":1,\"price\":15}},\"totalPrice\":15,\"paymentMethod\":\"CASH\"}', '2025-09-27 04:09:44'),
(5, 1228, 'Order Approved', 'processOrder.php', '{\"orderId\":48,\"status\":\"approved\"}', '2025-09-27 04:09:49'),
(6, 1228, 'Order Received', 'receiveOrder.php', '{\"orders\":{\"Checkyn\":{\"quantity\":5,\"price\":10}},\"totalPrice\":50,\"paymentMethod\":\"CASH\"}', '2025-09-27 04:12:46'),
(7, 1228, 'Order Approved', 'processOrder.php', '{\"orderId\":49,\"status\":\"approved\"}', '2025-09-27 04:12:50'),
(8, 1228, 'Order Received', 'receiveOrder.php', '{\"orders\":{\"GurrLick Afraid Sheckan\":{\"quantity\":1,\"price\":25}},\"totalPrice\":25,\"paymentMethod\":\"CASH\"}', '2025-09-27 04:21:21'),
(9, NULL, 'Login Failed', 'login.php', 'shiku', '2025-09-27 04:25:02'),
(10, 1228, 'Login Success', 'login.php', '1228', '2025-09-27 04:25:15'),
(11, 1228, 'Order Received', 'receiveOrder.php', '{\"orders\":{\"SpySea Checkyn\":{\"quantity\":1,\"price\":10}},\"totalPrice\":10,\"paymentMethod\":\"CASH\"}', '2025-09-27 04:40:02'),
(12, 1228, 'Order Received', 'receiveOrder.php', '{\"orders\":{\"Shoe-May\":{\"quantity\":6,\"price\":5}},\"totalPrice\":30,\"paymentMethod\":\"CASH\"}', '2025-09-27 04:51:42'),
(13, 1228, 'Login Success', 'login.php', '1228', '2025-10-23 14:46:06'),
(14, 1228, 'Logout', 'logout.php', '1228', '2025-10-23 14:48:44'),
(15, 1228, 'Login Success', 'login.php', '1228', '2025-10-23 14:49:00'),
(16, 1228, 'Order Received', 'receiveOrder.php', '{\"orders\":{\"BowPeace\":{\"quantity\":5,\"price\":10}},\"totalPrice\":50,\"paymentMethod\":\"CASH\"}', '2025-10-23 14:51:24'),
(17, 1228, 'Order Received', 'receiveOrder.php', '{\"orders\":{\"Steph Chick Curry\":{\"quantity\":3,\"price\":10}},\"totalPrice\":30,\"paymentMethod\":\"CASH\"}', '2025-10-23 15:15:58'),
(18, 1228, 'Order Received', 'receiveOrder.php', '{\"orders\":{\"Peep See\":{\"quantity\":4,\"price\":15}},\"totalPrice\":60,\"paymentMethod\":\"CASH\"}', '2025-10-23 15:23:09'),
(19, 1228, 'Order Received', 'receiveOrder.php', '{\"orders\":{\"AFraid Sheckan\":{\"quantity\":6,\"price\":25}},\"totalPrice\":150,\"paymentMethod\":\"CASH\"}', '2025-10-23 15:24:54'),
(20, 1228, 'Logout', 'logout.php', '1228', '2025-10-23 15:36:55'),
(21, 1228, 'Login Success', 'login.php', '1228', '2025-10-23 15:37:01'),
(22, 1228, 'Order Received', 'receiveOrder.php', '{\"orders\":{\"Checkyn\":{\"quantity\":1,\"price\":10}},\"totalPrice\":10,\"paymentMethod\":\"CASH\"}', '2025-10-23 15:59:13'),
(23, 1228, 'Order Received', 'receiveOrder.php', '{\"orders\":{\"Checkyn\":{\"quantity\":1,\"price\":10}},\"totalPrice\":10,\"paymentMethod\":\"CASH\"}', '2025-10-23 15:59:15'),
(24, 1228, 'Logout', 'logout.php', '1228', '2025-10-23 16:04:43'),
(25, 1228, 'Login Success', 'login.php', '1228', '2025-10-23 16:07:45'),
(26, 1228, 'Order Received', 'receiveOrder.php', '{\"orders\":{\"SpySea Checkyn\":{\"quantity\":3,\"price\":10}},\"totalPrice\":30,\"paymentMethod\":\"CASH\"}', '2025-10-23 16:08:42'),
(27, 1228, 'Logout', 'logout.php', '1228', '2025-10-23 16:10:07'),
(28, 1228, 'Login Success', 'login.php', '1228', '2025-10-25 03:57:17'),
(29, 1228, 'Order Received', 'receiveOrder.php', '{\"orders\":{\"Checkyn\":{\"quantity\":5,\"price\":10}},\"totalPrice\":50,\"paymentMethod\":\"CASH\"}', '2025-10-25 03:58:07'),
(30, 1228, 'Logout', 'logout.php', '1228', '2025-10-25 04:00:51');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `CustomerID` int(11) NOT NULL,
  `Name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `daily_sales`
--

CREATE TABLE `daily_sales` (
  `SummaryID` int(11) NOT NULL,
  `Date` date NOT NULL,
  `TotalSales` decimal(10,2) NOT NULL DEFAULT 0.00,
  `TotalOrders` int(11) NOT NULL DEFAULT 0,
  `CashSales` decimal(10,2) NOT NULL DEFAULT 0.00,
  `CardSales` decimal(10,2) NOT NULL DEFAULT 0.00,
  `MobileSales` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `daily_sales`
--

INSERT INTO `daily_sales` (`SummaryID`, `Date`, `TotalSales`, `TotalOrders`, `CashSales`, `CardSales`, `MobileSales`, `created_at`, `updated_at`) VALUES
(1, '2025-09-27', 140.00, 4, 0.00, 0.00, 0.00, '2025-09-27 04:03:31', '2025-09-27 04:21:21');

-- --------------------------------------------------------

--
-- Table structure for table `menuitem`
--

CREATE TABLE `menuitem` (
  `ItemID` int(11) NOT NULL,
  `CategoryID` int(11) DEFAULT NULL,
  `Category` varchar(100) DEFAULT NULL,
  `Name` varchar(225) DEFAULT NULL,
  `Price` decimal(10,2) DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `imagePath` varchar(225) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `Status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menuitem`
--

INSERT INTO `menuitem` (`ItemID`, `CategoryID`, `Category`, `Name`, `Price`, `Description`, `imagePath`, `quantity`, `Status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Toppings', 'Checkyn', 10.00, NULL, '../../../Image_source/chicken_pastil.jpg', 40, 'active', '2025-05-16 13:51:37', '2025-10-23 16:04:33'),
(2, 1, 'Toppings', 'SpySea Checkyn', 10.00, NULL, '../../../Image_source/spicychicken_pastil.jpg', 50, 'active', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(3, 1, 'Toppings', 'Steph Chick Curry', 10.00, NULL, '../../../Image_source/curry_pastil.jpg', 50, 'active', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(4, 1, 'Toppings', 'Aye-Doe-Buh', 10.00, NULL, '../../../Image_source/adobo_pastil.jpg', 50, 'active', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(6, 2, 'Viands', 'GurrLick Afraid Sheckan', 25.00, NULL, '../../../Image_source/garlic_fried_chicken.jpg', 49, 'active', '2025-05-16 13:51:37', '2025-09-27 04:21:21'),
(7, 2, 'Viands', 'AFraid Sheckan', 25.00, NULL, '../../../Image_source/fried_chicken.jpg', 50, 'active', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(8, 2, 'Viands', 'Shoe-May', 5.00, NULL, '../../../Image_source/siomai.jpg', 50, 'active', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(9, 2, 'Viands', 'Sheng-Hey', 5.00, NULL, '../../../Image_source/shanghai.jpg', 50, 'active', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(10, 3, 'Add-Ons', 'TayLong', 0.00, NULL, '../../../Image_source/talong.jpg', 50, 'active', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(11, 3, 'Add-Ons', 'Alaymung', 0.00, NULL, '../../../Image_source/alamang.jpg', 50, 'active', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(12, 3, 'Add-Ons', 'Soap', 0.00, NULL, '../../../Image_source/soup.jpg', 50, 'active', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(13, 3, 'Add-Ons', 'She Lied Oil', 0.00, NULL, '../../../Image_source/chili_oil.jpg', 50, 'active', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(14, 4, 'Drinks', 'Cock Cola', 15.00, NULL, '../../../Image_source/coke.jpg', 50, 'active', '2025-05-16 13:51:37', '2025-10-23 15:42:22'),
(15, 4, 'Drinks', 'Rawyal', 15.00, NULL, '../../../Image_source/royal.jpg', 50, 'active', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(16, 4, 'Drinks', 'Peep See', 15.00, NULL, '../../../Image_source/pepsi.jpg', 49, 'inactive', '2025-05-16 13:51:37', '2025-10-25 03:58:51'),
(17, 4, 'Drinks', 'Sfright', 15.00, NULL, '../../../Image_source/sprite.jpg', 50, 'active', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(18, 1, 'Toppings', 'BowPeace', 10.00, NULL, '../../../Image_source/bopis.jpeg', 50, 'active', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(19, 4, 'Drinks', 'Steyng', 15.00, NULL, '../../../Image_source/sting.webp', 50, 'active', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(20, 1, 'Toppings', 'Igiling-giling', 10.00, NULL, '/puss_n_till_kiosk/Image_source/giniling.jpg', 50, 'active', '2025-05-16 13:51:37', '2025-05-16 13:51:37');

-- --------------------------------------------------------

--
-- Table structure for table `menu_categories`
--

CREATE TABLE `menu_categories` (
  `CategoryID` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_categories`
--

INSERT INTO `menu_categories` (`CategoryID`, `Name`, `Description`, `created_at`, `updated_at`) VALUES
(1, 'Toppings', 'Category for Toppings', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(2, 'Viands', 'Category for Viands', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(3, 'Add-Ons', 'Category for Add-Ons', '2025-05-16 13:51:37', '2025-05-16 13:51:37'),
(4, 'Drinks', 'Category for Drinks', '2025-05-16 13:51:37', '2025-05-16 13:51:37');

-- --------------------------------------------------------

--
-- Table structure for table `orderdetail`
--

CREATE TABLE `orderdetail` (
  `OrderDetailsID` int(11) NOT NULL,
  `ItemID` int(11) DEFAULT NULL,
  `OrderID` int(11) DEFAULT NULL,
  `Quantity` int(11) DEFAULT NULL,
  `Subtotal` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orderhistory`
--

CREATE TABLE `orderhistory` (
  `HistoryID` int(11) NOT NULL,
  `OrderID` int(11) DEFAULT NULL,
  `orderStatus` enum('pending','processing','completed','cancelled') NOT NULL,
  `Timestamps` timestamp NOT NULL DEFAULT current_timestamp(),
  `totalPrice` decimal(10,2) NOT NULL DEFAULT 0.00,
  `OrderDetails` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`OrderDetails`)),
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orderhistory`
--

INSERT INTO `orderhistory` (`HistoryID`, `OrderID`, `orderStatus`, `Timestamps`, `totalPrice`, `OrderDetails`, `notes`, `created_at`) VALUES
(18, 2, '', '2025-05-09 03:58:39', 0.00, NULL, NULL, '2025-05-16 13:51:38'),
(19, 3, '', '2025-05-09 04:23:54', 100.00, NULL, NULL, '2025-05-16 13:51:38'),
(20, 4, '', '2025-05-09 04:24:21', 70.00, NULL, NULL, '2025-05-16 13:51:38'),
(21, 5, '', '2025-05-09 04:24:31', 50.00, NULL, NULL, '2025-05-16 13:51:38'),
(22, 6, '', '2025-05-09 04:24:41', 15.00, NULL, NULL, '2025-05-16 13:51:38'),
(23, 7, '', '2025-05-09 04:48:08', 100.00, NULL, NULL, '2025-05-16 13:51:38'),
(24, 8, '', '2025-05-09 04:48:16', 50.00, NULL, NULL, '2025-05-16 13:51:38'),
(25, 9, '', '2025-05-09 07:10:11', 20.00, NULL, NULL, '2025-05-16 13:51:38'),
(26, 10, '', '2025-05-09 07:10:14', 20.00, NULL, NULL, '2025-05-16 13:51:38'),
(27, 11, '', '2025-05-09 07:10:18', 30.00, NULL, NULL, '2025-05-16 13:51:38'),
(28, 12, '', '2025-05-09 07:10:21', 15.00, NULL, NULL, '2025-05-16 13:51:38'),
(29, 13, '', '2025-05-09 07:10:24', 30.00, NULL, NULL, '2025-05-16 13:51:38'),
(30, 14, '', '2025-05-09 07:10:27', 75.00, NULL, NULL, '2025-05-16 13:51:38'),
(31, 15, '', '2025-05-09 07:10:55', 100.00, NULL, NULL, '2025-05-16 13:51:38'),
(32, 16, '', '2025-05-09 07:28:56', 70.00, '{\"Checkyn\":{\"quantity\":3,\"price\":\"10.00\"},\"SpySea Checkyn\":{\"quantity\":4,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(33, 17, '', '2025-05-09 07:29:18', 100.00, '{\"GurrLick Afraid Sheckan\":{\"quantity\":2,\"price\":\"25.00\"},\"AFraid Sheckan\":{\"quantity\":2,\"price\":\"25.00\"}}', NULL, '2025-05-16 13:51:38'),
(34, 18, '', '2025-05-09 07:34:09', 50.00, '{\"Checkyn\":{\"quantity\":1,\"price\":\"10.00\"},\"SpySea Checkyn\":{\"quantity\":1,\"price\":\"10.00\"},\"Alaymung\":{\"quantity\":1,\"price\":\"0.00\"},\"Steyng\":{\"quantity\":2,\"price\":\"15.00\"}}', NULL, '2025-05-16 13:51:38'),
(35, 19, '', '2025-05-09 07:56:14', 105.00, '{\"Rawyal\":{\"quantity\":7,\"price\":\"15.00\"}}', NULL, '2025-05-16 13:51:38'),
(36, 20, '', '2025-05-11 13:27:14', 50.00, '{\"Checkyn\":{\"quantity\":1,\"price\":\"10.00\"},\"AFraid Sheckan\":{\"quantity\":1,\"price\":\"25.00\"},\"She Lied Oil\":{\"quantity\":1,\"price\":\"0.00\"},\"Rawyal\":{\"quantity\":1,\"price\":\"15.00\"}}', NULL, '2025-05-16 13:51:38'),
(37, 21, '', '2025-05-11 15:19:02', 10.00, '{\"Checkyn\":{\"quantity\":1,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(38, 22, '', '2025-05-11 15:19:06', 50.00, '{\"SpySea Checkyn\":{\"quantity\":5,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(39, 23, '', '2025-05-11 15:19:09', 110.00, '{\"Checkyn\":{\"quantity\":1,\"price\":\"10.00\"},\"AFraid Sheckan\":{\"quantity\":4,\"price\":\"25.00\"}}', NULL, '2025-05-16 13:51:38'),
(40, 24, '', '2025-05-11 15:19:12', 40.00, '{\"GurrLick Afraid Sheckan\":{\"quantity\":1,\"price\":\"25.00\"},\"Alaymung\":{\"quantity\":1,\"price\":\"0.00\"},\"Steyng\":{\"quantity\":1,\"price\":\"15.00\"}}', NULL, '2025-05-16 13:51:38'),
(41, 25, '', '2025-05-12 04:01:14', 50.00, '{\"Checkyn\":{\"quantity\":5,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(42, 26, '', '2025-05-12 08:16:59', 40.00, '{\"Checkyn\":{\"quantity\":4,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(43, 27, '', '2025-05-12 08:31:51', 100.00, '{\"SpySea Checkyn\":{\"quantity\":10,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(44, 28, '', '2025-05-12 08:32:40', 30.00, '{\"Igiling-giling\":{\"quantity\":3,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(45, 29, '', '2025-05-12 08:34:58', 220.00, '{\"GurrLick Afraid Sheckan\":{\"quantity\":8,\"price\":\"25.00\"},\"Shoe-May\":{\"quantity\":4,\"price\":\"5.00\"}}', NULL, '2025-05-16 13:51:38'),
(46, 30, '', '2025-05-12 08:49:51', 55.00, '{\"Checkyn\":{\"quantity\":1,\"price\":\"10.00\"},\"SpySea Checkyn\":{\"quantity\":2,\"price\":\"10.00\"},\"Aye-Doe-Buh\":{\"quantity\":1,\"price\":\"10.00\"},\"Rawyal\":{\"quantity\":1,\"price\":\"15.00\"}}', NULL, '2025-05-16 13:51:38'),
(47, 31, '', '2025-05-12 08:49:59', 20.00, '{\"Checkyn\":{\"quantity\":1,\"price\":\"10.00\"},\"SpySea Checkyn\":{\"quantity\":1,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(48, 32, '', '2025-05-12 09:18:18', 45.00, '{\"Cock Cola\":{\"quantity\":3,\"price\":\"15.00\"}}', NULL, '2025-05-16 13:51:38'),
(49, 33, '', '2025-05-12 09:23:15', 100.00, '{\"Checkyn\":{\"quantity\":4,\"price\":\"10.00\"},\"Cock Cola\":{\"quantity\":1,\"price\":\"15.00\"},\"Rawyal\":{\"quantity\":1,\"price\":\"15.00\"},\"Steyng\":{\"quantity\":2,\"price\":\"15.00\"}}', NULL, '2025-05-16 13:51:38'),
(50, 34, '', '2025-05-12 09:24:10', 10.00, '{\"Checkyn\":{\"quantity\":1,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(51, 35, '', '2025-05-12 09:24:26', 50.00, '{\"Checkyn\":{\"quantity\":1,\"price\":\"10.00\"},\"SpySea Checkyn\":{\"quantity\":4,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(52, 36, '', '2025-05-12 09:26:07', 40.00, '{\"BowPeace\":{\"quantity\":4,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(53, 37, '', '2025-05-12 09:29:03', 125.00, '{\"GurrLick Afraid Sheckan\":{\"quantity\":5,\"price\":\"25.00\"}}', NULL, '2025-05-16 13:51:38'),
(54, 38, '', '2025-05-12 09:43:13', 100.00, '{\"GurrLick Afraid Sheckan\":{\"quantity\":2,\"price\":\"25.00\"},\"AFraid Sheckan\":{\"quantity\":2,\"price\":\"25.00\"}}', NULL, '2025-05-16 13:51:38'),
(55, 39, '', '2025-05-12 09:54:41', 120.00, '{\"Checkyn\":{\"quantity\":3,\"price\":\"10.00\"},\"Cock Cola\":{\"quantity\":3,\"price\":\"15.00\"},\"Steyng\":{\"quantity\":3,\"price\":\"15.00\"}}', NULL, '2025-05-16 13:51:38'),
(56, 40, '', '2025-05-12 11:34:41', 50.00, '{\"Checkyn\":{\"quantity\":2,\"price\":\"10.00\"},\"SpySea Checkyn\":{\"quantity\":3,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(57, 41, '', '2025-05-14 14:54:03', 40.00, '{\"Checkyn\":{\"quantity\":1,\"price\":\"10.00\"},\"SpySea Checkyn\":{\"quantity\":1,\"price\":\"10.00\"},\"Steph Chick Curry\":{\"quantity\":1,\"price\":\"10.00\"},\"Aye-Doe-Buh\":{\"quantity\":1,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(58, 42, '', '2025-05-14 14:55:14', 60.00, '{\"Checkyn\":{\"quantity\":6,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(59, 43, '', '2025-05-14 15:11:20', 10.00, '{\"Checkyn\":{\"quantity\":1,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(60, 44, '', '2025-05-16 13:44:03', 130.00, '{\"Checkyn\":{\"quantity\":13,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(61, 45, '', '2025-05-16 13:44:06', 80.00, '{\"Checkyn\":{\"quantity\":8,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(62, 46, '', '2025-05-16 13:44:09', 30.00, '{\"Checkyn\":{\"quantity\":3,\"price\":\"10.00\"}}', NULL, '2025-05-16 13:51:38'),
(63, 47, '', '2025-09-27 04:03:31', 50.00, '{\"Checkyn\":{\"quantity\":5,\"price\":10}}', NULL, '2025-09-27 04:03:31'),
(64, 47, '', '2025-09-27 04:03:45', 50.00, '{\"Checkyn\":{\"quantity\":5,\"price\":10}}', 'Processed by staff ID: 1228', '2025-09-27 04:03:45'),
(65, 48, 'pending', '2025-09-27 04:09:44', 15.00, '{\"Peep See\":{\"quantity\":1,\"price\":15}}', NULL, '2025-09-27 04:09:44'),
(66, 48, 'cancelled', '2025-09-27 04:09:49', 15.00, '{\"Peep See\":{\"quantity\":1,\"price\":15}}', 'Processed by staff ID: 1228', '2025-09-27 04:09:49'),
(67, 49, 'pending', '2025-09-27 04:12:46', 50.00, '{\"Checkyn\":{\"quantity\":5,\"price\":10}}', NULL, '2025-09-27 04:12:46'),
(68, 49, 'cancelled', '2025-09-27 04:12:50', 50.00, '{\"Checkyn\":{\"quantity\":5,\"price\":10}}', 'Processed by staff ID: 1228', '2025-09-27 04:12:50'),
(69, 50, '', '2025-09-27 04:21:21', 25.00, '{\"GurrLick Afraid Sheckan\":{\"quantity\":1,\"price\":25}}', NULL, '2025-09-27 04:21:21'),
(70, 54, '', '2025-09-27 04:40:02', 10.00, '{\"SpySea Checkyn\":{\"quantity\":1,\"price\":10}}', NULL, '2025-09-27 04:40:02'),
(71, 55, '', '2025-09-27 04:51:42', 30.00, '{\"Shoe-May\":{\"quantity\":6,\"price\":5}}', NULL, '2025-09-27 04:51:42'),
(72, 56, '', '2025-10-23 14:51:24', 50.00, '{\"BowPeace\":{\"quantity\":5,\"price\":10}}', NULL, '2025-10-23 14:51:24'),
(73, 57, 'completed', '2025-10-23 15:15:58', 30.00, '{\"Steph Chick Curry\":{\"quantity\":3,\"price\":10}}', NULL, '2025-10-23 15:15:58'),
(74, 58, 'cancelled', '2025-10-23 15:23:09', 60.00, '{\"Peep See\":{\"quantity\":4,\"price\":15}}', NULL, '2025-10-23 15:23:09'),
(75, 59, 'completed', '2025-10-23 15:24:54', 150.00, '{\"AFraid Sheckan\":{\"quantity\":6,\"price\":25}}', NULL, '2025-10-23 15:24:54'),
(76, 60, 'cancelled', '2025-10-23 15:59:12', 10.00, '{\"Checkyn\":{\"quantity\":1,\"price\":10}}', NULL, '2025-10-23 15:59:12'),
(77, 61, 'cancelled', '2025-10-23 15:59:14', 10.00, '{\"Checkyn\":{\"quantity\":1,\"price\":10}}', NULL, '2025-10-23 15:59:14'),
(78, 62, 'completed', '2025-10-23 16:08:42', 30.00, '{\"SpySea Checkyn\":{\"quantity\":3,\"price\":10}}', NULL, '2025-10-23 16:08:42'),
(79, 63, 'completed', '2025-10-25 03:58:07', 50.00, '{\"Checkyn\":{\"quantity\":5,\"price\":10}}', NULL, '2025-10-25 03:58:07');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `OrderID` int(11) NOT NULL,
  `totalPrice` decimal(10,2) DEFAULT NULL,
  `StaffID` int(11) DEFAULT NULL,
  `OrderDetails` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`OrderDetails`)),
  `orderTime` datetime NOT NULL DEFAULT current_timestamp(),
  `status` enum('pending','processing','completed','cancelled') DEFAULT 'pending',
  `payment_status` enum('pending','paid','refunded') DEFAULT 'pending',
  `payment_method` enum('cash','card','mobile') DEFAULT 'cash',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`OrderID`, `totalPrice`, `StaffID`, `OrderDetails`, `orderTime`, `status`, `payment_status`, `payment_method`, `created_at`, `updated_at`) VALUES
(57, 30.00, 1228, '{\"Steph Chick Curry\":{\"quantity\":3,\"price\":10}}', '2025-10-23 23:15:57', 'completed', 'pending', 'cash', '2025-10-23 15:15:57', '2025-10-23 15:16:03'),
(58, 60.00, 1228, '{\"Peep See\":{\"quantity\":4,\"price\":15}}', '2025-10-23 23:23:09', 'cancelled', 'pending', 'cash', '2025-10-23 15:23:09', '2025-10-23 15:23:12'),
(59, 150.00, 1228, '{\"AFraid Sheckan\":{\"quantity\":6,\"price\":25}}', '2025-10-23 23:24:53', 'completed', 'pending', 'cash', '2025-10-23 15:24:53', '2025-10-23 15:25:07'),
(60, 10.00, 1228, '{\"Checkyn\":{\"quantity\":1,\"price\":10}}', '2025-10-23 23:59:11', 'cancelled', 'pending', 'cash', '2025-10-23 15:59:11', '2025-10-23 15:59:29'),
(61, 10.00, 1228, '{\"Checkyn\":{\"quantity\":1,\"price\":10}}', '2025-10-23 23:59:14', 'cancelled', 'pending', 'cash', '2025-10-23 15:59:14', '2025-10-23 15:59:30'),
(62, 30.00, 1228, '{\"SpySea Checkyn\":{\"quantity\":3,\"price\":10}}', '2025-10-24 00:08:42', 'completed', 'pending', 'cash', '2025-10-23 16:08:42', '2025-10-23 16:09:00'),
(63, 50.00, 1228, '{\"Checkyn\":{\"quantity\":5,\"price\":10}}', '2025-10-25 11:58:07', 'completed', 'pending', 'cash', '2025-10-25 03:58:07', '2025-10-25 03:58:13');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `PaymentID` int(11) NOT NULL,
  `OrderID` int(11) DEFAULT NULL,
  `Amount` int(11) DEFAULT NULL,
  `Status` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `StaffID` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `Password` varchar(100) DEFAULT NULL,
  `role` enum('admin','staff') DEFAULT 'staff',
  `status` enum('online','offline') DEFAULT 'offline',
  `firstName` varchar(100) DEFAULT NULL,
  `lastname` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`StaffID`, `username`, `Password`, `role`, `status`, `firstName`, `lastname`, `created_at`, `updated_at`) VALUES
(406, 'merdin.harid', '$2y$10$uJ5NlpsE96RvdFgASmZSBe6pKeWqN7cnx5FYNx3hPibXg2Zr7Ynf.', 'staff', 'offline', 'Merdin', 'Harid', '2025-05-16 13:51:38', '2025-05-16 13:51:38'),
(1206, 'ain reach.nabale', '$2y$10$hx6VthGVVwymbL3D.xWkcerhZ5Naw2d1QKCxbLXM7/dI84Ge.boFu', 'staff', 'offline', 'Ain Reach', 'Nabale', '2025-05-16 13:51:38', '2025-05-16 13:51:38'),
(1228, 'renz.latangga', '$2y$10$ZiISVq8uxHwE2zWUThrZ8uPqPeWXi01ya7mimFSBalUBjCS7RZAzO', 'staff', 'offline', 'Renz', 'Latangga', '2025-05-16 13:51:38', '2025-10-25 04:00:51'),
(1229, 'john daniel.maranan', '$2y$10$AptPs.gZt3m1rQp9.sQpOuT46j4Hom0M98iZdOLBJO/3fdZXTNuAG', 'staff', 'offline', 'John Daniel', 'Maranan', '2025-05-16 13:51:38', '2025-05-16 13:51:38');

-- --------------------------------------------------------

--
-- Table structure for table `stock_history`
--

CREATE TABLE `stock_history` (
  `StockHistoryID` int(11) NOT NULL,
  `ItemID` int(11) NOT NULL,
  `Quantity` int(11) NOT NULL,
  `Type` enum('in','out','adjustment') NOT NULL,
  `ReferenceID` int(11) DEFAULT NULL,
  `ReferenceType` enum('order','manual','system') NOT NULL,
  `Notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_history`
--

INSERT INTO `stock_history` (`StockHistoryID`, `ItemID`, `Quantity`, `Type`, `ReferenceID`, `ReferenceType`, `Notes`, `created_at`) VALUES
(1, 1, 5, 'out', 47, 'order', 'Order #47', '2025-09-27 04:03:31'),
(2, 16, 1, 'out', 48, 'order', 'Order #48', '2025-09-27 04:09:44'),
(3, 1, 5, 'out', 49, 'order', 'Order #49', '2025-09-27 04:12:46'),
(4, 6, 1, 'out', 50, 'order', 'Order #50', '2025-09-27 04:21:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`CustomerID`);

--
-- Indexes for table `daily_sales`
--
ALTER TABLE `daily_sales`
  ADD PRIMARY KEY (`SummaryID`),
  ADD UNIQUE KEY `Date` (`Date`),
  ADD KEY `idx_daily_sales_date` (`Date`);

--
-- Indexes for table `menuitem`
--
ALTER TABLE `menuitem`
  ADD PRIMARY KEY (`ItemID`),
  ADD KEY `idx_menu_items_category` (`CategoryID`),
  ADD KEY `idx_menu_items_status` (`Status`);

--
-- Indexes for table `menu_categories`
--
ALTER TABLE `menu_categories`
  ADD PRIMARY KEY (`CategoryID`),
  ADD UNIQUE KEY `Name` (`Name`);

--
-- Indexes for table `orderdetail`
--
ALTER TABLE `orderdetail`
  ADD PRIMARY KEY (`OrderDetailsID`),
  ADD KEY `ItemID` (`ItemID`),
  ADD KEY `OrderID` (`OrderID`);

--
-- Indexes for table `orderhistory`
--
ALTER TABLE `orderhistory`
  ADD PRIMARY KEY (`HistoryID`),
  ADD KEY `OrderID` (`OrderID`),
  ADD KEY `idx_order_history_order` (`OrderID`),
  ADD KEY `idx_order_history_status` (`orderStatus`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`OrderID`),
  ADD UNIQUE KEY `OrderDetails` (`OrderID`),
  ADD KEY `StaffID` (`StaffID`),
  ADD KEY `idx_orders_status` (`status`),
  ADD KEY `idx_orders_staff` (`StaffID`),
  ADD KEY `idx_orders_date` (`orderTime`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`PaymentID`),
  ADD KEY `OrderID` (`OrderID`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`StaffID`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `stock_history`
--
ALTER TABLE `stock_history`
  ADD PRIMARY KEY (`StockHistoryID`),
  ADD KEY `idx_stock_history_item` (`ItemID`),
  ADD KEY `idx_stock_history_date` (`created_at`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `CustomerID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `daily_sales`
--
ALTER TABLE `daily_sales`
  MODIFY `SummaryID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `menuitem`
--
ALTER TABLE `menuitem`
  MODIFY `ItemID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `menu_categories`
--
ALTER TABLE `menu_categories`
  MODIFY `CategoryID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `orderdetail`
--
ALTER TABLE `orderdetail`
  MODIFY `OrderDetailsID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orderhistory`
--
ALTER TABLE `orderhistory`
  MODIFY `HistoryID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=80;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `OrderID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `PaymentID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `StaffID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9993;

--
-- AUTO_INCREMENT for table `stock_history`
--
ALTER TABLE `stock_history`
  MODIFY `StockHistoryID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD CONSTRAINT `activity_log_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`StaffID`) ON DELETE SET NULL;

--
-- Constraints for table `menuitem`
--
ALTER TABLE `menuitem`
  ADD CONSTRAINT `menuitem_ibfk_1` FOREIGN KEY (`CategoryID`) REFERENCES `menu_categories` (`CategoryID`);

--
-- Constraints for table `orderdetail`
--
ALTER TABLE `orderdetail`
  ADD CONSTRAINT `orderdetail_fk1` FOREIGN KEY (`ItemID`) REFERENCES `menuitem` (`ItemID`),
  ADD CONSTRAINT `orderdetail_fk2` FOREIGN KEY (`OrderID`) REFERENCES `orders` (`OrderID`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_fk1` FOREIGN KEY (`StaffID`) REFERENCES `staff` (`StaffID`);

--
-- Constraints for table `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `payment_fk` FOREIGN KEY (`OrderID`) REFERENCES `orders` (`OrderID`);

--
-- Constraints for table `stock_history`
--
ALTER TABLE `stock_history`
  ADD CONSTRAINT `stock_history_ibfk_1` FOREIGN KEY (`ItemID`) REFERENCES `menuitem` (`ItemID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
