-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Feb 14, 2025 at 10:32 AM
-- Server version: 10.6.14-MariaDB
-- PHP Version: 8.1.21

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `webpx_cokhi3`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `webi_uid` varchar(256) DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `lft` int(11) DEFAULT NULL,
  `rght` int(11) DEFAULT NULL,
  `username` varchar(32) DEFAULT NULL,
  `password` varchar(32) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `images` longtext DEFAULT NULL,
  `fullname` varchar(34) DEFAULT NULL,
  `email` varchar(64) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `role` text DEFAULT NULL,
  `last_logged` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `webi_uid`, `parent_id`, `lft`, `rght`, `username`, `password`, `image`, `images`, `fullname`, `email`, `phone`, `description`, `content`, `role`, `last_logged`, `status`) VALUES
(1, '2', NULL, NULL, NULL, 'admin', '21232f297a57a5a743894a0e4a801fc3', NULL, NULL, 'Administrator', 'buithanhcong.nd@gmail.com', NULL, NULL, NULL, NULL, 1738830814, 1),
(3, '1', NULL, NULL, NULL, 'test', 'c4ca4238a0b923820dcc509a6f75849b', '', NULL, 'Bui Van Hung', 'id60119@gmail.com', '0123456788', '<p>des</p>\n', '<p>cc</p>\n', 'category_list,category_add,product_list,product_add,news_list,news_add,hang_list,hang_add,color_add,size_add,material_add,filter_edit,filter_delete,rate_delete,category_list,category_add,product_list,product_add,news_list,news_add,hang_list,hang_add,color_add,size_add,material_add,filter_edit,filter_delete,rate_delete,template_list', 1694591785, 1),
(6, NULL, NULL, NULL, NULL, 'nguyenvansam', 'c4ca4238a0b923820dcc509a6f75849b', '', NULL, 'Nguyễn Văn Sâm', '', '', '', '', 'category_list,category_add,category_edit,category_delete,product_list,product_add,product_edit,product_delete,news_list,news_add,news_edit,news_delete,hang_list,hang_add,hang_edit,hang_delete,color_list,color_add,color_edit,color_delete,size_list,size_add,size_edit,size_delete,material_list,material_add,material_edit,material_delete,filter_list,filter_add,filter_edit,filter_delete,rate_list,flashsale_list,template_list', 1695373978, 1),
(7, NULL, NULL, NULL, NULL, 'vuchithanh', 'c4ca4238a0b923820dcc509a6f75849b', '', NULL, 'Vũ Chí Thành', '', '', '', '', 'category_list,category_add,category_edit,category_delete,product_list,product_add,product_edit,product_delete,news_list,news_add,news_edit,news_delete,hang_list,hang_add,hang_edit,hang_delete,color_list,color_add,color_edit,color_delete,size_list,size_add,size_edit,size_delete,material_list,filter_list,rate_list,flashsale_list,template_list', 1695181374, 1),
(8, NULL, NULL, NULL, NULL, 'phamvanthuan', '3421554f40ee3671c4701848ed051721', 'https://img.webi.vn/app/webroot/uploads/images/1/2023/09/13/z4683468550627-11be875f755800489400851d27bc3244.jpg', NULL, 'Phạm Văn Thuấn', 'phamvanthuan0107@gmail.com', '0816461542', '<p>dev</p>\n', '', 'category_list,category_add,category_edit,category_delete,product_list,product_add,product_edit,product_delete,news_list,news_add,news_edit,news_delete,hang_list,color_list,size_list,material_list,filter_list,rate_list,flashsale_list,team_list,coupon_list,faq_list,support_list,agency_list,template_list', 1694575210, 1),
(5, NULL, NULL, NULL, NULL, 'toxuannguyen', 'c4ca4238a0b923820dcc509a6f75849b', '', NULL, 'Tô Xuân Nguyên', '', '', '', '', 'category_list,category_add,category_edit,category_delete,product_list,product_add,product_edit,product_delete,news_list,news_add,news_edit,news_delete,hang_list,hang_add,hang_edit,hang_delete,color_list,color_add,color_edit,color_delete,size_list,size_add,size_edit,size_delete,material_list,material_add,material_edit,material_delete,filter_list,rate_list,template_list', 1694657629, 1);

-- --------------------------------------------------------

--
-- Table structure for table `agencies`
--

CREATE TABLE `agencies` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `map` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `featured` int(11) DEFAULT NULL,
  `pos` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `banner_content` text DEFAULT NULL COMMENT 'editor',
  `image` varchar(255) DEFAULT NULL,
  `images` longtext DEFAULT NULL,
  `link` varchar(255) DEFAULT '#',
  `type` varchar(32) DEFAULT NULL,
  `category_id` int(11) DEFAULT 0,
  `collection_id` int(11) DEFAULT NULL,
  `pos` int(11) DEFAULT 1,
  `status` int(11) DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `title`, `description`, `banner_content`, `image`, `images`, `link`, `type`, `category_id`, `collection_id`, `pos`, `status`) VALUES
(56, 'banner home 1', 'banner home 1', '<p>banner home 1</p>\n', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/banner-home1.jpg', NULL, 'https://cokhi3.webpx.com.vn/', 'slideshow', 0, NULL, 1, 1),
(57, 'banner home 2', 'banner home 2', '<p>banner home 2</p>\n', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/banner-home2.jpg', NULL, 'https://cokhi3.webpx.com.vn/', 'slideshow', 0, NULL, 1, 1),
(58, 'Công việc tùy chỉnh', 'Được thiết kế riêng để đáp ứng các nhu cầu cụ thể của từng khách hàng', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/banner-qc2.jpg', NULL, 'https://cokhi3.webpx.com.vn/', 'banner_qc', 0, NULL, 1, 1),
(59, 'Chồng ống thép', 'Với nhiều năm kinh nghiệm trong lĩnh vực cơ khí luyện kim, chúng tôi tự hào mang đến những sản phẩm đáp ứng các tiêu chuẩn khắt khe nhất.', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/banner-qc1.jpg', NULL, 'https://cokhi3.webpx.com.vn/', 'banner_qc', 0, NULL, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `title` varchar(64) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `page_title` varchar(255) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `node_id` int(11) DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `image2` varchar(255) DEFAULT NULL,
  `images` text DEFAULT NULL,
  `lft` int(11) DEFAULT NULL,
  `rght` int(11) DEFAULT NULL,
  `seo_title` varchar(255) DEFAULT NULL,
  `seo_keyword` varchar(255) DEFAULT NULL,
  `seo_description` text DEFAULT NULL,
  `menu` int(11) DEFAULT 1,
  `sidebar` int(11) DEFAULT 0,
  `footer_1` int(11) DEFAULT 0,
  `footer_2` int(11) DEFAULT 0,
  `footer_3` int(11) DEFAULT 0,
  `footer_4` int(11) DEFAULT 0,
  `ctype` varchar(12) DEFAULT 'news',
  `navbar` int(11) DEFAULT 0,
  `dropdown` int(11) DEFAULT 0,
  `home_menu` int(11) DEFAULT 0,
  `word_count` int(11) DEFAULT 1,
  `template` varchar(32) DEFAULT NULL,
  `hang_id_list` text DEFAULT NULL,
  `filter_id_list` text DEFAULT NULL,
  `filter_price` text DEFAULT NULL,
  `robots` int(11) DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `title`, `description`, `page_title`, `content`, `node_id`, `parent_id`, `link`, `image`, `image2`, `images`, `lft`, `rght`, `seo_title`, `seo_keyword`, `seo_description`, `menu`, `sidebar`, `footer_1`, `footer_2`, `footer_3`, `footer_4`, `ctype`, `navbar`, `dropdown`, `home_menu`, `word_count`, `template`, `hang_id_list`, `filter_id_list`, `filter_price`, `robots`) VALUES
(38, 'Về chúng tôi', '', 'Giới thiệu', '', 169, NULL, '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner.jpg', 13, 14, '', '', '', 1, 0, 1, 0, 0, 0, 'page', 0, 0, 0, 3, '', '', '', '[]', 1),
(89, 'Đội ngũ', 'Đội ngũ', '', '', 286, 87, '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-6.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-6.jpg', 22, 23, '', '', '', 1, 0, 0, 0, 0, 0, 'page', 0, 0, 0, 2, 'teams', '', '', '[]', 1),
(90, 'FAQs', 'FAQs', '', '', 287, 87, '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-7.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-7.jpg', 24, 25, '', '', '', 1, 0, 0, 0, 0, 0, 'page', 0, 0, 0, 1, 'faqs', '', '', '[]', 1),
(91, 'Khách hàng', 'Khách hàng', '', '', 288, 87, '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-8.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-8.jpg', 26, 27, '', '', '', 1, 0, 0, 0, 0, 0, 'page', 0, 0, 0, 2, 'khac_hang', '', '', '[]', 1),
(92, 'Bài viết', 'Bài viết', '', '', 289, 87, '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-9.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-9.jpg', 18, 19, '', '', '', 1, 0, 1, 0, 0, 0, 'news', 0, 0, 0, 2, '', '', '', '[]', 1),
(93, 'Liên hệ', 'Liên hệ', '', '', 290, NULL, 'https://cokhi3.webpx.com.vn/lien-he', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-10.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-10.jpg', 29, 30, '', '', '', 1, 0, 1, 0, 0, 0, 'link', 0, 0, 0, 2, '', '', '', '[]', 1),
(85, 'Dịch vụ', 'Dịch vụ', '', '', 282, NULL, '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-2.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-2.jpg', 15, 16, '', '', '', 1, 0, 1, 1, 0, 0, 'product', 0, 0, 0, 2, '', '', '', '[]', 1),
(86, 'Dự án', 'Dự án', '', '', 283, NULL, '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-3.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-3.jpg', 31, 32, '', '', '', 1, 0, 1, 0, 1, 0, 'product', 0, 0, 0, 2, 'du_an', '', '', '[]', 1),
(87, 'Giới thiệu', 'Giới thiệu', 'Giới thiệu', '', 284, NULL, '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-4.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-4.jpg', 17, 28, '', '', '', 1, 0, 0, 0, 0, 0, 'page', 0, 0, 0, 2, '', '', '', '[]', 1),
(88, 'Tầm nhìn', 'Tầm nhìn', '', '', 285, 87, '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-5.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/side-banner-5.jpg', 20, 21, '', '', '', 1, 0, 0, 0, 0, 0, 'page', 0, 0, 0, 2, 'vision', '', '', '[]', 1);

-- --------------------------------------------------------

--
-- Table structure for table `category_linkeds`
--

CREATE TABLE `category_linkeds` (
  `id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `node_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category_linkeds`
--

INSERT INTO `category_linkeds` (`id`, `category_id`, `node_id`) VALUES
(116, 34, 157),
(117, 34, 158),
(118, 34, 159),
(119, 34, 160),
(120, 0, 160),
(121, 35, 160),
(122, 36, 160),
(123, 0, 159),
(124, 35, 159),
(125, 36, 159),
(126, 0, 158),
(127, 35, 158),
(128, 36, 158),
(129, 0, 157),
(130, 35, 157),
(131, 36, 157),
(132, 0, 161),
(133, 0, 162),
(134, 0, 163),
(135, 0, 164),
(136, 0, 165),
(137, 0, 167),
(138, 34, 167),
(139, 35, 167),
(140, 36, 167),
(141, 0, 168),
(142, 34, 168),
(143, 35, 168),
(144, 36, 168),
(157, 0, 193),
(158, 0, 194),
(159, 0, 194),
(160, 0, 194),
(161, 0, 194),
(162, 0, 195),
(163, 0, 195),
(164, 0, 195),
(165, 0, 195),
(166, 0, 196),
(167, 0, 196),
(168, 0, 196),
(169, 0, 196),
(170, 0, 196),
(171, 0, 197),
(172, 0, 197),
(173, 0, 197),
(174, 0, 197),
(175, 0, 197),
(220, 0, 231),
(221, 0, 231),
(222, 0, 230),
(223, 0, 230),
(224, 0, 229),
(225, 0, 229),
(226, 0, 228),
(227, 0, 228),
(228, 0, 227),
(229, 0, 227),
(230, 0, 189),
(231, 0, 189),
(232, 0, 188),
(233, 0, 188),
(234, 0, 250),
(235, 0, 250),
(252, 0, 262),
(253, 0, 263),
(254, 0, 264),
(255, 0, 265),
(256, 0, 266),
(257, 0, 267),
(268, 0, 279),
(269, 0, 280),
(272, 85, 291),
(273, 85, 292),
(274, 85, 293),
(275, 85, 294),
(276, 85, 295),
(277, 85, 296),
(278, 86, 297),
(279, 86, 298),
(280, 86, 299),
(281, 86, 300),
(282, 86, 301),
(283, 92, 302),
(284, 92, 303),
(285, 92, 304),
(286, 92, 305),
(287, 92, 306),
(288, 92, 307),
(289, 92, 308),
(290, 86, 309),
(291, 86, 310),
(292, 85, 311);

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `id` int(11) NOT NULL,
  `title` varchar(64) DEFAULT NULL,
  `title_en` varchar(64) DEFAULT NULL,
  `mien_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `collections`
--

CREATE TABLE `collections` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `images` text DEFAULT NULL,
  `seo_title` varchar(255) DEFAULT NULL,
  `seo_keyword` varchar(255) DEFAULT NULL,
  `seo_description` text DEFAULT NULL,
  `focus_keyword` varchar(255) DEFAULT NULL,
  `pos` int(11) DEFAULT 1,
  `status` int(11) DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `colors`
--

CREATE TABLE `colors` (
  `id` int(11) NOT NULL,
  `title` varchar(64) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `color` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `featured` int(11) DEFAULT 0,
  `status` int(11) DEFAULT 1,
  `pos` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `node_id` int(11) DEFAULT NULL,
  `parent_id` int(11) DEFAULT 0,
  `title` varchar(255) DEFAULT NULL,
  `fullname` varchar(64) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `phone` varchar(128) DEFAULT NULL,
  `email` varchar(128) DEFAULT NULL,
  `website` varchar(128) DEFAULT NULL,
  `stars` int(11) DEFAULT 5,
  `created` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT 0,
  `images` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `node_id`, `parent_id`, `title`, `fullname`, `content`, `phone`, `email`, `website`, `stars`, `created`, `status`, `images`) VALUES
(90, 188, 0, NULL, 'Linh', '<p>Hữu ích</p>\n', '', 'vutlinh1802@gmail.com', NULL, 0, 1706087284, 1, ''),
(91, 188, 0, NULL, 'Linh', '3', '', 'vutlinh1802@gmail.com', NULL, 0, 1706087818, 1, NULL),
(92, 184, 0, NULL, 'Linh', '<p>d000</p>\n\n<p>0</p>\n', '', 'vutlinh1802@gmail.com', NULL, 5, 1706324525, 1, ''),
(88, 183, 0, NULL, 'manh tran', 'acw', '', 'trandumanh02901@gmail.com', NULL, 4, 1705919320, 1, NULL),
(89, 184, 0, NULL, 'Linh', '<p>Sản phẩm chất lượng, đã mua nhiều lần</p>\n', '', 'vutlinh2405@gmail.com', NULL, 5, 1706067323, 1, '');

-- --------------------------------------------------------

--
-- Table structure for table `commissions`
--

CREATE TABLE `commissions` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL COMMENT 'id của đơn hàng (bảng orders)',
  `title` text DEFAULT NULL COMMENT 'Tên đơn hàng',
  `customer_id` int(11) DEFAULT NULL COMMENT 'id của người hưởng commission (bảng customers)',
  `customer_name` text DEFAULT NULL COMMENT 'Tên người hưởng',
  `child_id` int(11) DEFAULT NULL COMMENT 'id của người mua hàng\r\n(bảng customers)',
  `child_name` text DEFAULT NULL COMMENT 'tên người mua hàng',
  `price` bigint(20) DEFAULT NULL COMMENT 'tổng giá trị đơn hàng',
  `commission_price` bigint(20) DEFAULT NULL COMMENT 'tiền commission được nhận',
  `percent` int(11) DEFAULT NULL COMMENT '% chiết khấu hưởng tại thời điểm xác nhận đơn hàng',
  `created` int(11) DEFAULT NULL COMMENT 'thời điểm tạo commission'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `fullname` varchar(64) DEFAULT NULL,
  `email` varchar(64) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(64) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `status` int(11) DEFAULT 0,
  `created` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `title`, `fullname`, `email`, `address`, `phone`, `content`, `status`, `created`) VALUES
(87, 'Form Đặt Câu Hỏi', 'congaf', 'congafthu5@gmail.com', '', '', '', 0, 1737689874),
(88, 'Form Đặt Câu Hỏi', 'congaf', 'congafthu5@gmail.com', '', '', 'ăccăc', 0, 1737689889),
(89, 'Form Đặt Câu Hỏi', 'congaf', 'congafthu5@gmail.com', '', '0835053553', 'âc', 0, 1737703233),
(90, 'Form Đặt Câu Hỏi', 'congaf', 'congafthu5@gmail.com', '', '0835053553', 'ăccwăcc', 0, 1737703282),
(91, 'Form Liên hệ', 'congaf', 'congafthu5@gmail.com', '', '0835053553', 'ăc', 0, 1737703311);

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_swedish_ci DEFAULT NULL,
  `price` int(11) DEFAULT 0 COMMENT 'Fix giá (giảm giá cụ thể ví dụ 500k / 1 đơn)',
  `percent` int(11) DEFAULT 0 COMMENT 'Giảm bao nhiêu % cho 1 đơn',
  `for_sum` int(11) DEFAULT NULL COMMENT 'Điều kiện để giảm giá là tổng đơn là bao nhiêu tiền',
  `created` int(11) DEFAULT NULL,
  `expired` int(11) DEFAULT NULL COMMENT 'Ngày cuối cùng mã này có thể sử dụng (hết hạn)',
  `description` text NOT NULL,
  `content` text DEFAULT NULL,
  `pos` int(11) DEFAULT 1,
  `featured` int(11) DEFAULT 0,
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `lft` int(11) DEFAULT NULL,
  `rght` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT 1 COMMENT '1 : Có, 0: Không',
  `anhchi` varchar(64) DEFAULT NULL,
  `fullname` varchar(34) DEFAULT NULL,
  `gender` varchar(5) DEFAULT NULL,
  `lastname` varchar(30) DEFAULT NULL,
  `username` varchar(32) DEFAULT NULL,
  `password` varchar(32) DEFAULT NULL,
  `recover_password` varchar(255) DEFAULT NULL,
  `phone` varchar(32) DEFAULT NULL,
  `email` varchar(128) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created` int(11) DEFAULT NULL,
  `date` int(11) DEFAULT NULL,
  `avatar` text DEFAULT NULL,
  `wishlist` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `link_facebook` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `refviews` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `parent_id`, `lft`, `rght`, `status`, `anhchi`, `fullname`, `gender`, `lastname`, `username`, `password`, `recover_password`, `phone`, `email`, `address`, `created`, `date`, `avatar`, `wishlist`, `link_facebook`, `refviews`) VALUES
(155, NULL, 1, 2, 1, NULL, 'manh tran', NULL, NULL, 'congaf', 'c4ca4238a0b923820dcc509a6f75849b', '', '0835053553', 'congafthu5@gmail.com', NULL, 1705524540, NULL, NULL, NULL, NULL, NULL),
(156, NULL, NULL, NULL, 1, NULL, 'Linh', NULL, NULL, NULL, NULL, NULL, '0943553918', 'linhvt@gmail.com', '22222222222222', NULL, NULL, NULL, NULL, NULL, NULL),
(157, NULL, 3, 4, 1, NULL, 'em ', NULL, NULL, 'abc', '202cb962ac59075b964b07152d234b70', NULL, '0946028966', 'ndtuan3008@gmail.com', NULL, 1706324817, NULL, NULL, NULL, NULL, NULL),
(158, NULL, 5, 6, 1, NULL, '/', NULL, NULL, '0ji54n', '0633f55f0b5fc1df3eb94f1c1cc9a942', NULL, '0816332000', 'congaf@gmail.com', NULL, 1707288836, NULL, NULL, NULL, NULL, NULL),
(159, NULL, 7, 8, 1, NULL, 'Đại Văn Cc', NULL, NULL, '0ji54nn', '650e3188131a30bcc925c8a77bf10d3d', NULL, '0332934706', 'l.exuannghia143@gmail.com', NULL, 1707289827, NULL, NULL, NULL, NULL, NULL),
(160, NULL, 9, 10, 1, NULL, 'Dai Van Ca', NULL, NULL, '0ji54nnn', '9c87e889fd78d300248b64c39716f464', NULL, '0332934705', 'le.xuannghia143@gmail.com', NULL, 1707290120, NULL, NULL, NULL, NULL, NULL),
(161, NULL, 11, 12, 1, NULL, 'Dai Van Caaa', NULL, NULL, '0ji54nnnn', 'dd74a01160c62d074da5f6d9f89cae7e', NULL, '0332934704', 'lex.uannghia143@gmail.com', NULL, 1707290178, NULL, NULL, NULL, NULL, NULL),
(162, NULL, 13, 14, 1, NULL, 'asdasdas', NULL, NULL, 'asdasd', 'de39816c058a1a6df198ca87dc043cde', NULL, '0332934701', 'asdhaskjhdjkas@mail.com', NULL, 1707291877, NULL, NULL, NULL, NULL, NULL),
(163, NULL, 15, 16, 1, NULL, 'asdasdasd', NULL, NULL, 'asdasdasd', 'f32d9723a0d739d03ac6311321a52298', NULL, '0332934700', 'asdas@gmail.com', NULL, 1707292542, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

CREATE TABLE `documents` (
  `id` int(11) NOT NULL,
  `node_id` int(11) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `link` varchar(255) DEFAULT '#',
  `phone` varchar(255) DEFAULT NULL,
  `pos` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` int(11) NOT NULL,
  `title` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `image2` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `status` tinyint(1) DEFAULT 1,
  `featured` int(11) DEFAULT 0,
  `created` int(11) DEFAULT NULL,
  `modified` int(11) DEFAULT NULL,
  `pos` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `title`, `image`, `image2`, `description`, `content`, `status`, `featured`, `created`, `modified`, `pos`) VALUES
(9, 'Kiến thức chuyên sâu', '', NULL, 'Kiến thức chuyên sâu', '<p>Với nhiều thập kỷ kinh nghiệm, đội ngũ của chúng tôi bao gồm các chuyên gia trong ngành và các chuyên gia lành nghề cam kết cung cấp các giải pháp thép hàng đầu.</p>\n', 1, 0, NULL, NULL, NULL),
(10, 'Sáng tạo trong từng bước đi', '', NULL, 'Sáng tạo trong từng bước đi', '<p>Chúng tôi không chỉ chạy theo xu hướng của ngành; chúng tôi đặt chúng. Cam kết đổi mới của chúng tôi thúc đẩy chúng tôi nắm bắt các công nghệ và quy trình tiên tiến, đảm bảo bạn nhận được những tiến bộ mới nhất trong sản xuất thép.</p>\n', 1, 0, NULL, NULL, NULL),
(11, 'Giải pháp tùy chỉnh', '', NULL, 'Giải pháp tùy chỉnh', '<p>Dự án của bạn là duy nhất và các giải pháp của chúng tôi cũng vậy. Chúng tôi chuyên điều chỉnh các sản phẩm của mình để đáp ứng các thông số kỹ thuật chính xác của bạn, cung cấp các giải pháp riêng biệt phù hợp hoàn toàn với tầm nhìn của bạn.</p>\n', 1, 0, NULL, NULL, NULL),
(12, 'Đảm bảo chất lượng', '', NULL, 'Đảm bảo chất lượng', '<p>Chất lượng là không thể thương lượng tại SteelCraft Innovations. Các biện pháp kiểm soát chất lượng nghiêm ngặt được áp dụng trong từng bước trong quy trình sản xuất của chúng tôi, đảm bảo sản phẩm vượt tiêu chuẩn ngành.</p>\n', 1, 0, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `filters`
--

CREATE TABLE `filters` (
  `id` int(11) NOT NULL,
  `title` varchar(64) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `pos` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `filter_items`
--

CREATE TABLE `filter_items` (
  `id` int(11) NOT NULL,
  `filter_id` int(11) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `pos` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `filter_linkeds`
--

CREATE TABLE `filter_linkeds` (
  `id` int(11) NOT NULL,
  `node_id` int(11) DEFAULT NULL,
  `filter_item_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `flashsales`
--

CREATE TABLE `flashsales` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `price` int(11) DEFAULT 0,
  `price_percent` int(11) DEFAULT 0,
  `created` int(11) DEFAULT NULL,
  `expired` int(11) DEFAULT NULL,
  `image` text DEFAULT NULL,
  `images` longtext DEFAULT NULL,
  `description` text DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `product_node_id` int(11) DEFAULT NULL,
  `pos` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hangs`
--

CREATE TABLE `hangs` (
  `id` int(11) NOT NULL,
  `title` varchar(64) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `featured` int(11) DEFAULT 0,
  `status` int(11) DEFAULT 1,
  `pos` int(11) DEFAULT 1,
  `test2` text DEFAULT NULL COMMENT '1: Chọn || 2: Không chọn',
  `test_field` varchar(222) DEFAULT NULL COMMENT '1:Co || 2: khong'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hangs`
--

INSERT INTO `hangs` (`id`, `title`, `slug`, `image`, `description`, `content`, `website`, `featured`, `status`, `pos`, `test2`, `test_field`) VALUES
(19, 'hang 1', 'hang-1', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/partner-1.png', 'hang 1', '<p>hang 1</p>\n', 'https://cokhi3.webpx.com.vn/', 0, 1, 1, '', ''),
(20, 'hang2', 'hang2', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/partner-2.png', 'hang2', '<p>hang2</p>\n', 'https://cokhi3.webpx.com.vn/', 0, 1, 1, '', ''),
(21, 'hang3', 'hang3', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/partner-3.png', 'hang3', '<p>hang3</p>\n', 'https://cokhi3.webpx.com.vn/', 0, 1, 1, '', ''),
(22, 'hang4', 'hang4', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/partner-4.png', 'hang4', '<p>hang4</p>\n', 'https://cokhi3.webpx.com.vn/', 0, 1, 1, '', ''),
(23, 'hang5', 'hang5', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/partner-5.png', 'hang5', '<p>hang5</p>\n', 'https://cokhi3.webpx.com.vn/', 0, 1, 1, '', ''),
(24, 'hang6', 'hang6', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/partner-6.png', 'hang6', '<p>hang6</p>\n', 'https://cokhi3.webpx.com.vn/', 0, 1, 1, '', '');

-- --------------------------------------------------------

--
-- Table structure for table `images`
--

CREATE TABLE `images` (
  `id` int(11) NOT NULL,
  `node_id` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `color_id` int(11) DEFAULT 0,
  `size_id` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `langs`
--

CREATE TABLE `langs` (
  `id` int(11) NOT NULL,
  `key` varchar(64) DEFAULT NULL,
  `vi` text DEFAULT NULL,
  `en` text DEFAULT NULL,
  `jp` text DEFAULT NULL,
  `cn` text DEFAULT NULL,
  `kr` text DEFAULT NULL,
  `pos` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `langs`
--

INSERT INTO `langs` (`id`, `key`, `vi`, `en`, `jp`, `cn`, `kr`, `pos`) VALUES
(1, 'slogan', NULL, '', NULL, NULL, NULL, 1),
(2, 'logo_header', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/1-2.svg', '', NULL, NULL, NULL, 1),
(3, 'logo_footer', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/1-3.svg', '', NULL, NULL, NULL, 1),
(4, 'most_read', NULL, '', NULL, NULL, NULL, 1),
(5, 'related_products', NULL, '', NULL, NULL, NULL, 1),
(6, 'related_news', NULL, '', NULL, NULL, NULL, 1),
(7, 'home', NULL, '', NULL, NULL, NULL, 1),
(9, 'cart_empty', NULL, '', NULL, NULL, NULL, 1),
(10, 'cart_success', NULL, '', NULL, NULL, NULL, 1),
(11, 'company_name', NULL, '', NULL, NULL, NULL, 1),
(12, 'company_phone', NULL, '', NULL, NULL, NULL, 1),
(13, 'company_email', 'webpx@gmai.com', '', NULL, NULL, NULL, 1),
(14, 'company_address', '37 Ng. 27 Đ. Đại Cồ Việt', '', NULL, NULL, NULL, 1),
(15, 'company_hotline', NULL, '', NULL, NULL, NULL, 1),
(16, 'copyright', 'Copyright 2024 © All Right', '', NULL, NULL, NULL, 1),
(17, 'footer', NULL, '', NULL, NULL, NULL, 1),
(18, 'home_tab_1', 'NGÀNH THÉP TITAN', NULL, NULL, NULL, NULL, 1),
(19, 'home_tab_2', 'Vật liệu với độ dẻo dai vượt trội', NULL, NULL, NULL, NULL, 1),
(20, 'home_tab_3', 'Cũng như các loại vật liệu khác, thép Titan có độ bền cao và khả năng chống ăn mòn tốt. Nó được sử dụng rộng rãi trong nhiều ngành công nghiệp khác nhau.', NULL, NULL, NULL, NULL, 1),
(21, 'home_tab_4', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/feature-1.png', NULL, NULL, NULL, NULL, 1),
(22, 'home_tab_5', 'Sức mạnh và độ bền', NULL, NULL, NULL, NULL, 1),
(23, 'home_tab_6', 'Thép Titan có độ bền cao và khả năng chống ăn mòn tốt.', NULL, NULL, NULL, NULL, 1),
(24, 'home_tab_7', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/feature-2.png', NULL, NULL, NULL, NULL, 1),
(25, 'home_tab_8', 'Chống ăn mòn', NULL, NULL, NULL, NULL, 1),
(26, 'home_tab_9', 'Thép Titan có sức mạnh và độ bền vượt trội.', NULL, NULL, NULL, NULL, 1),
(27, 'home_tab_10', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/feature-3.png', NULL, NULL, NULL, NULL, 1),
(28, 'home_des_1', 'Chống cháy', NULL, NULL, NULL, NULL, 1),
(29, 'home_des_2', 'Thép Titan có khả năng chống cháy hiệu quả.', NULL, NULL, NULL, NULL, 1),
(30, 'home_des_3', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/gt1.jpg', NULL, NULL, NULL, NULL, 1),
(31, 'home_des_4', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/gt2.png', NULL, NULL, NULL, NULL, 1),
(32, 'home_des_5', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/gt3.jpg', NULL, NULL, NULL, NULL, 1),
(33, 'home_des_6', '25', NULL, NULL, NULL, NULL, 1),
(34, 'home_des_7', 'năm kinh nghiệm', NULL, NULL, NULL, NULL, 1),
(35, 'home_des_8', 'Giới thiệu', NULL, NULL, NULL, NULL, 1),
(36, 'home_des_9', 'Cung cấp sản phẩm chất lượng tốt nhất', NULL, NULL, NULL, NULL, 1),
(37, 'home_des_10', 'Chúng tôi tự hào là một trong những công ty hàng đầu trong lĩnh vực cơ khí luyện kim, với hơn 25 năm kinh nghiệm trong ngành', NULL, NULL, NULL, NULL, 1),
(38, 'footer_tab_1', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/footer-banner2.jpg', NULL, NULL, NULL, NULL, 1),
(39, 'footer_tab_2', NULL, NULL, NULL, NULL, NULL, 1),
(40, 'footer_tab_3', NULL, NULL, NULL, NULL, NULL, 1),
(41, 'footer_tab_4', NULL, NULL, NULL, NULL, NULL, 1),
(42, 'footer_tab_5', NULL, NULL, NULL, NULL, NULL, 1),
(43, 'footer_tab_6', NULL, NULL, NULL, NULL, NULL, 1),
(44, 'footer_tab_7', NULL, NULL, NULL, NULL, NULL, 1),
(45, 'footer_tab_8', NULL, NULL, NULL, NULL, NULL, 1),
(46, 'footer_tab_9', NULL, NULL, NULL, NULL, NULL, 1),
(47, 'footer_tab_10', NULL, NULL, NULL, NULL, NULL, 1),
(48, 'footer_des_1', 'Đăng ký nhận tin', NULL, NULL, NULL, NULL, 1),
(49, 'footer_des_2', 'Hãy đăng ký để nhận những tin tức và cập nhật mới nhất từ chúng tôi!', NULL, NULL, NULL, NULL, 1),
(50, 'footer_des_3', 'Đăng ký', NULL, NULL, NULL, NULL, 1),
(51, 'footer_des_4', NULL, NULL, NULL, NULL, NULL, 1),
(52, 'footer_des_5', NULL, NULL, NULL, NULL, NULL, 1),
(53, 'footer_des_6', NULL, NULL, NULL, NULL, NULL, 1),
(54, 'footer_des_7', NULL, NULL, NULL, NULL, NULL, 1),
(55, 'footer_des_8', NULL, NULL, NULL, NULL, NULL, 1),
(56, 'footer_des_9', NULL, NULL, NULL, NULL, NULL, 1),
(57, 'footer_des_10', NULL, NULL, NULL, NULL, NULL, 1),
(58, 'header_text_1', 'Trang chủ', NULL, NULL, NULL, NULL, 1),
(59, 'header_text_1_link', NULL, NULL, NULL, NULL, NULL, 1),
(60, 'header_text_2', 'Gọi tư vấn', NULL, NULL, NULL, NULL, 1),
(61, 'header_text_2_link', 'https://cokhi3.webpx.com.vn/lien-he', NULL, NULL, NULL, NULL, 1),
(62, 'header_text_3', NULL, NULL, NULL, NULL, NULL, 1),
(63, 'header_text_3_link', NULL, NULL, NULL, NULL, NULL, 1),
(64, 'header_text_4', NULL, NULL, NULL, NULL, NULL, 1),
(65, 'header_text_4_link', NULL, NULL, NULL, NULL, NULL, 1),
(66, 'header_text_5', NULL, NULL, NULL, NULL, NULL, 1),
(67, 'header_text_5_link', NULL, NULL, NULL, NULL, NULL, 1),
(68, 'header_text_6', NULL, NULL, NULL, NULL, NULL, 1),
(69, 'header_text_6_link', NULL, NULL, NULL, NULL, NULL, 1),
(70, 'header_text_7', NULL, NULL, NULL, NULL, NULL, 1),
(71, 'header_text_7_link', NULL, NULL, NULL, NULL, NULL, 1),
(72, 'header_text_8', NULL, NULL, NULL, NULL, NULL, 1),
(73, 'header_text_8_link', NULL, NULL, NULL, NULL, NULL, 1),
(74, 'header_text_9', NULL, NULL, NULL, NULL, NULL, 1),
(75, 'header_text_9_link', NULL, NULL, NULL, NULL, NULL, 1),
(76, 'header_text_10', NULL, NULL, NULL, NULL, NULL, 1),
(77, 'header_text_10_link', NULL, NULL, NULL, NULL, NULL, 1),
(78, 'home_text_1', 'Khám phá thêm', NULL, NULL, NULL, NULL, 1),
(79, 'home_text_1_link', 'https://cokhi3.webpx.com.vn/ve-chung-toi.html', NULL, NULL, NULL, NULL, 1),
(80, 'home_text_2', 'Tầm nhìn của chúng tôi\n', NULL, NULL, NULL, NULL, 1),
(81, 'home_text_2_link', NULL, NULL, NULL, NULL, NULL, 1),
(82, 'home_text_3', 'Với tầm nhìn trở thành người dẫn đầu trong ngành cơ khí luyện kim, chúng tôi không ngừng nỗ lực nghiên cứu và phát triển để nâng cao chất lượng sản phẩm và dịch vụ. ', NULL, NULL, NULL, NULL, 1),
(83, 'home_text_3_link', NULL, NULL, NULL, NULL, NULL, 1),
(84, 'home_text_4', 'Sứ mệnh của chúng tôi', NULL, NULL, NULL, NULL, 1),
(85, 'home_text_4_link', NULL, NULL, NULL, NULL, NULL, 1),
(86, 'home_text_5', 'Công ty chúng tôi cam kết cung cấp những sản phẩm và dịch vụ với chất lượng cao nhất, luôn đảm bảo đạo đức nghề nghiệp và giữ vững tính minh bạch cũng như uy tín.', NULL, NULL, NULL, NULL, 1),
(87, 'home_text_5_link', NULL, NULL, NULL, NULL, NULL, 1),
(88, 'home_text_6', 'Xem thêm', NULL, NULL, NULL, NULL, 1),
(89, 'home_text_6_link', 'https://cokhi3.webpx.com.vn/ve-chung-toi.html', NULL, NULL, NULL, NULL, 1),
(90, 'home_text_7', 'Chúng Tôi Qua Những Con Số', NULL, NULL, NULL, NULL, 1),
(91, 'home_text_7_link', NULL, NULL, NULL, NULL, NULL, 1),
(92, 'home_text_8', '120', NULL, NULL, NULL, NULL, 1),
(93, 'home_text_8_link', NULL, NULL, NULL, NULL, NULL, 1),
(94, 'home_text_9', '+', NULL, NULL, NULL, NULL, 1),
(95, 'home_text_9_link', NULL, NULL, NULL, NULL, NULL, 1),
(96, 'home_text_10', '75', NULL, NULL, NULL, NULL, 1),
(97, 'home_text_10_link', NULL, NULL, NULL, NULL, NULL, 1),
(98, 'home_text_11', '+', NULL, NULL, NULL, NULL, 1),
(99, 'home_text_11_link', NULL, NULL, NULL, NULL, NULL, 1),
(100, 'home_text_12', '30', NULL, NULL, NULL, NULL, 1),
(101, 'home_text_12_link', NULL, NULL, NULL, NULL, NULL, 1),
(102, 'home_text_13', '+', NULL, NULL, NULL, NULL, 1),
(103, 'home_text_13_link', NULL, NULL, NULL, NULL, NULL, 1),
(104, 'home_text_14', '25', NULL, NULL, NULL, NULL, 1),
(105, 'home_text_14_link', NULL, NULL, NULL, NULL, NULL, 1),
(106, 'home_text_15', 'năm', NULL, NULL, NULL, NULL, 1),
(107, 'home_text_15_link', NULL, NULL, NULL, NULL, NULL, 1),
(108, 'home_text_16', 'Dự án hoàn thành', NULL, NULL, NULL, NULL, 1),
(109, 'home_text_16_link', NULL, NULL, NULL, NULL, NULL, 1),
(110, 'home_text_17', 'Nhân viên chuyên môn', NULL, NULL, NULL, NULL, 1),
(111, 'home_text_17_link', NULL, NULL, NULL, NULL, NULL, 1),
(112, 'home_text_18', 'Văn phòng tiếp thị', NULL, NULL, NULL, NULL, 1),
(113, 'home_text_18_link', NULL, NULL, NULL, NULL, NULL, 1),
(114, 'home_text_19', 'Kinh nghiệm', NULL, NULL, NULL, NULL, 1),
(115, 'home_text_19_link', NULL, NULL, NULL, NULL, NULL, 1),
(116, 'home_text_20', 'DỊCH VỤ CỦA CHÚNG TÔI', NULL, NULL, NULL, NULL, 1),
(117, 'home_text_20_link', NULL, NULL, NULL, NULL, NULL, 1),
(118, 'home_text_21', 'Cung cấp dịch vụ hàng đầu cho các ngành công nghiệp', NULL, NULL, NULL, NULL, 1),
(119, 'home_text_21_link', NULL, NULL, NULL, NULL, NULL, 1),
(120, 'home_text_22', 'Chúng tôi luôn đồng hành cùng khách hàng trong suốt quá trình triển khai dự án.', NULL, NULL, NULL, NULL, 1),
(121, 'home_text_22_link', NULL, NULL, NULL, NULL, NULL, 1),
(122, 'home_text_23', 'Kết nối với chúng tôi ngay hôm nay để chế tạo thép tiên tiến', NULL, NULL, NULL, NULL, 1),
(123, 'home_text_23_link', NULL, NULL, NULL, NULL, NULL, 1),
(124, 'home_text_24', 'Nếu bạn có bất kỳ câu hỏi nào hoặc cần hỗ trợ, đừng ngần ngại liên hệ với chúng tôi. Đội ngũ của chúng tôi sẽ phản hồi bạn trong thời gian sớm nhất.', NULL, NULL, NULL, NULL, 1),
(125, 'home_text_24_link', NULL, NULL, NULL, NULL, NULL, 1),
(126, 'home_text_25', 'Liên hệ ngay', NULL, NULL, NULL, NULL, 1),
(127, 'home_text_25_link', 'https://cokhi3.webpx.com.vn/lien-he', NULL, NULL, NULL, NULL, 1),
(128, 'home_text_26', 'Tầm nhìn của chúng tôi', NULL, NULL, NULL, NULL, 1),
(129, 'home_text_26_link', NULL, NULL, NULL, NULL, NULL, 1),
(130, 'home_text_27', 'Giải pháp thép sáng tạo cho mọi ngành công nghiệp\n', NULL, NULL, NULL, NULL, 1),
(131, 'home_text_27_link', NULL, NULL, NULL, NULL, NULL, 1),
(132, 'home_text_28', 'Chúng tôi hướng tới trở thành doanh nghiệp hàng đầu trong lĩnh vực cơ khí luyện kim, không chỉ tại Việt Nam mà còn trên toàn thế giới.', NULL, NULL, NULL, NULL, 1),
(133, 'home_text_28_link', NULL, NULL, NULL, NULL, NULL, 1),
(134, 'home_text_29', '<ul>\n	<li>Sức mạnh vượt trội</li>\n	<li>Khả năng tái chế</li>\n	<li>Độ bền</li>\n	<li>Tính linh hoạt</li>\n	<li>Hiệu quả chi phí</li>\n	<li>Tính khả dụng toàn cầu</li>\n</ul>\n', NULL, NULL, NULL, NULL, 1),
(135, 'home_text_29_link', NULL, NULL, NULL, NULL, NULL, 1),
(136, 'home_text_30', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/0-1.png', NULL, NULL, NULL, NULL, 1),
(137, 'home_text_30_link', NULL, NULL, NULL, NULL, NULL, 1),
(138, 'news_text_1', NULL, NULL, NULL, NULL, NULL, 1),
(139, 'news_text_1_link', NULL, NULL, NULL, NULL, NULL, 1),
(140, 'news_text_2', NULL, NULL, NULL, NULL, NULL, 1),
(141, 'news_text_2_link', NULL, NULL, NULL, NULL, NULL, 1),
(142, 'news_text_3', NULL, NULL, NULL, NULL, NULL, 1),
(143, 'news_text_3_link', NULL, NULL, NULL, NULL, NULL, 1),
(144, 'news_text_4', NULL, NULL, NULL, NULL, NULL, 1),
(145, 'news_text_4_link', NULL, NULL, NULL, NULL, NULL, 1),
(146, 'news_text_5', NULL, NULL, NULL, NULL, NULL, 1),
(147, 'news_text_5_link', NULL, NULL, NULL, NULL, NULL, 1),
(148, 'news_text_6', NULL, NULL, NULL, NULL, NULL, 1),
(149, 'news_text_6_link', NULL, NULL, NULL, NULL, NULL, 1),
(150, 'news_text_7', NULL, NULL, NULL, NULL, NULL, 1),
(151, 'news_text_7_link', NULL, NULL, NULL, NULL, NULL, 1),
(152, 'news_text_8', NULL, NULL, NULL, NULL, NULL, 1),
(153, 'news_text_8_link', NULL, NULL, NULL, NULL, NULL, 1),
(154, 'news_text_9', NULL, NULL, NULL, NULL, NULL, 1),
(155, 'news_text_9_link', NULL, NULL, NULL, NULL, NULL, 1),
(156, 'news_text_10', NULL, NULL, NULL, NULL, NULL, 1),
(157, 'news_text_10_link', NULL, NULL, NULL, NULL, NULL, 1),
(158, 'product_text_1', 'Chi tiết dự án', NULL, NULL, NULL, NULL, 1),
(159, 'product_text_1_link', NULL, NULL, NULL, NULL, NULL, 1),
(160, 'product_text_2', 'Cras varius rhoncus nisl, et dapibus ligula ornare idlo. Cras in metus quis augue tempor dapibus id eu urna. Donec dapibus justo sit amet gravida viverra.\n\n', NULL, NULL, NULL, NULL, 1),
(161, 'product_text_2_link', NULL, NULL, NULL, NULL, NULL, 1),
(162, 'product_text_3', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/detail1.png', NULL, NULL, NULL, NULL, 1),
(163, 'product_text_3_link', NULL, NULL, NULL, NULL, NULL, 1),
(164, 'product_text_4', 'Khách hàng', NULL, NULL, NULL, NULL, 1),
(165, 'product_text_4_link', NULL, NULL, NULL, NULL, NULL, 1),
(166, 'product_text_5', NULL, NULL, NULL, NULL, NULL, 1),
(167, 'product_text_5_link', NULL, NULL, NULL, NULL, NULL, 1),
(168, 'product_text_6', NULL, NULL, NULL, NULL, NULL, 1),
(169, 'product_text_6_link', NULL, NULL, NULL, NULL, NULL, 1),
(170, 'product_text_7', NULL, NULL, NULL, NULL, NULL, 1),
(171, 'product_text_7_link', NULL, NULL, NULL, NULL, NULL, 1),
(172, 'product_text_8', NULL, NULL, NULL, NULL, NULL, 1),
(173, 'product_text_8_link', NULL, NULL, NULL, NULL, NULL, 1),
(174, 'product_text_9', NULL, NULL, NULL, NULL, NULL, 1),
(175, 'product_text_9_link', NULL, NULL, NULL, NULL, NULL, 1),
(176, 'product_text_10', NULL, NULL, NULL, NULL, NULL, 1),
(177, 'product_text_10_link', NULL, NULL, NULL, NULL, NULL, 1),
(178, 'contact_text_1', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/side-banner.jpg', NULL, NULL, NULL, NULL, 1),
(179, 'contact_text_1_link', NULL, NULL, NULL, NULL, NULL, 1),
(180, 'contact_text_2', 'Liên hệ', NULL, NULL, NULL, NULL, 1),
(181, 'contact_text_2_link', NULL, NULL, NULL, NULL, NULL, 1),
(182, 'contact_text_3', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/contact1.png', NULL, NULL, NULL, NULL, 1),
(183, 'contact_text_3_link', NULL, NULL, NULL, NULL, NULL, 1),
(184, 'contact_text_4', 'Điện thoại', NULL, NULL, NULL, NULL, 1),
(185, 'contact_text_4_link', NULL, NULL, NULL, NULL, NULL, 1),
(186, 'contact_text_5', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/contact2.png', NULL, NULL, NULL, NULL, 1),
(187, 'contact_text_5_link', NULL, NULL, NULL, NULL, NULL, 1),
(188, 'contact_text_6', 'Email', NULL, NULL, NULL, NULL, 1),
(189, 'contact_text_6_link', NULL, NULL, NULL, NULL, NULL, 1),
(190, 'contact_text_7', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/contact3.png', NULL, NULL, NULL, NULL, 1),
(191, 'contact_text_7_link', NULL, NULL, NULL, NULL, NULL, 1),
(192, 'contact_text_8', 'Website', NULL, NULL, NULL, NULL, 1),
(193, 'contact_text_8_link', NULL, NULL, NULL, NULL, NULL, 1),
(194, 'contact_text_9', 'Webpx.vn', NULL, NULL, NULL, NULL, 1),
(195, 'contact_text_9_link', 'https://webpx.vn/', NULL, NULL, NULL, NULL, 1),
(196, 'contact_text_10', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/contact4.png', NULL, NULL, NULL, NULL, 1),
(197, 'contact_text_10_link', NULL, NULL, NULL, NULL, NULL, 1),
(198, 'contact_text_11', 'Địa chỉ', NULL, NULL, NULL, NULL, 1),
(199, 'contact_text_11_link', NULL, NULL, NULL, NULL, NULL, 1),
(200, 'contact_text_12', '37 Ng. 27 Đ. Đại Cồ Việt', NULL, NULL, NULL, NULL, 1),
(201, 'contact_text_12_link', 'https://maps.app.goo.gl/aZJs917fpS8ggXue9', NULL, NULL, NULL, NULL, 1),
(202, 'contact_text_13', 'LIÊN HỆ', NULL, NULL, NULL, NULL, 1),
(203, 'contact_text_13_link', NULL, NULL, NULL, NULL, NULL, 1),
(204, 'contact_text_14', 'Kết nối với chúng tôi', NULL, NULL, NULL, NULL, 1),
(205, 'contact_text_14_link', NULL, NULL, NULL, NULL, NULL, 1),
(206, 'contact_text_15', NULL, NULL, NULL, NULL, NULL, 1),
(207, 'contact_text_15_link', NULL, NULL, NULL, NULL, NULL, 1),
(208, 'contact_text_16', NULL, NULL, NULL, NULL, NULL, 1),
(209, 'contact_text_16_link', NULL, NULL, NULL, NULL, NULL, 1),
(210, 'contact_text_17', NULL, NULL, NULL, NULL, NULL, 1),
(211, 'contact_text_17_link', NULL, NULL, NULL, NULL, NULL, 1),
(212, 'contact_text_18', NULL, NULL, NULL, NULL, NULL, 1),
(213, 'contact_text_18_link', NULL, NULL, NULL, NULL, NULL, 1),
(214, 'contact_text_19', NULL, NULL, NULL, NULL, NULL, 1),
(215, 'contact_text_19_link', NULL, NULL, NULL, NULL, NULL, 1),
(216, 'contact_text_20', NULL, NULL, NULL, NULL, NULL, 1),
(217, 'contact_text_20_link', NULL, NULL, NULL, NULL, NULL, 1),
(218, 'cart_text_1', NULL, NULL, NULL, NULL, NULL, 1),
(219, 'cart_text_1_link', NULL, NULL, NULL, NULL, NULL, 1),
(220, 'cart_text_2', NULL, NULL, NULL, NULL, NULL, 1),
(221, 'cart_text_2_link', NULL, NULL, NULL, NULL, NULL, 1),
(222, 'cart_text_3', NULL, NULL, NULL, NULL, NULL, 1),
(223, 'cart_text_3_link', NULL, NULL, NULL, NULL, NULL, 1),
(224, 'cart_text_4', NULL, NULL, NULL, NULL, NULL, 1),
(225, 'cart_text_4_link', NULL, NULL, NULL, NULL, NULL, 1),
(226, 'cart_text_5', NULL, NULL, NULL, NULL, NULL, 1),
(227, 'cart_text_5_link', NULL, NULL, NULL, NULL, NULL, 1),
(228, 'cart_text_6', NULL, NULL, NULL, NULL, NULL, 1),
(229, 'cart_text_6_link', NULL, NULL, NULL, NULL, NULL, 1),
(230, 'cart_text_7', NULL, NULL, NULL, NULL, NULL, 1),
(231, 'cart_text_7_link', NULL, NULL, NULL, NULL, NULL, 1),
(232, 'cart_text_8', NULL, NULL, NULL, NULL, NULL, 1),
(233, 'cart_text_8_link', NULL, NULL, NULL, NULL, NULL, 1),
(234, 'cart_text_9', NULL, NULL, NULL, NULL, NULL, 1),
(235, 'cart_text_9_link', NULL, NULL, NULL, NULL, NULL, 1),
(236, 'cart_text_10', NULL, NULL, NULL, NULL, NULL, 1),
(237, 'cart_text_10_link', NULL, NULL, NULL, NULL, NULL, 1),
(238, 'cart_text_11', NULL, NULL, NULL, NULL, NULL, 1),
(239, 'cart_text_11_link', NULL, NULL, NULL, NULL, NULL, 1),
(240, 'cart_text_12', NULL, NULL, NULL, NULL, NULL, 1),
(241, 'cart_text_12_link', NULL, NULL, NULL, NULL, NULL, 1),
(242, 'cart_text_13', NULL, NULL, NULL, NULL, NULL, 1),
(243, 'cart_text_13_link', NULL, NULL, NULL, NULL, NULL, 1),
(244, 'cart_text_14', NULL, NULL, NULL, NULL, NULL, 1),
(245, 'cart_text_14_link', NULL, NULL, NULL, NULL, NULL, 1),
(246, 'cart_text_15', NULL, NULL, NULL, NULL, NULL, 1),
(247, 'cart_text_15_link', NULL, NULL, NULL, NULL, NULL, 1),
(248, 'cart_text_16', NULL, NULL, NULL, NULL, NULL, 1),
(249, 'cart_text_16_link', NULL, NULL, NULL, NULL, NULL, 1),
(250, 'cart_text_17', NULL, NULL, NULL, NULL, NULL, 1),
(251, 'cart_text_17_link', NULL, NULL, NULL, NULL, NULL, 1),
(252, 'cart_text_18', NULL, NULL, NULL, NULL, NULL, 1),
(253, 'cart_text_18_link', NULL, NULL, NULL, NULL, NULL, 1),
(254, 'cart_text_19', NULL, NULL, NULL, NULL, NULL, 1),
(255, 'cart_text_19_link', NULL, NULL, NULL, NULL, NULL, 1),
(256, 'cart_text_20', NULL, NULL, NULL, NULL, NULL, 1),
(257, 'cart_text_20_link', NULL, NULL, NULL, NULL, NULL, 1),
(258, 'hotline', '0398989333', '', NULL, NULL, NULL, 1),
(259, 'footer_text_1', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/footer-banner1.jpg', NULL, NULL, NULL, NULL, 1),
(260, 'footer_text_1_link', NULL, NULL, NULL, NULL, NULL, 1),
(261, 'footer_text_2', 'Liên kết', NULL, NULL, NULL, NULL, 1),
(262, 'footer_text_2_link', NULL, NULL, NULL, NULL, NULL, 1),
(263, 'footer_text_3', 'Dịch vụ', NULL, NULL, NULL, NULL, 1),
(264, 'footer_text_3_link', NULL, NULL, NULL, NULL, NULL, 1),
(265, 'footer_text_4', NULL, NULL, NULL, NULL, NULL, 1),
(266, 'footer_text_4_link', NULL, NULL, NULL, NULL, NULL, 1),
(267, 'footer_text_5', NULL, NULL, NULL, NULL, NULL, 1),
(268, 'footer_text_5_link', NULL, NULL, NULL, NULL, NULL, 1),
(269, 'footer_text_6', NULL, NULL, NULL, NULL, NULL, 1),
(270, 'footer_text_6_link', NULL, NULL, NULL, NULL, NULL, 1),
(271, 'footer_text_7', NULL, NULL, NULL, NULL, NULL, 1),
(272, 'footer_text_7_link', NULL, NULL, NULL, NULL, NULL, 1),
(273, 'footer_text_8', NULL, NULL, NULL, NULL, NULL, 1),
(274, 'footer_text_8_link', NULL, NULL, NULL, NULL, NULL, 1),
(275, 'footer_text_9', NULL, NULL, NULL, NULL, NULL, 1),
(276, 'footer_text_9_link', NULL, NULL, NULL, NULL, NULL, 1),
(277, 'footer_text_10', NULL, NULL, NULL, NULL, NULL, 1),
(278, 'footer_text_10_link', NULL, NULL, NULL, NULL, NULL, 1),
(279, 'general_text_1', '“Mỗi bước đi của chúng tôi đều hướng tới mục tiêu mang lại những sản phẩm và dịch vụ chất lượng cao nhất cho khách hàng...”', NULL, NULL, NULL, NULL, 1),
(280, 'general_text_2', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/owner.jpg', NULL, NULL, NULL, NULL, 1),
(281, 'general_text_3', 'Jeff Harrington', NULL, NULL, NULL, NULL, 1),
(282, 'general_text_4', 'Chủ sở hữu công ty', NULL, NULL, NULL, NULL, 1),
(283, 'general_text_5', 'FAQ', NULL, NULL, NULL, NULL, 1),
(284, 'general_text_6', 'Câu hỏi thường gặp', NULL, NULL, NULL, NULL, 1),
(285, 'general_text_7', 'Để lại câu hỏi cho chúng tôi nếu bạn có bất cứ thắc măc gì', NULL, NULL, NULL, NULL, 1),
(286, 'general_text_8', 'Khách hàng', NULL, NULL, NULL, NULL, 1),
(287, 'general_text_9', 'Khách hàng hài lòng bình luận', NULL, NULL, NULL, NULL, 1),
(288, 'general_text_10', 'Nam eros diam commodo congue placerat sit amet, eleifen non odio. Ut sit amet justo scelerisque, interdum erat eu, facilisis lectus amatug laoreet.\n\n', NULL, NULL, NULL, NULL, 1),
(289, 'general_text_11', 'Lỗi', NULL, NULL, NULL, NULL, 1),
(290, 'general_text_12', '404', NULL, NULL, NULL, NULL, 1),
(291, 'general_text_13', 'Oops!! Trang không tồn tại', NULL, NULL, NULL, NULL, 1),
(292, 'general_text_14', 'Nội dung bạn tìm kiếm không tồn tại hoặc đã bị xóa. Vui lòng kiểm tra lại địa chỉ hoặc quay lại trang chủ.', NULL, NULL, NULL, NULL, 1),
(293, 'general_text_15', 'Quay lại trang chủ', NULL, NULL, NULL, NULL, 1),
(294, 'general_text_16', 'https://cokhi3.webpx.com.vn/', NULL, NULL, NULL, NULL, 1),
(295, 'general_text_17', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/404-image.jpg', NULL, NULL, NULL, NULL, 1),
(296, 'general_text_18', NULL, NULL, NULL, NULL, NULL, 1),
(297, 'general_text_19', NULL, NULL, NULL, NULL, NULL, 1),
(298, 'general_text_20', NULL, NULL, NULL, NULL, NULL, 1),
(299, 'general_text_21', NULL, NULL, NULL, NULL, NULL, 1),
(300, 'general_text_22', NULL, NULL, NULL, NULL, NULL, 1),
(301, 'general_text_23', NULL, NULL, NULL, NULL, NULL, 1),
(302, 'general_text_24', NULL, NULL, NULL, NULL, NULL, 1),
(303, 'general_text_25', NULL, NULL, NULL, NULL, NULL, 1),
(304, 'general_text_26', NULL, NULL, NULL, NULL, NULL, 1),
(305, 'general_text_27', NULL, NULL, NULL, NULL, NULL, 1),
(306, 'general_text_28', NULL, NULL, NULL, NULL, NULL, 1),
(307, 'general_text_29', NULL, NULL, NULL, NULL, NULL, 1),
(308, 'general_text_30', NULL, NULL, NULL, NULL, NULL, 1),
(309, 'general_text_31', NULL, NULL, NULL, NULL, NULL, 1),
(310, 'general_text_32', NULL, NULL, NULL, NULL, NULL, 1),
(311, 'general_text_33', NULL, NULL, NULL, NULL, NULL, 1),
(312, 'general_text_34', NULL, NULL, NULL, NULL, NULL, 1),
(313, 'general_text_35', NULL, NULL, NULL, NULL, NULL, 1),
(314, 'general_text_36', NULL, NULL, NULL, NULL, NULL, 1),
(315, 'general_text_37', NULL, NULL, NULL, NULL, NULL, 1),
(316, 'general_text_38', NULL, NULL, NULL, NULL, NULL, 1),
(317, 'general_text_39', NULL, NULL, NULL, NULL, NULL, 1),
(318, 'general_text_40', NULL, NULL, NULL, NULL, NULL, 1),
(319, 'general_text_41', NULL, NULL, NULL, NULL, NULL, 1),
(320, 'general_text_42', NULL, NULL, NULL, NULL, NULL, 1),
(321, 'general_text_43', NULL, NULL, NULL, NULL, NULL, 1),
(322, 'general_text_44', NULL, NULL, NULL, NULL, NULL, 1),
(323, 'general_text_45', NULL, NULL, NULL, NULL, NULL, 1),
(324, 'general_text_46', NULL, NULL, NULL, NULL, NULL, 1),
(325, 'general_text_47', NULL, NULL, NULL, NULL, NULL, 1),
(326, 'general_text_48', NULL, NULL, NULL, NULL, NULL, 1),
(327, 'general_text_49', NULL, NULL, NULL, NULL, NULL, 1),
(328, 'general_text_50', NULL, NULL, NULL, NULL, NULL, 1),
(329, 'general_text_51', NULL, NULL, NULL, NULL, NULL, 1),
(330, 'general_text_52', NULL, NULL, NULL, NULL, NULL, 1),
(331, 'general_text_53', NULL, NULL, NULL, NULL, NULL, 1),
(332, 'general_text_54', NULL, NULL, NULL, NULL, NULL, 1),
(333, 'general_text_55', NULL, NULL, NULL, NULL, NULL, 1),
(334, 'general_text_56', NULL, NULL, NULL, NULL, NULL, 1),
(335, 'general_text_57', NULL, NULL, NULL, NULL, NULL, 1),
(336, 'general_text_58', NULL, NULL, NULL, NULL, NULL, 1),
(337, 'general_text_59', NULL, NULL, NULL, NULL, NULL, 1),
(338, 'general_text_60', NULL, NULL, NULL, NULL, NULL, 1),
(339, 'general_text_61', NULL, NULL, NULL, NULL, NULL, 1),
(340, 'general_text_62', NULL, NULL, NULL, NULL, NULL, 1),
(341, 'general_text_63', NULL, NULL, NULL, NULL, NULL, 1),
(342, 'general_text_64', NULL, NULL, NULL, NULL, NULL, 1),
(343, 'general_text_65', NULL, NULL, NULL, NULL, NULL, 1),
(344, 'general_text_66', NULL, NULL, NULL, NULL, NULL, 1),
(345, 'general_text_67', NULL, NULL, NULL, NULL, NULL, 1),
(346, 'general_text_68', NULL, NULL, NULL, NULL, NULL, 1),
(347, 'general_text_69', NULL, NULL, NULL, NULL, NULL, 1),
(348, 'general_text_70', NULL, NULL, NULL, NULL, NULL, 1),
(349, 'general_text_71', NULL, NULL, NULL, NULL, NULL, 1),
(350, 'general_text_72', NULL, NULL, NULL, NULL, NULL, 1),
(351, 'general_text_73', NULL, NULL, NULL, NULL, NULL, 1),
(352, 'general_text_74', NULL, NULL, NULL, NULL, NULL, 1),
(353, 'general_text_75', NULL, NULL, NULL, NULL, NULL, 1),
(354, 'general_text_76', NULL, NULL, NULL, NULL, NULL, 1),
(355, 'general_text_77', NULL, NULL, NULL, NULL, NULL, 1),
(356, 'general_text_78', NULL, NULL, NULL, NULL, NULL, 1),
(357, 'general_text_79', NULL, NULL, NULL, NULL, NULL, 1),
(358, 'general_text_80', NULL, NULL, NULL, NULL, NULL, 1),
(359, 'general_text_81', NULL, NULL, NULL, NULL, NULL, 1),
(360, 'general_text_82', NULL, NULL, NULL, NULL, NULL, 1),
(361, 'general_text_83', NULL, NULL, NULL, NULL, NULL, 1),
(362, 'general_text_84', NULL, NULL, NULL, NULL, NULL, 1),
(363, 'general_text_85', NULL, NULL, NULL, NULL, NULL, 1),
(364, 'general_text_86', NULL, NULL, NULL, NULL, NULL, 1),
(365, 'general_text_87', NULL, NULL, NULL, NULL, NULL, 1),
(366, 'general_text_88', NULL, NULL, NULL, NULL, NULL, 1),
(367, 'general_text_89', NULL, NULL, NULL, NULL, NULL, 1),
(368, 'general_text_90', NULL, NULL, NULL, NULL, NULL, 1),
(369, 'general_text_91', NULL, NULL, NULL, NULL, NULL, 1),
(370, 'general_text_92', NULL, NULL, NULL, NULL, NULL, 1),
(371, 'general_text_93', NULL, NULL, NULL, NULL, NULL, 1),
(372, 'general_text_94', NULL, NULL, NULL, NULL, NULL, 1),
(373, 'general_text_95', NULL, NULL, NULL, NULL, NULL, 1),
(374, 'general_text_96', NULL, NULL, NULL, NULL, NULL, 1),
(375, 'general_text_97', NULL, NULL, NULL, NULL, NULL, 1),
(376, 'general_text_98', NULL, NULL, NULL, NULL, NULL, 1),
(377, 'general_text_99', NULL, NULL, NULL, NULL, NULL, 1),
(378, 'general_text_100', NULL, NULL, NULL, NULL, NULL, 1),
(379, 'contact_thanks', NULL, NULL, NULL, NULL, NULL, 1),
(380, 'topnav1', NULL, '', NULL, NULL, NULL, 1),
(381, 'topnav2', NULL, '', NULL, NULL, NULL, 1),
(382, 'topnav3', NULL, '', NULL, NULL, NULL, 1),
(383, 'home_banner1', NULL, '', NULL, NULL, NULL, 1),
(384, 'home-tab-listc', NULL, '', NULL, NULL, NULL, 1),
(385, 'hmv', NULL, '', NULL, NULL, NULL, 1),
(386, 'hmv-des', NULL, '', NULL, NULL, NULL, 1),
(387, 'home-flash-sale', NULL, '', NULL, NULL, NULL, 1),
(388, 'flashsale_timer', NULL, '', NULL, NULL, NULL, 1),
(389, 'modal-coupon-title', NULL, '', NULL, NULL, NULL, 1),
(390, 'thuthaptatca', NULL, '', NULL, NULL, NULL, 1),
(391, 'magiamgia-title', NULL, '', NULL, NULL, NULL, 1),
(392, 'user_tab_action', NULL, '', NULL, NULL, NULL, 1),
(393, 'img-news-hb', NULL, '', NULL, NULL, NULL, 1),
(394, 'img-news-home-bot_link', NULL, '', NULL, NULL, NULL, 1),
(395, 'img-news-home-bot', NULL, '', NULL, NULL, NULL, 1),
(396, 'img-news-home-bot-title', NULL, '', NULL, NULL, NULL, 1),
(397, 'img-news-home-bot-des', NULL, '', NULL, NULL, NULL, 1),
(398, 'recover_actived', NULL, '', NULL, NULL, NULL, 1),
(399, 'recover_not_exits', NULL, '', NULL, NULL, NULL, 1),
(400, 'recover_done', NULL, '', NULL, NULL, NULL, 1),
(401, 'home_des_11', NULL, NULL, NULL, NULL, NULL, 1),
(402, 'home_des_12', NULL, NULL, NULL, NULL, NULL, 1),
(403, 'home_des_13', NULL, NULL, NULL, NULL, NULL, 1),
(404, 'home_des_14', NULL, NULL, NULL, NULL, NULL, 1),
(405, 'home_des_15', NULL, NULL, NULL, NULL, NULL, 1),
(406, 'home_text_31', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/0-2.png', NULL, NULL, NULL, NULL, 1),
(407, 'home_text_32', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/1.png', NULL, NULL, NULL, NULL, 1),
(408, 'home_text_33', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/2.png', NULL, NULL, NULL, NULL, 1),
(409, 'home_text_34', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/3.png', NULL, NULL, NULL, NULL, 1),
(410, 'home_text_35', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/4.png', NULL, NULL, NULL, NULL, 1),
(411, 'home_text_36', 'Tấm cán nóng', NULL, NULL, NULL, NULL, 1),
(412, 'home_text_37', 'Tấm cán nóng được sản xuất bằng công nghệ hiện đại.', NULL, NULL, NULL, NULL, 1),
(413, 'home_text_38', 'Tấm cán nóng', NULL, NULL, NULL, NULL, 1),
(414, 'home_text_39', 'Đảm bảo độ bền và tính thẩm mỹ cao, phù hợp.', NULL, NULL, NULL, NULL, 1),
(415, 'home_text_40', 'Sản phẩm đường sắt', NULL, NULL, NULL, NULL, 1),
(416, 'home_text_41', 'Sản phẩm đường sắt của chúng tôi đảm bảo chất lượng vượt trội.', NULL, NULL, NULL, NULL, 1),
(417, 'home_text_42', 'Sắt góc bằng nhau', NULL, NULL, NULL, NULL, 1),
(418, 'home_text_43', 'Sắt góc bằng nhau được chế tạo từ nguyên liệu chất lượng.', NULL, NULL, NULL, NULL, 1),
(419, 'home_text_44', 'Tấm ca rô', NULL, NULL, NULL, NULL, 1),
(420, 'home_text_45', 'Tấm ca rô với thiết kế đặc biệt, mang lại độ bền cao', NULL, NULL, NULL, NULL, 1),
(422, 'home_text_44_link', NULL, NULL, NULL, NULL, NULL, 1),
(423, 'home_text_45_link', '', NULL, NULL, NULL, NULL, 1),
(424, 'home_text_46', 'Ống thép', NULL, NULL, NULL, NULL, 1),
(425, 'home_text_46_link', NULL, NULL, NULL, NULL, NULL, 1),
(426, 'home_text_47', 'Ống thép của chúng tôi có độ bền và độ chính xác cao.', NULL, NULL, NULL, NULL, 1),
(427, 'home_text_47_link', NULL, NULL, NULL, NULL, NULL, 1),
(428, 'home_text_48', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/faq.jpg', NULL, NULL, NULL, NULL, 1),
(429, 'home_text_48_link', NULL, NULL, NULL, NULL, NULL, 1),
(430, 'home_text_49', '“Mỗi bước đi của chúng tôi đều hướng tới mục tiêu mang lại những sản phẩm và dịch vụ chất lượng cao nhất cho khách hàng..”', NULL, NULL, NULL, NULL, 1),
(431, 'home_text_49_link', NULL, NULL, NULL, NULL, NULL, 1),
(432, 'home_text_50', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/owner.jpg', NULL, NULL, NULL, NULL, 1),
(433, 'home_text_50_link', NULL, NULL, NULL, NULL, NULL, 1),
(434, 'home_text_51', 'Jeff Harrington', NULL, NULL, NULL, NULL, 1),
(435, 'home_text_51_link', NULL, NULL, NULL, NULL, NULL, 1),
(436, 'home_text_52', 'Company Owner', NULL, NULL, NULL, NULL, 1),
(437, 'home_text_52_link', NULL, NULL, NULL, NULL, NULL, 1),
(438, 'home_text_53', 'Tại sao chọn chúng tôi', NULL, NULL, NULL, NULL, 1),
(439, 'home_text_53_link', NULL, NULL, NULL, NULL, NULL, 1),
(440, 'home_text_54', 'Trải nghiệm đỉnh cao của sản xuất thép', NULL, NULL, NULL, NULL, 1),
(441, 'home_text_54_link', NULL, NULL, NULL, NULL, NULL, 1),
(442, 'home_text_55', 'ĐỘI NGŨ CỦA CHÚNG TÔI', NULL, NULL, NULL, NULL, 1),
(443, 'home_text_55_link', NULL, NULL, NULL, NULL, NULL, 1),
(444, 'home_text_40_link', NULL, NULL, NULL, NULL, NULL, 1),
(445, 'home_text_41_link', NULL, NULL, NULL, NULL, NULL, 1),
(446, 'home_text_42_link', NULL, NULL, NULL, NULL, NULL, 1),
(447, 'home_text_43_link', NULL, NULL, NULL, NULL, NULL, 1),
(448, 'home_text_56', 'Những Gương Mặt Phía Sau Thép', NULL, NULL, NULL, NULL, 1),
(449, 'home_text_56_link', NULL, NULL, NULL, NULL, NULL, 1),
(450, 'home_text_57', 'Mỗi thành viên trong đội ngũ của chúng tôi không chỉ là những người thợ lành nghề mà còn là những người đam mê sáng tạo và đổi mới.', NULL, NULL, NULL, NULL, 1),
(451, 'home_text_57_link', NULL, NULL, NULL, NULL, NULL, 1),
(452, 'home_text_58', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/bg.jpg', NULL, NULL, NULL, NULL, 1),
(453, 'home_text_58_link', NULL, NULL, NULL, NULL, NULL, 1),
(454, 'home_text_59', 'Khách hàng', NULL, NULL, NULL, NULL, 1),
(455, 'home_text_59_link', NULL, NULL, NULL, NULL, NULL, 1),
(456, 'home_text_60', 'Khách hàng hài lòng bình luận', NULL, NULL, NULL, NULL, 1),
(457, 'home_text_60_link', NULL, NULL, NULL, NULL, NULL, 1),
(458, 'home_text_61', 'Chúng tôi rất tự hào khi nhận được những phản hồi tích cực từ khách hàng và đối tác. Những lời khen ngợi và ý kiến đóng góp của họ không chỉ là nguồn động lực to lớn mà còn giúp chúng tôi không ngừng cải thiện và phát triển.', NULL, NULL, NULL, NULL, 1),
(459, 'home_text_61_link', NULL, NULL, NULL, NULL, NULL, 1),
(460, 'home_text_62', 'Xem tất cả', NULL, NULL, NULL, NULL, 1),
(461, 'home_text_62_link', 'https://cokhi3.webpx.com.vn/khach-hang.html', NULL, NULL, NULL, NULL, 1),
(462, 'home_text_63', 'DỰ ÁN CỦA CHÚNG TÔI', NULL, NULL, NULL, NULL, 1),
(463, 'home_text_63_link', NULL, NULL, NULL, NULL, NULL, 1),
(464, 'home_text_64', 'Công việc của chúng tôi đang hoạt động', NULL, NULL, NULL, NULL, 1),
(465, 'home_text_64_link', NULL, NULL, NULL, NULL, NULL, 1),
(476, 'home_tab_11', NULL, NULL, NULL, NULL, NULL, 1),
(477, 'home_tab_12', NULL, NULL, NULL, NULL, NULL, 1),
(478, 'home_tab_13', NULL, NULL, NULL, NULL, NULL, 1),
(479, 'home_tab_14', NULL, NULL, NULL, NULL, NULL, 1),
(480, 'home_tab_15', NULL, NULL, NULL, NULL, NULL, 1),
(481, 'home_tab_16', NULL, NULL, NULL, NULL, NULL, 1),
(482, 'home_tab_17', NULL, NULL, NULL, NULL, NULL, 1),
(483, 'home_tab_18', NULL, NULL, NULL, NULL, NULL, 1),
(484, 'home_tab_19', NULL, NULL, NULL, NULL, NULL, 1),
(485, 'home_tab_20', NULL, NULL, NULL, NULL, NULL, 1),
(486, 'home_text_65', '<p>Chúng tôi tự hào đã hoàn thành nhiều dự án lớn nhỏ trong lĩnh vực cơ khí luyện kim, góp phần vào sự phát triển bền vững của ngành công nghiệp và cộng đồng. </p>\n\n<p> </p>\n\n<p>Mỗi dự án đều là một minh chứng cho cam kết của chúng tôi về chất lượng và sự chuyên nghiệp.</p>\n', NULL, NULL, NULL, NULL, 1),
(487, 'home_text_65_link', NULL, NULL, NULL, NULL, NULL, 1),
(488, 'home_text_66', 'Xem tất cả', NULL, NULL, NULL, NULL, 1),
(489, 'home_text_66_link', 'https://cokhi3.webpx.com.vn/du-an.html', NULL, NULL, NULL, NULL, 1),
(490, 'home_text_67', 'Bài viết của chúng tôi', NULL, NULL, NULL, NULL, 1),
(491, 'home_text_67_link', NULL, NULL, NULL, NULL, NULL, 1),
(492, 'home_text_68', 'Hiểu Biết, Bí Quyết, & Tin Tức Ngành', NULL, NULL, NULL, NULL, 1),
(493, 'home_text_68_link', NULL, NULL, NULL, NULL, NULL, 1),
(494, 'home_text_69', 'Bạn sẽ tìm thấy những bài viết thú vị và bổ ích về các chủ đề đa dạng như công nghệ mới, dự án tiêu biểu, lời khuyên kỹ thuật và nhiều hơn nữa.', NULL, NULL, NULL, NULL, 1),
(495, 'home_text_69_link', NULL, NULL, NULL, NULL, NULL, 1),
(496, 'home_text_70', NULL, NULL, NULL, NULL, NULL, 1),
(497, 'home_text_70_link', NULL, NULL, NULL, NULL, NULL, 1),
(498, 'home_text_71', NULL, NULL, NULL, NULL, NULL, 1),
(499, 'home_text_71_link', NULL, NULL, NULL, NULL, NULL, 1),
(500, 'home_text_72', NULL, NULL, NULL, NULL, NULL, 1),
(501, 'home_text_72_link', NULL, NULL, NULL, NULL, NULL, 1),
(502, 'home_text_73', NULL, NULL, NULL, NULL, NULL, 1),
(503, 'home_text_73_link', NULL, NULL, NULL, NULL, NULL, 1),
(504, 'home_text_74', NULL, NULL, NULL, NULL, NULL, 1),
(505, 'home_text_75_link', NULL, NULL, NULL, NULL, NULL, 1),
(506, 'home_text_74_link', NULL, NULL, NULL, NULL, NULL, 1),
(507, 'home_text_75', NULL, NULL, NULL, NULL, NULL, 1),
(508, 'home_text_76', NULL, NULL, NULL, NULL, NULL, 1),
(509, 'home_text_76_link', NULL, NULL, NULL, NULL, NULL, 1),
(510, 'home_text_77', NULL, NULL, NULL, NULL, NULL, 1),
(511, 'home_text_77_link', NULL, NULL, NULL, NULL, NULL, 1),
(512, 'home_text_78', NULL, NULL, NULL, NULL, NULL, 1),
(513, 'home_text_78_link', NULL, NULL, NULL, NULL, NULL, 1),
(514, 'home_text_79', NULL, NULL, NULL, NULL, NULL, 1),
(515, 'home_text_79_link', NULL, NULL, NULL, NULL, NULL, 1),
(516, 'home_text_80', NULL, NULL, NULL, NULL, NULL, 1),
(517, 'home_text_80_link', NULL, NULL, NULL, NULL, NULL, 1),
(518, 'home_text_81', NULL, NULL, NULL, NULL, NULL, 1),
(519, 'home_text_81_link', NULL, NULL, NULL, NULL, NULL, 1),
(520, 'home_text_82', NULL, NULL, NULL, NULL, NULL, 1),
(521, 'home_text_82_link', NULL, NULL, NULL, NULL, NULL, 1),
(522, 'home_text_83', NULL, NULL, NULL, NULL, NULL, 1),
(523, 'home_text_83_link', NULL, NULL, NULL, NULL, NULL, 1),
(524, 'home_text_84', NULL, NULL, NULL, NULL, NULL, 1),
(525, 'home_text_84_link', NULL, NULL, NULL, NULL, NULL, 1),
(526, 'home_text_85', NULL, NULL, NULL, NULL, NULL, 1),
(527, 'home_text_85_link', NULL, NULL, NULL, NULL, NULL, 1),
(528, 'home_text_86', NULL, NULL, NULL, NULL, NULL, 1),
(529, 'home_text_86_link', NULL, NULL, NULL, NULL, NULL, 1),
(530, 'home_text_87', NULL, NULL, NULL, NULL, NULL, 1),
(531, 'home_text_87_link', NULL, NULL, NULL, NULL, NULL, 1),
(532, 'home_text_88', NULL, NULL, NULL, NULL, NULL, 1),
(533, 'home_text_88_link', NULL, NULL, NULL, NULL, NULL, 1),
(534, 'home_text_89', NULL, NULL, NULL, NULL, NULL, 1),
(535, 'home_text_89_link', NULL, NULL, NULL, NULL, NULL, 1),
(536, 'home_text_90', NULL, NULL, NULL, NULL, NULL, 1),
(537, 'home_text_90_link', NULL, NULL, NULL, NULL, NULL, 1),
(538, 'home_text_91', NULL, NULL, NULL, NULL, NULL, 1),
(539, 'home_text_91_link', NULL, NULL, NULL, NULL, NULL, 1),
(540, 'home_text_92', NULL, NULL, NULL, NULL, NULL, 1),
(541, 'home_text_92_link', NULL, NULL, NULL, NULL, NULL, 1),
(542, 'home_text_93', NULL, NULL, NULL, NULL, NULL, 1),
(543, 'home_text_93_link', NULL, NULL, NULL, NULL, NULL, 1),
(544, 'home_text_94', NULL, NULL, NULL, NULL, NULL, 1),
(545, 'home_text_94_link', NULL, NULL, NULL, NULL, NULL, 1),
(546, 'home_text_95', NULL, NULL, NULL, NULL, NULL, 1),
(547, 'home_text_95_link', NULL, NULL, NULL, NULL, NULL, 1),
(548, 'home_text_96', NULL, NULL, NULL, NULL, NULL, 1),
(549, 'home_text_96_link', NULL, NULL, NULL, NULL, NULL, 1),
(550, 'home_text_97', NULL, NULL, NULL, NULL, NULL, 1),
(551, 'home_text_97_link', NULL, NULL, NULL, NULL, NULL, 1),
(552, 'home_text_98', NULL, NULL, NULL, NULL, NULL, 1),
(553, 'home_text_98_link', NULL, NULL, NULL, NULL, NULL, 1),
(554, 'home_text_99', NULL, NULL, NULL, NULL, NULL, 1),
(555, 'home_text_99_link', NULL, NULL, NULL, NULL, NULL, 1),
(556, 'home_text_100', NULL, NULL, NULL, NULL, NULL, 1),
(557, 'home_text_100_link', NULL, NULL, NULL, NULL, NULL, 1),
(558, 'home_text_101', NULL, NULL, NULL, NULL, NULL, 1),
(559, 'home_text_101_link', NULL, NULL, NULL, NULL, NULL, 1),
(560, 'home_text_102', NULL, NULL, NULL, NULL, NULL, 1),
(561, 'home_text_102_link', NULL, NULL, NULL, NULL, NULL, 1),
(562, 'home_text_103', NULL, NULL, NULL, NULL, NULL, 1),
(563, 'home_text_103_link', NULL, NULL, NULL, NULL, NULL, 1),
(564, 'home_text_104', NULL, NULL, NULL, NULL, NULL, 1),
(565, 'home_text_104_link', NULL, NULL, NULL, NULL, NULL, 1),
(566, 'home_text_105', NULL, NULL, NULL, NULL, NULL, 1),
(567, 'home_text_105_link', NULL, NULL, NULL, NULL, NULL, 1),
(568, 'home_text_106', NULL, NULL, NULL, NULL, NULL, 1),
(569, 'home_text_106_link', NULL, NULL, NULL, NULL, NULL, 1),
(570, 'home_text_107', NULL, NULL, NULL, NULL, NULL, 1),
(571, 'home_text_107_link', NULL, NULL, NULL, NULL, NULL, 1),
(572, 'home_text_108', NULL, NULL, NULL, NULL, NULL, 1),
(573, 'home_text_108_link', NULL, NULL, NULL, NULL, NULL, 1),
(574, 'home_text_109', NULL, NULL, NULL, NULL, NULL, 1),
(575, 'home_text_109_link', NULL, NULL, NULL, NULL, NULL, 1),
(576, 'home_text_110', NULL, NULL, NULL, NULL, NULL, 1),
(577, 'home_text_110_link', NULL, NULL, NULL, NULL, NULL, 1),
(578, 'home_text_111', NULL, NULL, NULL, NULL, NULL, 1),
(579, 'home_text_111_link', NULL, NULL, NULL, NULL, NULL, 1),
(580, 'home_text_112', NULL, NULL, NULL, NULL, NULL, 1),
(581, 'home_text_112_link', NULL, NULL, NULL, NULL, NULL, 1),
(582, 'home_text_113', NULL, NULL, NULL, NULL, NULL, 1),
(583, 'home_text_113_link', NULL, NULL, NULL, NULL, NULL, 1),
(584, 'home_text_114', NULL, NULL, NULL, NULL, NULL, 1),
(585, 'home_text_114_link', NULL, NULL, NULL, NULL, NULL, 1),
(586, 'home_text_115', NULL, NULL, NULL, NULL, NULL, 1),
(587, 'home_text_115_link', NULL, NULL, NULL, NULL, NULL, 1),
(588, 'home_text_116', NULL, NULL, NULL, NULL, NULL, 1),
(589, 'home_text_116_link', NULL, NULL, NULL, NULL, NULL, 1),
(590, 'home_text_117', NULL, NULL, NULL, NULL, NULL, 1),
(591, 'home_text_117_link', NULL, NULL, NULL, NULL, NULL, 1),
(592, 'home_text_118', NULL, NULL, NULL, NULL, NULL, 1),
(593, 'home_text_118_link', NULL, NULL, NULL, NULL, NULL, 1),
(594, 'home_text_119', NULL, NULL, NULL, NULL, NULL, 1),
(595, 'home_text_119_link', NULL, NULL, NULL, NULL, NULL, 1),
(596, 'home_text_120', NULL, NULL, NULL, NULL, NULL, 1),
(597, 'home_text_120_link', NULL, NULL, NULL, NULL, NULL, 1),
(598, 'home_text_', NULL, NULL, NULL, NULL, NULL, 1),
(599, 'home_text__link', NULL, NULL, NULL, NULL, NULL, 1),
(601, 'home_text_121', NULL, NULL, NULL, NULL, NULL, 1),
(602, 'home_text_121_link', NULL, NULL, NULL, NULL, NULL, 1),
(603, 'home_text_122', NULL, NULL, NULL, NULL, NULL, 1),
(604, 'home_text_122_link', NULL, NULL, NULL, NULL, NULL, 1),
(605, 'home_text_123', NULL, NULL, NULL, NULL, NULL, 1),
(606, 'home_text_123_link', NULL, NULL, NULL, NULL, NULL, 1),
(607, 'home_text_124', NULL, NULL, NULL, NULL, NULL, 1),
(608, 'home_text_124_link', NULL, NULL, NULL, NULL, NULL, 1),
(609, 'home_text_125', NULL, NULL, NULL, NULL, NULL, 1),
(610, 'home_text_125_link', NULL, NULL, NULL, NULL, NULL, 1),
(611, 'home_text_126', NULL, NULL, NULL, NULL, NULL, 1),
(612, 'home_text_126_link', NULL, NULL, NULL, NULL, NULL, 1),
(613, 'home_text_127', NULL, NULL, NULL, NULL, NULL, 1),
(614, 'home_text_127_link', NULL, NULL, NULL, NULL, NULL, 1),
(615, 'home_text_128', NULL, NULL, NULL, NULL, NULL, 1),
(616, 'home_text_128_link', NULL, NULL, NULL, NULL, NULL, 1),
(617, 'home_text_129', NULL, NULL, NULL, NULL, NULL, 1),
(618, 'home_text_129_link', NULL, NULL, NULL, NULL, NULL, 1),
(619, 'home_text_130', NULL, NULL, NULL, NULL, NULL, 1),
(620, 'home_text_130_link', NULL, NULL, NULL, NULL, NULL, 1),
(621, 'home_text_131', NULL, NULL, NULL, NULL, NULL, 1),
(622, 'home_text_131_link', NULL, NULL, NULL, NULL, NULL, 1),
(623, 'home_text_132', NULL, NULL, NULL, NULL, NULL, 1),
(624, 'home_text_132_link', NULL, NULL, NULL, NULL, NULL, 1),
(625, 'home_text_133', NULL, NULL, NULL, NULL, NULL, 1),
(626, 'home_text_133_link', NULL, NULL, NULL, NULL, NULL, 1),
(627, 'home_text_134', NULL, NULL, NULL, NULL, NULL, 1),
(628, 'home_text_134_link', NULL, NULL, NULL, NULL, NULL, 1),
(629, 'home_text_135', NULL, NULL, NULL, NULL, NULL, 1),
(630, 'home_text_135_link', NULL, NULL, NULL, NULL, NULL, 1),
(631, 'home_text_136', NULL, NULL, NULL, NULL, NULL, 1),
(632, 'home_text_136_link', NULL, NULL, NULL, NULL, NULL, 1),
(633, 'home_text_137', NULL, NULL, NULL, NULL, NULL, 1),
(634, 'home_text_137_link', NULL, NULL, NULL, NULL, NULL, 1),
(635, 'home_text_138', NULL, NULL, NULL, NULL, NULL, 1),
(636, 'home_text_138_link', NULL, NULL, NULL, NULL, NULL, 1),
(637, 'home_text_139', NULL, NULL, NULL, NULL, NULL, 1),
(638, 'home_text_139_link', NULL, NULL, NULL, NULL, NULL, 1),
(639, 'home_text_140', NULL, NULL, NULL, NULL, NULL, 1),
(640, 'home_text_140_link', NULL, NULL, NULL, NULL, NULL, 1),
(641, 'home_text_141', NULL, NULL, NULL, NULL, NULL, 1),
(642, 'home_text_141_link', NULL, NULL, NULL, NULL, NULL, 1),
(643, 'home_text_142', NULL, NULL, NULL, NULL, NULL, 1),
(644, 'home_text_142_link', NULL, NULL, NULL, NULL, NULL, 1),
(645, 'home_text_143', NULL, NULL, NULL, NULL, NULL, 1),
(646, 'home_text_143_link', NULL, NULL, NULL, NULL, NULL, 1),
(647, 'home_text_144', NULL, NULL, NULL, NULL, NULL, 1),
(648, 'home_text_144_link', NULL, NULL, NULL, NULL, NULL, 1),
(649, 'home_text_145', NULL, NULL, NULL, NULL, NULL, 1),
(650, 'home_text_145_link', NULL, NULL, NULL, NULL, NULL, 1),
(651, 'home_text_146', NULL, NULL, NULL, NULL, NULL, 1),
(652, 'home_text_146_link', NULL, NULL, NULL, NULL, NULL, 1),
(653, 'home_text_147', NULL, NULL, NULL, NULL, NULL, 1),
(654, 'home_text_147_link', NULL, NULL, NULL, NULL, NULL, 1),
(655, 'home_text_148', NULL, NULL, NULL, NULL, NULL, 1),
(656, 'home_text_148_link', NULL, NULL, NULL, NULL, NULL, 1),
(657, 'home_text_149', NULL, NULL, NULL, NULL, NULL, 1),
(658, 'home_text_149_link', NULL, NULL, NULL, NULL, NULL, 1),
(659, 'home_text_150', NULL, NULL, NULL, NULL, NULL, 1),
(660, 'home_text_150_link', NULL, NULL, NULL, NULL, NULL, 1),
(661, 'home_text_151', NULL, NULL, NULL, NULL, NULL, 1),
(662, 'home_text_151_link', NULL, NULL, NULL, NULL, NULL, 1),
(664, 'home_text_152', NULL, NULL, NULL, NULL, NULL, 1),
(665, 'home_text_152_link', NULL, NULL, NULL, NULL, NULL, 1),
(666, 'home_text_153', NULL, NULL, NULL, NULL, NULL, 1),
(667, 'home_text_153_link', NULL, NULL, NULL, NULL, NULL, 1),
(668, 'home_text_154', NULL, NULL, NULL, NULL, NULL, 1),
(669, 'home_text_154_link', NULL, NULL, NULL, NULL, NULL, 1),
(670, 'home_text_155', NULL, NULL, NULL, NULL, NULL, 1),
(671, 'home_text_155_link', NULL, NULL, NULL, NULL, NULL, 1),
(672, 'home_text_156', NULL, NULL, NULL, NULL, NULL, 1),
(673, 'home_text_156_link', NULL, NULL, NULL, NULL, NULL, 1),
(674, 'home_text_157', NULL, NULL, NULL, NULL, NULL, 1),
(675, 'home_text_157_link', NULL, NULL, NULL, NULL, NULL, 1),
(676, 'home_text_158', NULL, NULL, NULL, NULL, NULL, 1),
(677, 'home_text_158_link', NULL, NULL, NULL, NULL, NULL, 1),
(678, 'home_text_159', NULL, NULL, NULL, NULL, NULL, 1),
(679, 'home_text_159_link', NULL, NULL, NULL, NULL, NULL, 1),
(680, 'home_text_160', NULL, NULL, NULL, NULL, NULL, 1),
(681, 'home_text_160_link', NULL, NULL, NULL, NULL, NULL, 1),
(683, 'home_text_161', NULL, NULL, NULL, NULL, NULL, 1),
(684, 'home_text_161_link', NULL, NULL, NULL, NULL, NULL, 1),
(685, 'home_text_162', NULL, NULL, NULL, NULL, NULL, 1),
(686, 'home_text_162_link', NULL, NULL, NULL, NULL, NULL, 1),
(687, 'home_text_163', NULL, NULL, NULL, NULL, NULL, 1),
(688, 'home_text_163_link', NULL, NULL, NULL, NULL, NULL, 1),
(689, 'home_text_164', NULL, NULL, NULL, NULL, NULL, 1),
(690, 'home_text_164_link', NULL, NULL, NULL, NULL, NULL, 1),
(691, 'home_text_165', NULL, NULL, NULL, NULL, NULL, 1),
(692, 'home_text_165_link', NULL, NULL, NULL, NULL, NULL, 1),
(693, 'home_text_166', NULL, NULL, NULL, NULL, NULL, 1),
(694, 'home_text_166_link', NULL, NULL, NULL, NULL, NULL, 1),
(695, 'home_text_167', NULL, NULL, NULL, NULL, NULL, 1),
(696, 'home_text_167_link', NULL, NULL, NULL, NULL, NULL, 1),
(697, 'home_text_168', NULL, NULL, NULL, NULL, NULL, 1),
(698, 'home_text_168_link', NULL, NULL, NULL, NULL, NULL, 1),
(699, 'home_text_169', NULL, NULL, NULL, NULL, NULL, 1),
(700, 'home_text_169_link', NULL, NULL, NULL, NULL, NULL, 1),
(701, 'home_text_170', NULL, NULL, NULL, NULL, NULL, 1),
(702, 'home_text_170_link', NULL, NULL, NULL, NULL, NULL, 1),
(703, 'home_text_171', NULL, NULL, NULL, NULL, NULL, 1),
(704, 'home_text_171_link', NULL, NULL, NULL, NULL, NULL, 1),
(705, 'home_text_172', NULL, NULL, NULL, NULL, NULL, 1),
(706, 'home_text_172_link', NULL, NULL, NULL, NULL, NULL, 1),
(707, 'home_text_173', NULL, NULL, NULL, NULL, NULL, 1),
(708, 'home_text_173_link', NULL, NULL, NULL, NULL, NULL, 1),
(709, 'home_text_174', NULL, NULL, NULL, NULL, NULL, 1),
(710, 'home_text_174_link', NULL, NULL, NULL, NULL, NULL, 1),
(711, 'home_link_1', NULL, NULL, NULL, NULL, NULL, 1),
(712, 'home_link_2', NULL, NULL, NULL, NULL, NULL, 1),
(713, 'home_link_3', NULL, NULL, NULL, NULL, NULL, 1),
(714, 'home_link_4', NULL, NULL, NULL, NULL, NULL, 1),
(715, 'home_bg_1', NULL, NULL, NULL, NULL, NULL, 1),
(716, 'home_bg_2', NULL, NULL, NULL, NULL, NULL, 1),
(717, 'contact_text_21', NULL, NULL, NULL, NULL, NULL, 1),
(718, 'contact_text_22', NULL, NULL, NULL, NULL, NULL, 1),
(719, 'contact_text_23', NULL, NULL, NULL, NULL, NULL, 1),
(720, 'contact_text_24', NULL, NULL, NULL, NULL, NULL, 1),
(721, 'contact_text_25', NULL, NULL, NULL, NULL, NULL, 1),
(722, 'rate-title', NULL, NULL, NULL, NULL, NULL, 1),
(723, 'your_name', NULL, NULL, NULL, NULL, NULL, 1),
(724, 'your_comment', NULL, NULL, NULL, NULL, NULL, 1),
(725, 'binhluan_btn', NULL, NULL, NULL, NULL, NULL, 1),
(726, 'search', 'Tìm kiếm', '', NULL, NULL, NULL, 1),
(727, 'search_key', NULL, '', NULL, NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

CREATE TABLE `logs` (
  `id` int(11) NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `msg` varchar(255) DEFAULT NULL,
  `referrer` varchar(255) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `materials`
--

CREATE TABLE `materials` (
  `id` int(11) NOT NULL,
  `title` varchar(64) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `material` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `featured` int(11) DEFAULT 0,
  `status` int(11) DEFAULT 1,
  `pos` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `miens`
--

CREATE TABLE `miens` (
  `id` int(11) NOT NULL,
  `title` varchar(64) DEFAULT NULL,
  `title_en` varchar(64) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `miens`
--

INSERT INTO `miens` (`id`, `title`, `title_en`) VALUES
(1, 'Bắc', 'North'),
(2, 'Trung', 'Central'),
(3, 'Nam', 'South');

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` int(11) NOT NULL,
  `node_id` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `image2` varchar(255) DEFAULT NULL,
  `images` longtext DEFAULT NULL,
  `description` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `admin_id` int(11) DEFAULT 1,
  `resource` varchar(255) DEFAULT NULL,
  `seo_title` varchar(255) DEFAULT NULL,
  `seo_keyword` varchar(120) DEFAULT NULL,
  `seo_description` text DEFAULT NULL,
  `star_1` int(11) DEFAULT 0,
  `star_2` int(11) DEFAULT 0,
  `star_3` int(11) DEFAULT 0,
  `star_4` int(11) DEFAULT 0,
  `star_5` int(11) DEFAULT 0,
  `star_avg` int(11) DEFAULT 0,
  `status` tinyint(1) DEFAULT 1,
  `featured` int(11) DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `node_id`, `image`, `image2`, `images`, `description`, `content`, `admin_id`, `resource`, `seo_title`, `seo_keyword`, `seo_description`, `star_1`, `star_2`, `star_3`, `star_4`, `star_5`, `star_avg`, `status`, `featured`) VALUES
(118, 302, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/service-3-2.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/service-3-2.jpg', '<p>Khám phá lĩnh vực cơ khí luyện kim – chìa khóa giúp nâng cao năng suất, tối ưu hóa chất lượng sản phẩm và đáp ứng nhu cầu sản xuất công nghiệp hiện đại.</p>\n', '<h4><strong>1. Cơ Khí Luyện Kim Là Gì?</strong></h4>\n\n<p>Cơ khí luyện kim là lĩnh vực kết hợp giữa công nghệ cơ khí và khoa học luyện kim, tập trung vào nghiên cứu, thiết kế và sản xuất các sản phẩm kim loại. Đây là một trong những ngành cốt lõi thúc đẩy sự phát triển của các ngành công nghiệp khác như xây dựng, sản xuất, năng lượng và giao thông vận tải.</p>\n\n<h4><strong>2. Vai Trò Của Cơ Khí Luyện Kim Trong Công Nghiệp Hiện Đại</strong></h4>\n\n<ul>\n	<li><strong>Nâng cao chất lượng sản phẩm:</strong> Ứng dụng các kỹ thuật luyện kim hiện đại giúp tạo ra những sản phẩm kim loại có độ bền cao, chống ăn mòn và chịu lực tốt.</li>\n	<li><strong>Tăng hiệu suất sản xuất:</strong> Công nghệ tự động hóa và thiết bị cơ khí tiên tiến giúp tiết kiệm thời gian và chi phí.</li>\n	<li><strong>Thân thiện với môi trường:</strong> Áp dụng công nghệ luyện kim xanh, giảm thiểu khí thải và tối ưu hóa sử dụng nguyên liệu.</li>\n</ul>\n\n<h4><strong>3. Các Dịch Vụ Và Giải Pháp Cơ Khí Luyện Kim Tiêu Biểu</strong></h4>\n\n<ul>\n	<li><strong>Gia công kim loại chính xác:</strong> Tạo ra các chi tiết máy móc với độ chính xác cao, đáp ứng tiêu chuẩn kỹ thuật khắt khe.</li>\n	<li><strong>Luyện kim và xử lý nhiệt:</strong> Cải thiện tính chất cơ học của kim loại thông qua quá trình xử lý nhiệt và hợp kim hóa.</li>\n	<li><strong>Thiết kế và chế tạo khuôn mẫu:</strong> Phục vụ sản xuất hàng loạt trong các ngành như ô tô, điện tử và xây dựng.</li>\n</ul>\n\n<h4><strong>4. Xu Hướng Phát Triển Ngành Cơ Khí Luyện Kim</strong></h4>\n\n<p>Ngành cơ khí luyện kim đang phát triển mạnh mẽ nhờ vào sự tiến bộ của công nghệ như in 3D kim loại, trí tuệ nhân tạo (AI) và vật liệu mới. Những đổi mới này giúp ngành đáp ứng nhu cầu ngày càng cao của thị trường về chất lượng, độ chính xác và tính bền vững.</p>\n\n<h4><strong>5. Vì Sao Nên Chọn Chúng Tôi?</strong></h4>\n\n<p>Chúng tôi cam kết mang đến:</p>\n\n<ul>\n	<li><strong>Sản phẩm chất lượng:</strong> Được gia công bằng công nghệ hiện đại và đội ngũ kỹ thuật viên giàu kinh nghiệm.</li>\n	<li><strong>Dịch vụ chuyên nghiệp:</strong> Đáp ứng nhanh chóng, chính xác mọi yêu cầu của khách hàng.</li>\n	<li><strong>Giải pháp tối ưu:</strong> Tư vấn và cung cấp giải pháp phù hợp, giúp khách hàng tiết kiệm chi phí và thời gian.</li>\n</ul>\n', 1, NULL, '', '', '', 0, 0, 0, 0, 0, 0, 1, 0),
(119, 303, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/service-1.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/service-1.jpg', '<p>Cơ khí luyện kim đóng vai trò không thể thiếu trong cuộc sống hiện đại, từ sản xuất thiết bị gia dụng, xây dựng cơ sở hạ tầng đến phát triển công nghệ cao.</p>\n', '<h4>1. Tổng Quan Về Ngành Cơ Khí Luyện Kim</h4>\n\n<p>Cơ khí luyện kim là sự kết hợp giữa khoa học vật liệu, công nghệ sản xuất và ứng dụng thực tế để tạo ra các sản phẩm kim loại phục vụ đời sống và công nghiệp. Đây là lĩnh vực có lịch sử phát triển lâu đời, nhưng không ngừng cải tiến để đáp ứng các yêu cầu ngày càng cao của xã hội.</p>\n\n<h4>2. Ứng Dụng Cơ Khí Luyện Kim Trong Cuộc Sống</h4>\n\n<ul>\n	<li>Ngành xây dựng: Kim loại được sử dụng trong các công trình xây dựng như cầu, tòa nhà cao tầng, nhà xưởng và các thiết bị hỗ trợ thi công.</li>\n	<li>Sản xuất máy móc và thiết bị công nghiệp: Từ các chi tiết máy chính xác, động cơ, đến máy móc sản xuất hàng loạt đều có sự góp mặt của cơ khí luyện kim.</li>\n	<li>Hàng tiêu dùng: Các sản phẩm gia dụng như nồi, chảo, dụng cụ làm bếp đến các thiết bị điện tử đều ứng dụng công nghệ luyện kim để đạt độ bền và chất lượng cao.</li>\n	<li>Giao thông vận tải: Ngành cơ khí luyện kim sản xuất các linh kiện, khung xe, và động cơ phục vụ cho ô tô, tàu thuyền, máy bay, và đường sắt.</li>\n</ul>\n\n<h4>3. Công Nghệ Hiện Đại Trong Cơ Khí Luyện Kim</h4>\n\n<p>Ngành cơ khí luyện kim đang tiếp cận nhiều công nghệ tiên tiến như:</p>\n\n<ul>\n	<li>In 3D kim loại: Tạo ra các chi tiết phức tạp với độ chính xác cao và thời gian sản xuất ngắn.</li>\n	<li>Xử lý nhiệt và vật liệu mới: Cải thiện các đặc tính cơ học, tăng độ bền và tuổi thọ của sản phẩm.</li>\n	<li>Tự động hóa: Sử dụng robot và trí tuệ nhân tạo để tối ưu hóa quy trình sản xuất, giảm thiểu sai sót và tiết kiệm chi phí.</li>\n</ul>\n\n<h4>4. Tầm Quan Trọng Của Ngành Cơ Khí Luyện Kim</h4>\n\n<p>Cơ khí luyện kim không chỉ tạo ra sản phẩm phục vụ cuộc sống mà còn thúc đẩy sự phát triển kinh tế, giải quyết các bài toán về năng lượng, môi trường và công nghiệp hóa.</p>\n\n<h4>5. Đơn Vị Uy Tín Về Cơ Khí Luyện Kim</h4>\n\n<p>Chúng tôi tự hào là đơn vị hàng đầu trong lĩnh vực cơ khí luyện kim với:</p>\n\n<ul>\n	<li>Đội ngũ kỹ sư và chuyên gia nhiều năm kinh nghiệm.</li>\n	<li>Công nghệ và trang thiết bị hiện đại.</li>\n	<li>Cam kết mang đến giải pháp chất lượng và tối ưu chi phí cho khách hàng.</li>\n</ul>\n', 1, NULL, '', '', '', 0, 0, 0, 0, 0, 0, 1, 0),
(120, 304, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/service-2-3.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/service-2-3.jpg', '<p>Công nghệ luyện kim đang không ngừng phát triển, mang đến những đột phá trong sản xuất và gia công kim loại, góp phần nâng cao hiệu quả và tính bền vững cho ngành công nghiệp.</p>\n', '<h4><strong>1. Công Nghệ Luyện Kim Là Gì?</strong></h4>\n\n<p>Công nghệ luyện kim là quá trình nghiên cứu và áp dụng các kỹ thuật tiên tiến để xử lý, biến đổi và gia công kim loại từ quặng thô thành sản phẩm hoàn chỉnh. Đây là nền tảng quan trọng để tạo nên các sản phẩm đáp ứng nhu cầu sản xuất và tiêu dùng hiện đại.</p>\n\n<h4><strong>2. Các Công Nghệ Luyện Kim Hiện Đại</strong></h4>\n\n<ul>\n	<li><strong>Luyện kim bột:</strong> Kỹ thuật nén và nung bột kim loại để tạo thành các chi tiết phức tạp, giảm thiểu lãng phí nguyên liệu.</li>\n	<li><strong>Công nghệ đúc liên tục:</strong> Tăng năng suất và chất lượng sản phẩm, đặc biệt trong ngành thép.</li>\n	<li><strong>Xử lý nhiệt và bề mặt:</strong> Cải thiện độ cứng, độ bền và khả năng chống ăn mòn của kim loại.</li>\n	<li><strong>Công nghệ gia công CNC:</strong> Đảm bảo độ chính xác cao trong sản xuất các chi tiết máy.</li>\n</ul>\n\n<h4><strong>3. Ứng Dụng Thực Tiễn Của Công Nghệ Luyện Kim</strong></h4>\n\n<ul>\n	<li><strong>Ngành công nghiệp nặng:</strong> Sản xuất các thiết bị máy móc, khung thép, và linh kiện máy công trình.</li>\n	<li><strong>Ngành ô tô và hàng không:</strong> Tạo ra các động cơ, khung xe, và bộ phận chịu lực với độ bền cao.</li>\n	<li><strong>Ngành y tế:</strong> Gia công các thiết bị y tế từ vật liệu kim loại chất lượng cao như titan hoặc thép không gỉ.</li>\n	<li><strong>Năng lượng:</strong> Sản xuất các turbine gió, pin năng lượng mặt trời và linh kiện cho nhà máy điện.</li>\n</ul>\n\n<h4><strong>4. Lợi Ích Của Việc Ứng Dụng Công Nghệ Luyện Kim Hiện Đại</strong></h4>\n\n<ul>\n	<li><strong>Tăng hiệu quả sản xuất:</strong> Giảm thời gian gia công và tăng năng suất lao động.</li>\n	<li><strong>Cải thiện chất lượng sản phẩm:</strong> Đạt được độ bền, tính thẩm mỹ và tuổi thọ cao hơn.</li>\n	<li><strong>Giảm tác động môi trường:</strong> Tiết kiệm năng lượng và giảm lượng khí thải trong quá trình sản xuất.</li>\n</ul>\n\n<h4><strong>5. Chúng Tôi Cung Cấp Giải Pháp Luyện Kim Tối Ưu</strong></h4>\n\n<p>Với nhiều năm kinh nghiệm, chúng tôi tự hào mang đến các giải pháp luyện kim hiện đại, bao gồm:</p>\n\n<ul>\n	<li>Tư vấn và thiết kế quy trình sản xuất.</li>\n	<li>Cung cấp máy móc và thiết bị luyện kim chất lượng cao.</li>\n	<li>Dịch vụ xử lý kim loại theo yêu cầu khách hàng.</li>\n</ul>\n', 1, NULL, '', '', '', 0, 0, 0, 0, 0, 0, 1, 0),
(121, 305, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/service-4.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/service-4.jpg', '<p>Khám phá cách cơ khí luyện kim trở thành trụ cột của nền sản xuất công nghiệp, từ chế tạo thiết bị đến tối ưu hóa quy trình sản xuất hiện đại.</p>\n', '<h4><strong>1. Tầm Quan Trọng Của Cơ Khí Luyện Kim</strong></h4>\n\n<p>Cơ khí luyện kim đóng vai trò quan trọng trong việc chế tạo và phát triển các sản phẩm kim loại chất lượng cao, giúp hỗ trợ nhiều ngành công nghiệp khác như năng lượng, xây dựng, sản xuất máy móc, và y tế. Đây được xem là nền tảng cốt lõi của các ngành sản xuất hiện đại.</p>\n\n<h4><strong>2. Các Quá Trình Chính Trong Cơ Khí Luyện Kim</strong></h4>\n\n<ul>\n	<li><strong>Luyện kim:</strong> Quá trình chuyển đổi quặng thô thành các hợp kim kim loại, với khả năng đáp ứng các tiêu chuẩn kỹ thuật khắt khe.</li>\n	<li><strong>Gia công cơ khí:</strong> Tạo ra các chi tiết máy móc thông qua các phương pháp như tiện, phay, cắt CNC, và dập.</li>\n	<li><strong>Xử lý bề mặt:</strong> Gia tăng độ cứng, chống ăn mòn và cải thiện tuổi thọ của sản phẩm.</li>\n	<li><strong>Đúc và tạo hình:</strong> Chế tạo các chi tiết phức tạp từ hợp kim kim loại bằng công nghệ đúc hoặc rèn.</li>\n</ul>\n\n<h4><strong>3. Ứng Dụng Của Cơ Khí Luyện Kim Trong Sản Xuất</strong></h4>\n\n<ul>\n	<li><strong>Ngành xây dựng:</strong> Sản xuất các khung thép, dầm cầu và thiết bị hỗ trợ công trình.</li>\n	<li><strong>Ngành chế tạo máy:</strong> Cung cấp linh kiện, máy móc chính xác phục vụ sản xuất công nghiệp.</li>\n	<li><strong>Công nghệ cao:</strong> Gia công vật liệu tiên tiến cho ngành hàng không, vũ trụ và công nghệ y tế.</li>\n	<li><strong>Năng lượng tái tạo:</strong> Sản xuất các bộ phận cho tuabin gió, pin mặt trời và hệ thống năng lượng sạch.</li>\n</ul>\n\n<h4><strong>4. Lợi Ích Của Việc Đầu Tư Vào Cơ Khí Luyện Kim Hiện Đại</strong></h4>\n\n<ul>\n	<li><strong>Cải tiến hiệu suất sản xuất:</strong> Giảm thời gian và chi phí trong quá trình gia công và chế tạo.</li>\n	<li><strong>Đảm bảo chất lượng sản phẩm:</strong> Tăng độ chính xác và tính đồng nhất của sản phẩm.</li>\n	<li><strong>Thân thiện với môi trường:</strong> Tối ưu hóa sử dụng nguyên liệu, giảm lượng phế liệu và khí thải.</li>\n</ul>\n\n<h4><strong>5. Dịch Vụ Cơ Khí Luyện Kim Tại Đơn Vị Chúng Tôi</strong></h4>\n\n<p>Chúng tôi tự hào cung cấp các dịch vụ chất lượng cao trong lĩnh vực cơ khí luyện kim:</p>\n\n<ul>\n	<li><strong>Gia công kim loại chính xác:</strong> Bảo đảm đáp ứng yêu cầu kỹ thuật cao nhất.</li>\n	<li><strong>Tư vấn và thiết kế:</strong> Hỗ trợ doanh nghiệp tối ưu hóa quy trình sản xuất.</li>\n	<li><strong>Cung cấp thiết bị và vật tư luyện kim:</strong> Đảm bảo sản phẩm bền bỉ, hiệu quả và an toàn.</li>\n</ul>\n', 1, NULL, '', '', '', 0, 0, 0, 0, 0, 0, 1, 1),
(122, 306, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/project-1.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/project-1.jpg', '<p>Cơ khí luyện kim là nhân tố cốt lõi giúp ngành công nghiệp nặng phát triển vượt bậc, từ sản xuất linh kiện chính xác đến cải tiến công nghệ vật liệu bền vững.</p>\n', '<h4><strong>1. Cơ Khí Luyện Kim – Nền Móng Của Công Nghiệp Nặng</strong></h4>\n\n<p>Ngành công nghiệp nặng dựa trên những nền tảng vững chắc mà cơ khí luyện kim mang lại. Từ việc sản xuất nguyên vật liệu như thép, hợp kim nhôm, titan đến chế tạo linh kiện, máy móc, cơ khí luyện kim giúp đảm bảo tính ổn định và hiệu suất cao cho các dây chuyền sản xuất lớn.</p>\n\n<h4><strong>2. Các Lĩnh Vực Ứng Dụng Chính</strong></h4>\n\n<ul>\n	<li><strong>Ngành sản xuất thép và hợp kim:</strong> Đảm bảo cung cấp nguyên liệu cho các công trình xây dựng và sản xuất công nghiệp.</li>\n	<li><strong>Đóng tàu và sản xuất thiết bị nặng:</strong> Sản xuất linh kiện chính xác và các bộ phận lớn cho tàu thuyền, giàn khoan dầu khí.</li>\n	<li><strong>Ngành dầu khí:</strong> Cung cấp các thiết bị chịu lực, chống ăn mòn, phục vụ khai thác và vận chuyển dầu khí.</li>\n	<li><strong>Ngành điện:</strong> Tạo ra các vật liệu dẫn điện, vỏ thiết bị điện và linh kiện máy móc.</li>\n</ul>\n\n<h4><strong>3. Công Nghệ Mới Trong Luyện Kim Và Gia Công Cơ Khí</strong></h4>\n\n<ul>\n	<li><strong>Hợp kim nhẹ và bền:</strong> Sản xuất hợp kim như nhôm và titan để ứng dụng trong các ngành yêu cầu trọng lượng nhẹ nhưng độ bền cao.</li>\n	<li><strong>Xử lý nhiệt cải tiến:</strong> Giúp tăng độ cứng, khả năng chịu nhiệt và chống mài mòn của kim loại.</li>\n	<li><strong>Công nghệ hàn tiên tiến:</strong> Đáp ứng các yêu cầu khắt khe trong kết cấu lớn và chi tiết phức tạp.</li>\n	<li><strong>Tự động hóa và trí tuệ nhân tạo:</strong> Giúp tối ưu hóa sản xuất, giảm thiểu lỗi và tăng cường hiệu quả.</li>\n</ul>\n\n<h4><strong>4. Tại Sao Cơ Khí Luyện Kim Là Yếu Tố Quan Trọng?</strong></h4>\n\n<ul>\n	<li><strong>Đảm bảo chất lượng sản phẩm:</strong> Sản phẩm luyện kim đáp ứng mọi tiêu chuẩn kỹ thuật, độ bền và độ chính xác.</li>\n	<li><strong>Giảm thiểu chi phí sản xuất:</strong> Công nghệ hiện đại giúp tối ưu hóa tài nguyên và tăng tốc độ sản xuất.</li>\n	<li><strong>Phát triển bền vững:</strong> Hướng tới sản xuất thân thiện với môi trường, giảm lượng khí thải và tiêu hao năng lượng.</li>\n</ul>\n\n<h4><strong>5. Dịch Vụ Luyện Kim Hàng Đầu Từ Chúng Tôi</strong></h4>\n\n<p>Chúng tôi mang đến giải pháp toàn diện cho các doanh nghiệp trong lĩnh vực công nghiệp nặng:</p>\n\n<ul>\n	<li>Tư vấn chọn vật liệu và thiết kế quy trình sản xuất.</li>\n	<li>Gia công các chi tiết máy móc và linh kiện chất lượng cao.</li>\n	<li>Cung cấp vật liệu luyện kim đạt tiêu chuẩn quốc tế.</li>\n</ul>\n', 1, NULL, '', '', '', 0, 0, 0, 0, 0, 0, 1, 1),
(123, 307, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/project-2.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/project-2.jpg', '<p>Cơ khí luyện kim đang ngày càng đóng vai trò quan trọng trong ngành sản xuất vật liệu, với các giải pháp hiện đại đáp ứng nhu cầu về chất lượng, hiệu quả và thân thiện với môi trường.</p>\n', '<h4><strong>1. Tìm Hiểu Ngành Cơ Khí Luyện Kim</strong></h4>\n\n<p>Cơ khí luyện kim là lĩnh vực nghiên cứu, phát triển và sản xuất các loại vật liệu kim loại, từ nguyên liệu thô đến sản phẩm hoàn chỉnh. Đây là ngành quan trọng hỗ trợ các lĩnh vực sản xuất, xây dựng và công nghệ cao.</p>\n\n<h4><strong>2. Quy Trình Sản Xuất Vật Liệu Luyện Kim</strong></h4>\n\n<ul>\n	<li><strong>Khai thác và chế biến quặng:</strong> Tách chiết kim loại từ nguyên liệu thô để sản xuất thép, nhôm, đồng và các hợp kim khác.</li>\n	<li><strong>Luyện kim và hợp kim hóa:</strong> Cải thiện các đặc tính cơ học và hóa học của kim loại, như độ bền, khả năng chống ăn mòn, và tính dẫn điện.</li>\n	<li><strong>Gia công vật liệu:</strong> Sử dụng các công nghệ hiện đại như cắt CNC, đúc, rèn và xử lý nhiệt để tạo hình và gia tăng chất lượng sản phẩm.</li>\n</ul>\n\n<h4><strong>3. Ứng Dụng Vật Liệu Luyện Kim Trong Thực Tiễn</strong></h4>\n\n<ul>\n	<li><strong>Ngành xây dựng:</strong> Sử dụng thép cường lực, hợp kim nhôm và vật liệu bền để xây dựng các công trình hiện đại.</li>\n	<li><strong>Ngành sản xuất công nghệ cao:</strong> Tạo ra các vật liệu dẫn điện, tản nhiệt và chống từ tính cho ngành điện tử và viễn thông.</li>\n	<li><strong>Y tế và sinh học:</strong> Chế tạo các thiết bị y tế như dụng cụ phẫu thuật, khung xương giả từ hợp kim titan và thép không gỉ.</li>\n	<li><strong>Ngành hàng không vũ trụ:</strong> Sản xuất hợp kim nhẹ nhưng cực kỳ bền vững để đáp ứng điều kiện khắc nghiệt.</li>\n</ul>\n\n<h4><strong>4. Những Đột Phá Mới Trong Công Nghệ Luyện Kim</strong></h4>\n\n<ul>\n	<li><strong>Vật liệu thông minh:</strong> Các hợp kim có khả năng thay đổi tính chất theo nhiệt độ hoặc áp lực.</li>\n	<li><strong>Luyện kim xanh:</strong> Công nghệ giảm thiểu khí thải và tiêu thụ năng lượng trong quá trình sản xuất.</li>\n	<li><strong>In 3D kim loại:</strong> Tạo ra các chi tiết phức tạp mà các phương pháp truyền thống khó thực hiện.</li>\n	<li><strong>Vật liệu tái chế:</strong> Sử dụng nguyên liệu tái chế để giảm thiểu lãng phí và bảo vệ môi trường.</li>\n</ul>\n\n<h4><strong>5. Vì Sao Nên Lựa Chọn Dịch Vụ Của Chúng Tôi?</strong></h4>\n\n<p>Chúng tôi cam kết cung cấp các sản phẩm và dịch vụ cơ khí luyện kim với:</p>\n\n<ul>\n	<li><strong>Chất lượng hàng đầu:</strong> Sản phẩm đạt tiêu chuẩn quốc tế, đáp ứng mọi yêu cầu khắt khe của khách hàng.</li>\n	<li><strong>Giải pháp tối ưu:</strong> Tư vấn quy trình phù hợp để giúp doanh nghiệp tiết kiệm chi phí và thời gian.</li>\n	<li><strong>Công nghệ hiện đại:</strong> Đảm bảo độ chính xác, hiệu quả và bền vững trong từng sản phẩm.</li>\n</ul>\n', 1, NULL, '', '', '', 0, 0, 0, 0, 0, 0, 1, 1),
(124, 308, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/project-4.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/project-4.jpg', '<p>Trong những năm gần đây, ngành cơ khí luyện kim đã chứng kiến nhiều bước tiến quan trọng. Một trong những xu hướng nổi bật là sự phát triển của các công nghệ mới như in 3D kim loại, tự động hóa và trí tuệ nhân tạo (AI). Những công nghệ này không chỉ giúp tăng cường hiệu quả sản xuất mà còn mở ra nhiều cơ hội mới cho việc chế tạo các sản phẩm phức tạp và chính xác hơn.</p>\n', '<h3><strong>Phát triển công nghệ mới</strong></h3>\n\n<p>Trong những năm gần đây, ngành cơ khí luyện kim đã chứng kiến nhiều bước tiến quan trọng. Một trong những xu hướng nổi bật là sự phát triển của các công nghệ mới như in 3D kim loại, tự động hóa và trí tuệ nhân tạo (AI). Những công nghệ này không chỉ giúp tăng cường hiệu quả sản xuất mà còn mở ra nhiều cơ hội mới cho việc chế tạo các sản phẩm phức tạp và chính xác hơn.</p>\n\n<h3><strong>In 3D kim loại: Tương lai của sản xuất</strong></h3>\n\n<p>In 3D kim loại đang trở thành một phần không thể thiếu trong ngành cơ khí luyện kim. Công nghệ này cho phép tạo ra các chi tiết kim loại với độ chính xác cao và thời gian sản xuất ngắn hơn so với các phương pháp truyền thống. Các ứng dụng của in 3D kim loại đang được mở rộng từ ngành hàng không vũ trụ, ô tô cho đến y tế và quốc phòng.</p>\n\n<h3><strong>Tự động hóa và AI trong sản xuất</strong></h3>\n\n<p>Sự tích hợp của tự động hóa và AI vào quy trình sản xuất đã mang lại nhiều lợi ích đáng kể. Các hệ thống tự động hóa giúp giảm thiểu sai sót, tăng năng suất và đảm bảo chất lượng sản phẩm. Trong khi đó, AI hỗ trợ việc phân tích dữ liệu và dự đoán các xu hướng sản xuất, giúp các nhà máy hoạt động hiệu quả hơn.</p>\n\n<h3><strong>Tác động đến môi trường và bền vững</strong></h3>\n\n<p>Cùng với sự phát triển của công nghệ, ngành cơ khí luyện kim cũng chú trọng đến việc giảm thiểu tác động đến môi trường. Các công nghệ mới đang hướng tới việc sử dụng nguyên liệu tái chế, giảm lượng khí thải và tiết kiệm năng lượng. Điều này không chỉ góp phần bảo vệ môi trường mà còn giúp doanh nghiệp tiết kiệm chi phí và nâng cao tính bền vững.</p>\n\n<h3><strong>Tương lai của ngành cơ khí luyện kim</strong></h3>\n\n<p>Với sự phát triển không ngừng của công nghệ, tương lai của ngành cơ khí luyện kim hứa hẹn sẽ có nhiều thay đổi tích cực. Các doanh nghiệp cần nắm bắt xu hướng và đầu tư vào các công nghệ mới để không bị tụt hậu. Đồng thời, việc đào tạo nguồn nhân lực có kiến thức và kỹ năng về các công nghệ tiên tiến cũng là yếu tố quan trọng để đảm bảo sự phát triển bền vững của ngành.</p>\n', 1, NULL, '', '', '', 0, 0, 0, 0, 0, 0, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `nodes`
--

CREATE TABLE `nodes` (
  `id` int(11) NOT NULL,
  `title` varchar(128) DEFAULT NULL,
  `slug` varchar(128) DEFAULT NULL,
  `link` varchar(512) DEFAULT NULL,
  `type` varchar(12) DEFAULT NULL,
  `pos` int(11) DEFAULT 1,
  `robots` int(11) DEFAULT 1,
  `views` int(11) DEFAULT 0,
  `lang` varchar(32) DEFAULT NULL,
  `lang_node_id` int(11) DEFAULT NULL COMMENT 'Node ID của bài viết đầu tiên được tạo',
  `created` int(11) DEFAULT NULL,
  `modified` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nodes`
--

INSERT INTO `nodes` (`id`, `title`, `slug`, `link`, `type`, `pos`, `robots`, `views`, `lang`, `lang_node_id`, `created`, `modified`, `status`) VALUES
(155, 'CĂN HỘ MẪU', 'can-ho-mau', NULL, 'category', 2, 1, 0, NULL, NULL, 1701422845, 1701422845, 1),
(156, 'THIẾT KẾ NỘI THẤT', 'thiet-ke-noi-that', NULL, 'category', 1, 1, 0, NULL, NULL, 1701422855, 1701422855, 1),
(169, 'Về chúng tôi', 've-chung-toi', NULL, 'category', 10, 1, 0, NULL, NULL, 1737604592, 1737604592, 1),
(242, 'Ứng trước tự động tiền bán', 'ung-truoc-tu-dong-tien-ban', NULL, 'category', 1, 1, 0, NULL, NULL, 1729495168, 1729495168, 1),
(243, 'Giao dịch ký quỹ', 'giao-dich-ky-quy', NULL, 'category', 1, 1, 0, NULL, NULL, 1729495181, 1729495181, 1),
(253, 'Spa', 'spa_cat', NULL, 'category', 1, 1, 0, NULL, NULL, 1732527901, 1732527901, 1),
(254, 'Laundry', 'laundry_cat', NULL, 'category', 1, 1, 0, NULL, NULL, 1732527963, 1732527963, 1),
(255, 'Sports center', 'sports-center_cat', NULL, 'category', 1, 1, 0, NULL, NULL, 1732528025, 1732528025, 1),
(260, 'Pool', 'pool_cat', NULL, 'category', 1, 1, 0, NULL, NULL, 1732528057, 1732528057, 1),
(261, 'Restaurant', 'restaurant_cat', NULL, 'category', 1, 1, 0, NULL, NULL, 1732528092, 1732528092, 1),
(282, 'Dịch vụ', 'dich-vu', NULL, 'category', 9, 1, 0, NULL, NULL, 1737604793, 1737604793, 1),
(283, 'Dự án', 'du-an', NULL, 'category', 8, 1, 0, NULL, NULL, 1737687358, 1737687358, 1),
(284, 'Giới thiệu', 'gioi-thieu', NULL, 'category', 7, 1, 0, NULL, NULL, 1737604846, 1737604846, 1),
(285, 'Tầm nhìn', 'tam-nhin', NULL, 'category', 5, 1, 0, NULL, NULL, 1737687739, 1737687739, 1),
(286, 'Đội ngũ', 'doi-ngu', NULL, 'category', 4, 1, 0, NULL, NULL, 1737687748, 1737687748, 1),
(287, 'FAQs', 'faqs', NULL, 'category', 3, 1, 0, NULL, NULL, 1737687757, 1737687757, 1),
(288, 'Khách hàng', 'khach-hang', NULL, 'category', 2, 1, 0, NULL, NULL, 1737687764, 1737687764, 1),
(289, 'Bài viết', 'bai-viet', NULL, 'category', 1, 1, 0, NULL, NULL, 1737604936, 1737604936, 1),
(290, 'Liên hệ', 'lien-he', NULL, 'category', 6, 1, 0, NULL, NULL, 1737604964, 1737604964, 1),
(291, 'Sản xuất thép', 'san-xuat-thep', NULL, 'product', 1, 1, 0, 'vi', NULL, NULL, 1737708270, 1),
(292, 'Chế tạo tùy chỉnh', 'che-tao-tuy-chinh', NULL, 'product', 1, 1, 0, 'vi', NULL, NULL, 1737708278, 1),
(293, 'Dịch vụ máy cán', 'dich-vu-may-can', NULL, 'product', 1, 1, 0, 'vi', NULL, NULL, 1737708286, 1),
(294, 'Xử lý nhiệt', 'xu-ly-nhiet', NULL, 'product', 1, 1, 1, 'vi', NULL, NULL, 1737708294, 1),
(295, 'Lớp phủ &amp; Hoàn thiện', 'lop-phu-amp-hoan-thien', NULL, 'product', 1, 1, 29, 'vi', NULL, NULL, 1737708301, 1),
(296, 'Sản xuất kết cấu thép', 'san-xuat-ket-cau-thep', NULL, 'product', 1, 1, 1, 'vi', NULL, NULL, 1737708308, 1),
(297, 'Xây dựng nhà máy công nghiệp', 'xay-dung-nha-may-cong-nghiep', NULL, 'product', 1, 1, 0, 'vi', NULL, NULL, 1737708315, 1),
(298, 'Cầu & Cơ sở hạ tầng', 'cau-co-so-ha-tang', NULL, 'product', 1, 1, 0, 'vi', NULL, NULL, 1737708321, 1),
(299, 'Cơ sở chế biến dầu khí', 'co-so-che-bien-dau-khi', NULL, 'product', 1, 1, 0, 'vi', NULL, NULL, 1737708327, 1),
(300, 'Cơ sở sản xuất ô tô', 'co-so-san-xuat-o-to', NULL, 'product', 1, 1, 0, 'vi', NULL, NULL, 1737708334, 1),
(301, 'Cơ cấu ngành năng lượng', 'co-cau-nganh-nang-luong', NULL, 'product', 1, 1, 5, 'vi', NULL, NULL, 1737708339, 1),
(302, 'Giải Pháp Tối Ưu Cho Công Nghiệp Hiện Đại', 'giai-phap-toi-uu-cho-cong-nghiep-hien-dai', NULL, 'news', 1, 1, 0, 'vi', NULL, 1737652575, 1737652575, 1),
(303, 'Ứng Dụng Cơ Khí Luyện Kim Trong Cuộc Sống Hiện Đại', 'ung-dung-co-khi-luyen-kim-trong-cuoc-song-hien-dai', NULL, 'news', 1, 1, 0, 'vi', NULL, 1737652657, 1737652657, 1),
(304, 'Công Nghệ Luyện Kim – Động Lực Thúc Đẩy Ngành Công Nghiệp Hiện Đại', 'cong-nghe-luyen-kim-dong-luc-thuc-day-nganh-cong-nghiep-hien-dai', NULL, 'news', 1, 1, 0, 'vi', NULL, 1737652701, 1737652701, 1),
(305, 'Nền Tảng Cho Sản Xuất Công Nghiệp Tương Lai', 'nen-tang-cho-san-xuat-cong-nghiep-tuong-lai', NULL, 'news', 1, 1, 0, 'vi', NULL, 1737652764, 1737652764, 1),
(306, 'Giải Pháp Tối Ưu Cho Ngành Công Nghiệp Nặng', 'giai-phap-toi-uu-cho-nganh-cong-nghiep-nang', NULL, 'news', 1, 1, 2, 'vi', NULL, 1737652839, 1737652839, 1),
(307, 'Bước Tiến Mới Trong Ngành Sản Xuất Vật Liệu', 'buoc-tien-moi-trong-nganh-san-xuat-vat-lieu', NULL, 'news', 1, 1, 0, 'vi', NULL, 1737652891, 1737652891, 1),
(308, 'Công nghệ Luyện kim Cơ khí Tiên tiến', 'cong-nghe-luyen-kim-co-khi-tien-tien', NULL, 'news', 1, 1, 0, 'vi', NULL, 1737710312, 1737710312, 1),
(309, 'Cầu Kim Loại Chịu Lực Cao', 'cau-kim-loai-chiu-luc-cao', NULL, 'product', 1, 1, 0, 'vi', NULL, NULL, NULL, 1),
(310, 'Nhà Máy Xử Lý Nước Thải Bằng Công Nghệ Luyện Kim', 'nha-may-xu-ly-nuoc-thai-bang-cong-nghe-luyen-kim', NULL, 'product', 1, 1, 0, 'vi', NULL, NULL, NULL, 1),
(311, 'Thiết Kế và Tư Vấn', 'thiet-ke-va-tu-van', NULL, 'product', 1, 1, 0, 'vi', NULL, NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `bill_id` int(11) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `anhchi` varchar(64) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `node_id` int(11) DEFAULT NULL,
  `quanity` int(11) DEFAULT NULL,
  `extra` varchar(255) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `sum_price` int(11) DEFAULT 0,
  `content` text DEFAULT NULL,
  `city_id` int(11) DEFAULT NULL,
  `dv_price` varchar(64) DEFAULT NULL,
  `created` date DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 0,
  `code` varchar(255) DEFAULT NULL,
  `size` varchar(255) DEFAULT NULL,
  `referer_source` varchar(255) DEFAULT NULL,
  `thoigian` varchar(64) DEFAULT NULL,
  `fullname_nhan` varchar(255) DEFAULT NULL,
  `phone_nhan` varchar(255) DEFAULT NULL,
  `thanhtoan` int(11) DEFAULT 0,
  `address_nhan` varchar(255) DEFAULT NULL,
  `codegg` int(11) DEFAULT NULL,
  `comment` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_bills`
--

CREATE TABLE `order_bills` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `cart_sum` int(11) DEFAULT NULL,
  `coupon_code` varchar(128) DEFAULT NULL,
  `coupon_discount` int(11) DEFAULT NULL,
  `paid_cart` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT 0 COMMENT '0: mới tiếp nhận, 2: đang xử lý, 3: chuyển qua kho đóng gói, 4: đang giao hàng, 1: hoàn tất',
  `created` int(11) DEFAULT NULL,
  `points` int(11) DEFAULT 0,
  `bonus_points` int(11) DEFAULT 0,
  `content` text DEFAULT NULL,
  `thanh_toan` varchar(156) DEFAULT NULL,
  `nguoi_nhan` varchar(255) DEFAULT NULL,
  `dienthoai_nhan` varchar(64) DEFAULT NULL,
  `email_nhan` varchar(64) DEFAULT NULL,
  `diachi_nhan` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `partners`
--

CREATE TABLE `partners` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `link` varchar(255) DEFAULT '#',
  `phone` varchar(255) DEFAULT NULL,
  `pos` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pictures`
--

CREATE TABLE `pictures` (
  `id` int(11) NOT NULL,
  `node_id` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `content_en` text DEFAULT NULL,
  `seo_title` varchar(255) DEFAULT NULL,
  `seo_keyword` varchar(120) DEFAULT NULL,
  `seo_description` text DEFAULT NULL,
  `focus_keyword` varchar(64) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 1,
  `featured` int(11) DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prices`
--

CREATE TABLE `prices` (
  `id` int(11) NOT NULL,
  `title` varchar(64) DEFAULT NULL,
  `title_en` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `content_en` text DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `featured` int(11) DEFAULT 0,
  `pos` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `code` varchar(128) DEFAULT NULL,
  `node_id` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `image2` varchar(255) DEFAULT NULL,
  `images` longtext DEFAULT NULL,
  `content` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` int(11) DEFAULT 1 COMMENT '0: hết hàng, 1: còn hàng',
  `newest` int(11) DEFAULT 0,
  `featured` int(11) DEFAULT 0,
  `best_sales` int(11) DEFAULT 0,
  `seo_title` varchar(255) DEFAULT NULL,
  `seo_description` varchar(255) DEFAULT NULL,
  `seo_keyword` varchar(255) DEFAULT NULL,
  `price` int(11) DEFAULT 0,
  `price_off` int(11) DEFAULT 0,
  `buys` int(11) DEFAULT 0,
  `purchases` int(11) DEFAULT 0,
  `sell_off` varchar(128) DEFAULT NULL,
  `gender` varchar(128) DEFAULT NULL,
  `extra` text DEFAULT NULL,
  `baohanh` text DEFAULT NULL COMMENT 'tháng',
  `type` varchar(3) DEFAULT NULL,
  `hang_id` int(11) DEFAULT NULL,
  `nhasx` varchar(255) DEFAULT NULL,
  `agency_id` int(11) DEFAULT NULL,
  `khuyenmai` text DEFAULT NULL,
  `flashsale_id` int(11) DEFAULT NULL,
  `sizes` varchar(255) DEFAULT NULL,
  `colors` text DEFAULT NULL,
  `star_1` int(11) DEFAULT 0,
  `star_2` int(11) DEFAULT 0,
  `star_3` int(11) DEFAULT 0,
  `star_4` int(11) DEFAULT 0,
  `star_5` int(11) DEFAULT 0,
  `star_avg` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `code`, `node_id`, `image`, `image2`, `images`, `content`, `description`, `status`, `newest`, `featured`, `best_sales`, `seo_title`, `seo_description`, `seo_keyword`, `price`, `price_off`, `buys`, `purchases`, `sell_off`, `gender`, `extra`, `baohanh`, `type`, `hang_id`, `nhasx`, `agency_id`, `khuyenmai`, `flashsale_id`, `sizes`, `colors`, `star_1`, `star_2`, `star_3`, `star_4`, `star_5`, `star_avg`) VALUES
(76, 'Sản xuất nhiều loại sản phẩm thép', 291, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/service-1.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/service-1.jpg', '<h2><strong>Giới thiệu:</strong></h2>\n\n<p>Tấm cán nóng là một trong những sản phẩm chủ lực của chúng tôi, được sản xuất thông qua quy trình cán nóng ở nhiệt độ cao. Nguyên liệu chính là thép chất lượng cao, được đốt nóng đến nhiệt độ trên 1000°C trước khi được cán thành tấm. Quá trình này giúp cấu trúc hạt của thép trở nên mịn hơn, tăng cường độ dẻo dai và khả năng chịu lực.</p>\n\n<h4><strong>Đặc điểm nổi bật:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Độ bền cơ học cao:</strong> Tấm cán nóng có khả năng chịu lực tốt, phù hợp cho các công trình đòi hỏi sự chắc chắn như cầu đường, nhà xưởng và kết cấu thép.</p>\n	</li>\n	<li>\n	<p><strong>Độ dẻo dai:</strong> Nhờ quá trình cán nóng, sản phẩm có độ dẻo cao, dễ dàng gia công và uốn cong theo nhu cầu sử dụng.</p>\n	</li>\n	<li>\n	<p><strong>Kích thước đa dạng:</strong> Chúng tôi cung cấp các kích thước và độ dày khác nhau để đáp ứng mọi yêu cầu của khách hàng.</p>\n	</li>\n</ul>\n\n<h4><strong>Ứng dụng:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Xây dựng:</strong> Sử dụng trong việc làm khung kết cấu, sàn nhà, tường chắn và các bộ phận chịu lực khác.</p>\n	</li>\n	<li>\n	<p><strong>Công nghiệp chế tạo:</strong> Dùng trong sản xuất máy móc, thiết bị và các bộ phận cơ khí.</p>\n	</li>\n	<li>\n	<p><strong>Đóng tàu:</strong> Tấm cán nóng được sử dụng rộng rãi trong ngành công nghiệp đóng tàu nhờ khả năng chống ăn mòn và chịu lực tốt.</p>\n	</li>\n</ul>\n', '<p> Tấm cán nóng được sản xuất từ nguyên liệu thép chất lượng cao, được cán ở nhiệt độ cao để tạo độ bền và độ dẻo dai. Sản phẩm này thường được sử dụng trong ngành xây dựng và sản xuất công nghiệp.</p>\n', 1, 1, 0, 0, '', '', '', 0, 0, 0, 0, NULL, NULL, '[{\"ten\":\"Kh\\u00e1ch h\\u00e0ng\",\"giatri\":\"Bersama Sejahtera Ltd\"},{\"ten\":\"D\\u1ecbch v\\u1ee5\",\"giatri\":\"S\\u1ea3n xu\\u1ea5t k\\u1ebft c\\u1ea5u th\\u00e9p\"},{\"ten\":\"Ng\\u00e0y\",\"giatri\":\"Ng\\u00e0y 14 th\\u00e1ng 11 n\\u0103m 2022\"},{\"ten\":\"V\\u1ecb tr\\u00ed\",\"giatri\":\"Taoyuan, \\u0110\\u00e0i Loan\"}]', NULL, NULL, 19, NULL, NULL, NULL, NULL, ',,', ',,', 0, 0, 0, 0, 0, 0),
(77, 'Cung cấp dịch vụ chế tạo tùy chỉnh để tạo ra các thành phần thép', 292, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/service-2.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/service-2.jpg', '<h2><strong>Giới thiệu:</strong></h2>\n\n<p>Ống thép là sản phẩm quan trọng trong nhiều ngành công nghiệp, được sản xuất bằng phương pháp hàn hoặc đúc liền mạch. Chúng tôi cung cấp ống thép với chất lượng cao, đáp ứng các tiêu chuẩn quốc tế nghiêm ngặt.</p>\n\n<h4><strong>Đặc điểm nổi bật:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Khả năng chịu áp lực:</strong> Ống thép có thể chịu được áp lực cao, phù hợp cho việc dẫn dầu, dẫn khí và nước.</p>\n	</li>\n	<li>\n	<p><strong>Chống ăn mòn:</strong> Sản phẩm được mạ kẽm hoặc sơn bảo vệ, tăng khả năng chống lại môi trường ăn mòn.</p>\n	</li>\n	<li>\n	<p><strong>Đa dạng về kích thước:</strong> Có sẵn từ đường kính nhỏ đến lớn, đáp ứng mọi nhu cầu sử dụng.</p>\n	</li>\n</ul>\n\n<h4><strong>Ứng dụng:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Công nghiệp dầu khí:</strong> Sử dụng trong hệ thống dẫn dầu và khí tự nhiên.</p>\n	</li>\n	<li>\n	<p><strong>Xây dựng:</strong> Dùng làm giàn giáo, khung kết cấu và hệ thống thoát nước.</p>\n	</li>\n	<li>\n	<p><strong>Giao thông vận tải:</strong> Ống thép được sử dụng trong việc sản xuất khung xe và các bộ phận khác.</p>\n	</li>\n</ul>\n', '<p>Ống thép có độ bền cao và khả năng chống ăn mòn tốt, phù hợp cho các ứng dụng trong ngành công nghiệp dầu khí, xây dựng và hệ thống dẫn nước. Sản phẩm được sản xuất với đa dạng kích thước và độ dày.</p>\n', 1, 1, 0, 0, '', '', '', 0, 0, 0, 0, NULL, NULL, '[{\"ten\":\"Kh\\u00e1ch h\\u00e0ng\",\"giatri\":\"Bersama Sejahtera Ltd\"},{\"ten\":\"D\\u1ecbch v\\u1ee5\",\"giatri\":\"S\\u1ea3n xu\\u1ea5t k\\u1ebft c\\u1ea5u th\\u00e9p\"},{\"ten\":\"Ng\\u00e0y\",\"giatri\":\"Ng\\u00e0y 14 th\\u00e1ng 11 n\\u0103m 2022\"},{\"ten\":\"V\\u1ecb tr\\u00ed\",\"giatri\":\"Taoyuan, \\u0110\\u00e0i Loan\"}]', NULL, NULL, 19, NULL, NULL, NULL, NULL, ',,', ',,', 0, 0, 0, 0, 0, 0),
(78, 'Vận hành máy cán để định hình và tạo hình thép', 293, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/service-3.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/service-3.jpg', '<h2><strong>Giới thiệu:</strong></h2>\n\n<p>Tấm cán nóng là một trong những sản phẩm chủ lực của chúng tôi, được sản xuất thông qua quy trình cán nóng ở nhiệt độ cao. Nguyên liệu chính là thép chất lượng cao, được đốt nóng đến nhiệt độ trên 1000°C trước khi được cán thành tấm. Quá trình này giúp cấu trúc hạt của thép trở nên mịn hơn, tăng cường độ dẻo dai và khả năng chịu lực.</p>\n\n<h4><strong>Đặc điểm nổi bật:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Độ bền cơ học cao:</strong> Tấm cán nóng có khả năng chịu lực tốt, phù hợp cho các công trình đòi hỏi sự chắc chắn như cầu đường, nhà xưởng và kết cấu thép.</p>\n	</li>\n	<li>\n	<p><strong>Độ dẻo dai:</strong> Nhờ quá trình cán nóng, sản phẩm có độ dẻo cao, dễ dàng gia công và uốn cong theo nhu cầu sử dụng.</p>\n	</li>\n	<li>\n	<p><strong>Kích thước đa dạng:</strong> Chúng tôi cung cấp các kích thước và độ dày khác nhau để đáp ứng mọi yêu cầu của khách hàng.</p>\n	</li>\n</ul>\n\n<h4><strong>Ứng dụng:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Xây dựng:</strong> Sử dụng trong việc làm khung kết cấu, sàn nhà, tường chắn và các bộ phận chịu lực khác.</p>\n	</li>\n	<li>\n	<p><strong>Công nghiệp chế tạo:</strong> Dùng trong sản xuất máy móc, thiết bị và các bộ phận cơ khí.</p>\n	</li>\n	<li>\n	<p><strong>Đóng tàu:</strong> Tấm cán nóng được sử dụng rộng rãi trong ngành công nghiệp đóng tàu nhờ khả năng chống ăn mòn và chịu lực tốt.</p>\n	</li>\n</ul>\n', '<p>Sắt góc bằng nhau là loại thép có hình dạng chữ L, được sử dụng phổ biến trong các kết cấu xây dựng, cơ khí và gia công kim loại. Sản phẩm có độ cứng và khả năng chịu lực cao.</p>\n', 1, 1, 0, 0, '', '', '', 0, 0, 0, 0, NULL, NULL, '[{\"ten\":\"Kh\\u00e1ch h\\u00e0ng\",\"giatri\":\"Bersama Sejahtera Ltd\"},{\"ten\":\"D\\u1ecbch v\\u1ee5\",\"giatri\":\"S\\u1ea3n xu\\u1ea5t k\\u1ebft c\\u1ea5u th\\u00e9p\"},{\"ten\":\"Ng\\u00e0y\",\"giatri\":\"Ng\\u00e0y 14 th\\u00e1ng 11 n\\u0103m 2022\"},{\"ten\":\"V\\u1ecb tr\\u00ed\",\"giatri\":\"Taoyuan, \\u0110\\u00e0i Loan\"}]', NULL, NULL, 19, NULL, NULL, NULL, NULL, ',,', ',,', 0, 0, 0, 0, 0, 0),
(79, 'Cung cấp các quy trình xử lý nhiệt để tăng cường cơ khí', 294, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/service-4.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/service-4.jpg', '<h2><strong>Giới thiệu:</strong></h2>\n\n<p>Ống thép là sản phẩm quan trọng trong nhiều ngành công nghiệp, được sản xuất bằng phương pháp hàn hoặc đúc liền mạch. Chúng tôi cung cấp ống thép với chất lượng cao, đáp ứng các tiêu chuẩn quốc tế nghiêm ngặt.</p>\n\n<h4><strong>Đặc điểm nổi bật:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Khả năng chịu áp lực:</strong> Ống thép có thể chịu được áp lực cao, phù hợp cho việc dẫn dầu, dẫn khí và nước.</p>\n	</li>\n	<li>\n	<p><strong>Chống ăn mòn:</strong> Sản phẩm được mạ kẽm hoặc sơn bảo vệ, tăng khả năng chống lại môi trường ăn mòn.</p>\n	</li>\n	<li>\n	<p><strong>Đa dạng về kích thước:</strong> Có sẵn từ đường kính nhỏ đến lớn, đáp ứng mọi nhu cầu sử dụng.</p>\n	</li>\n</ul>\n\n<h4><strong>Ứng dụng:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Công nghiệp dầu khí:</strong> Sử dụng trong hệ thống dẫn dầu và khí tự nhiên.</p>\n	</li>\n	<li>\n	<p><strong>Xây dựng:</strong> Dùng làm giàn giáo, khung kết cấu và hệ thống thoát nước.</p>\n	</li>\n	<li>\n	<p><strong>Giao thông vận tải:</strong> Ống thép được sử dụng trong việc sản xuất khung xe và các bộ phận khác.</p>\n	</li>\n</ul>\n', '<p>Tấm ca rô được thiết kế với bề mặt chống trượt, thường được sử dụng trong các công trình xây dựng và trang trí nội thất. Sản phẩm này có độ bền cao và dễ dàng lắp đặt.</p>\n', 1, 1, 1, 0, '', '', '', 0, 0, 0, 0, NULL, NULL, '[{\"ten\":\"Kh\\u00e1ch h\\u00e0ng\",\"giatri\":\"Bersama Sejahtera Ltd\"},{\"ten\":\"D\\u1ecbch v\\u1ee5\",\"giatri\":\"S\\u1ea3n xu\\u1ea5t k\\u1ebft c\\u1ea5u th\\u00e9p\"},{\"ten\":\"Ng\\u00e0y\",\"giatri\":\"Ng\\u00e0y 14 th\\u00e1ng 11 n\\u0103m 2022\"},{\"ten\":\"V\\u1ecb tr\\u00ed\",\"giatri\":\"Taoyuan, \\u0110\\u00e0i Loan\"}]', NULL, NULL, 19, NULL, NULL, NULL, NULL, ',,', ',,', 0, 0, 0, 0, 0, 0),
(80, 'Áp dụng lớp phủ bảo vệ, chẳng hạn như mạ hoặc sơn', 295, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/service-5.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/service-5.jpg', '<h2><strong>Giới thiệu:</strong></h2>\n\n<p>Tấm cán nóng là một trong những sản phẩm chủ lực của chúng tôi, được sản xuất thông qua quy trình cán nóng ở nhiệt độ cao. Nguyên liệu chính là thép chất lượng cao, được đốt nóng đến nhiệt độ trên 1000°C trước khi được cán thành tấm. Quá trình này giúp cấu trúc hạt của thép trở nên mịn hơn, tăng cường độ dẻo dai và khả năng chịu lực.</p>\n\n<h4><strong>Đặc điểm nổi bật:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Độ bền cơ học cao:</strong> Tấm cán nóng có khả năng chịu lực tốt, phù hợp cho các công trình đòi hỏi sự chắc chắn như cầu đường, nhà xưởng và kết cấu thép.</p>\n	</li>\n	<li>\n	<p><strong>Độ dẻo dai:</strong> Nhờ quá trình cán nóng, sản phẩm có độ dẻo cao, dễ dàng gia công và uốn cong theo nhu cầu sử dụng.</p>\n	</li>\n	<li>\n	<p><strong>Kích thước đa dạng:</strong> Chúng tôi cung cấp các kích thước và độ dày khác nhau để đáp ứng mọi yêu cầu của khách hàng.</p>\n	</li>\n</ul>\n\n<h4><strong>Ứng dụng:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Xây dựng:</strong> Sử dụng trong việc làm khung kết cấu, sàn nhà, tường chắn và các bộ phận chịu lực khác.</p>\n	</li>\n	<li>\n	<p><strong>Công nghiệp chế tạo:</strong> Dùng trong sản xuất máy móc, thiết bị và các bộ phận cơ khí.</p>\n	</li>\n	<li>\n	<p><strong>Đóng tàu:</strong> Tấm cán nóng được sử dụng rộng rãi trong ngành công nghiệp đóng tàu nhờ khả năng chống ăn mòn và chịu lực tốt.</p>\n	</li>\n</ul>\n', '<p>Sản phẩm đường sắt bao gồm các loại ray, phụ kiện và hệ thống kết cấu dùng trong ngành giao thông vận tải. Được sản xuất với tiêu chuẩn chất lượng cao, đảm bảo an toàn và hiệu quả cho hệ thống đường sắt.</p>\n', 1, 1, 1, 0, '', '', '', 0, 0, 0, 0, NULL, NULL, '[{\"ten\":\"Kh\\u00e1ch h\\u00e0ng\",\"giatri\":\"Bersama Sejahtera Ltd\"},{\"ten\":\"D\\u1ecbch v\\u1ee5\",\"giatri\":\"S\\u1ea3n xu\\u1ea5t k\\u1ebft c\\u1ea5u th\\u00e9p\"},{\"ten\":\"Ng\\u00e0y\",\"giatri\":\"Ng\\u00e0y 14 th\\u00e1ng 11 n\\u0103m 2022\"},{\"ten\":\"V\\u1ecb tr\\u00ed\",\"giatri\":\"Taoyuan, \\u0110\\u00e0i Loan\"}]', NULL, NULL, 19, NULL, NULL, NULL, NULL, ',,', ',,', 0, 0, 0, 0, 0, 0),
(81, 'Thiết kế &amp;amp;amp;amp; sản xuất Kết cấu thép', 296, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/service-6.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/service-6.jpg', '<h2><strong>Giới thiệu:</strong></h2>\n\n<p>Ống thép là sản phẩm quan trọng trong nhiều ngành công nghiệp, được sản xuất bằng phương pháp hàn hoặc đúc liền mạch. Chúng tôi cung cấp ống thép với chất lượng cao, đáp ứng các tiêu chuẩn quốc tế nghiêm ngặt.</p>\n\n<h4><strong>Đặc điểm nổi bật:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Khả năng chịu áp lực:</strong> Ống thép có thể chịu được áp lực cao, phù hợp cho việc dẫn dầu, dẫn khí và nước.</p>\n	</li>\n	<li>\n	<p><strong>Chống ăn mòn:</strong> Sản phẩm được mạ kẽm hoặc sơn bảo vệ, tăng khả năng chống lại môi trường ăn mòn.</p>\n	</li>\n	<li>\n	<p><strong>Đa dạng về kích thước:</strong> Có sẵn từ đường kính nhỏ đến lớn, đáp ứng mọi nhu cầu sử dụng.</p>\n	</li>\n</ul>\n\n<h4><strong>Ứng dụng:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Công nghiệp dầu khí:</strong> Sử dụng trong hệ thống dẫn dầu và khí tự nhiên.</p>\n	</li>\n	<li>\n	<p><strong>Xây dựng:</strong> Dùng làm giàn giáo, khung kết cấu và hệ thống thoát nước.</p>\n	</li>\n	<li>\n	<p><strong>Giao thông vận tải:</strong> Ống thép được sử dụng trong việc sản xuất khung xe và các bộ phận khác.</p>\n	</li>\n</ul>\n', '<p>Tấm thép mạ kẽm được phủ một lớp kẽm để tăng khả năng chống ăn mòn và kéo dài tuổi thọ. Sản phẩm này thường được sử dụng trong các công trình xây dựng, đặc biệt là trong môi trường ẩm ướt hoặc có điều kiện khắc nghiệt.</p>\n', 1, 1, 1, 0, '', '', '', 0, 0, 0, 0, NULL, NULL, '[{\"ten\":\"Kh\\u00e1ch h\\u00e0ng\",\"giatri\":\"Bersama Sejahtera Ltd\"},{\"ten\":\"D\\u1ecbch v\\u1ee5\",\"giatri\":\"S\\u1ea3n xu\\u1ea5t k\\u1ebft c\\u1ea5u th\\u00e9p\"},{\"ten\":\"Ng\\u00e0y\",\"giatri\":\"Ng\\u00e0y 14 th\\u00e1ng 11 n\\u0103m 2022\"},{\"ten\":\"V\\u1ecb tr\\u00ed\",\"giatri\":\"Taoyuan, \\u0110\\u00e0i Loan\"}]', NULL, NULL, 19, NULL, NULL, NULL, NULL, ',,', ',,', 0, 0, 0, 0, 0, 0),
(82, 'Jakarta, tháng 3 năm 2022', 297, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/project-1.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/project-1.jpg', '<h2><strong>Giới thiệu:</strong></h2>\n\n<p>Tấm cán nóng là một trong những sản phẩm chủ lực của chúng tôi, được sản xuất thông qua quy trình cán nóng ở nhiệt độ cao. Nguyên liệu chính là thép chất lượng cao, được đốt nóng đến nhiệt độ trên 1000°C trước khi được cán thành tấm. Quá trình này giúp cấu trúc hạt của thép trở nên mịn hơn, tăng cường độ dẻo dai và khả năng chịu lực.</p>\n\n<h4><strong>Đặc điểm nổi bật:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Độ bền cơ học cao:</strong> Tấm cán nóng có khả năng chịu lực tốt, phù hợp cho các công trình đòi hỏi sự chắc chắn như cầu đường, nhà xưởng và kết cấu thép.</p>\n	</li>\n	<li>\n	<p><strong>Độ dẻo dai:</strong> Nhờ quá trình cán nóng, sản phẩm có độ dẻo cao, dễ dàng gia công và uốn cong theo nhu cầu sử dụng.</p>\n	</li>\n	<li>\n	<p><strong>Kích thước đa dạng:</strong> Chúng tôi cung cấp các kích thước và độ dày khác nhau để đáp ứng mọi yêu cầu của khách hàng.</p>\n	</li>\n</ul>\n\n<h4><strong>Ứng dụng:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Xây dựng:</strong> Sử dụng trong việc làm khung kết cấu, sàn nhà, tường chắn và các bộ phận chịu lực khác.</p>\n	</li>\n	<li>\n	<p><strong>Công nghiệp chế tạo:</strong> Dùng trong sản xuất máy móc, thiết bị và các bộ phận cơ khí.</p>\n	</li>\n	<li>\n	<p><strong>Đóng tàu:</strong> Tấm cán nóng được sử dụng rộng rãi trong ngành công nghiệp đóng tàu nhờ khả năng chống ăn mòn và chịu lực tốt.</p>\n	</li>\n</ul>\n', '<p>Thép hình U có thiết kế chịu lực tốt, được ứng dụng rộng rãi trong xây dựng kết cấu, cầu đường và các công trình công nghiệp. Với độ bền cao và khả năng chống uốn, sản phẩm này đảm bảo sự an toàn và ổn định cho mọi công trình.</p>\n', 1, 0, 0, 0, '', '', '', 0, 0, 0, 0, NULL, NULL, '[{\"ten\":\"Kh\\u00e1ch h\\u00e0ng\",\"giatri\":\"Bersama Sejahtera Ltd\"},{\"ten\":\"D\\u1ecbch v\\u1ee5\",\"giatri\":\"S\\u1ea3n xu\\u1ea5t k\\u1ebft c\\u1ea5u th\\u00e9p\"},{\"ten\":\"Ng\\u00e0y\",\"giatri\":\"Ng\\u00e0y 14 th\\u00e1ng 11 n\\u0103m 2022\"},{\"ten\":\"V\\u1ecb tr\\u00ed\",\"giatri\":\"Taoyuan, \\u0110\\u00e0i Loan\"}]', NULL, NULL, 19, NULL, NULL, NULL, NULL, ',,', ',,', 0, 0, 0, 0, 0, 0),
(83, 'Đài Loan, tháng 11 năm 2022', 298, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/project-2.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/project-2.jpg', '<h2><strong>Giới thiệu:</strong></h2>\n\n<p>Ống thép là sản phẩm quan trọng trong nhiều ngành công nghiệp, được sản xuất bằng phương pháp hàn hoặc đúc liền mạch. Chúng tôi cung cấp ống thép với chất lượng cao, đáp ứng các tiêu chuẩn quốc tế nghiêm ngặt.</p>\n\n<h4><strong>Đặc điểm nổi bật:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Khả năng chịu áp lực:</strong> Ống thép có thể chịu được áp lực cao, phù hợp cho việc dẫn dầu, dẫn khí và nước.</p>\n	</li>\n	<li>\n	<p><strong>Chống ăn mòn:</strong> Sản phẩm được mạ kẽm hoặc sơn bảo vệ, tăng khả năng chống lại môi trường ăn mòn.</p>\n	</li>\n	<li>\n	<p><strong>Đa dạng về kích thước:</strong> Có sẵn từ đường kính nhỏ đến lớn, đáp ứng mọi nhu cầu sử dụng.</p>\n	</li>\n</ul>\n\n<h4><strong>Ứng dụng:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Công nghiệp dầu khí:</strong> Sử dụng trong hệ thống dẫn dầu và khí tự nhiên.</p>\n	</li>\n	<li>\n	<p><strong>Xây dựng:</strong> Dùng làm giàn giáo, khung kết cấu và hệ thống thoát nước.</p>\n	</li>\n	<li>\n	<p><strong>Giao thông vận tải:</strong> Ống thép được sử dụng trong việc sản xuất khung xe và các bộ phận khác.</p>\n	</li>\n</ul>\n', '<p>Lưới thép hàn được sản xuất từ các sợi thép chất lượng cao, hàn chắc chắn tại các điểm giao nhau. Sản phẩm này được sử dụng trong xây dựng, gia cố bê tông và các ứng dụng công nghiệp khác.</p>\n', 1, 0, 0, 0, '', '', '', 0, 0, 0, 0, NULL, NULL, '[{\"ten\":\"Kh\\u00e1ch h\\u00e0ng\",\"giatri\":\"Bersama Sejahtera Ltd\"},{\"ten\":\"D\\u1ecbch v\\u1ee5\",\"giatri\":\"S\\u1ea3n xu\\u1ea5t k\\u1ebft c\\u1ea5u th\\u00e9p\"},{\"ten\":\"Ng\\u00e0y\",\"giatri\":\"Ng\\u00e0y 14 th\\u00e1ng 11 n\\u0103m 2022\"},{\"ten\":\"V\\u1ecb tr\\u00ed\",\"giatri\":\"Taoyuan, \\u0110\\u00e0i Loan\"}]', NULL, NULL, 19, NULL, NULL, NULL, NULL, ',,', ',,', 0, 0, 0, 0, 0, 0),
(84, 'Trung Quốc, tháng 7 năm 2022', 299, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/project-3.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/project-3.jpg', '<h2><strong>Giới thiệu:</strong></h2>\n\n<p>Ống thép là sản phẩm quan trọng trong nhiều ngành công nghiệp, được sản xuất bằng phương pháp hàn hoặc đúc liền mạch. Chúng tôi cung cấp ống thép với chất lượng cao, đáp ứng các tiêu chuẩn quốc tế nghiêm ngặt.</p>\n\n<h4><strong>Đặc điểm nổi bật:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Khả năng chịu áp lực:</strong> Ống thép có thể chịu được áp lực cao, phù hợp cho việc dẫn dầu, dẫn khí và nước.</p>\n	</li>\n	<li>\n	<p><strong>Chống ăn mòn:</strong> Sản phẩm được mạ kẽm hoặc sơn bảo vệ, tăng khả năng chống lại môi trường ăn mòn.</p>\n	</li>\n	<li>\n	<p><strong>Đa dạng về kích thước:</strong> Có sẵn từ đường kính nhỏ đến lớn, đáp ứng mọi nhu cầu sử dụng.</p>\n	</li>\n</ul>\n\n<h4><strong>Ứng dụng:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Công nghiệp dầu khí:</strong> Sử dụng trong hệ thống dẫn dầu và khí tự nhiên.</p>\n	</li>\n	<li>\n	<p><strong>Xây dựng:</strong> Dùng làm giàn giáo, khung kết cấu và hệ thống thoát nước.</p>\n	</li>\n	<li>\n	<p><strong>Giao thông vận tải:</strong> Ống thép được sử dụng trong việc sản xuất khung xe và các bộ phận khác.</p>\n	</li>\n</ul>\n', '<p>Thép cuộn là sản phẩm linh hoạt, dễ dàng vận chuyển và sử dụng trong nhiều ngành công nghiệp khác nhau. Sản phẩm này có độ bền cao và có thể được gia công thành nhiều dạng sản phẩm khác nhau theo yêu cầu.</p>\n', 1, 0, 1, 0, '', '', '', 0, 0, 0, 0, NULL, NULL, '[{\"ten\":\"Kh\\u00e1ch h\\u00e0ng\",\"giatri\":\"Bersama Sejahtera Ltd\"},{\"ten\":\"D\\u1ecbch v\\u1ee5\",\"giatri\":\"S\\u1ea3n xu\\u1ea5t k\\u1ebft c\\u1ea5u th\\u00e9p\"},{\"ten\":\"Ng\\u00e0y\",\"giatri\":\"Ng\\u00e0y 14 th\\u00e1ng 11 n\\u0103m 2022\"},{\"ten\":\"V\\u1ecb tr\\u00ed\",\"giatri\":\"Taoyuan, \\u0110\\u00e0i Loan\"}]', NULL, NULL, 19, NULL, NULL, NULL, NULL, ',,', ',,', 0, 0, 0, 0, 0, 0),
(85, 'Nhật Bản, tháng 10 năm 2022', 300, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/project-4.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/project-4.jpg', '<h2><strong>Giới thiệu:</strong></h2>\n\n<p>Tấm cán nóng là một trong những sản phẩm chủ lực của chúng tôi, được sản xuất thông qua quy trình cán nóng ở nhiệt độ cao. Nguyên liệu chính là thép chất lượng cao, được đốt nóng đến nhiệt độ trên 1000°C trước khi được cán thành tấm. Quá trình này giúp cấu trúc hạt của thép trở nên mịn hơn, tăng cường độ dẻo dai và khả năng chịu lực.</p>\n\n<h4><strong>Đặc điểm nổi bật:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Độ bền cơ học cao:</strong> Tấm cán nóng có khả năng chịu lực tốt, phù hợp cho các công trình đòi hỏi sự chắc chắn như cầu đường, nhà xưởng và kết cấu thép.</p>\n	</li>\n	<li>\n	<p><strong>Độ dẻo dai:</strong> Nhờ quá trình cán nóng, sản phẩm có độ dẻo cao, dễ dàng gia công và uốn cong theo nhu cầu sử dụng.</p>\n	</li>\n	<li>\n	<p><strong>Kích thước đa dạng:</strong> Chúng tôi cung cấp các kích thước và độ dày khác nhau để đáp ứng mọi yêu cầu của khách hàng.</p>\n	</li>\n</ul>\n\n<h4><strong>Ứng dụng:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Xây dựng:</strong> Sử dụng trong việc làm khung kết cấu, sàn nhà, tường chắn và các bộ phận chịu lực khác.</p>\n	</li>\n	<li>\n	<p><strong>Công nghiệp chế tạo:</strong> Dùng trong sản xuất máy móc, thiết bị và các bộ phận cơ khí.</p>\n	</li>\n	<li>\n	<p><strong>Đóng tàu:</strong> Tấm cán nóng được sử dụng rộng rãi trong ngành công nghiệp đóng tàu nhờ khả năng chống ăn mòn và chịu lực tốt.</p>\n	</li>\n</ul>\n', '<p>Tấm thép không gỉ có khả năng chống ăn mòn và chịu nhiệt tốt, phù hợp cho các ứng dụng trong ngành công nghiệp thực phẩm, y tế và hóa chất. Sản phẩm này đảm bảo độ bền cao và thẩm mỹ đẹp.</p>\n', 1, 0, 1, 0, '', '', '', 0, 0, 0, 0, NULL, NULL, '[{\"ten\":\"Kh\\u00e1ch h\\u00e0ng\",\"giatri\":\"Bersama Sejahtera Ltd\"},{\"ten\":\"D\\u1ecbch v\\u1ee5\",\"giatri\":\"S\\u1ea3n xu\\u1ea5t k\\u1ebft c\\u1ea5u th\\u00e9p\"},{\"ten\":\"Ng\\u00e0y\",\"giatri\":\"Ng\\u00e0y 14 th\\u00e1ng 11 n\\u0103m 2022\"},{\"ten\":\"V\\u1ecb tr\\u00ed\",\"giatri\":\"Taoyuan, \\u0110\\u00e0i Loan\"}]', NULL, NULL, 19, NULL, NULL, NULL, NULL, ',,', ',,', 0, 0, 0, 0, 0, 0),
(86, 'Thái Lan, tháng 3 năm 2022', 301, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/project-5.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/project-5.jpg', '<h2><strong>Giới thiệu:</strong></h2>\n\n<p>Ống thép là sản phẩm quan trọng trong nhiều ngành công nghiệp, được sản xuất bằng phương pháp hàn hoặc đúc liền mạch. Chúng tôi cung cấp ống thép với chất lượng cao, đáp ứng các tiêu chuẩn quốc tế nghiêm ngặt.</p>\n\n<h4><strong>Đặc điểm nổi bật:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Khả năng chịu áp lực:</strong> Ống thép có thể chịu được áp lực cao, phù hợp cho việc dẫn dầu, dẫn khí và nước.</p>\n	</li>\n	<li>\n	<p><strong>Chống ăn mòn:</strong> Sản phẩm được mạ kẽm hoặc sơn bảo vệ, tăng khả năng chống lại môi trường ăn mòn.</p>\n	</li>\n	<li>\n	<p><strong>Đa dạng về kích thước:</strong> Có sẵn từ đường kính nhỏ đến lớn, đáp ứng mọi nhu cầu sử dụng.</p>\n	</li>\n</ul>\n\n<h4><strong>Ứng dụng:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Công nghiệp dầu khí:</strong> Sử dụng trong hệ thống dẫn dầu và khí tự nhiên.</p>\n	</li>\n	<li>\n	<p><strong>Xây dựng:</strong> Dùng làm giàn giáo, khung kết cấu và hệ thống thoát nước.</p>\n	</li>\n	<li>\n	<p><strong>Giao thông vận tải:</strong> Ống thép được sử dụng trong việc sản xuất khung xe và các bộ phận khác.</p>\n	</li>\n</ul>\n', '<p>Thép lá được cắt từ cuộn thép lớn, có độ dày và kích thước đa dạng, phù hợp cho nhiều ứng dụng trong các ngành công nghiệp khác nhau. Sản phẩm này có tính linh hoạt cao và dễ dàng gia công theo yêu cầu.</p>\n', 1, 0, 1, 0, '', '', '', 0, 0, 0, 0, NULL, NULL, '[{\"ten\":\"Kh\\u00e1ch h\\u00e0ng\",\"giatri\":\"Bersama Sejahtera Ltd\"},{\"ten\":\"D\\u1ecbch v\\u1ee5\",\"giatri\":\"S\\u1ea3n xu\\u1ea5t k\\u1ebft c\\u1ea5u th\\u00e9p\"},{\"ten\":\"Ng\\u00e0y\",\"giatri\":\"Ng\\u00e0y 14 th\\u00e1ng 11 n\\u0103m 2022\"},{\"ten\":\"V\\u1ecb tr\\u00ed\",\"giatri\":\"Taoyuan, \\u0110\\u00e0i Loan\"}]', NULL, NULL, 19, NULL, NULL, NULL, NULL, ',,', ',,', 0, 0, 0, 0, 0, 0),
(87, 'Trung Quốc, tháng 7 năm 2022', 309, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/service-1-2.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/service-1-2.jpg', '<p>Chúng tôi rất tự hào giới thiệu dự án mới nhất của mình - cầu kim loại chịu lực cao tại thành phố XYZ. Đây là một trong những công trình tiêu biểu, đánh dấu sự tiến bộ trong lĩnh vực cơ khí luyện kim. Với công nghệ hàn tiên tiến, các mối hàn đều đạt chuẩn chất lượng cao, đảm bảo độ bền và an toàn cho công trình. Vật liệu hợp kim chất lượng cao được lựa chọn kỹ lưỡng, giúp cầu chịu được tải trọng lớn, đồng thời chống lại các tác động của môi trường.</p>\n\n<p>Quá trình thi công được thực hiện một cách tỉ mỉ và chính xác, từ khâu thiết kế đến khâu hoàn thiện. Đội ngũ kỹ sư và công nhân của chúng tôi đã làm việc không ngừng nghỉ để đảm bảo tiến độ và chất lượng công trình. Cầu kim loại chịu lực cao không chỉ đáp ứng nhu cầu giao thông vận tải mà còn là biểu tượng của sự phát triển và hiện đại hóa của thành phố XYZ.</p>\n\n<p>Thời gian hoàn thành dự án là tháng 6 năm 2024, và hiện tại cầu đã được đưa vào sử dụng, nhận được nhiều phản hồi tích cực từ người dân và các chuyên gia trong ngành. Chúng tôi tin tưởng rằng dự án này sẽ là minh chứng rõ ràng cho sự cam kết của chúng tôi đối với chất lượng và sự phát triển bền vững trong lĩnh vực cơ khí luyện kim.</p>\n', '<p>Dự án xây dựng cầu kim loại chịu lực cao tại thành phố XYZ, sử dụng công nghệ hàn tiên tiến và vật liệu hợp kim chất lượng cao. Cầu này được thiết kế để chịu tải trọng lớn và có độ bền cao, đáp ứng nhu cầu giao thông vận tải hiện đại.</p>\n', 1, 0, 0, 0, '', '', '', 0, 0, 0, 0, NULL, NULL, '[{\"ten\":\"Kh\\u00e1ch h\\u00e0ng\",\"giatri\":\"Bersama Sejahtera Ltd\"},{\"ten\":\"D\\u1ecbch v\\u1ee5\",\"giatri\":\"S\\u1ea3n xu\\u1ea5t k\\u1ebft c\\u1ea5u th\\u00e9p\"},{\"ten\":\"Ng\\u00e0y\",\"giatri\":\"Ng\\u00e0y 14 th\\u00e1ng 11 n\\u0103m 2022\"},{\"ten\":\"V\\u1ecb tr\\u00ed\",\"giatri\":\"Taoyuan, \\u0110\\u00e0i Loan\"}]', NULL, NULL, 19, NULL, NULL, NULL, NULL, ',,', ',,', 0, 0, 0, 0, 0, 0),
(88, 'Việt Nam, tháng 7 năm 2022', 310, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/service-6.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/service-6.jpg', '<p>Chúng tôi vừa hoàn thành dự án xây dựng nhà máy xử lý nước thải bằng công nghệ luyện kim tại khu công nghiệp DEF. Hệ thống này sử dụng các hợp kim đặc biệt có khả năng chống ăn mòn cao, giúp kéo dài tuổi thọ thiết bị và đảm bảo hiệu quả xử lý nước thải.</p>\n\n<p>Nhà máy được trang bị các thiết bị hiện đại và công nghệ tiên tiến, bao gồm hệ thống lọc, bể phản ứng và thiết bị đo lường tự động. Các kỹ sư và chuyên gia của chúng tôi đã làm việc không ngừng để thiết kế và lắp đặt hệ thống, đảm bảo chất lượng và hiệu suất cao nhất.</p>\n\n<p>Với công suất xử lý lên tới 5000 m³/ngày, nhà máy có thể đáp ứng nhu cầu xử lý nước thải của các doanh nghiệp trong khu vực, góp phần bảo vệ môi trường và phát triển bền vững. Dự án hoàn thành vào tháng 9 năm 2024 và đã được đưa vào vận hành, nhận được nhiều đánh giá tích cực từ khách hàng và các cơ quan quản lý.</p>\n\n<p>Chúng tôi tin rằng dự án này không chỉ mang lại lợi ích kinh tế mà còn là bước tiến quan trọng trong việc bảo vệ môi trường và phát triển bền vững</p>\n', '<p>Dự án xây dựng và lắp đặt hệ thống xử lý nước thải công nghiệp sử dụng các hợp kim đặc biệt để chống ăn mòn và tăng hiệu quả xử lý. Dự án này nhằm đảm bảo chất lượng nước thải đạt tiêu chuẩn môi trường và hỗ trợ phát triển bền vững.</p>\n', 1, 0, 0, 0, '', '', '', 0, 0, 0, 0, NULL, NULL, '[]', NULL, NULL, 19, NULL, NULL, NULL, NULL, ',,', ',,', 0, 0, 0, 0, 0, 0),
(89, 'Gia Công Kim Loại', 311, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/project-3.jpg', '', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/project-3.jpg', '<h2><strong>Giới thiệu:</strong></h2>\n\n<p>Tấm cán nóng là một trong những sản phẩm chủ lực của chúng tôi, được sản xuất thông qua quy trình cán nóng ở nhiệt độ cao. Nguyên liệu chính là thép chất lượng cao, được đốt nóng đến nhiệt độ trên 1000°C trước khi được cán thành tấm. Quá trình này giúp cấu trúc hạt của thép trở nên mịn hơn, tăng cường độ dẻo dai và khả năng chịu lực.</p>\n\n<h4><strong>Đặc điểm nổi bật:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Độ bền cơ học cao:</strong> Tấm cán nóng có khả năng chịu lực tốt, phù hợp cho các công trình đòi hỏi sự chắc chắn như cầu đường, nhà xưởng và kết cấu thép.</p>\n	</li>\n	<li>\n	<p><strong>Độ dẻo dai:</strong> Nhờ quá trình cán nóng, sản phẩm có độ dẻo cao, dễ dàng gia công và uốn cong theo nhu cầu sử dụng.</p>\n	</li>\n	<li>\n	<p><strong>Kích thước đa dạng:</strong> Chúng tôi cung cấp các kích thước và độ dày khác nhau để đáp ứng mọi yêu cầu của khách hàng.</p>\n	</li>\n</ul>\n\n<h4><strong>Ứng dụng:</strong></h4>\n\n<ul>\n	<li>\n	<p><strong>Xây dựng:</strong> Sử dụng trong việc làm khung kết cấu, sàn nhà, tường chắn và các bộ phận chịu lực khác.</p>\n	</li>\n	<li>\n	<p><strong>Công nghiệp chế tạo:</strong> Dùng trong sản xuất máy móc, thiết bị và các bộ phận cơ khí.</p>\n	</li>\n	<li>\n	<p><strong>Đóng tàu:</strong> Tấm cán nóng được sử dụng rộng rãi trong ngành công nghiệp đóng tàu nhờ khả năng chống ăn mòn và chịu lực tốt.</p>\n	</li>\n</ul>\n', '<p>Sản phẩm đường sắt bao gồm các loại ray, phụ kiện và hệ thống kết cấu dùng trong ngành giao thông vận tải. Được sản xuất với tiêu chuẩn chất lượng cao, đảm bảo an toàn và hiệu quả cho hệ thống đường sắt.</p>\n', 1, 0, 0, 0, '', '', '', 0, 0, 0, 0, NULL, NULL, '[{\"ten\":\"Kh\\u00e1ch h\\u00e0ng\",\"giatri\":\"Bersama Sejahtera Ltd\"},{\"ten\":\"D\\u1ecbch v\\u1ee5\",\"giatri\":\"S\\u1ea3n xu\\u1ea5t k\\u1ebft c\\u1ea5u th\\u00e9p\"},{\"ten\":\"Ng\\u00e0y\",\"giatri\":\"Ng\\u00e0y 14 th\\u00e1ng 11 n\\u0103m 2022\"},{\"ten\":\"V\\u1ecb tr\\u00ed\",\"giatri\":\"Taoyuan, \\u0110\\u00e0i Loan\"}]', NULL, NULL, 19, NULL, NULL, NULL, NULL, ',,', ',,', 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `rates`
--

CREATE TABLE `rates` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `node_id` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `admin_id` int(11) DEFAULT 1,
  `status` int(11) DEFAULT 0,
  `featured` int(11) DEFAULT 0,
  `fullname` varchar(255) DEFAULT NULL,
  `age` varchar(128) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `created` int(11) DEFAULT NULL,
  `pos` int(11) DEFAULT 0,
  `nghenghiep` varchar(128) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `show_in` text NOT NULL DEFAULT '\'\\\'0\\\'\'' COMMENT '0: trang chủ, -1: Tất cả các trang chi tiết, -2: Tất cả',
  `stars` int(11) DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rates`
--

INSERT INTO `rates` (`id`, `title`, `slug`, `node_id`, `image`, `description`, `content`, `admin_id`, `status`, `featured`, `fullname`, `age`, `address`, `phone`, `created`, `pos`, `nghenghiep`, `customer_id`, `parent_id`, `email`, `show_in`, `stars`) VALUES
(10, 'Kevin Samoa', 'kevin-samoa', NULL, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/kh3.jpg', 'Marketing', '<p>\"Trang web của bạn thật sự chuyên nghiệp và dễ sử dụng. Tôi rất hài lòng với chất lượng dịch vụ và sản phẩm mà công ty bạn cung cấp. Đội ngũ nhân viên rất thân thiện và hỗ trợ nhiệt tình. Cảm ơn đã mang lại trải nghiệm tuyệt vời!\"</p>\n', 1, 1, 0, 'Kevin Samoa', NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, '0', 0),
(11, 'Michael Malossi', 'michael-malossi', NULL, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/kh2.jpg', 'Quản lý dự án', '<p>\"Chúng tôi đã làm việc với công ty bạn nhiều năm và luôn nhận được những sản phẩm chất lượng cao. Trang web rất thân thiện với người dùng và cung cấp đầy đủ thông tin cần thiết. Rất mong có cơ hội tiếp tục hợp tác trong tương lai!\"</p>\n', 1, 1, 0, 'Michael Malossi', NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, '0', 0),
(12, 'Kevin Samoa', 'kevin-samoa', NULL, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/kh1.jpg', 'Kiến trúc sư', '<p>\"Trang web của công ty bạn rất chuyên nghiệp và hiện đại. Tôi ấn tượng với cách bố trí và thiết kế giao diện. Các thông tin được trình bày rõ ràng và dễ tìm kiếm. Dịch vụ khách hàng tuyệt vời và sản phẩm chất lượng cao!\"</p>\n', 1, 1, 0, 'Kevin Samoa', NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, '0', 0);

-- --------------------------------------------------------

--
-- Table structure for table `redirects`
--

CREATE TABLE `redirects` (
  `id` int(11) NOT NULL,
  `node_id` int(11) DEFAULT NULL,
  `from_link` varchar(266) DEFAULT NULL,
  `to_link` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `content_en` text DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `featured` int(11) DEFAULT 0,
  `pos` int(11) DEFAULT 1,
  `created` int(11) DEFAULT NULL,
  `type` int(11) DEFAULT 301
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `label` varchar(64) DEFAULT NULL,
  `guide` text DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  `value` text DEFAULT NULL,
  `pos` int(11) DEFAULT 1,
  `type` varchar(32) DEFAULT 'text' COMMENT 'text, texteara, ckfinder, option: phục vụ cấu hình nâng cao',
  `status` tinyint(1) DEFAULT 1,
  `maxlength` int(11) DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `label`, `guide`, `name`, `value`, `pos`, `type`, `status`, `maxlength`) VALUES
(1, 'Tên website', NULL, 'title', 'Dịch vụ thiết kế website tại Hà Nội', 100, 'text', 1, 70),
(2, 'SEO description', NULL, 'description', 'Chuyên cung cấp giải pháp cơ khí chính xác với chất lượng cao, từ thiết kế đến sản xuất. Đội ngũ chuyên gia giàu kinh nghiệm, công nghệ hiện đại, cam kết đáp ứng mọi nhu cầu của khách hàng. Khám phá ngay các dịch vụ gia công cơ khí chuyên nghiệp!', 90, 'textarea', 1, 160),
(3, 'SEO keyword', NULL, 'keyword', 'Chuyên cung cấp giải pháp cơ khí chính xác với chất lượng cao, từ thiết kế đến sản xuất. Đội ngũ chuyên gia giàu kinh nghiệm, công nghệ hiện đại, cam kết đáp ứng mọi nhu cầu của khách hàng. Khám phá ngay các dịch vụ gia công cơ khí chuyên nghiệp!', 80, 'textarea', 1, 120),
(41, 'Theme Setting', NULL, 'theme_setting', '{\"s1\":{\"background\":\"\",\"background_2\":\"\",\"text\":\"\",\"link\":\"\",\"hover\":\"\"},\"s2\":{\"background\":\"\",\"background_2\":\"\",\"text\":\"\",\"link\":\"\",\"hover\":\"\"},\"s3\":{\"background\":\"\",\"background_2\":\"\",\"text\":\"\",\"link\":\"\",\"hover\":\"\"},\"s4\":{\"background\":\"\",\"background_2\":\"\",\"text\":\"\",\"link\":\"\",\"hover\":\"\"},\"s5\":{\"background\":\"\",\"background_2\":\"\",\"text\":\"\",\"link\":\"\",\"hover\":\"\"},\"s6\":{\"background\":\"\",\"background_2\":\"\",\"text\":\"\",\"link\":\"\",\"hover\":\"\"},\"s7\":{\"background\":\"\",\"background_2\":\"\",\"text\":\"\",\"link\":\"\",\"hover\":\"\"},\"s8\":{\"background\":\"\",\"background_2\":\"\",\"text\":\"\",\"link\":\"\",\"hover\":\"\"},\"s9\":{\"background\":\"\",\"background_2\":\"\",\"text\":\"\",\"link\":\"\",\"hover\":\"\"},\"s10\":{\"background\":\"\",\"background_2\":\"\",\"text\":\"\",\"link\":\"\",\"hover\":\"\"},\"s11\":{\"background\":\"\",\"background_2\":\"\",\"text\":\"\",\"link\":\"\",\"hover\":\"\"},\"s12\":{\"background\":\"\",\"background_2\":\"\",\"text\":\"\",\"link\":\"\",\"hover\":\"\"},\"s13\":{\"background\":\"\",\"background_2\":\"\",\"text\":\"\",\"link\":\"\",\"hover\":\"\"}}', 1, 'textarea', 0, 0),
(4, 'Facebook', NULL, 'facebook', 'https://www.facebook.com/', 1, 'text', 1, 0),
(53, 'Links', NULL, 'links', 'USA\r\nCanada\r\nAfghanistan \r\nAlbania\r\nAlgeria\r\nAmerican Samoa \r\nAndorra \r\nAngola \r\nAnguilla \r\nAntarctica \r\nAntigua and Barbuda \r\nArgentina\r\nArmenia\r\nAruba \r\nAustralia\r\nAustria\r\nAzerbaijan \r\nBahamas \r\nBahrain\r\nBangladesh\r\nBarbados \r\nBelarus\r\nBelgium\r\nBelize \r\nBenin \r\nBermuda\r\nBhutan \r\nBolivia\r\nBosnia and Herzegovina \r\nBotswana \r\nBouvet Island \r\nBrazil\r\nIndian                           \r\nBritish Indian Ocean Territory \r\nBritish Virgin Islands \r\nBrunei\r\nBulgaria\r\nBurkina Faso \r\nBurundi \r\nCambodia\r\nCameroon \r\nCape Verde \r\nCayman Islands \r\nCentral African Republic\r\nChad\r\nChile\r\nChina\r\nChristmas Island \r\nCocos Islands \r\nColombia \r\nComoros \r\nCongo \r\nCook Islands \r\nCosta Rica \r\nCroatia\r\nCuba\r\nCyprus \r\nCzech Republic\r\nDenmark\r\nDjibouti\r\nDominica\r\nDominican Republic\r\nEast Timor\r\nEcuador\r\nEgypt\r\nEl Salvador\r\nEquatorial Guinea\r\nEritrea\r\nEstonia\r\nEthiopia\r\nFalkland Islands \r\nFaroe Islands\r\nFiji\r\nFinland\r\nFrance\r\nGabon\r\nGambia\r\nGeorgia\r\nGermany\r\nGhana\r\nGibraltar\r\nGreece\r\nGreenland\r\nGrenada\r\nGuadeloupe\r\nGuam\r\nGuatemala\r\nGuinea\r\nGuinea-Bissau\r\nGuyana\r\nHaiti\r\nHeard\r\nHonduras\r\nHong Kong\r\nHungary\r\nIceland\r\nIndia\r\nIndonesia\r\nIran\r\nIraq\r\nIreland\r\nIsrael\r\nItaly\r\nIvory Coast\r\nJamaica\r\nJapan\r\nJordan\r\nKazakhstan\r\nKenya\r\nKiribati\r\nKorea, North\r\nKorea, South\r\nKuwait\r\nKyrgyzstan\r\nLaos\r\nLatvia\r\nLebanon\r\nLesotho\r\nLiberia\r\nLibya\r\nLiechtenstein\r\nLithuania\r\nLuxembourg\r\nMacau\r\nMacedonia\r\nMadagascar\r\nMalawi\r\nMalaysia\r\nMaldives\r\nMali\r\nMalta\r\nMarshall Islands\r\nMartinique\r\nMauritania\r\nMauritius\r\nMayotte\r\nMexico\r\nMicronesia\r\nMoldova\r\nMonaco\r\nMongolia\r\nMontserrat\r\nMorocco\r\nMozambique\r\nMyanmar\r\nNamibia\r\nNauru\r\nNepal\r\nNetherlands\r\nNetherlands Antilles\r\nNew Caledonia\r\nNew Zealand\r\nNicaragua\r\nNiger\r\nNigeria\r\nNiue\r\nNorfolk Island\r\nNorthern Mariana Islands\r\nNorway\r\nOman\r\nPakistan\r\nPalau\r\nPanama\r\nPapua New Guinea\r\nParaguay\r\nPeru\r\nPhilippines\r\nPitcairn Island\r\nPoland\r\nPortugal\r\nPuerto Rico\r\nQatar\r\nReunion\r\nRomania\r\nRussia\r\nRwanda\r\nS.Georgia\r\nSaint Kitts Nevis\r\nSaint Lucia\r\nSaint Vincent\r\nSamoa\r\nSan Marino\r\nSao Tome\r\nSaudi Arabia\r\nSenegal\r\nSeychelles\r\nSierra Leone\r\nSingapore\r\nSlovakia\r\nSlovenia\r\nSomalia\r\nSouth Africa\r\nSpain\r\nSri Lanka\r\nSt. Helena\r\nSt. Pierre\r\nSudan\r\nSuriname\r\nSvalbard\r\nSwaziland\r\nSweden\r\nSwitzerland\r\nSyria\r\nTaiwan\r\nTajikistan\r\nTanzania\r\nThailand\r\nTogo\r\nTokelau\r\nTonga\r\nTrinidad\r\nTunisia\r\nTurkey\r\nTurkmenistan\r\nTurks\r\nTuvalu\r\nUganda\r\nUkraine\r\nUnited Arab Emirates\r\nUnited Kingdom \r\nUruguay\r\nUzbekistan\r\nVanuatu\r\nVatican City\r\nVenezuela\r\nVietnam\r\nVirgin Islands \r\nWallis\r\nWestern Sahara \r\nYemen\r\nYugoslavia\r\nZaire\r\nZambia\r\nZimbabwe\r\nOther', -11, 'textarea', 1, 10000),
(46, 'JS Toàn trang', 'Mã code xuất hiện trước thẻ &lt;/head&gt; tại tất cả các Link', 'headerscript', '', -10, 'textarea', 0, 0),
(5, 'Google Plus', NULL, 'google_plus', 'https://www.facebook.com/duocmyphamchinhhangcongty', 1, 'text', 0, 0),
(6, 'Youtube', NULL, 'youtube', 'https://www.youtube.com/', 1, 'text', 1, 0),
(7, 'Twitter', NULL, 'twitter', 'https://twitter.com/home?lang=vi', 1, 'text', 1, 0),
(8, 'Pinterest', NULL, 'pinterest', 'https://www.facebook.com/thucucspa.hn', 1, 'text', 0, 0),
(9, 'Linkedin', NULL, 'linkedin', 'https://www.facebook.com/100001836910714', 1, 'text', 0, 0),
(10, 'Tumblr', NULL, 'tumblr', 'https://www.facebook.com/thucucspa.hn', 1, 'text', 0, 0),
(11, 'Instagram', NULL, 'instagram', 'https://www.instagram.com/', 1, 'text', 1, 0),
(12, 'Email nhận thông báo', NULL, 'email', '', 70, 'text', 1, 0),
(13, 'Skype', NULL, 'skype', 'dataonline2000', 1, 'text', 0, 0),
(14, 'Yahoo', NULL, 'yahoo', 'dataonline2000', 1, 'text', 0, 0),
(15, 'Google Map', NULL, 'google_map', '<iframe title=\"myCompany\" src=\"https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3724.6055954293415!2d105.84865241501241!3d21.008441286009404!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3135ab8a968ddd2d%3A0xce9a15a5450e182!2zMjcgxJDhuqFpIEPhu5MgVmnhu4d0LCBD4bqndSBE4buBbiwgSGFpIELDoCBUcsawbmcsIEjDoCBO4buZaSwgVmnhu4d0IE5hbQ!5e0!3m2!1svi!2s!4v1677204665399!5m2!1svi!2s\"  style=\"border:0;\" allowfullscreen=\"\" loading=\"lazy\" referrerpolicy=\"no-referrer-when-downgrade\"></iframe>', 1, 'textarea', 1, 0),
(47, 'SMTP Email', NULL, 'smtp_email', '', 1, 'text', 0, 0),
(48, 'SMTP Host', NULL, 'smtp_host', '', 1, 'text', 0, 0),
(49, 'SMTP Secure', NULL, 'smtp_secure', '', 1, 'text', 0, 0),
(50, 'SMTP Port', NULL, 'smtp_port', '', 1, 'text', 0, 0),
(51, 'SMTP Pass', NULL, 'smtp_pass', '', 1, 'text', 0, 0),
(16, 'JS Toàn trang', 'Mã code xuất hiện trước thẻ &lt;/body&gt; tại tất cả các Link', 'analytics', '', -10, 'textarea', 0, 0),
(18, 'Facebook Image', NULL, 'facebook_thumb', '/app/webroot/uploads/files/vindm/Screen2.jpg', 1, 'text', 0, 0),
(35, 'Mức giá', NULL, 'price_range', 'Dưới 100.000 VNĐ | 0-100000\r\nTừ 100.000 - 500.000 VNĐ | 100000-500000\r\nTừ 500.000 - 1 triệu | 500000-1000000\r\nTừ 1 triệu - 2 triệu VNĐ | 1000000-2000000\r\nTừ 2 triệu - 3 triệu VNĐ | 2000000-3000000\r\nTrên 3 triệu | 3000000-999999999', 1, 'textarea', 0, 0),
(44, 'buildPC', NULL, 'buildPC', '', 1, 'option', 0, 0),
(52, 'Tiktok', NULL, 'tiktok', 'https://www.tiktok.com/vi-VN/', 1, 'text', 1, 0),
(42, 'continueAdd', NULL, 'continueAdd', 'add', 1, 'option', 0, 0),
(43, 'continueAdd', NULL, 'continueEdit', 'list', 1, 'option', 0, 0),
(45, 'Theme Sử dụng', NULL, 'used_theme', 'Default', 1, 'option', 0, 0),
(54, 'Zalo', NULL, 'zalo', '2424695390118619892', 1, 'text', 1, 0),
(58, 'Site Name', NULL, 'site_name', 'OceanCapital', 70, 'text', 0, 0),
(55, 'Favicon', NULL, 'favicon', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/1-2.svg', 1, 'text', 0, 0),
(56, 'Image Share', NULL, 'image_share', 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/24/1.svg', 1, 'text', 0, 0),
(57, 'Robots.txt', NULL, 'robots_txt', '', -100, 'text', 0, 0),
(59, 'Schema Trang chủ', 'Nếu không chắc chắn, hãy để hệ thống tự tạo cho bạn (để trống).', 'home_schema', '', -90, 'textarea', 0, 0),
(60, 'JS trang cảm ơn', 'Mã code xuất hiện trước thẻ &lt;/body&gt; tại trang Cảm ơn.', 'js_thanks', '', -10, 'textarea', 0, 0),
(61, 'Tên Sheet Google Spread', NULL, 'google_sheet_name', '', 1, 'text', 0, 0),
(62, 'Google Console Project', NULL, 'google_console_project_name', '', 1, 'text', 0, 0),
(63, 'ID của Google Spreadsheet', NULL, 'id_google_speadsheet', '', 1, 'text', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `sizes`
--

CREATE TABLE `sizes` (
  `id` int(11) NOT NULL,
  `title` varchar(64) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `size` varchar(64) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `featured` int(11) DEFAULT 0,
  `status` int(11) NOT NULL DEFAULT 1,
  `pos` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sizes`
--

INSERT INTO `sizes` (`id`, `title`, `slug`, `size`, `image`, `description`, `content`, `featured`, `status`, `pos`) VALUES
(6, NULL, '', 'Mở tài khoản mới', '', 'Mở tài khoản mới', '<p>Mở tài khoản mới</p>\n', 0, 1, 1),
(7, NULL, '', 'Giao dịch trực tuyến', '', 'Giao dịch trực tuyến', '<p>Giao dịch trực tuyến</p>\n', 0, 1, 1),
(8, NULL, '', 'Sản phẩm tín dụng', '', 'Sản phẩm tín dụng', '<p>Sản phẩm tín dụng</p>\n', 0, 1, 1),
(9, NULL, '', 'Hướng dẫn giao dịch', '', 'Hướng dẫn giao dịch', '<p>Hướng dẫn giao dịch</p>\n', 0, 1, 1),
(10, NULL, '', 'Tư vấn đầu tư', '', 'Tư vấn đầu tư', '<p>Tư vấn đầu tư</p>\n', 0, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `subcribers`
--

CREATE TABLE `subcribers` (
  `id` int(11) NOT NULL,
  `email` varchar(64) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subcribers`
--

INSERT INTO `subcribers` (`id`, `email`, `created`) VALUES
(17, 'Tên: Trần Đức Mạnh --- Số điện thoại: 0928123121', NULL),
(18, 'Tên: Trần Đức Mạnh --- Số điện thoại: 0928312345', NULL),
(19, 'Tên: dorashang --- Số điện thoại: 0812345678', NULL),
(27, 'vutlinh1802@gmail.com', NULL),
(28, 'abc@g.com', NULL),
(29, 'congafthu5@gmail.com', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `supports`
--

CREATE TABLE `supports` (
  `id` int(11) NOT NULL,
  `title` varchar(64) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `zalo` varchar(64) DEFAULT NULL,
  `skype` varchar(64) DEFAULT NULL,
  `phone` varchar(64) DEFAULT NULL,
  `email` varchar(64) DEFAULT NULL,
  `role` varchar(128) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `featured` int(11) DEFAULT NULL,
  `pos` int(11) DEFAULT 1,
  `status` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` int(11) NOT NULL,
  `node_id` int(11) DEFAULT NULL COMMENT 'node id của bài viết',
  `node_tag_id` int(11) DEFAULT NULL COMMENT 'node id của tag',
  `seo_title` varchar(255) DEFAULT NULL,
  `seo_description` text DEFAULT NULL,
  `seo_keyword` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`id`, `node_id`, `node_tag_id`, `seo_title`, `seo_description`, `seo_keyword`) VALUES
(2, 188, 185, NULL, NULL, NULL),
(3, 189, 185, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `teams`
--

CREATE TABLE `teams` (
  `id` int(11) NOT NULL,
  `fullname` varchar(128) DEFAULT NULL,
  `team_position` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `featured` int(11) DEFAULT NULL,
  `pos` int(11) DEFAULT 1,
  `status` int(11) DEFAULT 1,
  `facebook` text DEFAULT NULL,
  `instagram` text DEFAULT NULL,
  `linkedIn` text DEFAULT NULL,
  `twitter` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teams`
--

INSERT INTO `teams` (`id`, `fullname`, `team_position`, `image`, `description`, `content`, `featured`, `pos`, `status`, `facebook`, `instagram`, `linkedIn`, `twitter`) VALUES
(17, 'Daniel Harrington', NULL, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/1-2.png', 'Chủ sở hữu công ty', '<p>Chủ sở hữu công ty</p>\n', NULL, 10, 1, 'https://www.facebook.com/', 'https://www.instagram.com/', 'https://www.linkedin.com/', 'https://twitter.com/home'),
(18, 'Robert Peterson', NULL, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/2-2.png', 'Kỹ sư luyện kim', '<p>Kỹ sư luyện kim</p>\n', NULL, 1, 1, 'https://www.facebook.com/', 'https://www.instagram.com/', 'https://www.linkedin.com/', 'https://twitter.com/home'),
(19, 'Lucas Abraham', NULL, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/3-2.png', 'Kỹ sư cơ khí', '', NULL, 1, 1, 'https://www.facebook.com/', 'https://www.instagram.com/', 'https://www.linkedin.com/', 'https://x.com/home?lang=vi'),
(20, 'Peter Mcguire', NULL, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/4-3.png', 'Thanh tra kiểm soát chất lượng', '', NULL, 1, 1, 'https://www.facebook.com/', 'https://www.instagram.com/', 'https://www.linkedin.com/', 'https://x.com/home?lang=vi'),
(21, 'Oliver Sam', NULL, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/5.png', 'Kỹ sư điện', '', NULL, 1, 1, 'https://www.facebook.com/', 'https://www.instagram.com/', 'https://www.linkedin.com/', 'https://x.com/home?lang=vi'),
(22, 'Matthew Patel', NULL, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/6.png', 'Kỹ sư hóa học', '', NULL, 1, 1, 'https://www.facebook.com/', 'https://www.instagram.com/', 'https://www.linkedin.com/', 'https://x.com/home?lang=vi'),
(23, 'Chris Hammer', NULL, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/7.png', 'Kỹ sư môi trường', '', NULL, 1, 1, 'https://www.facebook.com/', 'https://www.instagram.com/', 'https://www.linkedin.com/', 'https://x.com/home?lang=vi'),
(24, 'John Brembo', NULL, 'https://img.webi.vn/app/webroot/uploads/images/190/2025/01/23/8.png', 'Kỹ thuật viên bảo trì', '', NULL, 1, 1, 'https://www.facebook.com/', 'https://www.instagram.com/', 'https://www.linkedin.com/', 'https://x.com/home?lang=vi');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(32) DEFAULT NULL,
  `password` varchar(32) DEFAULT NULL,
  `fullname` varchar(34) DEFAULT NULL,
  `email` varchar(64) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `videos`
--

CREATE TABLE `videos` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `node_id` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `video` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `content_en` text DEFAULT NULL,
  `admin_id` int(11) DEFAULT 1,
  `seo_title` varchar(255) DEFAULT NULL,
  `seo_keyword` varchar(120) DEFAULT NULL,
  `seo_description` text DEFAULT NULL,
  `focus_keyword` varchar(64) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 1,
  `featured` int(11) DEFAULT 0,
  `pos` int(11) DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `visitors`
--

CREATE TABLE `visitors` (
  `id` int(11) NOT NULL,
  `y` int(11) DEFAULT NULL,
  `m` int(11) DEFAULT NULL,
  `d1` int(11) DEFAULT NULL,
  `d2` int(11) DEFAULT NULL,
  `d3` int(11) DEFAULT NULL,
  `d4` int(11) DEFAULT NULL,
  `d5` int(11) DEFAULT NULL,
  `d6` int(11) DEFAULT NULL,
  `d7` int(11) DEFAULT NULL,
  `d8` int(11) DEFAULT NULL,
  `d9` int(11) DEFAULT NULL,
  `d10` int(11) DEFAULT NULL,
  `d11` int(11) DEFAULT NULL,
  `d12` int(11) DEFAULT NULL,
  `d13` int(11) DEFAULT NULL,
  `d14` int(11) DEFAULT NULL,
  `d15` int(11) DEFAULT NULL,
  `d16` int(11) DEFAULT NULL,
  `d17` int(11) DEFAULT NULL,
  `d18` int(11) DEFAULT NULL,
  `d19` int(11) DEFAULT NULL,
  `d20` int(11) DEFAULT NULL,
  `d21` int(11) DEFAULT NULL,
  `d22` int(11) DEFAULT NULL,
  `d23` int(11) DEFAULT NULL,
  `d24` int(11) DEFAULT NULL,
  `d25` int(11) DEFAULT NULL,
  `d26` int(11) DEFAULT NULL,
  `d27` int(11) DEFAULT NULL,
  `d28` int(11) DEFAULT NULL,
  `d29` int(11) DEFAULT NULL,
  `d30` int(11) DEFAULT NULL,
  `d31` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `visitors`
--

INSERT INTO `visitors` (`id`, `y`, `m`, `d1`, `d2`, `d3`, `d4`, `d5`, `d6`, `d7`, `d8`, `d9`, `d10`, `d11`, `d12`, `d13`, `d14`, `d15`, `d16`, `d17`, `d18`, `d19`, `d20`, `d21`, `d22`, `d23`, `d24`, `d25`, `d26`, `d27`, `d28`, `d29`, `d30`, `d31`) VALUES
(1, 2023, 2, 15, 17, 19, 21, 23, 25, 55, 57, 60, 61, 62, 63, 70, 78, 65, 64, 62, 80, 90, 100, 110, 120, 90, 70, 135, 155, 125, 115, 135, 132, 141),
(2, 2023, 3, 14, 16, 15, 20, 23, 25, 50, 51, 60, 61, 62, 63, 70, 78, 65, 64, 62, 75, 80, 98, 100, 120, 90, 70, 135, 155, 125, 115, 135, 132, 141),
(3, 2023, 4, 14, 16, 15, 20, 23, 25, 50, 51, 60, 61, 62, 63, 70, 78, 65, 64, 62, 75, 80, 98, 100, 120, 90, 70, 135, 155, 125, 115, 135, 132, 141),
(4, 2023, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 333, 478, 404, 485, 414, 75, 116, 210, 183),
(5, 2023, 8, 65, 73, 68, 159, 135, 30, 24, 41, 28, 79, 348, 256, 1043, 201, 157, 96, 32, 80, 132, 130, 555, 411, 375, 277, 53, 532, 45, 49, 612, 75, 25),
(6, 2023, 9, 64, 888, 23, 110, 243, 315, 234, 186, 79, 29, 130, 45, 74, 239, 405, 512, 537, 560, 144, 335, 126, 185, 197, 148, 111, 443, 516, 200, 17, 0, 0),
(7, 2023, 12, 327, 419, 7, 764, 110, 156, 145, 24, 0, 0, 9, 0, 0, 0, 9, 1, 1, 3, 2, 1, 2, 0, 7, 1, 1, 59, 32, 33, 2, 0, 0),
(8, 2024, 1, 0, 44, 0, 22, 0, 0, 0, 0, 0, 129, 667, 348, 375, 231, 535, 676, 681, 1072, 228, 1072, 21, 91, 3, 133, 24, 13, 107, 23, 1, 18, 6),
(9, 2024, 2, 7, 20, 0, 0, 1, 18, 176, 0, 0, 0, 0, 2, 0, 0, 0, 0, 2, 0, 2, 3, 8, 4, 2, 17, 0, 0, 6, 5, 0, 0, 0),
(10, 2024, 3, 5, 0, 0, 2, 2, 17, 5, 164, 49, 0, 112, 1, 0, 2, 115, 11, 27, 0, 14, 52, 43, 51, 2, 2, 4, 37, 3, 189, 4, 10, 8),
(11, 2024, 4, 14, 14, 8, 13, 80, 16, 0, 19, 43, 284, 2, 20, 4, 0, 0, 2, 2, 0, 8, 0, 2, 3, 7, 0, 0, 0, 6, 0, 0, 10, 0),
(12, 2024, 5, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(13, 2024, 6, 155, 54, 25, 6, 4, 19, 10, 5, 1, 1, 9, 4, 0, 8, 4, 2, 2, 10, 2, 29, 3, 4, 9, 1, 18, 4, 1, 1, 4, 2, 0),
(14, 2024, 7, 9, 16, 10, 0, 2, 26, 3, 14, 2, 14, 1, 11, 4, 3, 2, 5, 0, 3, 3, 2, 2, 25, 3, 1, 0, 1, 0, 0, 0, 5, 0),
(15, 2024, 8, 68, 10, 4, 5, 2, 4, 13, 1, 2, 3, 3, 13, 13, 1, 0, 3, 5, 1, 2, 13, 19, 7, 3, 4, 1, 6, 2, 6, 2, 42, 0),
(16, 2024, 9, 0, 1, 0, 0, 2, 1, 4, 6, 3, 4, 2, 0, 16, 4, 9, 3, 3, 2, 16, 20, 9, 37, 8, 17, 7, 1, 2, 4, 0, 0, 0),
(17, 2024, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 210, 967, 1381, 612, 102, 2, 0, 166, 137, 78, 69),
(18, 2024, 11, 55, 37, 4, 130, 72, 5, 12, 13, 18, 2, 7, 5, 5, 16, 0, 6, 0, 33, 0, 2, 3, 0, 1, 0, 540, 679, 1105, 9, 31, 56, 0),
(19, 2024, 12, 1, 0, 23, 3, 0, 0, 23, 0, 15, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(20, 2025, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 422, 873, 9, 0, 0, 0, 0, 0, 0),
(21, 2025, 2, 0, 0, 12, 10, 3, 12, 2, 0, 0, 2, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `votes`
--

CREATE TABLE `votes` (
  `news_id` int(11) DEFAULT NULL,
  `ip` varchar(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `agencies`
--
ALTER TABLE `agencies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `node_id` (`node_id`),
  ADD KEY `parent_id` (`parent_id`);

--
-- Indexes for table `category_linkeds`
--
ALTER TABLE `category_linkeds`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `node_id` (`node_id`);

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `collections`
--
ALTER TABLE `collections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `colors`
--
ALTER TABLE `colors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `node_id` (`node_id`);

--
-- Indexes for table `commissions`
--
ALTER TABLE `commissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `node_id` (`node_id`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `filters`
--
ALTER TABLE `filters`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `filter_items`
--
ALTER TABLE `filter_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `filter_id` (`filter_id`);

--
-- Indexes for table `filter_linkeds`
--
ALTER TABLE `filter_linkeds`
  ADD PRIMARY KEY (`id`),
  ADD KEY `node_id` (`node_id`),
  ADD KEY `filter_item_id` (`filter_item_id`);

--
-- Indexes for table `flashsales`
--
ALTER TABLE `flashsales`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hangs`
--
ALTER TABLE `hangs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `images`
--
ALTER TABLE `images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `node_id` (`node_id`);

--
-- Indexes for table `langs`
--
ALTER TABLE `langs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `key` (`key`);

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `materials`
--
ALTER TABLE `materials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `miens`
--
ALTER TABLE `miens`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`),
  ADD KEY `node_id` (`node_id`);

--
-- Indexes for table `nodes`
--
ALTER TABLE `nodes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `slug` (`slug`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_bills`
--
ALTER TABLE `order_bills`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `partners`
--
ALTER TABLE `partners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pictures`
--
ALTER TABLE `pictures`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `prices`
--
ALTER TABLE `prices`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `node_id` (`node_id`),
  ADD KEY `node_id_2` (`node_id`);

--
-- Indexes for table `rates`
--
ALTER TABLE `rates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `redirects`
--
ALTER TABLE `redirects`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD KEY `name_2` (`name`);

--
-- Indexes for table `sizes`
--
ALTER TABLE `sizes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subcribers`
--
ALTER TABLE `subcribers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `supports`
--
ALTER TABLE `supports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `teams`
--
ALTER TABLE `teams`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `videos`
--
ALTER TABLE `videos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `visitors`
--
ALTER TABLE `visitors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `votes`
--
ALTER TABLE `votes`
  ADD KEY `news_id` (`news_id`),
  ADD KEY `ip` (`ip`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `agencies`
--
ALTER TABLE `agencies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=94;

--
-- AUTO_INCREMENT for table `category_linkeds`
--
ALTER TABLE `category_linkeds`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=293;

--
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `collections`
--
ALTER TABLE `collections`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `colors`
--
ALTER TABLE `colors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT for table `commissions`
--
ALTER TABLE `commissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=161;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=164;

--
-- AUTO_INCREMENT for table `documents`
--
ALTER TABLE `documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `filters`
--
ALTER TABLE `filters`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `filter_items`
--
ALTER TABLE `filter_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `filter_linkeds`
--
ALTER TABLE `filter_linkeds`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `flashsales`
--
ALTER TABLE `flashsales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hangs`
--
ALTER TABLE `hangs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `images`
--
ALTER TABLE `images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `langs`
--
ALTER TABLE `langs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=728;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `materials`
--
ALTER TABLE `materials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `miens`
--
ALTER TABLE `miens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=125;

--
-- AUTO_INCREMENT for table `nodes`
--
ALTER TABLE `nodes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=312;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT for table `order_bills`
--
ALTER TABLE `order_bills`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `partners`
--
ALTER TABLE `partners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pictures`
--
ALTER TABLE `pictures`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prices`
--
ALTER TABLE `prices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=90;

--
-- AUTO_INCREMENT for table `rates`
--
ALTER TABLE `rates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `redirects`
--
ALTER TABLE `redirects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `sizes`
--
ALTER TABLE `sizes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `subcribers`
--
ALTER TABLE `subcribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `supports`
--
ALTER TABLE `supports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `teams`
--
ALTER TABLE `teams`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `videos`
--
ALTER TABLE `videos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `visitors`
--
ALTER TABLE `visitors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
