-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Oct 27, 2025 at 12:37 PM
-- Server version: 10.11.10-MariaDB-log
-- PHP Version: 8.3.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `jakloth`
--

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_brand_left`
--

CREATE TABLE `jakloth_brand_left` (
  `id` int(11) NOT NULL,
  `brand_text` text NOT NULL,
  `brand_image` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_brand_right`
--

CREATE TABLE `jakloth_brand_right` (
  `id` int(11) NOT NULL,
  `brand_text` text NOT NULL,
  `brand_image` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_event`
--

CREATE TABLE `jakloth_event` (
  `id` int(11) NOT NULL,
  `event_name` varchar(10) NOT NULL,
  `event_date` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_event_list`
--

CREATE TABLE `jakloth_event_list` (
  `id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `list_image` text NOT NULL,
  `list_artist` varchar(100) NOT NULL,
  `list_url` text NOT NULL,
  `list_time_start` time NOT NULL,
  `list_time_end` time NOT NULL,
  `list_place` varchar(50) NOT NULL,
  `list_text` varchar(200) NOT NULL,
  `list_subtext` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_faq_answer`
--

CREATE TABLE `jakloth_faq_answer` (
  `id` int(11) NOT NULL,
  `faq_question_id` int(11) NOT NULL,
  `faq_answer_text` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_faq_question`
--

CREATE TABLE `jakloth_faq_question` (
  `id` int(11) NOT NULL,
  `faq_question_text` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_gallery`
--

CREATE TABLE `jakloth_gallery` (
  `id` int(11) NOT NULL,
  `gallery_image` text NOT NULL,
  `galley_url` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_hero`
--

CREATE TABLE `jakloth_hero` (
  `id` int(11) NOT NULL,
  `hero_code` varchar(20) NOT NULL,
  `hero_name` varchar(255) NOT NULL,
  `hero_city` varchar(20) NOT NULL,
  `hero_address` text NOT NULL,
  `hero_start_date` date NOT NULL,
  `hero_end_date` date NOT NULL,
  `hero_file` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `jakloth_hero`
--

INSERT INTO `jakloth_hero` (`id`, `hero_code`, `hero_name`, `hero_city`, `hero_address`, `hero_start_date`, `hero_end_date`, `hero_file`, `created_at`) VALUES
(1, 'event-191025', 'YEAR\r\n<br>\r\nEND SALE\r\n<br>\r\n2025', 'Jakarta', 'Istora GBK Senayan Jakarta', '2025-12-24', '2025-12-28', '/assets/img/hero/hero-1.jpg', '2025-10-19 10:18:35');

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_marquee`
--

CREATE TABLE `jakloth_marquee` (
  `id` int(11) NOT NULL,
  `marquee_text` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `jakloth_marquee`
--

INSERT INTO `jakloth_marquee` (`id`, `marquee_text`, `created_at`) VALUES
(1, 'YEAR END SALE 2025', '2025-10-27 03:32:03'),
(2, 'YEAR END SALE 2025', '2025-10-27 03:32:03'),
(3, 'YEAR END SALE 2025', '2025-10-27 03:32:03'),
(4, 'YEAR END SALE 2025', '2025-10-27 03:32:03');

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_marquee_footer`
--

CREATE TABLE `jakloth_marquee_footer` (
  `id` int(11) NOT NULL,
  `marquee_footer_image` text NOT NULL,
  `marquee_footer_text` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_news`
--

CREATE TABLE `jakloth_news` (
  `id` int(11) NOT NULL,
  `news_image` text NOT NULL,
  `news_date` date NOT NULL,
  `news_tags` varchar(50) NOT NULL,
  `news_title` varchar(100) NOT NULL,
  `news_url` text NOT NULL,
  `news_text` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_staytuned`
--

CREATE TABLE `jakloth_staytuned` (
  `id` int(11) NOT NULL,
  `staytuned_image` text NOT NULL,
  `staytuned_url` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_team`
--

CREATE TABLE `jakloth_team` (
  `id` int(11) NOT NULL,
  `team_text` text NOT NULL,
  `team_shape_image` text NOT NULL,
  `team_sub_text` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_team_list`
--

CREATE TABLE `jakloth_team_list` (
  `id` int(11) NOT NULL,
  `team_id` int(11) NOT NULL,
  `list_name` varchar(50) NOT NULL,
  `list_image` text NOT NULL,
  `list_facebook_url` text NOT NULL,
  `list_twitter_url` text NOT NULL,
  `list_instagram_url` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_testimonial`
--

CREATE TABLE `jakloth_testimonial` (
  `id` int(11) NOT NULL,
  `testimonial_image` text NOT NULL,
  `testimonial_text` text NOT NULL,
  `testimonial_name` varchar(100) NOT NULL,
  `testimonial_subtext` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_ticket`
--

CREATE TABLE `jakloth_ticket` (
  `id` int(11) NOT NULL,
  `ticket_text` varchar(200) NOT NULL,
  `ticket_subtext` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_ticket_list`
--

CREATE TABLE `jakloth_ticket_list` (
  `id` int(11) NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `list_name` varchar(100) NOT NULL,
  `list_text` text NOT NULL,
  `list_price` varchar(5) NOT NULL,
  `list_include` text NOT NULL,
  `list_url` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jakloth_video`
--

CREATE TABLE `jakloth_video` (
  `id` int(11) NOT NULL,
  `video_left_image1` text NOT NULL,
  `video_left_image2` text NOT NULL,
  `video_right_image1` text NOT NULL,
  `video_shape_image` text NOT NULL,
  `video_top_shape_image` text NOT NULL,
  `video_text` text NOT NULL,
  `video_thumbnail` text NOT NULL,
  `video_url` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `jakloth_brand_left`
--
ALTER TABLE `jakloth_brand_left`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_brand_right`
--
ALTER TABLE `jakloth_brand_right`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_event`
--
ALTER TABLE `jakloth_event`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_event_list`
--
ALTER TABLE `jakloth_event_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_faq_answer`
--
ALTER TABLE `jakloth_faq_answer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_faq_question`
--
ALTER TABLE `jakloth_faq_question`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_gallery`
--
ALTER TABLE `jakloth_gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_hero`
--
ALTER TABLE `jakloth_hero`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_marquee`
--
ALTER TABLE `jakloth_marquee`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_marquee_footer`
--
ALTER TABLE `jakloth_marquee_footer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_news`
--
ALTER TABLE `jakloth_news`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_staytuned`
--
ALTER TABLE `jakloth_staytuned`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_team`
--
ALTER TABLE `jakloth_team`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_team_list`
--
ALTER TABLE `jakloth_team_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `team_id` (`team_id`);

--
-- Indexes for table `jakloth_testimonial`
--
ALTER TABLE `jakloth_testimonial`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_ticket`
--
ALTER TABLE `jakloth_ticket`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_ticket_list`
--
ALTER TABLE `jakloth_ticket_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jakloth_video`
--
ALTER TABLE `jakloth_video`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `jakloth_brand_left`
--
ALTER TABLE `jakloth_brand_left`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jakloth_brand_right`
--
ALTER TABLE `jakloth_brand_right`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jakloth_event`
--
ALTER TABLE `jakloth_event`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jakloth_event_list`
--
ALTER TABLE `jakloth_event_list`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jakloth_faq_answer`
--
ALTER TABLE `jakloth_faq_answer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jakloth_faq_question`
--
ALTER TABLE `jakloth_faq_question`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jakloth_gallery`
--
ALTER TABLE `jakloth_gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jakloth_hero`
--
ALTER TABLE `jakloth_hero`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `jakloth_marquee`
--
ALTER TABLE `jakloth_marquee`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `jakloth_marquee_footer`
--
ALTER TABLE `jakloth_marquee_footer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jakloth_news`
--
ALTER TABLE `jakloth_news`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jakloth_staytuned`
--
ALTER TABLE `jakloth_staytuned`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jakloth_team`
--
ALTER TABLE `jakloth_team`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jakloth_team_list`
--
ALTER TABLE `jakloth_team_list`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jakloth_testimonial`
--
ALTER TABLE `jakloth_testimonial`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jakloth_ticket`
--
ALTER TABLE `jakloth_ticket`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jakloth_ticket_list`
--
ALTER TABLE `jakloth_ticket_list`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jakloth_video`
--
ALTER TABLE `jakloth_video`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
