-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 03, 2025 at 05:57 PM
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
-- Database: `food_order`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_admin`
--

CREATE TABLE `tbl_admin` (
  `id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_admin`
--

INSERT INTO `tbl_admin` (`id`, `full_name`, `username`, `password`) VALUES
(7, 'Roman Reigns', 'wweBigDog', '827ccb0eea8a706c4c34a16891f84e7b'),
(13, 'Dean Ambrose', 'TheShield', '81dc9bdb52d04dc20036dbd8313ed055'),
(16, 'kafi1', 'kafi1', 'bbcf249c93285cb6ebd164984ff3aac7'),
(19, 'Seth Rollins', 'wwe', '57ab850ec3ba4c39689ac93da4927827'),
(21, 'Md. Shakiul Alam Kafi', 'kafi', 'bbcf249c93285cb6ebd164984ff3aac7');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_category`
--

CREATE TABLE `tbl_category` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(100) NOT NULL,
  `image_name` varchar(255) NOT NULL,
  `featured` varchar(10) NOT NULL,
  `active` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_category`
--

INSERT INTO `tbl_category` (`id`, `title`, `image_name`, `featured`, `active`) VALUES
(7, 'Pizza', 'Food_Category_187.jpg', 'Yes', 'Yes'),
(9, 'Burger', 'Food_Category_115.jpg', 'Yes', 'Yes'),
(12, 'Momo', 'Food_Category_175.jpg', 'Yes', 'Yes'),
(13, 'Roll', 'Food_Category_522.jpg', 'Yes', 'Yes'),
(15, 'Cake', 'Food_Category_99.jpg', 'Yes', 'Yes'),
(16, 'Noodles', 'Food_Category_844.jpg', 'Yes', 'Yes'),
(17, 'Fucka', 'Food_Category_978.jpg', 'Yes', 'Yes'),
(18, 'Halim', 'Food_Category_591.jpg', 'Yes', 'Yes'),
(19, 'Nachos', 'Food_Category_966.jpg', 'Yes', 'Yes');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_food`
--

CREATE TABLE `tbl_food` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_name` varchar(255) NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `featured` varchar(10) NOT NULL,
  `active` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_food`
--

INSERT INTO `tbl_food` (`id`, `title`, `description`, `price`, `image_name`, `category_id`, `featured`, `active`) VALUES
(6, 'Cake', 'Birthday cake', 500.00, 'Food-Name-4612.jpg', 15, 'Yes', 'Yes'),
(8, 'Noodles', 'Best Quality Noodles', 100.00, 'Food-Name8525.jpg', 16, 'Yes', 'Yes'),
(9, 'Burger', 'Beef Burger with sauce, meyoniz', 200.00, 'Food-Name9289.jpg', 9, 'Yes', 'Yes'),
(10, 'Roll', 'Chicken Roll', 200.00, 'Food-Name154.jpg', 13, 'Yes', 'Yes'),
(11, 'Pizza', 'Chicken pizza with sauce,meyoniz,vegetable', 300.00, 'Food-Name1666.jpg', 7, 'Yes', 'Yes'),
(12, 'Momo', 'Chicken egg momo with sauce', 150.00, 'Food-Name1741.jpg', 12, 'Yes', 'Yes'),
(13, 'Doi Fucka', '10 pic Doi Fucka ', 250.00, 'Food-Name-5514.jpg', 17, 'Yes', 'Yes');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_order`
--

CREATE TABLE `tbl_order` (
  `id` int(10) UNSIGNED NOT NULL,
  `food` varchar(150) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `qty` int(11) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `order_date` datetime NOT NULL,
  `status` varchar(50) NOT NULL,
  `customer_name` varchar(150) NOT NULL,
  `customer_contact` varchar(20) NOT NULL,
  `customer_email` varchar(150) NOT NULL,
  `customer_address` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_order`
--

INSERT INTO `tbl_order` (`id`, `food`, `price`, `qty`, `total`, `order_date`, `status`, `customer_name`, `customer_contact`, `customer_email`, `customer_address`) VALUES
(1, 'Cake', 500.00, 1, 500.00, '2025-05-17 06:24:46', 'Cancelled', 'MS Dhoni', '01950928550', 'dhoni7@gmail.com', 'Chepauk,Chennai,India'),
(2, 'Roll', 200.00, 3, 600.00, '2025-05-17 07:08:52', 'Delivered', 'Joe Root', '01720982063', 'root07@gmail.com', 'The oval,London,England'),
(3, 'Cake', 500.00, 2, 1000.00, '2025-05-17 07:12:56', 'On Delivery', 'Ian Bell', '01950928562', 'bell07@gmail.com', 'Trent Bridge,Nottingham,England'),
(4, 'Burger', 200.00, 3, 600.00, '2025-05-18 04:51:52', 'Delivered', 'Joe Denly', '01720982060', 'denly07@gmail.com', 'Edgbaston, Birmingham ,England'),
(5, 'Cake', 500.00, 1, 500.00, '2025-05-19 05:29:49', 'Delivered', 'MS kholi', '01720982076', 'kohli7@gmail.com', 'Rajshahi,bangladesh'),
(6, 'Burger', 200.00, 3, 600.00, '2025-05-25 02:06:36', 'Delivered', 'Ben Stokes', '01720982069', 'stokes7@gmail.com', 'Uttara, Dhaka, Bangladesh');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_category`
--
ALTER TABLE `tbl_category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_food`
--
ALTER TABLE `tbl_food`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_order`
--
ALTER TABLE `tbl_order`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `tbl_category`
--
ALTER TABLE `tbl_category`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `tbl_food`
--
ALTER TABLE `tbl_food`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `tbl_order`
--
ALTER TABLE `tbl_order`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
