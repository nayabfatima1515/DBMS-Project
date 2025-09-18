-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 24, 2025 at 02:53 PM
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
-- Database: `hmdbms`
--

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `did` int(11) NOT NULL,
  `email` varchar(50) NOT NULL,
  `doctorname` varchar(50) NOT NULL,
  `dept` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`did`, `email`, `doctorname`, `dept`) VALUES
(1, 'zohaib@gmail.com', 'Muhammad Zohaib Zahoor', 'Cardiologists'),
(2, 'amna@gmail.com', 'Amna Abid', 'Dermatologists'),
(3, 'hassan@gmail.com', 'Mehdi Hassan Mumtaz', 'Anesthesiologists'),
(4, 'mudassar@gmail', 'Mudassar Ahmad', 'Endocrinologists'),
(5, 'sufyan@gmail.com', 'Sufyan Saleem Safdar', 'corona');

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `pid` int(11) NOT NULL,
  `email` varchar(50) NOT NULL,
  `name` varchar(50) NOT NULL,
  `gender` varchar(50) NOT NULL,
  `slot` varchar(50) NOT NULL,
  `disease` varchar(50) NOT NULL,
  `time` time NOT NULL,
  `date` date NOT NULL,
  `dept` varchar(50) NOT NULL,
  `number` varchar(12) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`pid`, `email`, `name`, `gender`, `slot`, `disease`, `time`, `date`, `dept`, `number`) VALUES
(1, 'ahmad@gmail.com', 'Ahmad Ali', 'Male1', 'evening1', 'Heartdisease', '21:20:00', '2020-02-02', 'Cardiologist', '9874561110'),
(2, 'hassan@gmail.com', 'Hassan', 'Male', 'morning', 'fever', '18:06:00', '2020-11-18', 'Corona', '9874563210'),
(3, 'kazim@gmail.com', 'Kazim Hassan', 'Male', 'evening', 'SkinProblem', '22:18:00', '2020-11-05', 'Dermatologists', '9874563210'),
(4, 'ayesha@gmail.com', 'Ayesha Akhter', 'Female', 'evening', 'cold', '22:18:00', '2020-11-05', 'Corona', '9874563210'),
(5, 'zahra@gmail.com', 'Zahra Fatima', 'Female', 'morning', 'cold', '17:27:00', '2020-11-26', 'Corona', '9874563210'),
(6, 'noor@gmail.com', 'Fatima Noor', 'Female', 'evening', 'Heartdisease', '16:25:00', '2020-12-09', 'Cardiologists', '9874589654'),
(19, 'project@gmail.com', 'Fatima', 'Female', 'morning', 'Fever', '09:00:00', '2025-06-21', 'corona', '1245567722'),
(20, 'project@gmail.com', 'Zainab', 'Female', 'morning', 'Fever', '11:20:00', '2025-06-21', 'corona', '1245667722'),
(21, 'project@gmail.com', 'nayab', 'Female', 'evening', 'Heartpatient', '09:00:00', '2025-06-22', 'Cardiologists', '1223445555'),
(22, 'project@gmail.com', 'Nayab', 'Female', 'evening', 'Fever', '18:00:00', '2025-06-22', 'corona', '1223445533'),
(23, 'project@gmail.com', 'Nayab', 'Female', 'evening', 'Fever', '19:00:00', '2025-06-22', 'corona', '1223225533');

--
-- Triggers `patients`
--
DELIMITER $$
CREATE TRIGGER `PatientDelete` BEFORE DELETE ON `patients` FOR EACH ROW INSERT INTO trigr VALUES(null,OLD.pid,OLD.email,OLD.name,'PATIENT DELETED',NOW())
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `PatientUpdate` AFTER UPDATE ON `patients` FOR EACH ROW INSERT INTO trigr VALUES(null,NEW.pid,NEW.email,NEW.name,'PATIENT UPDATED',NOW())
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `patientinsertion` AFTER INSERT ON `patients` FOR EACH ROW INSERT INTO trigr VALUES(null,NEW.pid,NEW.email,NEW.name,'PATIENT INSERTED',NOW())
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `test`
--

CREATE TABLE `test` (
  `id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL,
  `email` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `test`
--

INSERT INTO `test` (`id`, `name`, `email`) VALUES
(1, 'Ahmad', 'ahmad@gmail.com'),
(2, 'test', 'test@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `trigr`
--

CREATE TABLE `trigr` (
  `tid` int(11) NOT NULL,
  `pid` int(11) NOT NULL,
  `email` varchar(50) NOT NULL,
  `name` varchar(50) NOT NULL,
  `action` varchar(50) NOT NULL,
  `timestamp` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `trigr`
--

INSERT INTO `trigr` (`tid`, `pid`, `email`, `name`, `action`, `timestamp`) VALUES
(20, 18, 'project@gmail.com', 'Nayab', 'PATIENT INSERTED', '2025-06-13 11:25:03'),
(21, 1, 'ahmad@gmail.com', 'Ahmad Ali', 'PATIENT UPDATED', '2025-06-14 13:58:39'),
(22, 2, 'hassan@gmail.com', 'Hassan', 'PATIENT UPDATED', '2025-06-14 13:59:14'),
(23, 3, 'kazim@gmail.com', 'Kazim Hassan', 'PATIENT UPDATED', '2025-06-14 13:59:46'),
(24, 4, 'ayesha@gmail.com', 'Ayesha Akhter', 'PATIENT UPDATED', '2025-06-14 14:01:06'),
(25, 5, 'zahra@gmail.com', 'Zahra Fatima', 'PATIENT UPDATED', '2025-06-14 14:02:52'),
(26, 6, 'noor@gmail.com', 'Fatima Noor', 'PATIENT UPDATED', '2025-06-14 14:04:23'),
(27, 1, 'ahmad@gmail.com', 'Ahmad Ali', 'PATIENT UPDATED', '2025-06-14 14:05:01'),
(28, 3, 'kazim@gmail.com', 'Kazim Hassan', 'PATIENT UPDATED', '2025-06-14 14:05:25'),
(29, 2, 'hassan@gmail.com', 'Hassan', 'PATIENT UPDATED', '2025-06-14 14:05:56'),
(30, 5, 'zahra@gmail.com', 'Zahra Fatima', 'PATIENT UPDATED', '2025-06-14 14:08:17'),
(31, 18, 'project@gmail.com', 'Nayab', 'PATIENT DELETED', '2025-06-14 14:08:37'),
(35, 19, 'project@gmail.com', 'Fatima', 'PATIENT INSERTED', '2025-06-21 07:59:30'),
(36, 20, 'project@gmail.com', 'Zainab', 'PATIENT INSERTED', '2025-06-21 10:20:50'),
(37, 21, 'project@gmail.com', 'nayab', 'PATIENT INSERTED', '2025-06-22 06:32:04'),
(38, 22, 'project@gmail.com', 'Nayab', 'PATIENT INSERTED', '2025-06-23 05:05:23'),
(39, 23, 'project@gmail.com', 'Nayab', 'PATIENT INSERTED', '2025-06-23 05:06:35');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `usertype` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `usertype`, `email`, `password`) VALUES
(3, 'nayab', 'Patient', 'project@gmail.com', ''),
(13, 'Shafique', 'Doctor', 'shafique@gmail.com', 'pbkdf2:sha256:150000$xAKZCiJG$4c7a7e704708f86659d730565ff92e8327b01be5c49a6b1ef8afdf1c531fa5c3'),
(15, 'Hassan', 'Patient', 'hassan@gmail.com', 'pbkdf2:sha256:150000$Yf51ilDC$028cff81a536ed9d477f9e45efcd9e53a9717d0ab5171d75334c397716d581b8');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`did`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`pid`);

--
-- Indexes for table `test`
--
ALTER TABLE `test`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `trigr`
--
ALTER TABLE `trigr`
  ADD PRIMARY KEY (`tid`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `did` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `pid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `test`
--
ALTER TABLE `test`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `trigr`
--
ALTER TABLE `trigr`
  MODIFY `tid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
