-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.46 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.22.0.7382
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for damla_cv
CREATE DATABASE IF NOT EXISTS `damla_cv` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `damla_cv`;

-- Dumping structure for table damla_cv.bilgisayar_bilgisi
CREATE TABLE IF NOT EXISTS `bilgisayar_bilgisi` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `ad` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `seviye` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='pc info';

-- Dumping data for table damla_cv.bilgisayar_bilgisi: ~4 rows (approximately)
INSERT INTO `bilgisayar_bilgisi` (`id`, `user_id`, `ad`, `seviye`) VALUES
	(1, 1, 'word', 'iyi'),
	(2, 1, 'excel', 'iyi'),
	(3, 1, 'python', 'orta'),
	(4, 1, 'linux', 'orta');

-- Dumping structure for table damla_cv.egitim
CREATE TABLE IF NOT EXISTS `egitim` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `okul` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `bolum` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `baslangıc_yıl` int DEFAULT NULL,
  `bitis_yıl` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='egitim info';

-- Dumping data for table damla_cv.egitim: ~1 rows (approximately)
INSERT INTO `egitim` (`id`, `user_id`, `okul`, `bolum`, `baslangıc_yıl`, `bitis_yıl`) VALUES
	(1, 1, 'İstanbul Teknik Üniversitesi', 'Siber Güvenlik MYO', 2024, NULL);

-- Dumping structure for table damla_cv.hobiler
CREATE TABLE IF NOT EXISTS `hobiler` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `ad` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='hobi imfo';

-- Dumping data for table damla_cv.hobiler: ~3 rows (approximately)
INSERT INTO `hobiler` (`id`, `user_id`, `ad`) VALUES
	(1, 1, 'müzik dinleme'),
	(2, 1, 'bilardo'),
	(3, 1, 'sudoku çözmek');

-- Dumping structure for table damla_cv.tecrube
CREATE TABLE IF NOT EXISTS `tecrube` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `firma` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `rol` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `baslama_tarihi` date DEFAULT NULL,
  `bitis_tarihi` date DEFAULT NULL,
  `detay` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='tecrube info';

-- Dumping data for table damla_cv.tecrube: ~1 rows (approximately)
INSERT INTO `tecrube` (`id`, `user_id`, `firma`, `rol`, `baslama_tarihi`, `bitis_tarihi`, `detay`) VALUES
	(1, 1, 'İTÜ Bilgi İşlem ', 'Asistan Öğrenci', '2026-10-14', NULL, 'AO olarak vardiyalı çalısma');

-- Dumping structure for table damla_cv.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ad` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `soyad` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `telefon` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `sehir` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `resim_link` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='user info';

-- Dumping data for table damla_cv.users: ~1 rows (approximately)
INSERT INTO `users` (`id`, `ad`, `soyad`, `telefon`, `email`, `sehir`, `resim_link`) VALUES
	(1, 'Damla Nur', 'Çetinkaya', '0 5xx xxx xxxx', 'damla_email@gmail.com', 'İstanbul', 'damla_ves.jpg');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
