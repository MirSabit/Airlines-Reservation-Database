-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:4306
-- Generation Time: Oct 15, 2026 at 06:30 AM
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
-- Database: `airline_reservation`
--
CREATE DATABASE IF NOT EXISTS `airline_reservation` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `airline_reservation`;

-- --------------------------------------------------------

--
-- Table structure for table `aircraft`
--

CREATE TABLE `aircraft` (
  `aircraft_id` int(11) NOT NULL,
  `model` varchar(100) NOT NULL,
  `manufacturer` varchar(100) NOT NULL,
  `seating_capacity` int(11) NOT NULL,
  `maintenance_status` enum('Operational','Scheduled Maintenance','Under Maintenance','Retired') NOT NULL DEFAULT 'Operational',
  CHECK (`seating_capacity` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `aircraft`
--

INSERT INTO `aircraft` (`aircraft_id`, `model`, `manufacturer`, `seating_capacity`, `maintenance_status`) VALUES
(1, 'Boeing 737-800', 'Boeing', 189, 'Operational'),
(2, 'Airbus A320-200', 'Airbus', 180, 'Operational'),
(3, 'Boeing 787-8 Dreamliner', 'Boeing', 271, 'Operational'),
(4, 'Airbus A321-200', 'Airbus', 220, 'Operational'),
(5, 'ATR 72-600', 'ATR', 70, 'Operational'),
(6, 'Dash 8 Q400', 'De Havilland Canada', 78, 'Scheduled Maintenance'),
(7, 'Boeing 777-300ER', 'Boeing', 396, 'Operational'),
(8, 'Boeing 737 MAX 8', 'Boeing', 178, 'Operational'),
(9, 'Airbus A330-300', 'Airbus', 290, 'Operational'),
(10, 'Embraer E190', 'Embraer', 100, 'Under Maintenance');

-- --------------------------------------------------------

--
-- Table structure for table `airports`
--

CREATE TABLE `airports` (
  `airport_id` int(11) NOT NULL,
  `airport_name` varchar(150) NOT NULL,
  `city` varchar(100) NOT NULL,
  `country` varchar(100) NOT NULL,
  `airport_code` char(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `airports`
--

INSERT INTO `airports` (`airport_id`, `airport_name`, `city`, `country`, `airport_code`) VALUES
(1, 'Hazrat Shahjalal International Airport', 'Dhaka', 'Bangladesh', 'DAC'),
(2, 'Shah Amanat International Airport', 'Chattogram', 'Bangladesh', 'CGP'),
(3, 'Osmani International Airport', 'Sylhet', 'Bangladesh', 'ZYL'),
(4, 'Cox\'s Bazar Airport', 'Cox\'s Bazar', 'Bangladesh', 'CXB'),
(5, 'Shah Makhdum Airport', 'Rajshahi', 'Bangladesh', 'RJH'),
(6, 'Jessore Airport', 'Jashore', 'Bangladesh', 'JSR'),
(7, 'Saidpur Airport', 'Saidpur', 'Bangladesh', 'SPD'),
(8, 'Dubai International Airport', 'Dubai', 'United Arab Emirates', 'DXB'),
(9, 'Singapore Changi Airport', 'Singapore', 'Singapore', 'SIN'),
(10, 'Suvarnabhumi Airport', 'Bangkok', 'Thailand', 'BKK');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `booking_id` int(11) NOT NULL,
  `booking_date` datetime NOT NULL DEFAULT current_timestamp(),
  `seat_number` varchar(5) NOT NULL,
  `travel_class` enum('Economy','Premium Economy','Business','First') NOT NULL DEFAULT 'Economy',
  `booking_status` enum('Pending','Confirmed','Checked-In','Cancelled') NOT NULL DEFAULT 'Pending',
  `passenger_id` int(11) NOT NULL,
  `flight_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`booking_id`, `booking_date`, `seat_number`, `travel_class`, `booking_status`, `passenger_id`, `flight_id`) VALUES
(1, '2026-10-01 10:15:00', '12A', 'Economy', 'Confirmed', 1, 1),
(2, '2026-10-02 11:30:00', '12B', 'Economy', 'Confirmed', 2, 1),
(3, '2026-10-02 15:45:00', '3A', 'Business', 'Confirmed', 3, 1),
(4, '2026-10-03 09:20:00', '14C', 'Economy', 'Confirmed', 4, 2),
(5, '2026-10-03 18:05:00', '15D', 'Economy', 'Pending', 5, 2),
(6, '2026-10-04 12:00:00', '8F', 'Economy', 'Confirmed', 6, 3),
(7, '2026-10-04 14:40:00', '3B', 'Business', 'Confirmed', 7, 3),
(8, '2026-10-05 10:10:00', '20D', 'Economy', 'Confirmed', 8, 4),
(9, '2026-10-05 16:25:00', '5A', 'Business', 'Confirmed', 9, 5),
(10, '2026-10-06 08:50:00', '30C', 'Economy', 'Confirmed', 10, 5),
(11, '2026-10-06 19:30:00', '7A', 'Economy', 'Confirmed', 1, 6),
(12, '2026-10-07 13:15:00', '2A', 'First', 'Confirmed', 7, 7),
(13, '2026-10-08 11:00:00', '22C', 'Premium Economy', 'Confirmed', 3, 8),
(14, '2026-10-08 17:45:00', '10B', 'Economy', 'Cancelled', 9, 9),
(15, '2026-10-09 09:35:00', '15E', 'Economy', 'Confirmed', 10, 10);

-- --------------------------------------------------------

--
-- Table structure for table `booking_log`
--

CREATE TABLE `booking_log` (
  `log_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `booking_date` datetime NOT NULL,
  `seat_number` varchar(5) NOT NULL,
  `travel_class` varchar(20) NOT NULL,
  `booking_status` varchar(20) NOT NULL,
  `passenger_id` int(11) NOT NULL,
  `flight_id` int(11) NOT NULL,
  `deleted_at` datetime NOT NULL DEFAULT current_timestamp(),
  `deleted_by` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `crew_members`
--

CREATE TABLE `crew_members` (
  `crew_id` int(11) NOT NULL,
  `crew_name` varchar(150) NOT NULL,
  `position` enum('Captain','First Officer','Flight Attendant','Purser','Flight Engineer') NOT NULL,
  `license_number` varchar(50) NOT NULL,
  `employment_status` enum('Active','On Leave','Suspended','Retired','Resigned') NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `crew_members`
--

INSERT INTO `crew_members` (`crew_id`, `crew_name`, `position`, `license_number`, `employment_status`) VALUES
(1, 'Capt. Aminul Islam', 'Captain', 'LIC-CPT-1001', 'Active'),
(2, 'Capt. Sabrina Chowdhury', 'Captain', 'LIC-CPT-1002', 'Active'),
(3, 'Capt. Tanvir Alam', 'Captain', 'LIC-CPT-1003', 'Active'),
(4, 'Imran Kabir', 'First Officer', 'LIC-FO-2001', 'Active'),
(5, 'Farhana Yasmin', 'First Officer', 'LIC-FO-2002', 'Active'),
(6, 'Shakil Mahmud', 'First Officer', 'LIC-FO-2003', 'Active'),
(7, 'Mitu Akter', 'Flight Attendant', 'LIC-FA-3001', 'Active'),
(8, 'Jannat Ara', 'Flight Attendant', 'LIC-FA-3002', 'Active'),
(9, 'Rafiq Uddin', 'Purser', 'LIC-PU-4001', 'On Leave'),
(10, 'Sadia Rahman', 'Flight Attendant', 'LIC-FA-3003', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `flights`
--

CREATE TABLE `flights` (
  `flight_id` int(11) NOT NULL,
  `flight_number` varchar(10) NOT NULL,
  `departure_airport_id` int(11) NOT NULL,
  `arrival_airport_id` int(11) NOT NULL,
  `aircraft_id` int(11) NOT NULL,
  `departure_time` datetime NOT NULL,
  `arrival_time` datetime NOT NULL,
  `flight_status` enum('Scheduled','On Time','Delayed','Departed','Arrived','Cancelled') NOT NULL DEFAULT 'Scheduled',
  `base_fare` decimal(10,2) NOT NULL,
  CHECK (`arrival_time` > `departure_time`),
  CHECK (`departure_airport_id` <> `arrival_airport_id`),
  CHECK (`base_fare` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `flights`
--

INSERT INTO `flights` (`flight_id`, `flight_number`, `departure_airport_id`, `arrival_airport_id`, `aircraft_id`, `departure_time`, `arrival_time`, `flight_status`, `base_fare`) VALUES
(1, 'BG101', 1, 2, 1, '2026-10-16 08:00:00', '2026-10-16 09:00:00', 'Scheduled', 6500),
(2, 'BG102', 2, 1, 4, '2026-10-16 10:00:00', '2026-10-16 11:15:00', 'Delayed', 6500),
(3, 'BG103', 1, 3, 4, '2026-10-17 07:30:00', '2026-10-17 08:30:00', 'Scheduled', 7000),
(4, 'BG104', 1, 4, 2, '2026-10-17 11:00:00', '2026-10-17 12:15:00', 'Delayed', 9500),
(5, 'BG105', 1, 8, 3, '2026-10-18 02:15:00', '2026-10-18 05:45:00', 'Scheduled', 38000),
(6, 'BG106', 1, 5, 5, '2026-10-18 09:00:00', '2026-10-18 10:00:00', 'Scheduled', 5500),
(7, 'BG107', 1, 9, 7, '2026-10-19 09:30:00', '2026-10-19 16:00:00', 'Scheduled', 45000),
(8, 'BG108', 1, 10, 9, '2026-10-19 13:00:00', '2026-10-19 17:30:00', 'Delayed', 32000),
(9, 'BG109', 1, 6, 6, '2026-10-20 08:30:00', '2026-10-20 09:20:00', 'Cancelled', 4800),
(10, 'BG110', 9, 1, 3, '2026-10-21 12:00:00', '2026-10-21 15:00:00', 'Scheduled', 44000);

-- --------------------------------------------------------

--
-- Table structure for table `flight_crew`
--

CREATE TABLE `flight_crew` (
  `assignment_id` int(11) NOT NULL,
  `flight_id` int(11) NOT NULL,
  `crew_id` int(11) NOT NULL,
  `duty_role` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `flight_crew`
--

INSERT INTO `flight_crew` (`assignment_id`, `flight_id`, `crew_id`, `duty_role`) VALUES
(1, 1, 1, 'Captain'),
(2, 1, 4, 'First Officer'),
(3, 1, 7, 'Cabin Crew'),
(4, 2, 2, 'Captain'),
(5, 2, 5, 'First Officer'),
(6, 2, 8, 'Cabin Crew'),
(7, 3, 3, 'Captain'),
(8, 3, 6, 'First Officer'),
(9, 3, 10, 'Cabin Crew'),
(10, 4, 1, 'Captain'),
(11, 4, 4, 'First Officer'),
(12, 4, 7, 'Cabin Crew'),
(13, 5, 2, 'Captain'),
(14, 5, 5, 'First Officer'),
(15, 5, 8, 'Cabin Crew'),
(16, 6, 3, 'Captain'),
(17, 6, 6, 'First Officer'),
(18, 6, 10, 'Cabin Crew'),
(19, 7, 1, 'Captain'),
(20, 7, 4, 'First Officer'),
(21, 7, 7, 'Cabin Crew'),
(22, 8, 2, 'Captain'),
(23, 8, 5, 'First Officer'),
(24, 8, 8, 'Cabin Crew'),
(25, 9, 3, 'Captain'),
(26, 9, 6, 'First Officer'),
(27, 9, 10, 'Cabin Crew'),
(28, 10, 1, 'Captain'),
(29, 10, 4, 'First Officer'),
(30, 10, 7, 'Cabin Crew');

-- --------------------------------------------------------

--
-- Table structure for table `passengers`
--

CREATE TABLE `passengers` (
  `passenger_id` int(11) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `passport_number` varchar(20) NOT NULL,
  `nationality` varchar(50) NOT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `passengers`
--

INSERT INTO `passengers` (`passenger_id`, `full_name`, `passport_number`, `nationality`, `phone_number`, `email`) VALUES
(1, 'Rahim Ahmed', 'BN1000001', 'Bangladeshi', '01711000001', 'rahim.ahmed@gmail.com'),
(2, 'Karim Hasan', 'BN1000002', 'Bangladeshi', '01711000002', 'karim.hasan@gmail.com'),
(3, 'Nila Sultana', 'BN1000003', 'Bangladeshi', '01711000003', 'nila.sultana@gmail.com'),
(4, 'Arif Khan', 'BN1000004', 'Bangladeshi', '01711000004', 'arif.khan@gmail.com'),
(5, 'Nusrat Jahan', 'BN1000005', 'Bangladeshi', '01711000005', 'nusrat.jahan@gmail.com'),
(6, 'Fahim Hossain', 'BN1000006', 'Bangladeshi', '01711000006', 'fahim.hossain@gmail.com'),
(7, 'Mahfuzur Rahman', 'BN1000007', 'Bangladeshi', '01711000007', 'mahfuz.rahman@gmail.com'),
(8, 'Tasnim Rahman', 'BN1000008', 'Bangladeshi', '01711000008', 'tasnim.rahman@gmail.com'),
(9, 'James Carter', 'GB5500009', 'British', '+447700900009', 'james.carter@outlook.com'),
(10, 'Priya Sharma', 'IN7700010', 'Indian', '+919800000010', 'priya.sharma@yahoo.com');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `tax_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `final_amount` decimal(12,2) NOT NULL,
  `payment_method` enum('Cash','Credit Card','Debit Card','Mobile Banking','Online Payment') NOT NULL,
  `payment_date` datetime DEFAULT NULL,
  `payment_status` enum('Paid','Pending','Refunded','Failed') NOT NULL DEFAULT 'Pending',
  `booking_id` int(11) NOT NULL,
  CHECK (`amount` >= 0),
  CHECK (`tax_amount` >= 0),
  CHECK (`discount_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `amount`, `tax_amount`, `discount_amount`, `final_amount`, `payment_method`, `payment_date`, `payment_status`, `booking_id`) VALUES
(1, 6500.00, 650.00, 0.00, 7150.00, 'Credit Card', '2026-10-01 10:15:00', 'Paid', 1),
(2, 6500.00, 650.00, 500.00, 6650.00, 'Mobile Banking', '2026-10-02 11:30:00', 'Paid', 2),
(3, 16250.00, 1625.00, 1000.00, 16875.00, 'Cash', '2026-10-02 15:45:00', 'Paid', 3),
(4, 6500.00, 650.00, 0.00, 7150.00, 'Debit Card', '2026-10-03 09:20:00', 'Paid', 4),
(5, 6500.00, 650.00, 0.00, 7150.00, 'Online Payment', NULL, 'Pending', 5),
(6, 7000.00, 700.00, 0.00, 7700.00, 'Credit Card', '2026-10-04 12:00:00', 'Paid', 6),
(7, 17500.00, 1750.00, 1000.00, 18250.00, 'Mobile Banking', '2026-10-04 14:40:00', 'Paid', 7),
(8, 9500.00, 950.00, 0.00, 10450.00, 'Cash', '2026-10-05 10:10:00', 'Paid', 8),
(9, 95000.00, 9500.00, 2000.00, 102500.00, 'Debit Card', '2026-10-05 16:25:00', 'Paid', 9),
(10, 38000.00, 3800.00, 0.00, 41800.00, 'Online Payment', '2026-10-06 08:50:00', 'Paid', 10),
(11, 5500.00, 550.00, 0.00, 6050.00, 'Credit Card', '2026-10-06 19:30:00', 'Paid', 11),
(12, 180000.00, 18000.00, 5000.00, 193000.00, 'Mobile Banking', '2026-10-07 13:15:00', 'Paid', 12),
(13, 48000.00, 4800.00, 0.00, 52800.00, 'Cash', '2026-10-08 11:00:00', 'Paid', 13),
(14, 4800.00, 480.00, 0.00, 5280.00, 'Debit Card', '2026-10-08 17:45:00', 'Refunded', 14),
(15, 44000.00, 4400.00, 0.00, 48400.00, 'Online Payment', '2026-10-09 09:35:00', 'Paid', 15);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `aircraft`
--
ALTER TABLE `aircraft`
  ADD PRIMARY KEY (`aircraft_id`);

--
-- Indexes for table `airports`
--
ALTER TABLE `airports`
  ADD PRIMARY KEY (`airport_id`),
  ADD UNIQUE KEY `uq_airport_code` (`airport_code`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `fk_booking_passenger` (`passenger_id`),
  ADD KEY `fk_booking_flight` (`flight_id`);

--
-- Indexes for table `booking_log`
--
ALTER TABLE `booking_log`
  ADD PRIMARY KEY (`log_id`);

--
-- Indexes for table `crew_members`
--
ALTER TABLE `crew_members`
  ADD PRIMARY KEY (`crew_id`),
  ADD UNIQUE KEY `uq_crew_license` (`license_number`);

--
-- Indexes for table `flights`
--
ALTER TABLE `flights`
  ADD PRIMARY KEY (`flight_id`),
  ADD UNIQUE KEY `uq_flight_number` (`flight_number`),
  ADD KEY `fk_flight_departure` (`departure_airport_id`),
  ADD KEY `fk_flight_arrival` (`arrival_airport_id`),
  ADD KEY `fk_flight_aircraft` (`aircraft_id`);

--
-- Indexes for table `flight_crew`
--
ALTER TABLE `flight_crew`
  ADD PRIMARY KEY (`assignment_id`),
  ADD UNIQUE KEY `uq_flight_crew` (`flight_id`,`crew_id`),
  ADD KEY `fk_flight_crew_crew` (`crew_id`);

--
-- Indexes for table `passengers`
--
ALTER TABLE `passengers`
  ADD PRIMARY KEY (`passenger_id`),
  ADD UNIQUE KEY `uq_passenger_passport` (`passport_number`),
  ADD UNIQUE KEY `uq_passenger_email` (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD UNIQUE KEY `uq_payment_booking` (`booking_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `uq_user_username` (`username`),
  ADD UNIQUE KEY `uq_user_email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `aircraft`
--
ALTER TABLE `aircraft`
  MODIFY `aircraft_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `airports`
--
ALTER TABLE `airports`
  MODIFY `airport_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `booking_log`
--
ALTER TABLE `booking_log`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `crew_members`
--
ALTER TABLE `crew_members`
  MODIFY `crew_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `flights`
--
ALTER TABLE `flights`
  MODIFY `flight_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `flight_crew`
--
ALTER TABLE `flight_crew`
  MODIFY `assignment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `passengers`
--
ALTER TABLE `passengers`
  MODIFY `passenger_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `fk_booking_flight` FOREIGN KEY (`flight_id`) REFERENCES `flights` (`flight_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_booking_passenger` FOREIGN KEY (`passenger_id`) REFERENCES `passengers` (`passenger_id`) ON UPDATE CASCADE;

--
-- Constraints for table `flights`
--
ALTER TABLE `flights`
  ADD CONSTRAINT `fk_flight_aircraft` FOREIGN KEY (`aircraft_id`) REFERENCES `aircraft` (`aircraft_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_flight_arrival` FOREIGN KEY (`arrival_airport_id`) REFERENCES `airports` (`airport_id`),
  ADD CONSTRAINT `fk_flight_departure` FOREIGN KEY (`departure_airport_id`) REFERENCES `airports` (`airport_id`);

--
-- Constraints for table `flight_crew`
--
ALTER TABLE `flight_crew`
  ADD CONSTRAINT `fk_flight_crew_crew` FOREIGN KEY (`crew_id`) REFERENCES `crew_members` (`crew_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_flight_crew_flight` FOREIGN KEY (`flight_id`) REFERENCES `flights` (`flight_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payment_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`) ON UPDATE CASCADE;
COMMIT;

-- --------------------------------------------------------

--
-- Triggers `bookings`
--
DELIMITER $$

-- Trigger 1: block a booking when the seat is already taken on the same flight
CREATE TRIGGER `trg_check_seat_availability` BEFORE INSERT ON `bookings` FOR EACH ROW BEGIN
  DECLARE v_taken INT DEFAULT 0;

  SELECT COUNT(*) INTO v_taken
  FROM `bookings`
  WHERE `flight_id` = NEW.flight_id
    AND `seat_number` = NEW.seat_number
    AND `booking_status` <> 'Cancelled';

  IF v_taken > 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Booking failed: this seat is already booked for the selected flight.';
  END IF;
END$$

-- Trigger 3: keep a log of every deleted booking
CREATE TRIGGER `trg_log_deleted_booking` AFTER DELETE ON `bookings` FOR EACH ROW BEGIN
  INSERT INTO `booking_log`
    (`booking_id`, `booking_date`, `seat_number`, `travel_class`, `booking_status`,
     `passenger_id`, `flight_id`, `deleted_at`, `deleted_by`)
  VALUES
    (OLD.booking_id, OLD.booking_date, OLD.seat_number, OLD.travel_class, OLD.booking_status,
     OLD.passenger_id, OLD.flight_id, NOW(), CURRENT_USER());
END$$

--
-- Triggers `payments`
--
-- Trigger 2: Final_Amount = Amount + Tax - Discount (recalculated on every update)
CREATE TRIGGER `trg_payment_final_amount_update` BEFORE UPDATE ON `payments` FOR EACH ROW BEGIN
  SET NEW.final_amount = NEW.amount + NEW.tax_amount - NEW.discount_amount;
END$$

-- Same rule applied on insert so a new payment can never carry a wrong total
CREATE TRIGGER `trg_payment_final_amount_insert` BEFORE INSERT ON `payments` FOR EACH ROW BEGIN
  SET NEW.final_amount = NEW.amount + NEW.tax_amount - NEW.discount_amount;
END$$

DELIMITER ;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
