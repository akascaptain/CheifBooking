-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 27, 2025 at 01:04 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cheifdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `Aemail` varchar(255) NOT NULL,
  `Apasword` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `id` int(11) NOT NULL,
  `bookingDate` varchar(255) DEFAULT NULL,
  `bookingDetails` varchar(255) DEFAULT NULL,
  `bookingTime` varchar(255) DEFAULT NULL,
  `chefId` int(11) NOT NULL,
  `status` varchar(255) DEFAULT NULL,
  `userId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`id`, `bookingDate`, `bookingDetails`, `bookingTime`, `chefId`, `status`, `userId`) VALUES
(1, '2024-11-22', 'wfjca', '01:14', 2, 'Pending', 2),
(2, '2024-11-22', 'bhaji banavani he', '01:15', 5, 'Pending', 2),
(3, '2024-11-29', 'kjhnb', '15:11', 5, 'Pending', 2),
(4, '2024-11-24', 'ajas', '10:27', 2, 'Pending', 0),
(5, '2024-11-29', 'asdjak', '12:16', 1, 'Pending', 0),
(6, '2024-12-28', 'qkdnq', '14:38', 1, 'Pending', 0);

-- --------------------------------------------------------

--
-- Table structure for table `chef`
--

CREATE TABLE `chef` (
  `chid` int(11) NOT NULL,
  `chaddress` varchar(255) DEFAULT NULL,
  `charea` varchar(255) DEFAULT NULL,
  `chcity` varchar(255) DEFAULT NULL,
  `chcloseTime` varchar(255) DEFAULT NULL,
  `chcontact` varchar(255) DEFAULT NULL,
  `chemail` varchar(255) DEFAULT NULL,
  `chname` varchar(255) DEFAULT NULL,
  `chopenTime` varchar(255) DEFAULT NULL,
  `chpassword` varchar(255) DEFAULT NULL,
  `chpincode` varchar(255) DEFAULT NULL,
  `chspecialty` varchar(255) DEFAULT NULL,
  `chstatus` varchar(255) DEFAULT NULL,
  `specialty` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chef`
--

INSERT INTO `chef` (`chid`, `chaddress`, `charea`, `chcity`, `chcloseTime`, `chcontact`, `chemail`, `chname`, `chopenTime`, `chpassword`, `chpincode`, `chspecialty`, `chstatus`, `specialty`) VALUES
(1, 'New York', 'am@erica', 'america', '19:09', '8171', 'akash@gmail.com', 'akash', '18:08', 'akash', '425401', 'cook', 'pending', NULL),
(2, 'Amalner', 'akash@aml', 'newyourk', '18:00', '8171', 'kk@gmail', 'kk', '06:08', 'kk', '425401', 'kko', 'pending', NULL),
(5, 'italy', 'new nimjhari', 'south africa', '04:00', '9579', 'quq@gmail', 'quq', '06:07', '74643', '425401', 'qok', 'pending', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `manage`
--

CREATE TABLE `manage` (
  `cemail` varchar(255) NOT NULL,
  `cpasword` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `Uid` int(11) NOT NULL,
  `Uaddress` varchar(255) DEFAULT NULL,
  `Ucity` varchar(255) DEFAULT NULL,
  `Ucontact` varchar(255) DEFAULT NULL,
  `Uemail` varchar(255) DEFAULT NULL,
  `Uname` varchar(255) DEFAULT NULL,
  `Upassword` varchar(255) DEFAULT NULL,
  `Upincode` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`Uid`, `Uaddress`, `Ucity`, `Ucontact`, `Uemail`, `Uname`, `Upassword`, `Upincode`) VALUES
(0, 'Pailad, shivaji nagar, Amalner. dis.Jalgaon', 'Amalner', '9579', 'akash@gmail.com', 'akash', 'akash', '425401'),
(2, 'New York', 'america', '48362', 'cap@gmail.com', 'captain', 'admin', '10001'),
(3, 'r.c.patel', 'shirpur', '923726', 'sid@gmail.com', 'sid', 'sod', '429112');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`Aemail`);

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `chef`
--
ALTER TABLE `chef`
  ADD PRIMARY KEY (`chid`);

--
-- Indexes for table `manage`
--
ALTER TABLE `manage`
  ADD PRIMARY KEY (`cemail`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`Uid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
