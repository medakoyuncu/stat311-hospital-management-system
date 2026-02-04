-- phpMyAdmin SQL Dump
-- version 4.0.10deb1ubuntu0.1
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Jan 16, 2025 at 05:32 PM
-- Server version: 5.5.62-0ubuntu0.14.04.1
-- PHP Version: 5.5.9-1ubuntu4.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `hospitalemergency`
--

-- --------------------------------------------------------

--
-- Table structure for table `Ambulance`
--

CREATE TABLE IF NOT EXISTS `Ambulance` (
  `Driver_id` int(11) NOT NULL,
  `Nurse_fullname` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `Driver_fullname` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `Licence_plate` varchar(20) COLLATE utf8_bin DEFAULT NULL,
  `Nurse_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`Driver_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Ambulance`
--

INSERT INTO `Ambulance` (`Driver_id`, `Nurse_fullname`, `Driver_fullname`, `Licence_plate`, `Nurse_id`) VALUES
(1, 'Emily Johnson', 'John Smith', 'AB1234', 101),
(2, 'Sarah Davis', 'Michael Brown', 'BC5678', 102),
(3, 'Anna Taylor', 'David Wilson', 'CD9101', 103),
(4, 'Olivia Anderson', 'Chris Martinez', 'DE1213', 104),
(5, 'Sophia Harris', 'Brandon Scott', 'EF1415', 105),
(6, 'Isabella Thompson', 'James Lopez', 'FG1617', 106),
(7, 'Mia Carter', 'Daniel Walker', 'GH1819', 107),
(8, 'Charlotte White', 'Ethan Hill', 'HI2021', 108),
(9, 'Amelia Lewis', 'Benjamin Adams', 'IJ2223', 109),
(10, 'Harper Young', 'Jack Perez', 'JK2425', 110),
(11, 'Evelyn King', 'Ryan Green', 'KL2627', 111),
(12, 'Abigail Wright', 'Nathan Baker', 'LM2829', 112),
(13, 'Scarlett Hall', 'Connor Moore', 'MN3031', 113),
(14, 'Zoey Allen', 'Hunter Ramirez', 'NO3233', 114),
(15, 'Hannah Rodriguez', 'Caleb Stewart', 'OP3435', 115),
(16, 'Grace Martinez', 'Lucas Rivera', 'PQ3637', 116),
(17, 'Lily Gonzales', 'Henry Sanchez', 'QR3839', 117),
(18, 'Victoria Flores', 'Mason Carter', 'RS4041', 118),
(19, 'Eleanor Nguyen', 'Logan Brooks', 'ST4243', 119),
(20, 'Chloe Reed', 'Owen Bennett', 'TU4445', 120),
(21, 'Nora Powell', 'Aiden Butler', 'UV4647', 121),
(22, 'Aria Ward', 'Elijah Foster', 'VW4849', 122),
(23, 'Layla Morgan', 'Levi Murphy', 'WX5051', 123),
(24, 'Penelope Howard', 'Dylan Cook', 'XY5253', 124),
(25, 'Ellie Peterson', 'Sebastian Ross', 'YZ5455', 125);

-- --------------------------------------------------------

--
-- Table structure for table `Bill`
--

CREATE TABLE IF NOT EXISTS `Bill` (
  `Bill_no` int(11) NOT NULL,
  `Insurance` varchar(100) COLLATE utf8_bin DEFAULT NULL,
  `Admission_date` date DEFAULT NULL,
  `Departure_date` date DEFAULT NULL,
  PRIMARY KEY (`Bill_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Bill`
--

INSERT INTO `Bill` (`Bill_no`, `Insurance`, `Admission_date`, `Departure_date`) VALUES
(1, 'Yes', '2024-12-01', '2024-12-03'),
(2, 'No', '2024-11-25', '2024-11-28'),
(3, 'Yes', '2024-12-02', '2024-12-05'),
(4, 'Yes', '2024-11-30', '2024-12-01'),
(5, 'No', '2024-12-01', '2024-12-04'),
(6, 'Yes', '2024-12-05', '2024-12-07'),
(7, 'Yes', '2024-11-20', '2024-11-22'),
(8, 'No', '2024-12-03', '2024-12-06'),
(9, 'Yes', '2024-12-04', '2024-12-06'),
(10, 'Yes', '2024-12-05', '2024-12-07'),
(11, 'No', '2024-12-01', '2024-12-03'),
(12, 'Yes', '2024-11-15', '2024-11-18'),
(13, 'No', '2024-12-02', '2024-12-03'),
(14, 'Yes', '2024-12-06', '2024-12-09'),
(15, 'No', '2024-12-07', '2024-12-09'),
(16, 'Yes', '2024-11-22', '2024-11-25'),
(17, 'Yes', '2024-12-01', '2024-12-04'),
(18, 'No', '2024-11-29', '2024-12-01'),
(19, 'Yes', '2024-12-08', '2024-12-10'),
(20, 'No', '2024-12-03', '2024-12-05'),
(21, 'Yes', '2024-12-06', '2024-12-08'),
(22, 'No', '2024-11-18', '2024-11-20'),
(23, 'Yes', '2024-12-07', '2024-12-09'),
(24, 'Yes', '2024-11-27', '2024-11-29'),
(25, 'No', '2024-12-09', '2024-12-12');

-- --------------------------------------------------------

--
-- Table structure for table `Broughtby`
--

CREATE TABLE IF NOT EXISTS `Broughtby` (
  `Driver_id` int(11) NOT NULL DEFAULT '0',
  `Patient_id` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`Driver_id`,`Patient_id`),
  KEY `Patient_id` (`Patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Broughtby`
--

INSERT INTO `Broughtby` (`Driver_id`, `Patient_id`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25);

-- --------------------------------------------------------

--
-- Table structure for table `Companion`
--

CREATE TABLE IF NOT EXISTS `Companion` (
  `Companion_id` int(11) NOT NULL,
  `Companion_fullname` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  PRIMARY KEY (`Companion_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Companion`
--

INSERT INTO `Companion` (`Companion_id`, `Companion_fullname`) VALUES
(1, 'John Doe'),
(2, 'Emily Smith'),
(3, 'Michael Johnson'),
(4, 'Sarah Williams'),
(5, 'James Brown'),
(6, 'Jessica Miller'),
(7, 'David Davis'),
(8, 'Ashley Wilson'),
(9, 'Daniel Moore'),
(10, 'Laura Taylor'),
(11, 'Matthew Anderson'),
(12, 'Amanda Thomas'),
(13, 'Andrew Jackson'),
(14, 'Olivia Harris'),
(15, 'Christopher Martin'),
(16, 'Samantha Lee'),
(17, 'Joshua White'),
(18, 'Elizabeth Garcia'),
(19, 'Ryan Martinez'),
(20, 'Megan Robinson'),
(21, 'Brandon Clark'),
(22, 'Hannah Rodriguez'),
(23, 'Ethan Lewis'),
(24, 'Chloe Walker'),
(25, 'Nathan Hall');

-- --------------------------------------------------------

--
-- Table structure for table `Concludedby`
--

CREATE TABLE IF NOT EXISTS `Concludedby` (
  `Operation_id` int(11) NOT NULL DEFAULT '0',
  `Morgue_no` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`Operation_id`,`Morgue_no`),
  KEY `Morgue_no` (`Morgue_no`),
  KEY `Operation_id` (`Operation_id`,`Morgue_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Concludedby`
--

INSERT INTO `Concludedby` (`Operation_id`, `Morgue_no`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25);

-- --------------------------------------------------------

--
-- Table structure for table `Concludedby2`
--

CREATE TABLE IF NOT EXISTS `Concludedby2` (
  `Operation_id` int(11) NOT NULL DEFAULT '0',
  `Patient_id` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`Operation_id`,`Patient_id`),
  KEY `Patient_id` (`Patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Concludedby2`
--

INSERT INTO `Concludedby2` (`Operation_id`, `Patient_id`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25);

-- --------------------------------------------------------

--
-- Table structure for table `Decidedby`
--

CREATE TABLE IF NOT EXISTS `Decidedby` (
  `Patient_id` int(11) NOT NULL DEFAULT '0',
  `Room_id` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`Patient_id`,`Room_id`),
  KEY `Room_id` (`Room_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Decidedby`
--

INSERT INTO `Decidedby` (`Patient_id`, `Room_id`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25);

-- --------------------------------------------------------

--
-- Table structure for table `Decidedby2`
--

CREATE TABLE IF NOT EXISTS `Decidedby2` (
  `Patient_id` int(11) NOT NULL DEFAULT '0',
  `Intensivecare_id` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`Patient_id`,`Intensivecare_id`),
  KEY `Intensivecare_id` (`Intensivecare_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Decidedby2`
--

INSERT INTO `Decidedby2` (`Patient_id`, `Intensivecare_id`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25);

-- --------------------------------------------------------

--
-- Table structure for table `Decidedby3`
--

CREATE TABLE IF NOT EXISTS `Decidedby3` (
  `Patient_id` int(11) NOT NULL DEFAULT '0',
  `Doctor_id` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`Patient_id`,`Doctor_id`),
  KEY `Doctor_id` (`Doctor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Decidedby3`
--

INSERT INTO `Decidedby3` (`Patient_id`, `Doctor_id`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25);

-- --------------------------------------------------------

--
-- Table structure for table `Died`
--

CREATE TABLE IF NOT EXISTS `Died` (
  `Morgue_no` int(11) NOT NULL,
  `Necessity_of_autopsy` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `Burial_procedures` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  PRIMARY KEY (`Morgue_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Died`
--

INSERT INTO `Died` (`Morgue_no`, `Necessity_of_autopsy`, `Burial_procedures`) VALUES
(1, 'Yes', 'Cremation'),
(2, 'No', 'Traditional Burial'),
(3, 'Yes', 'Cremation'),
(4, 'No', 'Burial in family cemetery'),
(5, 'Yes', 'Cremation'),
(6, 'No', 'Public cemetery burial'),
(7, 'Yes', 'Cremation'),
(8, 'No', 'Burial in family cemetery'),
(9, 'Yes', 'State-assisted burial'),
(10, 'No', 'Private cemetery burial'),
(11, 'Yes', 'Cremation'),
(12, 'No', 'Traditional Burial'),
(13, 'Yes', 'Cremation'),
(14, 'No', 'Burial in family cemetery'),
(15, 'Yes', 'Cremation'),
(16, 'No', 'Public cemetery burial'),
(17, 'Yes', 'Cremation'),
(18, 'No', 'Burial in family cemetery'),
(19, 'Yes', 'State-assisted burial'),
(20, 'No', 'Private cemetery burial'),
(21, 'Yes', 'Cremation'),
(22, 'No', 'Traditional Burial'),
(23, 'Yes', 'Cremation'),
(24, 'No', 'Burial in family cemetery'),
(25, 'Yes', 'Cremation');

-- --------------------------------------------------------

--
-- Table structure for table `Discharged`
--

CREATE TABLE IF NOT EXISTS `Discharged` (
  `Patient_id` int(11) NOT NULL DEFAULT '0',
  `Bill_no` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`Patient_id`,`Bill_no`),
  KEY `Bill_no` (`Bill_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Discharged`
--

INSERT INTO `Discharged` (`Patient_id`, `Bill_no`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25);

-- --------------------------------------------------------

--
-- Table structure for table `Doctor`
--

CREATE TABLE IF NOT EXISTS `Doctor` (
  `Doctor_id` int(11) NOT NULL,
  `Department` varchar(100) COLLATE utf8_bin DEFAULT NULL,
  `Phone_number` varchar(15) COLLATE utf8_bin DEFAULT NULL,
  `Degree` varchar(50) COLLATE utf8_bin DEFAULT NULL,
  `Doctor_fullname` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  PRIMARY KEY (`Doctor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Doctor`
--

INSERT INTO `Doctor` (`Doctor_id`, `Department`, `Phone_number`, `Degree`, `Doctor_fullname`) VALUES
(1, 'Surgery', '555-1001', 'MD', 'Dr. John Smith'),
(2, 'Cardiology', '555-1002', 'MD, PhD', 'Dr. Sarah Jones'),
(3, 'Neurology', '555-1003', 'MD', 'Dr. Michael Lee'),
(4, 'Orthopedics', '555-1004', 'MD, MSc', 'Dr. Emily Brown'),
(5, 'Pediatrics', '555-1005', 'MD, DNB', 'Dr. James Clark'),
(6, 'Surgery', '555-1006', 'MD', 'Dr. Natalie White'),
(7, 'Cardiology', '555-1007', 'MD, PhD', 'Dr. Robert Green'),
(8, 'Neurology', '555-1008', 'MD', 'Dr. Laura Wilson'),
(9, 'Orthopedics', '555-1009', 'MD, MSc', 'Dr. David Harris'),
(10, 'Pediatrics', '555-1010', 'MD, DNB', 'Dr. Lisa Evans'),
(11, 'Surgery', '555-1011', 'MD', 'Dr. William Scott'),
(12, 'Cardiology', '555-1012', 'MD, PhD', 'Dr. Rachel Taylor'),
(13, 'Neurology', '555-1013', 'MD', 'Dr. Steven Clark'),
(14, 'Orthopedics', '555-1014', 'MD, MSc', 'Dr. Sandra Lewis'),
(15, 'Pediatrics', '555-1015', 'MD, DNB', 'Dr. Peter Harris'),
(16, 'Surgery', '555-1016', 'MD', 'Dr. Susan Miller'),
(17, 'Cardiology', '555-1017', 'MD, PhD', 'Dr. Anna King'),
(18, 'Neurology', '555-1018', 'MD', 'Dr. Henry Moore'),
(19, 'Orthopedics', '555-1019', 'MD, MSc', 'Dr. Thomas Green'),
(20, 'Pediatrics', '555-1020', 'MD, DNB', 'Dr. Julia Carter'),
(21, 'Surgery', '555-1021', 'MD', 'Dr. Brian Lee'),
(22, 'Cardiology', '555-1022', 'MD, PhD', 'Dr. Olivia Young'),
(23, 'Neurology', '555-1023', 'MD', 'Dr. Jack Scott'),
(24, 'Orthopedics', '555-1024', 'MD, MSc', 'Dr. Peter Walker'),
(25, 'Pediatrics', '555-1025', 'MD, DNB', 'Dr. Karen Wright');

-- --------------------------------------------------------

--
-- Table structure for table `Drug`
--

CREATE TABLE IF NOT EXISTS `Drug` (
  `Drug_id` int(11) NOT NULL,
  `Drug_type` varchar(100) COLLATE utf8_bin DEFAULT NULL,
  `Drug_name` varchar(100) COLLATE utf8_bin DEFAULT NULL,
  `Side_effects` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `Stock_status` int(11) DEFAULT NULL,
  PRIMARY KEY (`Drug_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Drug`
--

INSERT INTO `Drug` (`Drug_id`, `Drug_type`, `Drug_name`, `Side_effects`, `Stock_status`) VALUES
(1, 'Antibiotic', 'Amoxicillin', 'Nausea, Rash', 0),
(2, 'Painkiller', 'Ibuprofen', 'Dizziness, Headache', 0),
(3, 'Antibiotic', 'Azithromycin', 'Diarrhea, Vomiting', 0),
(4, 'Painkiller', 'Paracetamol', 'Liver damage (rare)', 0),
(5, 'Antibiotic', 'Ciprofloxacin', 'Tendon rupture', 0),
(6, 'Painkiller', 'Aspirin', 'Stomach irritation', 0),
(7, 'Antibiotic', 'Penicillin', 'Allergic reaction', 0),
(8, 'Painkiller', 'Morphine', 'Drowsiness, Constipation', 0),
(9, 'Antibiotic', 'Doxycycline', 'Skin rash, Vomiting', 0),
(10, 'Painkiller', 'Codeine', 'Drowsiness, Nausea', 0),
(11, 'Antibiotic', 'Ceftriaxone', 'Rash, Diarrhea', 0),
(12, 'Painkiller', 'Diclofenac', 'Stomach upset', 0),
(13, 'Antibiotic', 'Clindamycin', 'Abdominal pain', 0),
(14, 'Painkiller', 'Tramadol', 'Dizziness, Nausea', 0),
(15, 'Antibiotic', 'Vancomycin', 'Fever, Low blood pressure', 0),
(16, 'Painkiller', 'Fentanyl', 'Constipation, Nausea', 0),
(17, 'Antibiotic', 'Levofloxacin', 'Insomnia, Diarrhea', 0),
(18, 'Painkiller', 'Hydrocodone', 'Constipation, Drowsiness', 0),
(19, 'Antibiotic', 'Erythromycin', 'Stomach cramps', 0),
(20, 'Painkiller', 'Ketorolac', 'Stomach pain', 0),
(21, 'Antibiotic', 'Moxifloxacin', 'Dizziness, Nausea', 0),
(22, 'Painkiller', 'Oxycodone', 'Drowsiness, Constipation', 0),
(23, 'Antibiotic', 'Amikacin', 'Hearing loss, Fever', 0),
(24, 'Painkiller', 'Naproxen', 'Stomach ulcers', 0),
(25, 'Antibiotic', 'Meropenem', 'Nausea, Seizures', 0);

-- --------------------------------------------------------

--
-- Table structure for table `Intensive_care_units`
--

CREATE TABLE IF NOT EXISTS `Intensive_care_units` (
  `Intensivecare_id` int(11) NOT NULL,
  `Numberof_rooms` int(11) DEFAULT NULL,
  `Numberof_employee` int(11) DEFAULT NULL,
  `Availability_of_unit` tinyint(1) DEFAULT NULL,
  `Duty_hours` varchar(50) COLLATE utf8_bin DEFAULT NULL,
  PRIMARY KEY (`Intensivecare_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Intensive_care_units`
--

INSERT INTO `Intensive_care_units` (`Intensivecare_id`, `Numberof_rooms`, `Numberof_employee`, `Availability_of_unit`, `Duty_hours`) VALUES
(1, 10, 20, 0, '24 hours'),
(2, 8, 18, 0, '24 hours'),
(3, 6, 15, 0, '12 hours'),
(4, 12, 25, 0, '24 hours'),
(5, 5, 12, 0, '12 hours'),
(6, 7, 20, 0, '24 hours'),
(7, 9, 22, 0, '12 hours'),
(8, 10, 23, 0, '24 hours'),
(9, 4, 10, 0, '12 hours'),
(10, 8, 20, 0, '24 hours'),
(11, 6, 18, 0, '24 hours'),
(12, 7, 19, 0, '12 hours'),
(13, 9, 22, 0, '24 hours'),
(14, 11, 24, 0, '12 hours'),
(15, 8, 18, 0, '12 hours'),
(16, 10, 21, 0, '24 hours'),
(17, 5, 13, 0, '12 hours'),
(18, 6, 14, 0, '24 hours'),
(19, 7, 19, 0, '12 hours'),
(20, 12, 26, 0, '24 hours'),
(21, 8, 17, 0, '12 hours'),
(22, 9, 21, 0, '24 hours'),
(23, 10, 22, 0, '24 hours'),
(24, 7, 18, 0, '12 hours'),
(25, 11, 23, 0, '24 hours');

-- --------------------------------------------------------

--
-- Table structure for table `Not_died`
--

CREATE TABLE IF NOT EXISTS `Not_died` (
  `Patient_id` int(11) NOT NULL,
  `Patient_fullname` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `Age` int(11) DEFAULT NULL,
  `Blood_type` varchar(3) COLLATE utf8_bin DEFAULT NULL,
  PRIMARY KEY (`Patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Not_died`
--

INSERT INTO `Not_died` (`Patient_id`, `Patient_fullname`, `Age`, `Blood_type`) VALUES
(1, 'John Doe', 34, 'A+'),
(2, 'Jane Smith', 45, 'O-'),
(3, 'Michael Johnson', 23, 'B+'),
(4, 'Emily Davis', 37, 'AB+'),
(5, 'Sarah Brown', 51, 'A-'),
(6, 'David Wilson', 60, 'O+'),
(7, 'Laura White', 29, 'B-'),
(8, 'James Clark', 40, 'AB-'),
(9, 'Mary Lewis', 50, 'A+'),
(10, 'Robert Walker', 31, 'O-'),
(11, 'Patricia Harris', 60, 'B+'),
(12, 'Linda Robinson', 22, 'A-'),
(13, 'Daniel Martinez', 55, 'O+'),
(14, 'Susan Walker', 42, 'B+'),
(15, 'Charles Lee', 33, 'AB+'),
(16, 'Michelle Hall', 48, 'A+'),
(17, 'William Allen', 39, 'O-'),
(18, 'Jessica Young', 27, 'B-'),
(19, 'Thomas Scott', 61, 'AB-'),
(20, 'Dorothy King', 35, 'A+'),
(21, 'Joshua Wright', 41, 'O-'),
(22, 'Nancy Hill', 28, 'B+'),
(23, 'Kevin Adams', 47, 'A-'),
(24, 'Stephanie Carter', 32, 'O+'),
(25, 'Benjamin Evans', 53, 'B+');

-- --------------------------------------------------------

--
-- Table structure for table `Operation`
--

CREATE TABLE IF NOT EXISTS `Operation` (
  `Operation_id` int(11) NOT NULL,
  `Numberof_doctors` int(11) DEFAULT NULL,
  `Numberof_nurses` int(11) DEFAULT NULL,
  `Room` varchar(50) COLLATE utf8_bin DEFAULT NULL,
  `Type` varchar(100) COLLATE utf8_bin DEFAULT NULL,
  `Start_time` time DEFAULT NULL,
  `End_time` time DEFAULT NULL,
  PRIMARY KEY (`Operation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Operation`
--

INSERT INTO `Operation` (`Operation_id`, `Numberof_doctors`, `Numberof_nurses`, `Room`, `Type`, `Start_time`, `End_time`) VALUES
(1, 2, 3, '101', 'Surgery', '08:00:00', '10:00:00'),
(2, 3, 4, '102', 'Surgery', '09:30:00', '11:30:00'),
(3, 2, 2, '103', 'Consultation', '10:00:00', '12:00:00'),
(4, 1, 1, '104', 'Surgery', '11:00:00', '13:00:00'),
(5, 3, 5, '105', 'Consultation', '12:30:00', '14:00:00'),
(6, 2, 3, '106', 'Surgery', '13:30:00', '15:30:00'),
(7, 4, 4, '107', 'Surgery', '14:00:00', '16:00:00'),
(8, 2, 3, '108', 'Consultation', '15:00:00', '17:00:00'),
(9, 3, 3, '109', 'Surgery', '16:00:00', '18:00:00'),
(10, 2, 2, '110', 'Consultation', '17:00:00', '19:00:00'),
(11, 1, 2, '111', 'Surgery', '18:00:00', '20:00:00'),
(12, 2, 3, '112', 'Consultation', '19:00:00', '21:00:00'),
(13, 3, 4, '113', 'Surgery', '20:00:00', '22:00:00'),
(14, 2, 3, '114', 'Consultation', '21:00:00', '23:00:00'),
(15, 4, 4, '115', 'Surgery', '22:00:00', '00:00:00'),
(16, 2, 2, '116', 'Consultation', '23:00:00', '01:00:00'),
(17, 3, 3, '117', 'Surgery', '00:00:00', '02:00:00'),
(18, 2, 2, '118', 'Consultation', '01:00:00', '03:00:00'),
(19, 3, 4, '119', 'Surgery', '02:00:00', '04:00:00'),
(20, 1, 1, '120', 'Surgery', '03:00:00', '05:00:00'),
(21, 2, 3, '121', 'Consultation', '04:00:00', '06:00:00'),
(22, 3, 3, '122', 'Surgery', '05:00:00', '07:00:00'),
(23, 2, 2, '123', 'Consultation', '06:00:00', '08:00:00'),
(24, 3, 4, '124', 'Surgery', '07:00:00', '09:00:00'),
(25, 2, 3, '125', 'Consultation', '08:00:00', '10:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `Patient`
--

CREATE TABLE IF NOT EXISTS `Patient` (
  `Patient_id` int(11) NOT NULL,
  `Phone_number` varchar(15) COLLATE utf8_bin DEFAULT NULL,
  `Patient_fullname` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `Gender` varchar(10) COLLATE utf8_bin DEFAULT NULL,
  `Age` int(11) DEFAULT NULL,
  `Blood_type` varchar(3) COLLATE utf8_bin DEFAULT NULL,
  PRIMARY KEY (`Patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Patient`
--

INSERT INTO `Patient` (`Patient_id`, `Phone_number`, `Patient_fullname`, `Gender`, `Age`, `Blood_type`) VALUES
(1, '5551234567', 'John Doe', 'Male', 35, 'O+'),
(2, '5559876543', 'Jane Smith', 'Female', 29, 'A-'),
(3, '5556543210', 'Alice Johnson', 'Female', 42, 'B+'),
(4, '5551112222', 'Bob Brown', 'Male', 50, 'AB+'),
(5, '5553334444', 'Charlie Davis', 'Male', 21, 'O-'),
(6, '5554445555', 'Emily Wilson', 'Female', 31, 'A+'),
(7, '5556667777', 'Michael Taylor', 'Male', 40, 'B-'),
(8, '5558889999', 'Sarah Miller', 'Female', 25, 'AB-'),
(9, '5550001111', 'David Anderson', 'Male', 47, 'O+'),
(10, '5552223333', 'Laura Martinez', 'Female', 34, 'A+'),
(11, '5554446666', 'Chris Lee', 'Male', 22, 'O+'),
(12, '5557778888', 'Kimberly Harris', 'Female', 38, 'B+'),
(13, '5559990000', 'Brandon Thompson', 'Male', 45, 'AB+'),
(14, '5551231234', 'Anna Garcia', 'Female', 28, 'O-'),
(15, '5554564567', 'James Rodriguez', 'Male', 41, 'A+'),
(16, '5557897890', 'Megan Lopez', 'Female', 37, 'B-'),
(17, '5559879876', 'Samuel Scott', 'Male', 32, 'AB-'),
(18, '5556546543', 'Olivia Ramirez', 'Female', 26, 'O+'),
(19, '5553213210', 'Daniel Phillips', 'Male', 48, 'A+'),
(20, '5551351357', 'Sophia Carter', 'Female', 30, 'B+'),
(21, '5552462468', 'Ethan Walker', 'Male', 24, 'AB+'),
(22, '5553693697', 'Victoria Hill', 'Female', 27, 'O-'),
(23, '5551591596', 'Jack Adams', 'Male', 43, 'A+'),
(24, '5557537539', 'Natalie Mitchell', 'Female', 33, 'B-'),
(25, '5559519512', 'Benjamin Perez', 'Male', 36, 'AB-');

-- --------------------------------------------------------

--
-- Table structure for table `Room`
--

CREATE TABLE IF NOT EXISTS `Room` (
  `Room_id` int(11) NOT NULL,
  `Room_type` varchar(50) COLLATE utf8_bin DEFAULT NULL,
  `Availability` tinyint(1) DEFAULT NULL,
  `Capacity` int(11) DEFAULT NULL,
  PRIMARY KEY (`Room_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Room`
--

INSERT INTO `Room` (`Room_id`, `Room_type`, `Availability`, `Capacity`) VALUES
(1, 'Emergency', 0, 5),
(2, 'ICU', 0, 3),
(3, 'Surgery', 0, 4),
(4, 'Consultation', 0, 2),
(5, 'ICU', 0, 6),
(6, 'Emergency', 0, 5),
(7, 'Surgery', 0, 3),
(8, 'Emergency', 0, 5),
(9, 'ICU', 0, 3),
(10, 'Surgery', 0, 4),
(11, 'Consultation', 0, 2),
(12, 'ICU', 0, 4),
(13, 'Surgery', 0, 4),
(14, 'Emergency', 0, 5),
(15, 'Consultation', 0, 3),
(16, 'Surgery', 0, 5),
(17, 'ICU', 0, 4),
(18, 'Emergency', 0, 5),
(19, 'Consultation', 0, 2),
(20, 'ICU', 0, 3),
(21, 'Surgery', 0, 3),
(22, 'Emergency', 0, 4),
(23, 'ICU', 0, 5),
(24, 'Surgery', 0, 4),
(25, 'Emergency', 0, 5);

-- --------------------------------------------------------

--
-- Table structure for table `Take`
--

CREATE TABLE IF NOT EXISTS `Take` (
  `Drug_id` int(11) NOT NULL DEFAULT '0',
  `Patient_id` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`Drug_id`,`Patient_id`),
  KEY `Patient_id` (`Patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Take`
--

INSERT INTO `Take` (`Drug_id`, `Patient_id`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25);

-- --------------------------------------------------------

--
-- Table structure for table `Used`
--

CREATE TABLE IF NOT EXISTS `Used` (
  `Drug_id` int(11) NOT NULL DEFAULT '0',
  `Operation_id` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`Drug_id`,`Operation_id`),
  KEY `Operation_id` (`Operation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Used`
--

INSERT INTO `Used` (`Drug_id`, `Operation_id`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25);

-- --------------------------------------------------------

--
-- Table structure for table `Waited`
--

CREATE TABLE IF NOT EXISTS `Waited` (
  `Companion_id` int(11) NOT NULL DEFAULT '0',
  `Room_id` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`Companion_id`,`Room_id`),
  KEY `Room_id` (`Room_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `Waited`
--

INSERT INTO `Waited` (`Companion_id`, `Room_id`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Broughtby`
--
ALTER TABLE `Broughtby`
  ADD CONSTRAINT `Broughtby_ibfk_1` FOREIGN KEY (`Driver_id`) REFERENCES `Ambulance` (`Driver_id`),
  ADD CONSTRAINT `Broughtby_ibfk_2` FOREIGN KEY (`Patient_id`) REFERENCES `Patient` (`Patient_id`);

--
-- Constraints for table `Concludedby`
--
ALTER TABLE `Concludedby`
  ADD CONSTRAINT `Concludedby_ibfk_1` FOREIGN KEY (`Operation_id`) REFERENCES `Operation` (`Operation_id`),
  ADD CONSTRAINT `Concludedby_ibfk_2` FOREIGN KEY (`Morgue_no`) REFERENCES `Died` (`Morgue_no`);

--
-- Constraints for table `Concludedby2`
--
ALTER TABLE `Concludedby2`
  ADD CONSTRAINT `Concludedby2_ibfk_1` FOREIGN KEY (`Operation_id`) REFERENCES `Operation` (`Operation_id`),
  ADD CONSTRAINT `Concludedby2_ibfk_2` FOREIGN KEY (`Patient_id`) REFERENCES `Not_died` (`Patient_id`);

--
-- Constraints for table `Decidedby`
--
ALTER TABLE `Decidedby`
  ADD CONSTRAINT `Decidedby_ibfk_1` FOREIGN KEY (`Patient_id`) REFERENCES `Not_died` (`Patient_id`),
  ADD CONSTRAINT `Decidedby_ibfk_2` FOREIGN KEY (`Room_id`) REFERENCES `Room` (`Room_id`);

--
-- Constraints for table `Decidedby2`
--
ALTER TABLE `Decidedby2`
  ADD CONSTRAINT `Decidedby2_ibfk_1` FOREIGN KEY (`Patient_id`) REFERENCES `Not_died` (`Patient_id`),
  ADD CONSTRAINT `Decidedby2_ibfk_2` FOREIGN KEY (`Intensivecare_id`) REFERENCES `Intensive_care_units` (`Intensivecare_id`);

--
-- Constraints for table `Decidedby3`
--
ALTER TABLE `Decidedby3`
  ADD CONSTRAINT `Decidedby3_ibfk_1` FOREIGN KEY (`Patient_id`) REFERENCES `Not_died` (`Patient_id`),
  ADD CONSTRAINT `Decidedby3_ibfk_2` FOREIGN KEY (`Doctor_id`) REFERENCES `Doctor` (`Doctor_id`);

--
-- Constraints for table `Discharged`
--
ALTER TABLE `Discharged`
  ADD CONSTRAINT `Discharged_ibfk_1` FOREIGN KEY (`Patient_id`) REFERENCES `Patient` (`Patient_id`),
  ADD CONSTRAINT `Discharged_ibfk_2` FOREIGN KEY (`Bill_no`) REFERENCES `Bill` (`Bill_no`);

--
-- Constraints for table `Take`
--
ALTER TABLE `Take`
  ADD CONSTRAINT `Take_ibfk_1` FOREIGN KEY (`Drug_id`) REFERENCES `Drug` (`Drug_id`),
  ADD CONSTRAINT `Take_ibfk_2` FOREIGN KEY (`Patient_id`) REFERENCES `Patient` (`Patient_id`);

--
-- Constraints for table `Used`
--
ALTER TABLE `Used`
  ADD CONSTRAINT `Used_ibfk_1` FOREIGN KEY (`Drug_id`) REFERENCES `Drug` (`Drug_id`),
  ADD CONSTRAINT `Used_ibfk_2` FOREIGN KEY (`Operation_id`) REFERENCES `Operation` (`Operation_id`);

--
-- Constraints for table `Waited`
--
ALTER TABLE `Waited`
  ADD CONSTRAINT `Waited_ibfk_1` FOREIGN KEY (`Companion_id`) REFERENCES `Companion` (`Companion_id`),
  ADD CONSTRAINT `Waited_ibfk_2` FOREIGN KEY (`Room_id`) REFERENCES `Room` (`Room_id`);

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
