-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 15, 2025 at 06:08 AM
-- Server version: 10.4.11-MariaDB
-- PHP Version: 7.4.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bac2018_hotel`
--

-- --------------------------------------------------------

--
-- Table structure for table `evaluation`
--

CREATE TABLE `evaluation` (
  `DateEval` date NOT NULL,
  `IdHotel` int(11) NOT NULL DEFAULT 0,
  `NoteAccueil` int(11) NOT NULL DEFAULT 0,
  `NoteRest` int(11) NOT NULL DEFAULT 0,
  `NoteExtra` int(11) NOT NULL DEFAULT 0
) ;

--
-- Dumping data for table `evaluation`
--

INSERT INTO `evaluation` (`DateEval`, `IdHotel`, `NoteAccueil`, `NoteRest`, `NoteExtra`) VALUES
('2017-05-22', 10, 3, 1, 0),
('2017-06-15', 20, 3, 2, 2),
('2017-06-15', 30, 2, 1, 2),
('2018-02-20', 10, 2, 1, 1),
('2018-04-13', 30, 2, 2, 7);

-- --------------------------------------------------------

--
-- Table structure for table `hotel`
--

CREATE TABLE `hotel` (
  `IdHotel` int(11) NOT NULL DEFAULT 0,
  `NomHotel` varchar(50) NOT NULL DEFAULT '',
  `TelHotel` varchar(8) NOT NULL DEFAULT '',
  `VilleHotel` varchar(30) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hotel`
--

INSERT INTO `hotel` (`IdHotel`, `NomHotel`, `TelHotel`, `VilleHotel`) VALUES
(10, '5 stars', '76333444', 'Tozeur'),
(20, 'Globe', '78111111', 'tabarka'),
(30, 'The sun', '73888888', 'monastir');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `evaluation`
--
ALTER TABLE `evaluation`
  ADD PRIMARY KEY (`DateEval`,`IdHotel`),
  ADD KEY `IdHotel` (`IdHotel`);

--
-- Indexes for table `hotel`
--
ALTER TABLE `hotel`
  ADD PRIMARY KEY (`IdHotel`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `evaluation`
--
ALTER TABLE `evaluation`
  ADD CONSTRAINT `evaluation_ibfk_1` FOREIGN KEY (`IdHotel`) REFERENCES `hotel` (`IdHotel`);
COMMIT;





ALTER TABLE evaluation
ADD CONSTRAINT  CHECK(noteextra >= 0 and noteextra <= 10);

ALTER TABLE evaluation
ADD CONSTRAINT  CHECK(noterest >= 0 and noterest <= 10);

ALTER TABLE evaluation
ADD CONSTRAINT  CHECK(noteaccueil >= 0 and noteaccueil <= 10);

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
