-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Mar 03, 2026 at 09:08 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `AgriTechDB`
--
CREATE DATABASE IF NOT EXISTS `AgriTechDB` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `AgriTechDB`;

-- --------------------------------------------------------

--
-- Table structure for table `Crop`
--

CREATE TABLE `Crop` (
  `CropID` int(11) NOT NULL,
  `CropName` varchar(50) NOT NULL,
  `Variety` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Crop`
--

INSERT INTO `Crop` (`CropID`, `CropName`, `Variety`) VALUES
(1, 'Maize', 'Hybrid H1'),
(2, 'Wheat', 'Wheat V2'),
(3, 'Beans', 'Bean V1');

-- --------------------------------------------------------

--
-- Table structure for table `Field`
--

CREATE TABLE `Field` (
  `FieldID` int(11) NOT NULL,
  `FieldName` varchar(50) NOT NULL,
  `SizeInAcres` decimal(5,2) NOT NULL,
  `Location` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Field`
--

INSERT INTO `Field` (`FieldID`, `FieldName`, `SizeInAcres`, `Location`) VALUES
(1, 'Field A', 5.50, 'North Farm'),
(2, 'Field B', 3.00, 'East Farm'),
(3, 'Field C', 4.25, 'West Farm');

-- --------------------------------------------------------

--
-- Table structure for table `Harvest`
--

CREATE TABLE `Harvest` (
  `HarvestID` int(11) NOT NULL,
  `PlantingID` int(11) DEFAULT NULL,
  `HarvestDate` date NOT NULL,
  `YieldInKg` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Harvest`
--

INSERT INTO `Harvest` (`HarvestID`, `PlantingID`, `HarvestDate`, `YieldInKg`) VALUES
(1, 1, '2026-04-10', 2500.50),
(2, 2, '2026-05-05', 1800.75),
(3, 3, '2026-04-25', 950.00);

-- --------------------------------------------------------

--
-- Table structure for table `Planting`
--

CREATE TABLE `Planting` (
  `PlantingID` int(11) NOT NULL,
  `FieldID` int(11) DEFAULT NULL,
  `CropID` int(11) DEFAULT NULL,
  `PlantingDate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Planting`
--

INSERT INTO `Planting` (`PlantingID`, `FieldID`, `CropID`, `PlantingDate`) VALUES
(1, 1, 1, '2026-01-10'),
(2, 2, 2, '2026-01-15'),
(3, 3, 3, '2026-01-20');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Crop`
--
ALTER TABLE `Crop`
  ADD PRIMARY KEY (`CropID`);

--
-- Indexes for table `Field`
--
ALTER TABLE `Field`
  ADD PRIMARY KEY (`FieldID`);

--
-- Indexes for table `Harvest`
--
ALTER TABLE `Harvest`
  ADD PRIMARY KEY (`HarvestID`),
  ADD KEY `PlantingID` (`PlantingID`);

--
-- Indexes for table `Planting`
--
ALTER TABLE `Planting`
  ADD PRIMARY KEY (`PlantingID`),
  ADD KEY `FieldID` (`FieldID`),
  ADD KEY `CropID` (`CropID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Harvest`
--
ALTER TABLE `Harvest`
  ADD CONSTRAINT `Harvest_ibfk_1` FOREIGN KEY (`PlantingID`) REFERENCES `Planting` (`PlantingID`);

--
-- Constraints for table `Planting`
--
ALTER TABLE `Planting`
  ADD CONSTRAINT `Planting_ibfk_1` FOREIGN KEY (`FieldID`) REFERENCES `Field` (`FieldID`),
  ADD CONSTRAINT `Planting_ibfk_2` FOREIGN KEY (`CropID`) REFERENCES `Crop` (`CropID`);
--
-- Database: `FarmFinanceDB`
--
CREATE DATABASE IF NOT EXISTS `FarmFinanceDB` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `FarmFinanceDB`;

-- --------------------------------------------------------

--
-- Table structure for table `Inventory`
--

CREATE TABLE `Inventory` (
  `ProductID` int(11) NOT NULL,
  `ProductName` varchar(60) NOT NULL,
  `CurrentStock` int(11) NOT NULL,
  `ValuePerUnit` decimal(10,2) NOT NULL,
  `VersionNo` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Inventory`
--

INSERT INTO `Inventory` (`ProductID`, `ProductName`, `CurrentStock`, `ValuePerUnit`, `VersionNo`) VALUES
(1, 'Wheat', -6900, 50.00, 2),
(2, 'Maize', 1500, 40.00, 1),
(3, 'Beans', 800, 90.00, 1),
(4, 'Rice', 1200, 110.00, 1),
(5, 'Sorghum', 600, 55.00, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Inventory`
--
ALTER TABLE `Inventory`
  ADD PRIMARY KEY (`ProductID`),
  ADD UNIQUE KEY `ProductName` (`ProductName`);
--
-- Database: `FarmMaintenanceDB`
--
CREATE DATABASE IF NOT EXISTS `FarmMaintenanceDB` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `FarmMaintenanceDB`;

-- --------------------------------------------------------

--
-- Table structure for table `Equipment`
--

CREATE TABLE `Equipment` (
  `AssetID` int(11) NOT NULL,
  `AssetName` varchar(50) NOT NULL,
  `PurchaseDate` date NOT NULL,
  `HoursUsed` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Equipment`
--

INSERT INTO `Equipment` (`AssetID`, `AssetName`, `PurchaseDate`, `HoursUsed`) VALUES
(1, 'Tractor X100', '2023-01-15', 120),
(2, 'Harvester H200', '2022-03-10', 980),
(3, 'Plough P300', '2024-02-20', 60),
(4, 'Sprayer S400', '2021-11-05', 540),
(5, 'Seeder SD500', '2023-06-12', 210),
(6, 'Trailer T600', '2020-08-18', 300),
(7, 'Irrigation Pump IP700', '2022-09-02', 75),
(8, 'Baler B800', '2021-04-22', 410),
(9, 'Cultivator C900', '2024-01-08', 35),
(10, 'Generator G1000', '2019-12-01', 650);

-- --------------------------------------------------------

--
-- Table structure for table `MaintenanceRecords`
--

CREATE TABLE `MaintenanceRecords` (
  `RecordID` int(11) NOT NULL,
  `AssetID` int(11) NOT NULL,
  `MechanicID` int(11) NOT NULL,
  `ServiceDate` datetime NOT NULL,
  `Cost` decimal(8,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `MaintenanceRecords`
--

INSERT INTO `MaintenanceRecords` (`RecordID`, `AssetID`, `MechanicID`, `ServiceDate`, `Cost`) VALUES
(1, 1, 4, '2026-01-05 10:30:00', 2500.00),
(2, 2, 1, '2026-01-12 09:00:00', 6000.00),
(3, 3, 4, '2026-01-18 14:15:00', 1200.00),
(4, 4, 2, '2026-01-20 11:45:00', 3400.75),
(5, 5, 6, '2026-01-25 08:20:00', 2100.00),
(6, 6, 5, '2026-02-01 16:10:00', 1500.00),
(7, 7, 3, '2026-02-03 13:00:00', 900.00),
(8, 8, 7, '2026-02-05 09:40:00', 4600.00),
(9, 9, 10, '2026-02-07 12:25:00', 700.00);

-- --------------------------------------------------------

--
-- Table structure for table `Mechanics`
--

CREATE TABLE `Mechanics` (
  `MechanicID` int(11) NOT NULL,
  `FullName` varchar(60) NOT NULL,
  `Specialty` varchar(50) NOT NULL,
  `Phone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Mechanics`
--

INSERT INTO `Mechanics` (`MechanicID`, `FullName`, `Specialty`, `Phone`) VALUES
(1, 'John Mwangi', 'Engine Repair', '0700000001'),
(2, 'Mary Achieng', 'Hydraulics', '0700000002'),
(3, 'Peter Otieno', 'Electrical', '0700000003'),
(4, 'Jane Wambui', 'General Service', '0700000004'),
(5, 'Ali Hassan', 'Welding', '0700000005'),
(6, 'Grace Njeri', 'Diagnostics', '0700000006'),
(7, 'Brian Kimani', 'Transmission', '0700000007'),
(8, 'Faith Mutua', 'Tire & Wheels', '0700000008'),
(9, 'Samuel Kiptoo', 'Fuel Systems', '0700000009'),
(10, 'Linet Chebet', 'Maintenance Planning', '0700000010');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Equipment`
--
ALTER TABLE `Equipment`
  ADD PRIMARY KEY (`AssetID`),
  ADD KEY `idx_equipment_hoursused` (`HoursUsed`);

--
-- Indexes for table `MaintenanceRecords`
--
ALTER TABLE `MaintenanceRecords`
  ADD PRIMARY KEY (`RecordID`),
  ADD KEY `AssetID` (`AssetID`),
  ADD KEY `MechanicID` (`MechanicID`),
  ADD KEY `idx_maint_servicedate` (`ServiceDate`);

--
-- Indexes for table `Mechanics`
--
ALTER TABLE `Mechanics`
  ADD PRIMARY KEY (`MechanicID`),
  ADD KEY `idx_mechanics_specialty` (`Specialty`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `MaintenanceRecords`
--
ALTER TABLE `MaintenanceRecords`
  ADD CONSTRAINT `MaintenanceRecords_ibfk_1` FOREIGN KEY (`AssetID`) REFERENCES `Equipment` (`AssetID`),
  ADD CONSTRAINT `MaintenanceRecords_ibfk_2` FOREIGN KEY (`MechanicID`) REFERENCES `Mechanics` (`MechanicID`);
--
-- Database: `HospitalDB`
--
CREATE DATABASE IF NOT EXISTS `HospitalDB` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `HospitalDB`;

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `id` int(11) NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `id_number` varchar(20) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `diagnosis` varchar(100) DEFAULT NULL,
  `drug` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`id`, `first_name`, `last_name`, `id_number`, `gender`, `diagnosis`, `drug`) VALUES
(1, 'samson', 'musyoka', '56789000987665', 'Male', 'malaria', 'paracitamal'),
(2, 'samson', 'musyoka', '56789000987665', 'Male', 'malaria', 'paracitamal'),
(3, 'samson', 'musyoka', '56789000987665', 'Male', 'malaria', 'paracitamal'),
(4, 'faith', 'mutheu', '56789000987669', 'Female', 'reque', 'maramoja'),
(5, 'faith', 'mutheu', '56789000987669', 'Female', 'reque', 'maramoja'),
(6, 'faith', 'mutheu', '56789000987669', 'Female', 'reque', 'maramoja'),
(7, 'faith', 'mutheu', '56789000987669', 'Female', 'reque', 'maramoja');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
--
-- Database: `MalariaDB`
--
CREATE DATABASE IF NOT EXISTS `MalariaDB` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `MalariaDB`;

-- --------------------------------------------------------

--
-- Table structure for table `registration`
--

CREATE TABLE `registration` (
  `id` int(11) NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `second_name` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `registration`
--
ALTER TABLE `registration`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `registration`
--
ALTER TABLE `registration`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- Database: `MalariaResearch`
--
CREATE DATABASE IF NOT EXISTS `MalariaResearch` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `MalariaResearch`;

-- --------------------------------------------------------

--
-- Table structure for table `members`
--

CREATE TABLE `members` (
  `id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `second_name` varchar(50) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `age` int(11) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `members`
--

INSERT INTO `members` (`id`, `first_name`, `second_name`, `phone`, `gender`, `age`, `password`) VALUES
(1, 'samson', 'musyoka', '0742956666', 'Male', 98, '$2y$10$M43UOvYvHpUVq6O30YCgOupWosW1XtIIh4IeuHmq.aT/4g2FZ2lCO'),
(2, 'samson', 'musyoka', '0742956666', 'Male', 98, '$2y$10$0twdzsvMXswWGU9NZ//0z.W6JmGrAdPx2Vs1Dde1lZ7I68u15Hs4O'),
(3, 'samson', 'musyoka', '0742956666', 'Male', 98, '$2y$10$nOmGzXaE2NrEEgSda8v/g.s0z1D91oNFF39lBU5MTXFrYJ9JRXl6G');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `members`
--
ALTER TABLE `members`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `members`
--
ALTER TABLE `members`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- Database: `PatientData`
--
CREATE DATABASE IF NOT EXISTS `PatientData` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `PatientData`;

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `id` int(11) NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `id_number` varchar(20) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `diagnosis` varchar(100) DEFAULT NULL,
  `drug` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`id`, `first_name`, `last_name`, `id_number`, `gender`, `diagnosis`, `drug`) VALUES
(1, 'samson', 'musyoka', '56789000987665', 'Male', 'malaria', 'paracitamal'),
(2, 'samson', 'musyoka', '56789000987665', 'Male', 'malaria', 'paracitamal'),
(3, 'samson', 'musyoka', '56789000987665', 'Male', 'malaria', 'paracitamal'),
(4, 'faith', 'mutheu', '56789000987669', 'Female', 'reque', 'maramoja'),
(5, 'genetra', 'mustspl', '56789000987689', 'Male', 'ddff', 'paracitamal'),
(6, 'genetra', 'mustspl', '56789000987689', 'Male', 'ddff', 'paracitamal'),
(7, 'catherine', 'musk', '5678900098767887', 'Female', 'ddff', 'dfggh');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
--
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Table structure for table `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(11) NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Table structure for table `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Table structure for table `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Table structure for table `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Table structure for table `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Table structure for table `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Table structure for table `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

--
-- Dumping data for table `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"PatientData\",\"table\":\"patients\"},{\"db\":\"MalariaResearch\",\"table\":\"members\"},{\"db\":\"HospitalDB\",\"table\":\"patients\"},{\"db\":\"\",\"table\":\"Inventory\"}]');

-- --------------------------------------------------------

--
-- Table structure for table `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Table structure for table `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Table structure for table `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data for table `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2026-03-03 07:15:40', '{\"Console\\/Mode\":\"show\",\"Console\\/Height\":0}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Table structure for table `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indexes for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indexes for table `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indexes for table `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indexes for table `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indexes for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indexes for table `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indexes for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indexes for table `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indexes for table `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indexes for table `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indexes for table `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indexes for table `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indexes for table `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `school_db`
--
CREATE DATABASE IF NOT EXISTS `school_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `school_db`;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `test`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
