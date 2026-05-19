-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: hirata_mantenimiento_v2
-- ------------------------------------------------------
-- Server version	8.4.3

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `categorias_impresora`
--

DROP TABLE IF EXISTS `categorias_impresora`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias_impresora` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nombre_categoria` varchar(50) NOT NULL,
  PRIMARY KEY (`id_categoria`),
  UNIQUE KEY `nombre_categoria` (`nombre_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias_impresora`
--

LOCK TABLES `categorias_impresora` WRITE;
/*!40000 ALTER TABLE `categorias_impresora` DISABLE KEYS */;
INSERT INTO `categorias_impresora` VALUES (3,'Cabezales de Impresión'),(1,'Insumos y Consumibles'),(5,'Placas Lógicas'),(4,'Rodillos y Fusores'),(2,'Tinta y Tóner');
/*!40000 ALTER TABLE `categorias_impresora` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorias_pc`
--

DROP TABLE IF EXISTS `categorias_pc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias_pc` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nombre_categoria` varchar(50) NOT NULL,
  PRIMARY KEY (`id_categoria`),
  UNIQUE KEY `nombre_categoria` (`nombre_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias_pc`
--

LOCK TABLES `categorias_pc` WRITE;
/*!40000 ALTER TABLE `categorias_pc` DISABLE KEYS */;
INSERT INTO `categorias_pc` VALUES (1,'Componentes y Hardware');
/*!40000 ALTER TABLE `categorias_pc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `checklist_impresora`
--

DROP TABLE IF EXISTS `checklist_impresora`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `checklist_impresora` (
  `id_mantencion_impresora` int NOT NULL,
  `limpieza_interna` tinyint(1) DEFAULT '0',
  `cambio_tinta` tinyint(1) DEFAULT '0',
  `actualizacion_firmware` tinyint(1) DEFAULT '0',
  `cambio_piezas` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id_mantencion_impresora`),
  CONSTRAINT `checklist_impresora_ibfk_1` FOREIGN KEY (`id_mantencion_impresora`) REFERENCES `mantencion_impresora` (`id_mantencion_impresora`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `checklist_impresora`
--

LOCK TABLES `checklist_impresora` WRITE;
/*!40000 ALTER TABLE `checklist_impresora` DISABLE KEYS */;
INSERT INTO `checklist_impresora` VALUES (9,0,1,1,0),(10,0,1,0,0),(12,0,1,1,0),(13,1,1,1,0),(14,0,1,1,0),(15,0,0,1,0);
/*!40000 ALTER TABLE `checklist_impresora` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `checklist_pc`
--

DROP TABLE IF EXISTS `checklist_pc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `checklist_pc` (
  `id_mantencion_pc` int NOT NULL,
  `limpieza_interna` tinyint(1) DEFAULT '0',
  `verificacion_ram` tinyint(1) DEFAULT '0',
  `actualizacion_so` tinyint(1) DEFAULT '0',
  `cambio_piezas` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id_mantencion_pc`),
  CONSTRAINT `checklist_pc_ibfk_1` FOREIGN KEY (`id_mantencion_pc`) REFERENCES `mantencion_pc` (`id_mantencion_pc`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `checklist_pc`
--

LOCK TABLES `checklist_pc` WRITE;
/*!40000 ALTER TABLE `checklist_pc` DISABLE KEYS */;
INSERT INTO `checklist_pc` VALUES (9,0,1,1,0),(10,0,0,0,1),(12,1,0,1,0),(13,1,0,0,0),(14,1,1,1,1);
/*!40000 ALTER TABLE `checklist_pc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipos_impresora`
--

DROP TABLE IF EXISTS `equipos_impresora`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipos_impresora` (
  `id_impresora` int NOT NULL AUTO_INCREMENT,
  `marca` varchar(50) NOT NULL,
  `modelo` varchar(50) DEFAULT NULL,
  `tipo` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_impresora`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipos_impresora`
--

LOCK TABLES `equipos_impresora` WRITE;
/*!40000 ALTER TABLE `equipos_impresora` DISABLE KEYS */;
INSERT INTO `equipos_impresora` VALUES (1,'Epson','EcoTank L3250','Inyección de tinta');
/*!40000 ALTER TABLE `equipos_impresora` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipos_pc`
--

DROP TABLE IF EXISTS `equipos_pc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipos_pc` (
  `id_pc` int NOT NULL AUTO_INCREMENT,
  `procesador` varchar(50) NOT NULL,
  `ram` varchar(50) NOT NULL,
  `almacenamiento` varchar(50) NOT NULL,
  `pantalla` varchar(50) NOT NULL,
  `mouse` varchar(50) NOT NULL,
  `sistema_operativo` varchar(50) NOT NULL,
  PRIMARY KEY (`id_pc`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipos_pc`
--

LOCK TABLES `equipos_pc` WRITE;
/*!40000 ALTER TABLE `equipos_pc` DISABLE KEYS */;
INSERT INTO `equipos_pc` VALUES (1,'Intel Core i5','8GB','SSD 500GB','LG 24\"','Genérico','Windows 11 Pro');
/*!40000 ALTER TABLE `equipos_pc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventario_impresora`
--

DROP TABLE IF EXISTS `inventario_impresora`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventario_impresora` (
  `id_repuesto` int NOT NULL AUTO_INCREMENT,
  `id_categoria` int NOT NULL,
  `codigo_sku` varchar(50) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `compatibilidad` text,
  `tipo_insumo` varchar(20) DEFAULT 'Original',
  `unidad_medida` varchar(20) DEFAULT 'Unidades',
  `estado_pieza` varchar(50) DEFAULT NULL,
  `precio_compra` decimal(10,2) NOT NULL,
  `stock_actual` int NOT NULL,
  `stock_critico` int NOT NULL,
  `activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_repuesto`),
  UNIQUE KEY `codigo_sku` (`codigo_sku`),
  KEY `id_categoria` (`id_categoria`),
  CONSTRAINT `inventario_impresora_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias_impresora` (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario_impresora`
--

LOCK TABLES `inventario_impresora` WRITE;
/*!40000 ALTER TABLE `inventario_impresora` DISABLE KEYS */;
INSERT INTO `inventario_impresora` VALUES (1,1,'SKU-IMP01','Tinta Negra Epson','Epson L Series','Tinta','Unidades','Nuevo',8500.00,1,3,0),(2,1,'SKU-IMP02','Rodillo de Arrastre','Universal HP','Repuesto','Unidades','Nuevo',12000.00,8,2,1),(3,1,'SKU-IMP03','Cabezal de Impresión','Canon PIXMA','Repuesto','Unidades','Nuevo',35000.00,15,1,1);
/*!40000 ALTER TABLE `inventario_impresora` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventario_pc`
--

DROP TABLE IF EXISTS `inventario_pc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventario_pc` (
  `id_repuesto` int NOT NULL AUTO_INCREMENT,
  `id_categoria` int NOT NULL,
  `codigo_sku` varchar(50) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `unidad_medida` varchar(20) DEFAULT 'Unidades',
  `estado_pieza` varchar(20) DEFAULT 'Nuevo',
  `precio_compra` decimal(10,2) NOT NULL,
  `stock_actual` int NOT NULL,
  `stock_critico` int NOT NULL,
  `activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_repuesto`),
  UNIQUE KEY `codigo_sku` (`codigo_sku`),
  KEY `id_categoria` (`id_categoria`),
  CONSTRAINT `inventario_pc_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias_pc` (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario_pc`
--

LOCK TABLES `inventario_pc` WRITE;
/*!40000 ALTER TABLE `inventario_pc` DISABLE KEYS */;
INSERT INTO `inventario_pc` VALUES (2,1,'Sku-01','Ram','Unidades','Nuevo',99999.00,1,2,1),(3,1,'Sku-02','CPU','Unidades','Nuevo',1111111.00,38,2,1),(4,1,'Sku-003','SSD-1TB','Unidades','Nuevo',99000.00,2,2,0),(8,1,'Sku-004','pepe','Unidades','Nuevo',99000.00,10,2,1);
/*!40000 ALTER TABLE `inventario_pc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mantencion_impresora`
--

DROP TABLE IF EXISTS `mantencion_impresora`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mantencion_impresora` (
  `id_mantencion_impresora` int NOT NULL AUTO_INCREMENT,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `tipo_mantenimiento` varchar(50) NOT NULL,
  `estado_trabajo` varchar(50) NOT NULL,
  `condicion_equipo` varchar(50) DEFAULT NULL,
  `detalle` text,
  `rut_tecnico` varchar(12) NOT NULL,
  `id_impresora` int NOT NULL,
  PRIMARY KEY (`id_mantencion_impresora`),
  KEY `rut_tecnico` (`rut_tecnico`),
  KEY `id_impresora` (`id_impresora`),
  CONSTRAINT `mantencion_impresora_ibfk_1` FOREIGN KEY (`rut_tecnico`) REFERENCES `tecnicos` (`rut_tecnico`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `mantencion_impresora_ibfk_2` FOREIGN KEY (`id_impresora`) REFERENCES `equipos_impresora` (`id_impresora`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mantencion_impresora`
--

LOCK TABLES `mantencion_impresora` WRITE;
/*!40000 ALTER TABLE `mantencion_impresora` DISABLE KEYS */;
INSERT INTO `mantencion_impresora` VALUES (9,'2026-05-17','2026-05-17','Correctivo','Finalizado','Operativo con Observaciones','','11111111-1',1),(10,'2026-05-17','2026-05-17','Preventivo','Finalizado','Operativo','','11111111-1',1),(12,'2026-05-17',NULL,'Preventivo','En Taller','Operativo','','11111111-1',1),(13,'2026-05-17',NULL,'Preventivo','En Taller','Operativo','','11111111-1',1),(14,'2026-05-17',NULL,'Preventivo','En Taller','Operativo con Observaciones','','11111111-1',1),(15,'2026-05-17','2026-05-17','Preventivo','Finalizado','Operativo','','11111111-1',1);
/*!40000 ALTER TABLE `mantencion_impresora` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mantencion_pc`
--

DROP TABLE IF EXISTS `mantencion_pc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mantencion_pc` (
  `id_mantencion_pc` int NOT NULL AUTO_INCREMENT,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `tipo_mantenimiento` varchar(50) NOT NULL,
  `estado_trabajo` varchar(50) NOT NULL,
  `condicion_equipo` varchar(50) DEFAULT NULL,
  `detalle` text,
  `rut_tecnico` varchar(12) NOT NULL,
  `id_pc` int NOT NULL,
  PRIMARY KEY (`id_mantencion_pc`),
  KEY `rut_tecnico` (`rut_tecnico`),
  KEY `id_pc` (`id_pc`),
  CONSTRAINT `mantencion_pc_ibfk_1` FOREIGN KEY (`rut_tecnico`) REFERENCES `tecnicos` (`rut_tecnico`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `mantencion_pc_ibfk_2` FOREIGN KEY (`id_pc`) REFERENCES `equipos_pc` (`id_pc`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mantencion_pc`
--

LOCK TABLES `mantencion_pc` WRITE;
/*!40000 ALTER TABLE `mantencion_pc` DISABLE KEYS */;
INSERT INTO `mantencion_pc` VALUES (9,'2026-05-17',NULL,'Preventivo','En Taller','Operativo con Observaciones','','11111111-1',1),(10,'2026-05-17','2026-05-17','Preventivo','Finalizado','Inoperativo','','11111111-1',1),(12,'2026-05-17',NULL,'Preventivo','En Taller','Operativo con Observaciones','ddadadaddada','11111111-1',1),(13,'2026-05-17',NULL,'Preventivo','En Taller','Inoperativo','ddfadad','11111111-1',1),(14,'2026-05-17','2026-05-17','Correctivo','Finalizado','Operativo con Observaciones','ocupe 3 entoces deberia queda en 1 y saltar alerta','11111111-1',1);
/*!40000 ALTER TABLE `mantencion_pc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `repuestos_usados_impresora`
--

DROP TABLE IF EXISTS `repuestos_usados_impresora`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `repuestos_usados_impresora` (
  `id_detalle` int NOT NULL AUTO_INCREMENT,
  `id_mantencion_impresora` int NOT NULL,
  `id_repuesto` int NOT NULL,
  `cantidad_usada` int NOT NULL,
  PRIMARY KEY (`id_detalle`),
  KEY `id_mantencion_impresora` (`id_mantencion_impresora`),
  KEY `id_repuesto` (`id_repuesto`),
  CONSTRAINT `repuestos_usados_impresora_ibfk_1` FOREIGN KEY (`id_mantencion_impresora`) REFERENCES `mantencion_impresora` (`id_mantencion_impresora`),
  CONSTRAINT `repuestos_usados_impresora_ibfk_2` FOREIGN KEY (`id_repuesto`) REFERENCES `inventario_impresora` (`id_repuesto`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `repuestos_usados_impresora`
--

LOCK TABLES `repuestos_usados_impresora` WRITE;
/*!40000 ALTER TABLE `repuestos_usados_impresora` DISABLE KEYS */;
INSERT INTO `repuestos_usados_impresora` VALUES (6,9,1,2),(7,9,3,1),(8,10,1,1),(9,10,3,5),(12,12,2,1),(13,13,1,3),(14,14,1,1),(15,15,2,1);
/*!40000 ALTER TABLE `repuestos_usados_impresora` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `repuestos_usados_pc`
--

DROP TABLE IF EXISTS `repuestos_usados_pc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `repuestos_usados_pc` (
  `id_detalle` int NOT NULL AUTO_INCREMENT,
  `id_mantencion_pc` int NOT NULL,
  `id_repuesto` int NOT NULL,
  `cantidad_usada` int NOT NULL,
  PRIMARY KEY (`id_detalle`),
  KEY `id_mantencion_pc` (`id_mantencion_pc`),
  KEY `id_repuesto` (`id_repuesto`),
  CONSTRAINT `repuestos_usados_pc_ibfk_1` FOREIGN KEY (`id_mantencion_pc`) REFERENCES `mantencion_pc` (`id_mantencion_pc`),
  CONSTRAINT `repuestos_usados_pc_ibfk_2` FOREIGN KEY (`id_repuesto`) REFERENCES `inventario_pc` (`id_repuesto`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `repuestos_usados_pc`
--

LOCK TABLES `repuestos_usados_pc` WRITE;
/*!40000 ALTER TABLE `repuestos_usados_pc` DISABLE KEYS */;
INSERT INTO `repuestos_usados_pc` VALUES (3,9,2,2),(6,12,4,1),(7,12,2,2),(8,13,4,1),(9,13,8,1),(10,14,2,3);
/*!40000 ALTER TABLE `repuestos_usados_pc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tecnicos`
--

DROP TABLE IF EXISTS `tecnicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tecnicos` (
  `rut_tecnico` varchar(12) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `correo` varchar(100) NOT NULL,
  PRIMARY KEY (`rut_tecnico`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tecnicos`
--

LOCK TABLES `tecnicos` WRITE;
/*!40000 ALTER TABLE `tecnicos` DISABLE KEYS */;
INSERT INTO `tecnicos` VALUES ('11111111-1','Diego','siu','diego@hirata.cl'),('11111111-K','juan','ola','juan@hirata.cl'),('12111111-1','Juan','Perez','pepito@gmail.com'),('22222222-2','Ana','Gomez','anago@gmail.com');
/*!40000 ALTER TABLE `tecnicos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `update_software`
--

DROP TABLE IF EXISTS `update_software`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `update_software` (
  `id_update` int NOT NULL AUTO_INCREMENT,
  `id_pc` int NOT NULL,
  `nombre_software` varchar(100) NOT NULL,
  `estado_instalacion` enum('Instalado','No Instalado') NOT NULL DEFAULT 'No Instalado',
  `estado_actualizacion` enum('Actualizado','Desactualizado') DEFAULT NULL,
  `fecha_ultima_modificacion` date DEFAULT NULL,
  PRIMARY KEY (`id_update`),
  KEY `fk_equipo_pc` (`id_pc`),
  CONSTRAINT `fk_equipo_pc` FOREIGN KEY (`id_pc`) REFERENCES `equipos_pc` (`id_pc`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `update_software`
--

LOCK TABLES `update_software` WRITE;
/*!40000 ALTER TABLE `update_software` DISABLE KEYS */;
/*!40000 ALTER TABLE `update_software` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-17 22:31:19
