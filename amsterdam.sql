-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 19 Sep 2026 pada 13.42
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

CREATE DATABASE IF NOT EXISTS `amsterdam`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;
USE `amsterdam`;

CREATE TABLE IF NOT EXISTS `shipping_rates` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `province` varchar(100) NOT NULL,
  `city` varchar(100) NOT NULL,
  `district` varchar(100) NOT NULL,
  `postal_code` varchar(20) NOT NULL DEFAULT '',
  `regular_min` int(11) NOT NULL,
  `regular_max` int(11) NOT NULL,
  `cargo_min` int(11) NOT NULL,
  `cargo_max` int(11) NOT NULL,
  `instant_min` int(11) NOT NULL,
  `instant_max` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `shipping_destination` (`province`, `city`, `district`, `postal_code`),
  KEY `shipping_postal_code` (`postal_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

SET @shipping_village_column_sql = IF(
  (SELECT COUNT(*)
   FROM information_schema.COLUMNS
   WHERE TABLE_SCHEMA = DATABASE()
     AND TABLE_NAME = 'shipping_rates'
     AND COLUMN_NAME = 'village') = 0,
  CONCAT(
    'ALTER TABLE `shipping_rates` ADD COLUMN `village` varchar(100) NOT NULL DEFAULT ',
    QUOTE(''),
    ' AFTER `district`'
  ),
  'SELECT 1'
);
PREPARE shipping_village_column_stmt FROM @shipping_village_column_sql;
EXECUTE shipping_village_column_stmt;
DEALLOCATE PREPARE shipping_village_column_stmt;

INSERT INTO `shipping_rates`
  (`province`, `city`, `district`, `village`, `postal_code`,
   `regular_min`, `regular_max`, `cargo_min`, `cargo_max`, `instant_min`, `instant_max`)
VALUES
  ('ACEH', 'SABANG', 'SUKAKARYA', '', '23511', 30000, 50000, 15000, 30000, 250000, 400000),
  ('ACEH', 'SABANG', 'SUKALAKSANA', '', '23522', 30000, 50000, 15000, 30000, 250000, 400000),
  ('ACEH', 'SABANG', 'JOHAN PAHLAWAN', '', '', 30000, 50000, 15000, 30000, 250000, 400000),
  ('ACEH', 'BANDA ACEH', 'BAITURRAHMAN', '', '23116', 30000, 45000, 15000, 30000, 200000, 350000),
  ('ACEH', 'BANDA ACEH', 'KUTA ALAM', '', '23121', 30000, 45000, 15000, 30000, 200000, 350000),
  ('SUMATERA UTARA', 'MEDAN', 'MEDAN BARU', '', '20154', 25000, 35000, 10000, 20000, 226000, 226000),
  ('SUMATERA UTARA', 'MEDAN', 'MEDAN KOTA', '', '20212', 25000, 35000, 10000, 20000, 226000, 226000),
  ('SUMATERA BARAT', 'PADANG', 'PADANG BARAT', '', '25111', 22000, 30000, 12000, 20000, 265000, 265000),
  ('RIAU', 'PEKANBARU', 'PEKANBARU KOTA', '', '28111', 24000, 35000, 12000, 20000, 250000, 250000),
  ('SUMATERA SELATAN', 'PALEMBANG', 'ILIR TIMUR I', '', '30111', 19000, 30000, 10000, 18000, 200000, 200000),
  ('LAMPUNG', 'BANDAR LAMPUNG', 'TANJUNG KARANG PUSAT', '', '35111', 19000, 25000, 8000, 15000, 150000, 150000),
  ('JAWA BARAT', 'BEKASI', 'BEKASI BARAT', '', '17133', 10000, 25000, 5000, 12000, 25000, 60000),
  ('JAWA BARAT', 'BEKASI', 'BEKASI TIMUR', '', '17111', 10000, 25000, 5000, 12000, 25000, 60000),
  ('JAWA BARAT', 'BANDUNG', 'BANDUNG WETAN', '', '40114', 18000, 25000, 7000, 12000, 45000, 60000),
  ('JAWA TENGAH', 'SEMARANG', 'SEMARANG TENGAH', '', '50132', 20000, 30000, 8000, 15000, 80000, 100000),
  ('DI YOGYAKARTA', 'YOGYAKARTA', 'GONDOKUSUMAN', '', '55221', 20000, 30000, 8000, 15000, 65000, 80000),
  ('JAWA TIMUR', 'SURABAYA', 'GENTENG', '', '60272', 20000, 30000, 8000, 15000, 100000, 130000),
  ('BALI', 'DENPASAR', 'DENPASAR SELATAN', '', '80224', 25000, 35000, 10000, 20000, 150000, 180000),
  ('NUSA TENGGARA BARAT', 'MATARAM', 'AMPENAN', '', '83114', 24000, 40000, 12000, 20000, 95000, 150000),
  ('NUSA TENGGARA TIMUR', 'KUPANG', 'ALAK', '', '85231', 40000, 60000, 15000, 25000, 105000, 180000),
  ('KALIMANTAN BARAT', 'PONTIANAK', 'PONTIANAK KOTA', '', '78121', 25000, 35000, 12000, 20000, 110000, 150000),
  ('KALIMANTAN SELATAN', 'BANJARMASIN', 'BANJARMASIN TENGAH', '', '70111', 25000, 35000, 12000, 20000, 120000, 150000),
  ('KALIMANTAN TIMUR', 'BALIKPAPAN', 'BALIKPAPAN KOTA', '', '76111', 30000, 40000, 12000, 20000, 160000, 220000),
  ('KALIMANTAN TIMUR', 'SAMARINDA', 'SAMARINDA KOTA', '', '75111', 30000, 40000, 12000, 22000, 170000, 250000),
  ('SULAWESI SELATAN', 'MAKASSAR', 'UJUNG PANDANG', '', '90111', 35000, 45000, 15000, 25000, 255000, 255000),
  ('SULAWESI UTARA', 'MANADO', 'WENANG', '', '95111', 40000, 50000, 18000, 30000, 260000, 350000),
  ('MALUKU', 'AMBON', 'SIRIMAU', '', '97121', 50000, 70000, 20000, 35000, 850000, 850000),
  ('PAPUA BARAT DAYA', 'SORONG', 'SORONG', '', '98414', 60000, 80000, 15000, 30000, 500000, 700000),
  ('PAPUA', 'JAYAPURA', 'ABEPURA', '', '99351', 70000, 100000, 10000, 25000, 895000, 895000),
  ('PAPUA SELATAN', 'MERAUKE', 'MERAUKE', '', '99611', 80000, 110000, 7400, 30000, 800000, 1000000),
  ('DKI JAKARTA', 'JAKARTA SELATAN', 'JAGAKARSA', 'JAGAKARSA', '12620', 9000, 15000, 5000, 10000, 20000, 45000),
  ('DKI JAKARTA', 'JAKARTA SELATAN', 'PASAR MINGGU', 'PASAR MINGGU', '12510', 9000, 15000, 5000, 10000, 20000, 45000),
  ('DKI JAKARTA', 'JAKARTA SELATAN', 'CILANDAK', 'CILANDAK BARAT', '12430', 9000, 15000, 5000, 10000, 20000, 45000),
  ('DKI JAKARTA', 'JAKARTA SELATAN', 'KEBAYORAN LAMA', 'KEBAYORAN LAMA UTARA', '12240', 9000, 15000, 5000, 10000, 20000, 45000),
  ('DKI JAKARTA', 'JAKARTA SELATAN', 'PANCORAN', 'KALIBATA', '12740', 9000, 15000, 5000, 10000, 20000, 45000),
  ('DKI JAKARTA', 'JAKARTA SELATAN', 'MAMPANG PRAPATAN', 'BANGKA', '12730', 9000, 15000, 5000, 10000, 20000, 45000),
  ('DKI JAKARTA', 'JAKARTA SELATAN', 'TEBET', 'TEBET BARAT', '12810', 9000, 15000, 5000, 10000, 20000, 45000),
  ('DKI JAKARTA', 'JAKARTA SELATAN', 'PESANGGRAHAN', 'BINTARO', '12330', 9000, 15000, 5000, 10000, 20000, 45000)
ON DUPLICATE KEY UPDATE
  `village` = VALUES(`village`),
  `regular_min` = VALUES(`regular_min`), `regular_max` = VALUES(`regular_max`),
  `cargo_min` = VALUES(`cargo_min`), `cargo_max` = VALUES(`cargo_max`),
  `instant_min` = VALUES(`instant_min`), `instant_max` = VALUES(`instant_max`);


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `amsterdam`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `store_settings` (
  `setting_key` varchar(100) NOT NULL,
  `setting_value` longtext NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`setting_key`),
  KEY `updated_by` (`updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `suppliers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `supplier_code` varchar(40) NOT NULL,
  `name` varchar(150) NOT NULL,
  `contact_name` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `supplier_code` (`supplier_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `purchase_orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `supplier_id` int(11) NOT NULL,
  `created_by` int(11) DEFAULT NULL,
  `status` enum('draft','ordered','received','cancelled') NOT NULL DEFAULT 'draft',
  `expected_at` date DEFAULT NULL,
  `subtotal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `supplier_id` (`supplier_id`),
  KEY `created_by` (`created_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `purchase_order_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `purchase_order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `ordered_quantity` int(11) NOT NULL,
  `received_quantity` int(11) NOT NULL DEFAULT 0,
  `unit_cost` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_order_id` (`purchase_order_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `inventory_movements` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `order_id` int(11) DEFAULT NULL,
  `purchase_order_id` int(11) DEFAULT NULL,
  `movement_type` enum('purchase','sale','adjustment','return') NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_cost` decimal(12,2) DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  KEY `user_id` (`user_id`),
  KEY `order_id` (`order_id`),
  KEY `purchase_order_id` (`purchase_order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `audit_logs` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(60) NOT NULL,
  `entity_type` varchar(60) NOT NULL,
  `entity_id` varchar(60) DEFAULT NULL,
  `details` longtext DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `entity_lookup` (`entity_type`,`entity_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `image_url`) VALUES
(1, 'Classic', 'Koleksi Classic Amsterdam Store.', NULL),
(2, 'Premium', 'Koleksi Premium Amsterdam Store.', NULL),
(3, 'Elite', 'Koleksi Elite Amsterdam Store.', NULL),
(4, 'Sport', 'Koleksi Sport Amsterdam Store.', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `finances`
--

CREATE TABLE `finances` (
  `id` int(11) NOT NULL,
  `transaction_type` enum('income','expense') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `description` text DEFAULT NULL,
  `transaction_date` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `finances`
--

INSERT INTO `finances` (`id`, `transaction_type`, `amount`, `description`, `transaction_date`, `created_at`) VALUES
(1, 'expense', 1500000.00, 'Beli bahan baku tumbler polos dari supplier', '2026-09-01', '2026-09-19 11:40:03'),
(2, 'income', 270000.00, 'Penjualan offline di Bekasi', '2026-09-05', '2026-09-19 11:40:03');

-- --------------------------------------------------------

--
-- Struktur dari tabel `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `customer_name` varchar(100) NOT NULL,
  `customer_email` varchar(150) NOT NULL,
  `customer_phone` varchar(30) NOT NULL,
  `order_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `total_amount` decimal(10,2) NOT NULL,
  `shipping_address` text NOT NULL,
  `shipping_method` varchar(30) NOT NULL DEFAULT 'regular',
  `shipping_cost` decimal(10,2) DEFAULT 0.00,
  `status` enum('pending','processing','shipped','completed','cancelled') DEFAULT 'pending',
  `tracking_number` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `shipments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `courier` varchar(60) NOT NULL,
  `tracking_number` varchar(100) NOT NULL,
  `status` enum('preparing','shipped','delivered') NOT NULL DEFAULT 'preparing',
  `shipping_cost` decimal(10,2) NOT NULL DEFAULT 0.00,
  `shipped_at` timestamp NULL DEFAULT NULL,
  `customer_confirmed_at` timestamp NULL DEFAULT NULL,
  `delivered_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_id` (`order_id`),
  KEY `tracking_number` (`tracking_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `selected_color` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('pending','success','failed') DEFAULT 'pending',
  `proof_mime` varchar(30) DEFAULT NULL,
  `proof_data` mediumblob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `sku` varchar(50) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `original_price` decimal(10,2) DEFAULT NULL,
  `cogs` decimal(10,2) NOT NULL,
  `stock` int(11) DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `weight` int(11) DEFAULT NULL COMMENT 'Berat dalam gram',
  `capacity` varchar(50) DEFAULT NULL,
  `material` varchar(100) DEFAULT NULL,
  `color` varchar(100) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `products`
--

INSERT INTO `products` (`id`, `sku`, `category_id`, `name`, `description`, `price`, `original_price`, `cogs`, `stock`, `weight`, `capacity`, `material`, `color`, `image_url`) VALUES
(1, 'AMS-CLX-500-NVY', 1, 'Amsterdam Classic 500ml', 'Tumbler stainless steel premium dengan lapisan vacuum insulation double-wall untuk menjaga minuman tetap segar.', 95000.00, 150000.00, 55000.00, 45, 500, '500ml', 'Stainless Steel 18/8', 'Navy Blue', NULL),
(2, 'AMS-PRM-750-GRN', 2, 'Amsterdam Premium 750ml', 'Kapasitas besar dengan teknologi insulasi terbaik untuk menemani petualanganmu seharian penuh.', 165000.00, NULL, 95000.00, 32, 750, '750ml', 'Stainless Steel 18/8', 'Forest Green', NULL),
(3, 'AMS-ELT-900-BLK', 3, 'Amsterdam Elite 900ml', 'Untuk para petualang sejati. Kapasitas 1 liter dengan ketahanan ekstra dan desain ergonomis.', 175000.00, NULL, 100000.00, 18, 900, '900ml', 'Stainless Steel 18/8', 'Matte Black', NULL),
(4, 'AMS-SLM-710-RGD', 1, 'Amsterdam Slim 710ml', 'Desain ramping yang muat di cup holder mobil. Pilihan sempurna untuk commuter dan traveler.', 224000.00, 185000.00, 125000.00, 56, 710, '710ml', 'Stainless Steel 18/8', 'Rose Gold', NULL),
(5, 'AMS-SPT-600-RED', 4, 'Amsterdam Sport 600ml', 'Dirancang khusus untuk aktivitas olahraga dengan tutup flip-top yang mudah dibuka satu tangan.', 150000.00, NULL, 85000.00, 40, 600, '600ml', 'Stainless Steel 18/8', 'Coral Red', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `returns`
--

CREATE TABLE `returns` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `request_type` enum('refund','exchange') NOT NULL DEFAULT 'refund',
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `reason` text NOT NULL,
  `proof_mime` varchar(30) DEFAULT NULL,
  `proof_data` mediumblob DEFAULT NULL,
  `status` enum('pending','approved','rejected','completed') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `google_sub` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `role` enum('super_admin','staff_gudang','customer') DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `phone`, `address`, `role`, `created_at`) VALUES
(1, 'Admin Amsterdam', 'admin@amsterdam.com', '$2y$10$BMJj6v1FlrsTTVNHC9tyf.oiZ.JEMTRfpB/70M4/cg8d.lVDB9p6K', '08123456789', 'Bekasi, Jawa Barat', 'super_admin', '2026-09-19 11:40:03'),
(2, 'Customer Satu', 'customer1@gmail.com', NULL, '08987654321', 'Jl. Sudirman No. 10, Jakarta', 'customer', '2026-09-19 11:40:03');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `finances`
--
ALTER TABLE `finances`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indeks untuk tabel `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indeks untuk tabel `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD KEY `category_id` (`category_id`);

--
-- Indeks untuk tabel `returns`
--
-- Primary and lookup indexes are defined in the table declaration.

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `google_sub` (`google_sub`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `finances`
--
ALTER TABLE `finances`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `returns`
--
ALTER TABLE `returns`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

CREATE TABLE `password_reset_codes` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `channel` enum('email','phone') NOT NULL,
  `code_hash` varchar(255) NOT NULL,
  `ip_hash` char(64) NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `consumed_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `reset_user_channel_created` (`user_id`,`channel`,`created_at`),
  KEY `reset_ip_created` (`ip_hash`,`created_at`),
  CONSTRAINT `password_reset_codes_user_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `employee_profiles` (
  `user_id` int(11) NOT NULL,
  `position` varchar(100) NOT NULL,
  `monthly_salary` decimal(15,2) NOT NULL,
  `work_days_per_week` tinyint(3) unsigned NOT NULL DEFAULT 5,
  `hired_at` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`user_id`),
  CONSTRAINT `employee_profiles_user_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `employee_profiles_work_days_chk` CHECK (`work_days_per_week` BETWEEN 1 AND 7),
  CONSTRAINT `employee_profiles_salary_chk` CHECK (`monthly_salary` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `attendance_records` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `employee_id` int(11) NOT NULL,
  `work_date` date NOT NULL,
  `check_in` time DEFAULT NULL,
  `check_out` time DEFAULT NULL,
  `status` enum('hadir','terlambat','izin','sakit','cuti','alpha') NOT NULL,
  `notes` varchar(500) DEFAULT NULL,
  `recorded_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `attendance_employee_date_unique` (`employee_id`,`work_date`),
  KEY `attendance_date_status_idx` (`work_date`,`status`),
  CONSTRAINT `attendance_employee_fk` FOREIGN KEY (`employee_id`) REFERENCES `employee_profiles` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `attendance_recorder_fk` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_history_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

ALTER TABLE `shipments`
  ADD CONSTRAINT `shipments_order_fk` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `returns`
--
ALTER TABLE `returns`
  ADD CONSTRAINT `returns_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

ALTER TABLE `purchase_orders`
  ADD CONSTRAINT `purchase_orders_supplier_fk` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`),
  ADD CONSTRAINT `purchase_orders_user_fk` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

ALTER TABLE `purchase_order_items`
  ADD CONSTRAINT `purchase_order_items_order_fk` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_order_items_product_fk` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

ALTER TABLE `inventory_movements`
  ADD CONSTRAINT `inventory_movements_product_fk` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `inventory_movements_user_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventory_movements_order_fk` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventory_movements_purchase_fk` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`) ON DELETE SET NULL;

ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_user_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

ALTER TABLE `store_settings`
  ADD CONSTRAINT `store_settings_user_fk` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
