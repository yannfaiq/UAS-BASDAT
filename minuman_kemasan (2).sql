-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 28, 2025 at 08:06 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `minuman_kemasan`
--

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id_cart` int NOT NULL,
  `id_customer` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id_cart`, `id_customer`, `created_at`) VALUES
(1, 1, '2025-12-14 07:42:29');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id_cart_item` int NOT NULL,
  `id_cart` int NOT NULL,
  `id_product` int NOT NULL,
  `qty` int NOT NULL,
  `subtotal` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`id_cart_item`, `id_cart`, `id_product`, `qty`, `subtotal`) VALUES
(1, 1, 1, 5, 17500),
(2, 1, 5, 2, 12000);

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id_customer` int NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id_customer`, `nama`, `email`, `password`, `no_hp`, `created_at`) VALUES
(1, 'Andi Saputra', 'andi@gmail.com', '$2y$10$andiHashContoh', '081234567890', '2025-12-13 16:38:20'),
(2, 'Budi Santoso', 'budi@gmail.com', '$2y$10$budiHashContoh', '081234567891', '2025-12-13 16:38:20'),
(3, 'Citra Lestari', 'citra@gmail.com', '$2y$10$citraHashContoh', '081234567892', '2025-12-13 16:38:20');

--
-- Triggers `customers`
--
DELIMITER $$
CREATE TRIGGER `trg_email_validation` BEFORE INSERT ON `customers` FOR EACH ROW BEGIN
  IF NEW.email NOT LIKE '%@%' THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Email tidak valid';
  END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `customer_addresses`
--

CREATE TABLE `customer_addresses` (
  `id_address` int NOT NULL,
  `id_customer` int NOT NULL,
  `label` varchar(50) DEFAULT NULL,
  `nama_penerima` varchar(100) DEFAULT NULL,
  `no_hp_penerima` varchar(20) DEFAULT NULL,
  `alamat` text NOT NULL,
  `kecamatan` varchar(100) DEFAULT NULL,
  `kota` varchar(100) DEFAULT NULL,
  `provinsi` varchar(100) DEFAULT NULL,
  `kode_pos` varchar(10) DEFAULT NULL,
  `is_default` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `customer_addresses`
--

INSERT INTO `customer_addresses` (`id_address`, `id_customer`, `label`, `nama_penerima`, `no_hp_penerima`, `alamat`, `kecamatan`, `kota`, `provinsi`, `kode_pos`, `is_default`) VALUES
(1, 1, 'Rumah', 'Andi Saputra', '081234567890', 'Jl. Merpati No. 10', 'Cilandak', 'Jakarta Selatan', 'DKI Jakarta', '12430', 1),
(2, 2, 'Kantor', 'Budi Santoso', '081234567891', 'Jl. Sudirman Kav 5', 'Tanah Abang', 'Jakarta Pusat', 'DKI Jakarta', '10220', 1),
(3, 3, 'Kost', 'Citra Lestari', '081234567892', 'Jl. Dago Asri No. 4', 'Coblong', 'Bandung', 'Jawa Barat', '40135', 1),
(4, 1, 'Kantor Istri', 'Susi Susanti', '081299998888', 'Jl. Kebon Jeruk No. 1', 'Kebon Jeruk', 'Jakarta Barat', 'DKI Jakarta', '11530', 0);

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` int NOT NULL,
  `nama_kategori` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`) VALUES
(1, 'Teh'),
(2, 'Soda');

-- --------------------------------------------------------

--
-- Table structure for table `log_aktivitas`
--

CREATE TABLE `log_aktivitas` (
  `id_log` int NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `aksi` varchar(100) DEFAULT NULL,
  `tabel` varchar(50) DEFAULT NULL,
  `waktu` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `log_aktivitas`
--

INSERT INTO `log_aktivitas` (`id_log`, `username`, `aksi`, `tabel`, `waktu`) VALUES
(1, 'admin', 'INSERT PRODUCT', 'products', '2025-12-14 07:42:30'),
(2, 'kasir1', 'PROCESS ORDER', 'orders', '2025-12-14 07:42:30');

-- --------------------------------------------------------

--
-- Table structure for table `minuman`
--

CREATE TABLE `minuman` (
  `id_minuman` int NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `harga` int DEFAULT NULL,
  `stok` int DEFAULT NULL,
  `id_kategori` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `minuman`
--

INSERT INTO `minuman` (`id_minuman`, `nama`, `harga`, `stok`, `id_kategori`) VALUES
(1, 'Teh Botol', 5000, 100, 1),
(2, 'Coca Cola', 7000, 80, 2);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id_order` int NOT NULL,
  `id_customer` int NOT NULL,
  `id_address` int NOT NULL,
  `total_harga` int NOT NULL,
  `ongkir` int DEFAULT '0',
  `status` enum('pending','diproses','dikirim','selesai','dibatalkan') DEFAULT 'pending',
  `metode_pembayaran` enum('transfer','cod','ewallet') DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id_order`, `id_customer`, `id_address`, `total_harga`, `ongkir`, `status`, `metode_pembayaran`, `created_at`) VALUES
(1, 1, 1, 50000, 10000, 'selesai', 'transfer', '2025-12-14 01:00:00'),
(2, 2, 2, 35000, 15000, 'dikirim', 'ewallet', '2025-12-14 02:00:00'),
(3, 3, 3, 15000, 9000, 'pending', 'cod', '2025-12-14 03:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id_order_item` int NOT NULL,
  `id_order` int NOT NULL,
  `id_product` int NOT NULL,
  `qty` int NOT NULL,
  `harga_satuan` int NOT NULL,
  `subtotal` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id_order_item`, `id_order`, `id_product`, `qty`, `harga_satuan`, `subtotal`) VALUES
(1, 1, 1, 10, 3500, 35000),
(2, 1, 2, 5, 3000, 15000),
(3, 2, 3, 4, 5000, 20000),
(4, 2, 4, 5, 3000, 15000),
(5, 3, 2, 5, 3000, 15000);

--
-- Triggers `order_items`
--
DELIMITER $$
CREATE TRIGGER `trg_kembalikan_stok` AFTER DELETE ON `order_items` FOR EACH ROW BEGIN
    UPDATE products SET stok = stok + OLD.qty WHERE id_product = OLD.id_product;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_kurangi_stok` AFTER INSERT ON `order_items` FOR EACH ROW BEGIN
    UPDATE products SET stok = stok - NEW.qty WHERE id_product = NEW.id_product;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id_payment` int NOT NULL,
  `id_order` int NOT NULL,
  `total_bayar` int NOT NULL,
  `metode` enum('transfer','ewallet','cod') DEFAULT NULL,
  `payment_type` enum('cod','online') DEFAULT 'online',
  `status` enum('menunggu','berhasil','gagal') DEFAULT 'menunggu',
  `bukti_url` varchar(255) DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id_payment`, `id_order`, `total_bayar`, `metode`, `payment_type`, `status`, `bukti_url`, `paid_at`) VALUES
(1, 1, 60000, 'transfer', 'online', 'berhasil', 'bukti_trf_001.jpg', '2025-12-14 01:05:00'),
(2, 2, 50000, 'ewallet', 'online', 'berhasil', 'bukti_ewallet_002.jpg', '2025-12-14 02:05:00'),
(3, 3, 24000, 'cod', 'cod', 'menunggu', NULL, NULL);

--
-- Triggers `payments`
--
DELIMITER $$
CREATE TRIGGER `trg_auto_paid_at` BEFORE UPDATE ON `payments` FOR EACH ROW BEGIN
    IF NEW.status = 'berhasil' AND OLD.status != 'berhasil' THEN
        SET NEW.paid_at = CURRENT_TIMESTAMP;
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_auto_payment_type` BEFORE INSERT ON `payments` FOR EACH ROW BEGIN
    IF NEW.metode = 'cod' THEN
        SET NEW.payment_type = 'cod';
    ELSE
        SET NEW.payment_type = 'online';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id_product` int NOT NULL,
  `nama_product` varchar(100) NOT NULL,
  `harga` int NOT NULL,
  `stok` int DEFAULT '0',
  `deskripsi` text,
  `image_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id_product`, `nama_product`, `harga`, `stok`, `deskripsi`, `image_url`) VALUES
(1, 'Teh Pucuk Harum 350ml', 3500, 90, 'Teh melati dalam kemasan botol praktis.', 'teh_pucuk.jpg'),
(2, 'Le Minerale 600ml', 3000, 140, 'Air mineral pegunungan yang segar.', 'le_minerale.jpg'),
(3, 'Coca Cola 390ml', 5000, 76, 'Minuman bersoda rasa kola.', 'coca_cola.jpg'),
(4, 'Floridina Orange', 3000, 115, 'Minuman bulir jeruk asli.', 'floridina.jpg'),
(5, 'Ultra Milk Coklat 250ml', 6000, 200, 'Susu UHT rasa coklat.', 'ultra_coklat.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `shipments`
--

CREATE TABLE `shipments` (
  `id_shipment` int NOT NULL,
  `id_order` int NOT NULL,
  `ekspedisi` varchar(50) DEFAULT NULL,
  `resi` varchar(50) DEFAULT NULL,
  `status_pengiriman` enum('diproses','dikirim','diantar','diterima') DEFAULT 'diproses',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `shipments`
--

INSERT INTO `shipments` (`id_shipment`, `id_order`, `ekspedisi`, `resi`, `status_pengiriman`, `updated_at`) VALUES
(1, 1, 'JNE', 'JNE123456789', 'diterima', '2025-12-14 07:42:30'),
(2, 2, 'J&T', 'JP987654321', 'dikirim', '2025-12-14 07:42:30');

-- --------------------------------------------------------

--
-- Stand-in structure for view `transaksi`
-- (See below for the actual view)
--
CREATE TABLE `transaksi` (
`id_order` int
,`created_at` timestamp
,`id_customer` int
,`id_address` int
,`status` enum('pending','diproses','dikirim','selesai','dibatalkan')
,`metode_pembayaran` enum('transfer','cod','ewallet')
,`total_harga` int
,`ongkir` int
,`id_order_item` int
,`id_product` int
,`qty` int
,`harga_satuan` int
,`subtotal` int
);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','kasir','owner') NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `password`, `role`, `created_at`) VALUES
(6, 'admin', '$2y$10$adminhashcontoh', 'admin', '2025-12-13 16:36:00'),
(7, 'kasir1', '$2y$10$kasirhashcontoh', 'kasir', '2025-12-13 16:36:00'),
(8, 'owner', '$2y$10$ownerhashcontoh', 'owner', '2025-12-13 16:36:00');

--
-- Triggers `users`
--
DELIMITER $$
CREATE TRIGGER `trg_log_user_update` AFTER UPDATE ON `users` FOR EACH ROW BEGIN
  INSERT INTO log_aktivitas(username, aksi, tabel)
  VALUES (OLD.username, 'UPDATE USER', 'users');
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_laporan_minuman`
-- (See below for the actual view)
--
CREATE TABLE `view_laporan_minuman` (
`id_product` int
,`nama_product` varchar(100)
,`harga` int
,`stok` int
,`deskripsi` text
,`image_url` varchar(255)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_safe_customers`
-- (See below for the actual view)
--
CREATE TABLE `v_safe_customers` (
`id_customer` int
,`nama` varchar(100)
,`email` varchar(100)
,`no_hp` varchar(20)
);

-- --------------------------------------------------------

--
-- Structure for view `transaksi`
--
DROP TABLE IF EXISTS `transaksi`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `transaksi`  AS SELECT `o`.`id_order` AS `id_order`, `o`.`created_at` AS `created_at`, `o`.`id_customer` AS `id_customer`, `o`.`id_address` AS `id_address`, `o`.`status` AS `status`, `o`.`metode_pembayaran` AS `metode_pembayaran`, `o`.`total_harga` AS `total_harga`, `o`.`ongkir` AS `ongkir`, `oi`.`id_order_item` AS `id_order_item`, `oi`.`id_product` AS `id_product`, `oi`.`qty` AS `qty`, `oi`.`harga_satuan` AS `harga_satuan`, `oi`.`subtotal` AS `subtotal` FROM (`orders` `o` join `order_items` `oi` on((`o`.`id_order` = `oi`.`id_order`)))  ;

-- --------------------------------------------------------

--
-- Structure for view `view_laporan_minuman`
--
DROP TABLE IF EXISTS `view_laporan_minuman`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_laporan_minuman`  AS SELECT `products`.`id_product` AS `id_product`, `products`.`nama_product` AS `nama_product`, `products`.`harga` AS `harga`, `products`.`stok` AS `stok`, `products`.`deskripsi` AS `deskripsi`, `products`.`image_url` AS `image_url` FROM `products``products`  ;

-- --------------------------------------------------------

--
-- Structure for view `v_safe_customers`
--
DROP TABLE IF EXISTS `v_safe_customers`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_safe_customers`  AS SELECT `customers`.`id_customer` AS `id_customer`, `customers`.`nama` AS `nama`, `customers`.`email` AS `email`, `customers`.`no_hp` AS `no_hp` FROM `customers``customers`  ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id_cart`),
  ADD KEY `id_customer` (`id_customer`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id_cart_item`),
  ADD KEY `id_cart` (`id_cart`),
  ADD KEY `id_product` (`id_product`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id_customer`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `customer_addresses`
--
ALTER TABLE `customer_addresses`
  ADD PRIMARY KEY (`id_address`),
  ADD KEY `id_customer` (`id_customer`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  ADD PRIMARY KEY (`id_log`);

--
-- Indexes for table `minuman`
--
ALTER TABLE `minuman`
  ADD PRIMARY KEY (`id_minuman`),
  ADD KEY `idx_kategori` (`id_kategori`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id_order`),
  ADD KEY `id_customer` (`id_customer`),
  ADD KEY `id_address` (`id_address`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id_order_item`),
  ADD KEY `id_order` (`id_order`),
  ADD KEY `id_product` (`id_product`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id_payment`),
  ADD KEY `id_order` (`id_order`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id_product`);

--
-- Indexes for table `shipments`
--
ALTER TABLE `shipments`
  ADD PRIMARY KEY (`id_shipment`),
  ADD KEY `id_order` (`id_order`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id_cart` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id_cart_item` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id_customer` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `customer_addresses`
--
ALTER TABLE `customer_addresses`
  MODIFY `id_address` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  MODIFY `id_log` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `minuman`
--
ALTER TABLE `minuman`
  MODIFY `id_minuman` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id_order` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id_order_item` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id_payment` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id_product` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `shipments`
--
ALTER TABLE `shipments`
  MODIFY `id_shipment` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_ibfk_1` FOREIGN KEY (`id_customer`) REFERENCES `customers` (`id_customer`);

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`id_cart`) REFERENCES `carts` (`id_cart`),
  ADD CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`id_product`) REFERENCES `products` (`id_product`);

--
-- Constraints for table `customer_addresses`
--
ALTER TABLE `customer_addresses`
  ADD CONSTRAINT `customer_addresses_ibfk_1` FOREIGN KEY (`id_customer`) REFERENCES `customers` (`id_customer`);

--
-- Constraints for table `minuman`
--
ALTER TABLE `minuman`
  ADD CONSTRAINT `minuman_ibfk_1` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`id_customer`) REFERENCES `customers` (`id_customer`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`id_address`) REFERENCES `customer_addresses` (`id_address`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`id_order`) REFERENCES `orders` (`id_order`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`id_product`) REFERENCES `products` (`id_product`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`id_order`) REFERENCES `orders` (`id_order`);

--
-- Constraints for table `shipments`
--
ALTER TABLE `shipments`
  ADD CONSTRAINT `shipments_ibfk_1` FOREIGN KEY (`id_order`) REFERENCES `orders` (`id_order`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
