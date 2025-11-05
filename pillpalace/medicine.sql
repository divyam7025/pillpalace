-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 07, 2025 at 10:35 AM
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
-- Database: `medicine`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add category', 7, 'add_category'),
(26, 'Can change category', 7, 'change_category'),
(27, 'Can delete category', 7, 'delete_category'),
(28, 'Can view category', 7, 'view_category'),
(29, 'Can add login', 8, 'add_login'),
(30, 'Can change login', 8, 'change_login'),
(31, 'Can delete login', 8, 'delete_login'),
(32, 'Can view login', 8, 'view_login'),
(33, 'Can add medicine details', 9, 'add_medicinedetails'),
(34, 'Can change medicine details', 9, 'change_medicinedetails'),
(35, 'Can delete medicine details', 9, 'delete_medicinedetails'),
(36, 'Can view medicine details', 9, 'view_medicinedetails'),
(37, 'Can add request', 10, 'add_request'),
(38, 'Can change request', 10, 'change_request'),
(39, 'Can delete request', 10, 'delete_request'),
(40, 'Can view request', 10, 'view_request'),
(41, 'Can add supplier register', 11, 'add_supplierregister'),
(42, 'Can change supplier register', 11, 'change_supplierregister'),
(43, 'Can delete supplier register', 11, 'delete_supplierregister'),
(44, 'Can view supplier register', 11, 'view_supplierregister'),
(45, 'Can add user register', 12, 'add_userregister'),
(46, 'Can change user register', 12, 'change_userregister'),
(47, 'Can delete user register', 12, 'delete_userregister'),
(48, 'Can view user register', 12, 'view_userregister'),
(49, 'Can add medicine purchase', 13, 'add_medicinepurchase'),
(50, 'Can change medicine purchase', 13, 'change_medicinepurchase'),
(51, 'Can delete medicine purchase', 13, 'delete_medicinepurchase'),
(52, 'Can view medicine purchase', 13, 'view_medicinepurchase'),
(53, 'Can add feedback', 14, 'add_feedback'),
(54, 'Can change feedback', 14, 'change_feedback'),
(55, 'Can delete feedback', 14, 'delete_feedback'),
(56, 'Can view feedback', 14, 'view_feedback'),
(57, 'Can add delivery', 15, 'add_delivery'),
(58, 'Can change delivery', 15, 'change_delivery'),
(59, 'Can delete delivery', 15, 'delete_delivery'),
(60, 'Can view delivery', 15, 'view_delivery');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$720000$uIfonusfLFULTcPqx8w2W6$4TByAQUkXgE33igJXuGqPFYTbqxb654uDkvRKAm+GlA=', NULL, 1, 'admin', '', '', 'admin@gmail.com', 1, 1, '2025-02-26 04:57:26.900872');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'myapp', 'category'),
(15, 'myapp', 'delivery'),
(14, 'myapp', 'feedback'),
(8, 'myapp', 'login'),
(9, 'myapp', 'medicinedetails'),
(13, 'myapp', 'medicinepurchase'),
(10, 'myapp', 'request'),
(11, 'myapp', 'supplierregister'),
(12, 'myapp', 'userregister'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-02-26 04:47:29.227259'),
(2, 'auth', '0001_initial', '2025-02-26 04:47:29.820989'),
(3, 'admin', '0001_initial', '2025-02-26 04:47:29.945989'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-02-26 04:47:29.992870'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-02-26 04:47:30.008489'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-02-26 04:47:30.086614'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-02-26 04:47:30.149114'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-02-26 04:47:30.180366'),
(9, 'auth', '0004_alter_user_username_opts', '2025-02-26 04:47:30.195989'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-02-26 04:47:30.274117'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-02-26 04:47:30.274117'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-02-26 04:47:30.289736'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-02-26 04:47:30.305363'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-02-26 04:47:30.326359'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-02-26 04:47:30.342008'),
(16, 'auth', '0011_update_proxy_permissions', '2025-02-26 04:47:30.357616'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-02-26 04:47:30.388865'),
(18, 'myapp', '0001_initial', '2025-02-26 04:47:30.920114'),
(19, 'myapp', '0002_request_supplier', '2025-02-26 04:47:30.982612'),
(20, 'sessions', '0001_initial', '2025-02-26 04:47:31.029488'),
(21, 'myapp', '0003_delivery', '2025-03-26 04:17:35.389045'),
(22, 'myapp', '0004_medicinepurchase_status_delete_delivery', '2025-03-26 04:29:32.064418');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('4gtwr7ira79yhjfsnh9qa0joms8os6qz', 'eyJzbmFtZSI6Im5pbWlzaGEyMyIsInNsb2dpZCI6Mywic3VwcGxpZXJfaWQiOjF9:1tySCL:B_qr4m0O8EU1kzH62VhNTr5JNNUoNSzhRRnFty0ljnY', '2025-04-12 09:09:49.579791'),
('dhkn1fvdm8y25gutz4bu3skfq36a288k', 'eyJzbmFtZSI6Im5pbWlzaGEyMyIsInNsb2dpZCI6Mywic3VwcGxpZXJfaWQiOjF9:1ty65Q:1Bv29NSGaGzTh1UigTiRZbK17E_iVeyfEWZgqCMEuyE', '2025-04-11 09:33:12.204833'),
('g2tflxtu5brlkm144r0vk5jegpb2v9mt', 'eyJhbmFtZSI6ImFkbWluIiwic2xvZ2lkIjoxfQ:1u0au1:u_grKXX7Ud2qlN9KaU2BpqUIjP148dx9uZPjVmTAb64', '2025-04-18 06:51:45.473075'),
('ngpj3b7tmxng6w8sigo48v4l3foyy0tv', 'eyJhbmFtZSI6ImFkbWluIiwic2xvZ2lkIjoxfQ:1txNzw:vzCs_gv_Ek7K3xnVepQGei_v4-T6zG0qjxDNNA1EZ_o', '2025-04-09 10:28:36.076850'),
('p57c5q0spybknbthl7pfsrqb4ih75v6s', 'eyJhbmFtZSI6ImFkbWluIiwic2xvZ2lkIjoxfQ:1u1eFL:8cA9ADJgaep2Q-s3VQ7pfWATEUJJjEPxYSYRf7vfv_8', '2025-04-21 04:38:07.431442'),
('p68wmnobbhqtys8r3xs4v2nxfcmnbfyt', 'eyJhbmFtZSI6ImFkbWluIiwic2xvZ2lkIjoxfQ:1tnEJw:L233p9GeCHt29lSGnUDgs5k0pvj1RIHmZeWFIUiOQyI', '2025-03-12 10:07:16.865305'),
('vh5oh0iny5cyjk1akt6tsx04raz0yeay', 'eyJhbmFtZSI6ImFkbWluIiwic2xvZ2lkIjoxfQ:1u1hvl:15lorIfh4aI-Vul7nsMRNwTrbJriqvkr9MBDDUjpfzQ', '2025-04-21 08:34:09.306694');

-- --------------------------------------------------------

--
-- Table structure for table `myapp_category`
--

CREATE TABLE `myapp_category` (
  `category_id` int(11) NOT NULL,
  `category` varchar(50) NOT NULL,
  `description` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_category`
--

INSERT INTO `myapp_category` (`category_id`, `category`, `description`) VALUES
(1, 'Anesthesiology', 'Anesthesiology is the branch of medicine that focuses on the practice of anesthesia and perioperative care.'),
(2, 'Cardiology', 'Cardiology is a branch of medicine that focuses on diagnosing, treating, and preventing diseases and conditions related to the heart and blood vessels.'),
(3, 'Dermatology', 'Dermatology is a medical field that focuses on the diagnosis, treatment, and prevention of skin, hair, and nail conditions. ');

-- --------------------------------------------------------

--
-- Table structure for table `myapp_login`
--

CREATE TABLE `myapp_login` (
  `login_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` longtext NOT NULL,
  `Usertype` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_login`
--

INSERT INTO `myapp_login` (`login_id`, `username`, `password`, `Usertype`) VALUES
(1, 'rahul22', 'rahul@123', 'User'),
(2, 'malavika23', 'malavika@123', 'User'),
(3, 'nimisha23', 'nimisha@123', 'Supplier'),
(4, 'rahul23', 'rahul@123', 'Supplier');

-- --------------------------------------------------------

--
-- Table structure for table `myapp_medicinedetails`
--

CREATE TABLE `myapp_medicinedetails` (
  `medicine_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` longtext DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(100) DEFAULT NULL,
  `available_quantity` int(10) UNSIGNED NOT NULL CHECK (`available_quantity` >= 0),
  `category_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_medicinedetails`
--

INSERT INTO `myapp_medicinedetails` (`medicine_id`, `name`, `description`, `price`, `image`, `available_quantity`, `category_id`) VALUES
(1, 'Propofol', ' A widely used intravenous anesthetic agent known for its rapid onset and short duration of action.', 58.00, 'medicine_images/propofol_XNxtYgR.jpg', 19, 1),
(2, 'Apixaban (Eliquis)', 'used to treat or prevent deep venous thrombosis, a condition in which harmful blood clots form in the blood vessels of the legs. ', 509.00, 'medicine_images/Eliquis_cdOuOJJ.jpg', 10, 2),
(3, 'Dabigatran (Pradaxa)', 'it is used to prevent blood clots following hip or knee replacement and in those with a history of prior clots.', 718.00, 'medicine_images/paradaxa_XkZAjwA.jpg', 18, 2),
(4, 'betamethasone', 'used to help relieve redness, itching, swelling, or other discomforts caused by certain skin conditions', 36.00, 'medicine_images/betamethasone_FFATuwd.jpg', 20, 3),
(5, 'Triamcinolone', 'used to help relieve redness, itching, swelling, or other discomfort caused by skin conditions', 275.00, 'medicine_images/triamcinolone-acetonide_S0RXBxX.jpg', 19, 3);

-- --------------------------------------------------------

--
-- Table structure for table `myapp_medicinepurchase`
--

CREATE TABLE `myapp_medicinepurchase` (
  `purchase_id` int(11) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL CHECK (`quantity` >= 0),
  `total_price` decimal(10,2) NOT NULL,
  `date` datetime(6) NOT NULL,
  `card_number` varchar(16) DEFAULT NULL,
  `expiry_date` varchar(5) DEFAULT NULL,
  `cvv` varchar(3) DEFAULT NULL,
  `medicine_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_medicinepurchase`
--

INSERT INTO `myapp_medicinepurchase` (`purchase_id`, `quantity`, `total_price`, `date`, `card_number`, `expiry_date`, `cvv`, `medicine_id`, `user_id`, `status`) VALUES
(1, 1, 718.00, '2025-02-26 10:26:29.346793', '9087654589092376', '2025-', '333', 3, 2, NULL),
(2, 1, 509.00, '0000-00-00 00:00:00.000000', '9087564312786543', '2025-', '888', 2, 1, 'Out for delivery'),
(3, 1, 718.00, '0000-00-00 00:00:00.000000', '8976543421348976', '2025-', '888', 3, 1, 'Out for delivery'),
(4, 1, 275.00, '2025-03-26 00:00:00.000000', '7865431290876543', '2025-', '888', 5, 1, 'Delivered'),
(5, 2, 116.00, '0000-00-00 00:00:00.000000', '7865342189097654', '2025-', '333', 1, 1, 'Out for delivery');

-- --------------------------------------------------------

--
-- Table structure for table `myapp_request`
--

CREATE TABLE `myapp_request` (
  `request_id` int(11) NOT NULL,
  `quantity` bigint(20) UNSIGNED NOT NULL CHECK (`quantity` >= 0),
  `discription` longtext DEFAULT NULL,
  `status` varchar(10) NOT NULL,
  `medicine_id` int(11) NOT NULL,
  `supplier_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_request`
--

INSERT INTO `myapp_request` (`request_id`, `quantity`, `discription`, `status`, `medicine_id`, `supplier_id`) VALUES
(1, 1, 'A widely used intravenous anesthetic agent known for its rapid onset and short duration of action.', 'Accepted', 1, 2),
(2, 1, 'ghbnbjnhb', 'Accepted', 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `myapp_supplierregister`
--

CREATE TABLE `myapp_supplierregister` (
  `supplier_id` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `phone_number` bigint(20) DEFAULT NULL,
  `Email` varchar(50) NOT NULL,
  `Address` longtext NOT NULL,
  `login_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_supplierregister`
--

INSERT INTO `myapp_supplierregister` (`supplier_id`, `Name`, `phone_number`, `Email`, `Address`, `login_id`) VALUES
(1, 'Nimisha', 9087986754, 'nimisha23@gmail.com', 'pathamathitta', 3),
(2, 'Rahul', 7865432319, 'rahul12@gmail.com', 'pandalam', 4);

-- --------------------------------------------------------

--
-- Table structure for table `myapp_userregister`
--

CREATE TABLE `myapp_userregister` (
  `user_id` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `phone_number` bigint(20) DEFAULT NULL,
  `Email` varchar(50) NOT NULL,
  `Address` longtext NOT NULL,
  `login_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_userregister`
--

INSERT INTO `myapp_userregister` (`user_id`, `Name`, `phone_number`, `Email`, `Address`, `login_id`) VALUES
(1, 'Rahul ', 9087564565, 'rahul@gmail.com', 'pandalam', 1),
(2, 'malavika', 9087658760, 'malavika@gmail.com', 'pandalam', 2);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_feedback`
--

CREATE TABLE `tbl_feedback` (
  `fd_id` int(11) NOT NULL,
  `date` datetime(6) NOT NULL,
  `feedback` longtext DEFAULT NULL,
  `reply` longtext DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_feedback`
--

INSERT INTO `tbl_feedback` (`fd_id`, `date`, `feedback`, `reply`, `user_id`) VALUES
(1, '2025-02-26 10:25:17.367392', 'Nice', 'Thanks', 2),
(2, '2025-04-04 06:51:35.171352', 'ho', 'ok', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `myapp_category`
--
ALTER TABLE `myapp_category`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `myapp_login`
--
ALTER TABLE `myapp_login`
  ADD PRIMARY KEY (`login_id`);

--
-- Indexes for table `myapp_medicinedetails`
--
ALTER TABLE `myapp_medicinedetails`
  ADD PRIMARY KEY (`medicine_id`),
  ADD KEY `myapp_medicinedetail_category_id_090e5908_fk_myapp_cat` (`category_id`);

--
-- Indexes for table `myapp_medicinepurchase`
--
ALTER TABLE `myapp_medicinepurchase`
  ADD PRIMARY KEY (`purchase_id`),
  ADD KEY `myapp_medicinepurcha_medicine_id_01eec86d_fk_myapp_med` (`medicine_id`),
  ADD KEY `myapp_medicinepurcha_user_id_efcb12e2_fk_myapp_use` (`user_id`);

--
-- Indexes for table `myapp_request`
--
ALTER TABLE `myapp_request`
  ADD PRIMARY KEY (`request_id`),
  ADD KEY `myapp_request_medicine_id_771eb067_fk_myapp_med` (`medicine_id`),
  ADD KEY `myapp_request_supplier_id_f72f3e0e_fk_myapp_sup` (`supplier_id`);

--
-- Indexes for table `myapp_supplierregister`
--
ALTER TABLE `myapp_supplierregister`
  ADD PRIMARY KEY (`supplier_id`),
  ADD KEY `myapp_supplierregister_login_id_35035697_fk_myapp_login_login_id` (`login_id`);

--
-- Indexes for table `myapp_userregister`
--
ALTER TABLE `myapp_userregister`
  ADD PRIMARY KEY (`user_id`),
  ADD KEY `myapp_userregister_login_id_61a38354_fk_myapp_login_login_id` (`login_id`);

--
-- Indexes for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  ADD PRIMARY KEY (`fd_id`),
  ADD KEY `tbl_feedback_user_id_3cb0c17a_fk_myapp_userregister_user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `myapp_category`
--
ALTER TABLE `myapp_category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `myapp_login`
--
ALTER TABLE `myapp_login`
  MODIFY `login_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `myapp_medicinedetails`
--
ALTER TABLE `myapp_medicinedetails`
  MODIFY `medicine_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `myapp_medicinepurchase`
--
ALTER TABLE `myapp_medicinepurchase`
  MODIFY `purchase_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `myapp_request`
--
ALTER TABLE `myapp_request`
  MODIFY `request_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `myapp_supplierregister`
--
ALTER TABLE `myapp_supplierregister`
  MODIFY `supplier_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `myapp_userregister`
--
ALTER TABLE `myapp_userregister`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  MODIFY `fd_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `myapp_medicinedetails`
--
ALTER TABLE `myapp_medicinedetails`
  ADD CONSTRAINT `myapp_medicinedetail_category_id_090e5908_fk_myapp_cat` FOREIGN KEY (`category_id`) REFERENCES `myapp_category` (`category_id`);

--
-- Constraints for table `myapp_medicinepurchase`
--
ALTER TABLE `myapp_medicinepurchase`
  ADD CONSTRAINT `myapp_medicinepurcha_medicine_id_01eec86d_fk_myapp_med` FOREIGN KEY (`medicine_id`) REFERENCES `myapp_medicinedetails` (`medicine_id`),
  ADD CONSTRAINT `myapp_medicinepurcha_user_id_efcb12e2_fk_myapp_use` FOREIGN KEY (`user_id`) REFERENCES `myapp_userregister` (`user_id`);

--
-- Constraints for table `myapp_request`
--
ALTER TABLE `myapp_request`
  ADD CONSTRAINT `myapp_request_medicine_id_771eb067_fk_myapp_med` FOREIGN KEY (`medicine_id`) REFERENCES `myapp_medicinedetails` (`medicine_id`),
  ADD CONSTRAINT `myapp_request_supplier_id_f72f3e0e_fk_myapp_sup` FOREIGN KEY (`supplier_id`) REFERENCES `myapp_supplierregister` (`supplier_id`);

--
-- Constraints for table `myapp_supplierregister`
--
ALTER TABLE `myapp_supplierregister`
  ADD CONSTRAINT `myapp_supplierregister_login_id_35035697_fk_myapp_login_login_id` FOREIGN KEY (`login_id`) REFERENCES `myapp_login` (`login_id`);

--
-- Constraints for table `myapp_userregister`
--
ALTER TABLE `myapp_userregister`
  ADD CONSTRAINT `myapp_userregister_login_id_61a38354_fk_myapp_login_login_id` FOREIGN KEY (`login_id`) REFERENCES `myapp_login` (`login_id`);

--
-- Constraints for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  ADD CONSTRAINT `tbl_feedback_user_id_3cb0c17a_fk_myapp_userregister_user_id` FOREIGN KEY (`user_id`) REFERENCES `myapp_userregister` (`user_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
