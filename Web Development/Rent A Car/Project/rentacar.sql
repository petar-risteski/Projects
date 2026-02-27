-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 15, 2025 at 01:44 PM
-- Server version: 5.7.24
-- PHP Version: 8.3.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `rentacar`
--

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `client_id` int(11) NOT NULL,
  `first_name` varchar(128) DEFAULT NULL,
  `last_name` varchar(128) DEFAULT NULL,
  `email` varchar(128) DEFAULT NULL,
  `vehicle` varchar(128) DEFAULT NULL,
  `from_date` date DEFAULT NULL,
  `to_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`client_id`, `first_name`, `last_name`, `email`, `vehicle`, `from_date`, `to_date`) VALUES
(1, 'Emma', 'Walker', 'emma.walker@example.com', 'Audi TT', '2025-08-05', '2025-08-10'),
(2, 'Lucas', 'Hall', 'lucas.hall@example.com', 'Mercedes-Benz CLS', '2025-07-15', '2025-07-19'),
(3, 'Mia', 'Young', 'mia.young@example.com', 'Ford Mustang', '2025-06-28', '2025-07-04'),
(4, 'Benjamin', 'Allen', 'ben.allen@example.com', 'Range Rover Vogue', '2025-07-22', '2025-07-27'),
(5, 'Charlotte', 'Wright', 'charlotte.wright@example.com', 'Mercedes-Benz G-class', '2025-08-12', '2025-08-18'),
(6, 'Henry', 'King', 'henry.king@example.com', 'BMW X6', '2025-07-01', '2025-07-06'),
(7, 'Isabella', 'Scott', 'isabella.scott@example.com', 'Mercedes-Benz G-class', '2025-07-08', '2025-07-13'),
(8, 'Daniel', 'Green', 'daniel.green@example.com', 'Audi TT', '2025-06-21', '2025-06-27'),
(9, 'Ava', 'Adams', 'ava.adams@example.com', 'Audi TT', '2025-08-03', '2025-08-07'),
(10, 'James', 'Baker', 'james.baker@example.com', 'Mercedes-Benz G-class', '2025-07-25', '2025-07-30');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`client_id`),
  ADD KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `client_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
