-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 22, 2024 at 02:39 PM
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
-- Database: `campus`
--

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`category_id`, `category_name`) VALUES
(1, 'IT Course'),
(2, 'Management'),
(3, 'Science'),
(4, 'Art'),
(5, 'Maths');

-- --------------------------------------------------------

--
-- Table structure for table `faculty`
--

CREATE TABLE `faculty` (
  `facult_id` int(25) NOT NULL,
  `category_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faculty`
--

INSERT INTO `faculty` (`facult_id`, `category_name`) VALUES
(1, 'IT Course'),
(2, 'Management'),
(3, 'low');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `phone_no` int(10) NOT NULL,
  `course` varchar(200) NOT NULL,
  `gender` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `user_id`, `name`, `email`, `phone_no`, `course`, `gender`) VALUES
(1, 2, '', '', 0, '', ''),
(3, 2, '', '', 0, '', '');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(200) NOT NULL,
  `product_desc` text NOT NULL,
  `product_image` varchar(255) NOT NULL,
  `price` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `uploaded_date` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`product_id`, `product_name`, `product_desc`, `product_image`, `price`, `category_id`, `uploaded_date`) VALUES
(1, 'Computer Science', 'Explore the world of programming, algorithms, and technology to build innovative solutions and advance digital transformation.', './uploads/Computer Science.png', 800000, 1, '2024-11-22'),
(2, 'Data Science', 'Learn to analyze complex datasets, build predictive models, and uncover actionable insights using cutting-edge analytical tools.', './uploads/data science.jpg', 850000, 1, '2024-11-22'),
(3, 'Engineering', 'Develop problem-solving skills and design solutions that shape industries, from mechanical systems to sustainable technologies.', './uploads/engineerin.jpg', 1000000, 5, '2024-11-22'),
(4, 'Business Administration', 'Master management principles, leadership strategies, and organizational operations to excel in the competitive business world.', './uploads/Business Administration1.png', 750000, 2, '2024-11-22'),
(5, 'Graphic Design', 'Unleash creativity by designing compelling visuals, branding, and digital media using professional design tools and techniques.', './uploads/Graphic Design.png', 900000, 1, '2024-11-22'),
(6, 'Psychology', 'Understand human behavior, cognition, and emotion to make a difference in mental health, research, and therapy fields.', './uploads/Psychology.png', 320000, 4, '2024-11-22'),
(7, 'Mathematics', 'Dive into the abstract world of numbers, patterns, and logic to solve complex problems and support scientific advancements.', './uploads/Mathmatics.jpeg', 250000, 5, '2024-11-22');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `student_id` int(25) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone_no` int(15) NOT NULL,
  `course` varchar(100) NOT NULL,
  `gender` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`student_id`, `name`, `email`, `phone_no`, `course`, `gender`) VALUES
(1, 'K.M.Lahiri Lakmal Abewikkrema', 'lahirulakmal123@gmail.com', 782354532, 'Computer Science', 'male'),
(2, 'D.K.G.Nuwanthika Anurdha', 'nuwanthikaanuu@gmail.com', 774585552, 'Business Administration', 'female'),
(3, 'D.G.M.Ruwanthi Gamage', 'ruwanthigamage456@gmail.com', 758642753, 'Psychology', 'female'),
(4, 'W.D.Yasith Dewinda Bandara', 'yasithbanadara2001@gmail.com', 762242494, 'Business Administration', 'male'),
(5, 'S.W.D.Gimhani Dulochana', 'dulochanaagimhani@gmail.com', 746564186, 'Mathematics', 'female'),
(6, 'Y.S.Parami Wathsala', 'paramii2003@gmail.com', 786365479, 'Data Science', 'female');

-- --------------------------------------------------------

--
-- Table structure for table `teachers`
--

CREATE TABLE `teachers` (
  `id` int(11) NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(225) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(100) NOT NULL,
  `phone_no` int(10) NOT NULL,
  `course` varchar(100) NOT NULL,
  `gender` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teachers`
--

INSERT INTO `teachers` (`id`, `first_name`, `last_name`, `email`, `password`, `phone_no`, `course`, `gender`) VALUES
(1, 'Gihani', 'Amarathunaga', 'amarathungagihani@gmail.com', '12345', 727441123, 'Graphic Design', 'female');

-- --------------------------------------------------------

--
-- Table structure for table `uploads`
--

CREATE TABLE `uploads` (
  `id` int(11) NOT NULL,
  `teacher_id` int(11) DEFAULT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `uploaded_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `uploads`
--

INSERT INTO `uploads` (`id`, `teacher_id`, `file_name`, `file_type`, `file_path`, `uploaded_at`) VALUES
(0, 1, 'CIT112 Web Technology - Project.pdf', 'application/pdf', 'uploads/CIT112 Web Technology - Project.pdf', '2024-11-22 16:19:44');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `first_name` varchar(200) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(150) NOT NULL,
  `contact_no` varchar(10) NOT NULL,
  `registered_at` date NOT NULL DEFAULT current_timestamp(),
  `isAdmin` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `first_name`, `last_name`, `email`, `password`, `contact_no`, `registered_at`, `isAdmin`) VALUES
(1, 'Admin', 'Admin', 'admin1@gmail.com', 'admin1', '0784512369', '2022-04-10', 1),
(2, 'Admin2', 'Ireshika', 'admin2@gmail.com', 'admin2', '0761132393', '2022-04-10', 0);

-- --------------------------------------------------------

--
-- Table structure for table `usersstu`
--

CREATE TABLE `usersstu` (
  `firstName` varchar(100) NOT NULL,
  `lastName` varchar(100) NOT NULL,
  `email` varchar(225) NOT NULL,
  `password` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usersstu`
--

INSERT INTO `usersstu` (`firstName`, `lastName`, `email`, `password`) VALUES
('ireshika', 'premarathna', 'sewwandiereshika@gmail.com', '123'),
('Gayashan', 'Balasooriya', 'enukagayashan1234@gmail.com', '1234');

-- --------------------------------------------------------

--
-- Table structure for table `userstea`
--

CREATE TABLE `userstea` (
  `firstName` varchar(100) NOT NULL,
  `lastName` varchar(100) NOT NULL,
  `email` varchar(225) NOT NULL,
  `password` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `userstea`
--

INSERT INTO `userstea` (`firstName`, `lastName`, `email`, `password`) VALUES
('ireshika', 'premarathna', 'sewwandiereshika@gmail.com', '1234'),
('Sadali', 'Wirakoon', 'sadali@gmail.com', '1234');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `faculty`
--
ALTER TABLE `faculty`
  ADD PRIMARY KEY (`facult_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`student_id`);

--
-- Indexes for table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `faculty`
--
ALTER TABLE `faculty`
  MODIFY `facult_id` int(25) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `student`
--
ALTER TABLE `student`
  MODIFY `student_id` int(25) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `teachers`
--
ALTER TABLE `teachers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
