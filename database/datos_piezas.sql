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
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Dumping data for table `pieza3d`
--

LOCK TABLES `pieza3d` WRITE;
/*!40000 ALTER TABLE `pieza3d` DISABLE KEYS */;
INSERT INTO `pieza3d` VALUES (1,'punta-baston-ave','Punta de bastón con figura de ave','Orfebrería','Los y las orfebres de este periodo, solían hacer artefactos macizos, gruesos y pesados.\r\nEl original es un remate de bastón con forma que combina varias aves: cresta de paujil, pico de ibis y cuerpo de pato. Esta ave solo existe en la cosmovisión Zenú.\r\n','imagenes/punta-baston-ave.jpg',NULL,'AVE-47',50,0,1,'Zenú Temprano, 200 a.C. – 1000 d.C.','Orfebrería','Colombia','6,5 cm de alto × 5,1 cm de ancho','Museo del Oro, Banco de la República · Registro O18285 («Remate de bastón horizontal zoomorfo»)'),(2,'punta-baston-caiman','Punta de bastón con figura de caimán','Orfebrería','El remate original elaborado en la técnica de orfebrería representa un remate de bastón con figura de caimán.\r\nEn la cultura zenú había mucho interés por la representación del mundo anfibio, puesto que debían estar preparados tanto para los tiempos de sequía como para cuando llegara la inundación. \r\nEn los remates de bastón y adornos para el cuerpo los mamíferos, reptiles y peces son menos comunes. ','imagenes/punta-baston-caiman.jpg','videos/punta-baston-caiman.mp4','CAI-83',50,1,1,'Llanuras del Caribe - Zenú Temprano 200 a.C. - 1000 d.C.','Orfebrería','Majagual',NULL,'Museo del Oro, Banco de la República · Registro O07505 («Remate de bastón horizontal zoomorfo»).'),(3,'cilindro-tatuajes','Cilindro para tatuajes','Cerámica','Las aves ocuparon un lugar destacado en la cultura Zenú y en su representación suelen combinar varias especies como paujiles, palomas, búhos, gallinetas, garzas, ibis, carraos, espátulas, cormoranes y patos.\r\n\r\nSi se observa con atención el cilindro, al pasarlo por tinta, el tatuaje que deja es de forma de ave de espátulas rosadas.','imagenes/cilindro-tatuajes.jpg',NULL,'TAT-29',50,0,1,NULL,'Cerámica',NULL,NULL,'Libro Museo del Oro Zenú, Banco de la República pág. 39 - 42'),(4,'colgante-figura','Colgante Antropomorfo','Orfebrería','En la orfebrería del Caribe colombiano aparecen seres con figura humana (antropomorfa) con un tocado bifurcado sobre la cabeza.\r\nEsta pieza es un pequeño dije con una figura femenina cuyo tocado representa dos aves. Es interesante, porque hay en la Colección arqueológica muchas figuras del Zenú con tocado de plumas, y solo en muy pocas las plumas se muestran como aves.\r\n','imagenes/colgante-figura.jpg',NULL,'FIG-61',50,1,1,'Llanuras del Caribe - Zenú Temprano\r\n200 a.C. - 1000 d.C.','Orfebrería','Colombia','3,5 cm de alto × 2,8 cm de ancho','Museo del Oro, Banco de la República · Registro O01870 («COLGANTE Antropomorfo (Con figuras zoomorfas)»)'),(5,'colgante-flecha','Colgante con cuerpo anfibio (Colgante flecha)','Orfebrería','En la orfebrería del Caribe colombiano aparecen seres con figura humana (antropomorfa) con un tocado bifurcado sobre la cabeza.\r\nEstos colgantes muestran rostros humanos, cuerpos de langosta o camarón y en ocasiones extremidades de rana, que los convierten en personajes anfibios.','imagenes/colgante-flecha.jpg',NULL,'FLE-15',50,1,1,'Entre 1100 y 1700 de nuestra era.','Orfebrería','Serranía de San Jacinto y Bajo Magdalena','','Libro Museo del Oro Zenú, Banco de la República pág. 51-52.'),(6,'orejera-semicircular','Orejera semicircular','Orfebrería','Esta orejera semicircular de filigrana, fue elaborada con la técnica de la cera perdida: el orfebre modelaba la pieza en cera de abejas, la cubría con un molde de arcilla, derretía la cera y vertía el metal fundido en ese espacio. \r\nEstas orejeras semicirculares fueron elaboradas durante casi dos mil años por diversas sociedades de las sabanas del Caribe.\r\n','imagenes/orejera-semicircular.jpg','videos/orejera-semicircular.mp4','ORE-72',50,1,1,'Llanuras del Caribe - Zenú Temprano\r\n200 a.C. - 1000 d.C.','Orfebrería (tumbaga, una aleación de oro y cobre)','Colosó','9,0 cm de alto × 11,1 cm de ancho','Museo del Oro, Banco de la República · Registro O33621 («Orejera Semicircular»).'),(7,'zoomorfa-espirales','Colgante zoomorfo con espirales','Orfebrería','Este colgante representa la figura de un oso hormiguero, el cual resulta llamativo porque el orfebre decidió convertir su pelamen en atractivas espirales e insistir en su cola y hocico, pero no en su lengua.','imagenes/zoomorfa-espirales.jpg',NULL,'ESP-58',50,1,1,'Llanuras del Caribe - Zenú Temprano\r\n200 a.C. - 1000 d.C.','Orfebrería (Fundición a la cera perdida con núcleo abierto)','Puerto Escondido','5,5 cm de alto × 2,0 cm de ancho','Museo del Oro, Banco de la República · Registro O21134 («COLGANTE Zoomorfo»).'),(8,'zoomorfa-tubo','Remate encuentro entre caimán y felino.','Orfebrería','Este remate muestra la interacción entre dos especies. Representa el encuentro entre un felino y un caimán. Se observa la forma del felino posado sobre el dorso del lagarto y clavando su mandíbula en el caimán. Demostrando la eficacia del jaguar como depredador, inclusive en medios acuáticos.','imagenes/zoomorfa-tubo.jpg',NULL,'TUB-19',50,1,1,'1000 DC - 1600 DC','Orfebrería','','4,6 cm de alto × 6,1 cm de ancho','Libro Museo del Oro Zenú, Banco de la República pág. 37-38.');
/*!40000 ALTER TABLE `pieza3d` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-21 11:27:34
