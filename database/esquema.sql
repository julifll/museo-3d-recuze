-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: museo_recuze_db
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `pieza3d`
--

DROP TABLE IF EXISTS `pieza3d`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pieza3d` (
  `id_pieza` int(11) NOT NULL AUTO_INCREMENT,
  `slug` varchar(40) NOT NULL,
  `nombre_pieza` varchar(100) NOT NULL,
  `categoria` varchar(50) NOT NULL,
  `resena_historica` text NOT NULL,
  `ruta_imagen` varchar(255) NOT NULL,
  `ruta_video` varchar(100) DEFAULT NULL,
  `codigo_qr` varchar(50) NOT NULL,
  `puntos` int(11) NOT NULL DEFAULT 50,
  `suma_puntos` tinyint(1) NOT NULL DEFAULT 0,
  `activa` tinyint(1) NOT NULL DEFAULT 1,
  `periodo` varchar(90) DEFAULT NULL,
  `material_original` varchar(90) DEFAULT NULL,
  `procedencia` varchar(90) DEFAULT NULL,
  `dimensiones` varchar(60) DEFAULT NULL,
  `fuente` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id_pieza`),
  UNIQUE KEY `codigo_qr` (`codigo_qr`),
  UNIQUE KEY `uq_pieza_slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `registrogamificacion`
--

DROP TABLE IF EXISTS `registrogamificacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `registrogamificacion` (
  `id_descubrimiento` int(11) NOT NULL AUTO_INCREMENT,
  `id_visitante` int(11) NOT NULL,
  `id_pieza` int(11) NOT NULL,
  `puntos_obtenidos` int(11) NOT NULL,
  `metodo` enum('qr','codigo_manual') NOT NULL DEFAULT 'codigo_manual',
  `fecha_hora` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_descubrimiento`),
  UNIQUE KEY `uq_visitante_pieza` (`id_visitante`,`id_pieza`),
  KEY `id_pieza` (`id_pieza`),
  CONSTRAINT `registrogamificacion_ibfk_1` FOREIGN KEY (`id_visitante`) REFERENCES `visitante` (`id_visitante`) ON DELETE CASCADE,
  CONSTRAINT `registrogamificacion_ibfk_2` FOREIGN KEY (`id_pieza`) REFERENCES `pieza3d` (`id_pieza`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=94 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `visitante`
--

DROP TABLE IF EXISTS `visitante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `visitante` (
  `id_visitante` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `apodo` varchar(40) NOT NULL,
  `lugar_residencia` varchar(100) NOT NULL,
  `edad` int(11) NOT NULL,
  `numero_identificacion` varchar(20) NOT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `grado` varchar(30) DEFAULT NULL,
  `autoriza_datos` tinyint(1) NOT NULL DEFAULT 0,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_visitante`),
  UNIQUE KEY `numero_identificacion` (`numero_identificacion`),
  UNIQUE KEY `uq_visitante_apodo` (`apodo`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-21 11:24:55
