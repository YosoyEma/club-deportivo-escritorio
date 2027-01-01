CREATE DATABASE  IF NOT EXISTS `proyecto` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `proyecto`;
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: proyecto
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `actividad`
--

DROP TABLE IF EXISTS `actividad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `actividad` (
  `idActividad` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `profesor` varchar(100) NOT NULL,
  `importeclaseindividual` int NOT NULL,
  PRIMARY KEY (`idActividad`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `actividad`
--

LOCK TABLES `actividad` WRITE;
/*!40000 ALTER TABLE `actividad` DISABLE KEYS */;
INSERT INTO `actividad` VALUES (1,'Futbol Infantil','Juan Perez',4500),(2,'Futbol Juvenil','Carlos Gomez',5000),(3,'Basquet','Martin Fernandez',4500),(4,'Voley','Lucia Rodriguez',4500),(5,'Taekwondo','Diego Martinez',5500),(6,'Patin Artistico','Sofia Lopez',5000),(7,'Gimnasia Funcional','Mariana Diaz',4000),(8,'Zumba','Carla Romero',4000);
/*!40000 ALTER TABLE `actividad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cuota`
--

DROP TABLE IF EXISTS `cuota`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cuota` (
  `idCuota` int NOT NULL AUTO_INCREMENT,
  `idSocio` int DEFAULT NULL,
  `monto` double DEFAULT NULL,
  `fechaPago` datetime DEFAULT NULL,
  `fechaVencimiento` datetime DEFAULT NULL,
  `pagada` tinyint(1) DEFAULT '0',
  `idPlan` int DEFAULT NULL,
  PRIMARY KEY (`idCuota`),
  KEY `nroSocio` (`idSocio`),
  KEY `FK_Cuota_PlanPago` (`idPlan`),
  CONSTRAINT `cuota_ibfk_1` FOREIGN KEY (`idSocio`) REFERENCES `socio` (`idSocio`),
  CONSTRAINT `FK_Cuota_PlanPago` FOREIGN KEY (`idPlan`) REFERENCES `planpago` (`idPlan`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cuota`
--

LOCK TABLES `cuota` WRITE;
/*!40000 ALTER TABLE `cuota` DISABLE KEYS */;
INSERT INTO `cuota` VALUES (1,1,15000,NULL,'2026-06-17 00:00:00',0,1),(2,2,25000,'2026-06-07 00:00:00','2026-07-07 00:00:00',1,2),(3,3,15000,'2026-06-18 15:25:49','2026-06-12 00:00:00',1,1),(4,4,25000,NULL,'2026-07-02 00:00:00',0,2),(5,5,15000,'2026-06-18 15:25:23','2026-07-03 00:00:00',1,1),(6,5,15000,NULL,'2026-07-18 00:00:00',0,1),(7,3,15000,NULL,'2026-06-27 00:00:00',0,1);
/*!40000 ALTER TABLE `cuota` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `horarioactividad`
--

DROP TABLE IF EXISTS `horarioactividad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `horarioactividad` (
  `idHorario` int NOT NULL AUTO_INCREMENT,
  `idActividad` int NOT NULL,
  `diaSemana` tinyint NOT NULL,
  `horaInicio` time NOT NULL,
  `horaFin` time NOT NULL,
  PRIMARY KEY (`idHorario`),
  KEY `FK_HorarioActividad_Actividad` (`idActividad`),
  CONSTRAINT `FK_HorarioActividad_Actividad` FOREIGN KEY (`idActividad`) REFERENCES `actividad` (`idActividad`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `horarioactividad`
--

LOCK TABLES `horarioactividad` WRITE;
/*!40000 ALTER TABLE `horarioactividad` DISABLE KEYS */;
INSERT INTO `horarioactividad` VALUES (1,1,2,'18:00:00','19:30:00'),(2,1,4,'18:00:00','19:30:00'),(3,2,2,'20:00:00','21:30:00'),(4,2,4,'20:00:00','21:30:00'),(5,3,1,'19:00:00','20:30:00'),(6,3,3,'19:00:00','20:30:00'),(7,4,2,'19:00:00','20:30:00'),(8,4,5,'19:00:00','20:30:00'),(9,5,2,'20:00:00','21:00:00'),(10,5,4,'20:00:00','21:00:00'),(11,6,3,'18:00:00','19:30:00'),(12,6,5,'18:00:00','19:30:00'),(13,7,1,'08:00:00','09:00:00'),(14,7,3,'08:00:00','09:00:00'),(15,7,5,'08:00:00','09:00:00'),(16,8,2,'09:00:00','10:00:00'),(17,8,4,'09:00:00','10:00:00');
/*!40000 ALTER TABLE `horarioactividad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inscripcion`
--

DROP TABLE IF EXISTS `inscripcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscripcion` (
  `idInscripcion` int NOT NULL AUTO_INCREMENT,
  `idSocio` int NOT NULL,
  `idHorario` int NOT NULL,
  `idPlan` int NOT NULL,
  `fechaInicio` date NOT NULL,
  PRIMARY KEY (`idInscripcion`),
  KEY `FK_Inscripcion_HorarioActividad` (`idHorario`),
  KEY `FK_Inscripcion_Socio` (`idSocio`),
  KEY `FK_Inscripcion_PlanPago` (`idPlan`),
  CONSTRAINT `FK_Inscripcion_HorarioActividad` FOREIGN KEY (`idHorario`) REFERENCES `horarioactividad` (`idHorario`),
  CONSTRAINT `FK_Inscripcion_PlanPago` FOREIGN KEY (`idPlan`) REFERENCES `planpago` (`idPlan`),
  CONSTRAINT `FK_Inscripcion_Socio` FOREIGN KEY (`idSocio`) REFERENCES `socio` (`idSocio`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscripcion`
--

LOCK TABLES `inscripcion` WRITE;
/*!40000 ALTER TABLE `inscripcion` DISABLE KEYS */;
INSERT INTO `inscripcion` VALUES (1,1,1,1,'2026-05-18'),(2,2,5,2,'2026-04-18'),(3,3,9,1,'2026-05-03'),(4,4,13,2,'2026-06-07'),(5,5,13,1,'2026-06-18');
/*!40000 ALTER TABLE `inscripcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nosocio`
--

DROP TABLE IF EXISTS `nosocio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nosocio` (
  `nroVisita` int NOT NULL AUTO_INCREMENT,
  `persona_dni` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`nroVisita`),
  KEY `persona_dni` (`persona_dni`),
  CONSTRAINT `nosocio_ibfk_1` FOREIGN KEY (`persona_dni`) REFERENCES `persona` (`dni`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nosocio`
--

LOCK TABLES `nosocio` WRITE;
/*!40000 ALTER TABLE `nosocio` DISABLE KEYS */;
INSERT INTO `nosocio` VALUES (5,'90000000'),(1,'90000001'),(2,'90000007'),(4,'90000008'),(3,'90000009');
/*!40000 ALTER TABLE `nosocio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `persona`
--

DROP TABLE IF EXISTS `persona`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `persona` (
  `dni` varchar(15) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`dni`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `persona`
--

LOCK TABLES `persona` WRITE;
/*!40000 ALTER TABLE `persona` DISABLE KEYS */;
INSERT INTO `persona` VALUES ('90000000','Ana','Prueba','1100000000'),('90000001','Bruno','Ejemplo','1100000001'),('90000002','Clara','Muestra','1100000002'),('90000003','Dante','Ficticio','1100000003'),('90000004','Elena','Prueba','1100000004'),('90000005','Fabio','Ejemplo','1100000005'),('90000006','Gloria','Muestra','1100000006'),('90000007','Hugo','Ficticio','1100000007'),('90000008','Irene','Prueba','1100000008'),('90000009','Julio','Ejemplo','1100000009');
/*!40000 ALTER TABLE `persona` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `planpago`
--

DROP TABLE IF EXISTS `planpago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `planpago` (
  `idPlan` int NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(100) NOT NULL,
  `importe` decimal(10,2) NOT NULL,
  PRIMARY KEY (`idPlan`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `planpago`
--

LOCK TABLES `planpago` WRITE;
/*!40000 ALTER TABLE `planpago` DISABLE KEYS */;
INSERT INTO `planpago` VALUES (1,'Quincenal',15000.00),(2,'Mensual',25000.00);
/*!40000 ALTER TABLE `planpago` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `socio`
--

DROP TABLE IF EXISTS `socio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `socio` (
  `idSocio` int NOT NULL AUTO_INCREMENT,
  `persona_dni` varchar(15) DEFAULT NULL,
  `carnetEntregado` tinyint(1) DEFAULT '0',
  `estadoActivo` tinyint(1) DEFAULT '1',
  `fechaEntregaCarnet` date DEFAULT NULL,
  `aptoFisico` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`idSocio`),
  KEY `persona_dni` (`persona_dni`),
  CONSTRAINT `socio_ibfk_1` FOREIGN KEY (`persona_dni`) REFERENCES `persona` (`dni`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `socio`
--

LOCK TABLES `socio` WRITE;
/*!40000 ALTER TABLE `socio` DISABLE KEYS */;
INSERT INTO `socio` VALUES (1,'90000002',1,1,NULL,1),(2,'90000004',1,1,NULL,0),(3,'90000003',1,1,NULL,0),(4,'90000006',0,1,NULL,0),(5,'90000005',0,1,'2026-06-18',1);
/*!40000 ALTER TABLE `socio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `idUsuario` int NOT NULL AUTO_INCREMENT,
  `nombreUsuario` varchar(50) NOT NULL,
  `clave` varchar(255) NOT NULL,
  `rol` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`idUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Admin','pbkdf2-sha256$120000$/Oi3DnZTdhhbMCPQMs2x7Q==$zk+0JMJFUupuhxaP5tShnewIBNegQgCp+MnGpexRz6g=','Administrador');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visitaactividad`
--

DROP TABLE IF EXISTS `visitaactividad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visitaactividad` (
  `idVisitaActividad` int NOT NULL AUTO_INCREMENT,
  `nroVisita` int NOT NULL,
  `idHorario` int NOT NULL,
  `fechaAsistencia` date NOT NULL,
  `importe` decimal(10,2) NOT NULL,
  `pagado` tinyint(1) DEFAULT '0',
  `fechaRegistro` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fechaPago` datetime DEFAULT NULL,
  PRIMARY KEY (`idVisitaActividad`),
  KEY `nroVisita` (`nroVisita`),
  KEY `idHorario` (`idHorario`),
  CONSTRAINT `visitaactividad_ibfk_1` FOREIGN KEY (`nroVisita`) REFERENCES `nosocio` (`nroVisita`),
  CONSTRAINT `visitaactividad_ibfk_2` FOREIGN KEY (`idHorario`) REFERENCES `horarioactividad` (`idHorario`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visitaactividad`
--

LOCK TABLES `visitaactividad` WRITE;
/*!40000 ALTER TABLE `visitaactividad` DISABLE KEYS */;
INSERT INTO `visitaactividad` VALUES (1,1,3,'2026-06-19',5000.00,1,'2026-06-17 13:53:07','2026-06-18 00:00:00'),(2,2,6,'2026-06-14',7000.00,1,'2026-06-17 13:53:07','2026-06-13 00:00:00'),(3,3,1,'2026-06-19',0.00,1,'2026-06-18 15:48:43','2026-06-18 00:00:00'),(4,4,6,'2026-06-18',4500.00,1,'2026-06-18 16:44:03','2026-06-18 00:00:00'),(5,5,2,'2026-06-18',4500.00,1,'2026-06-18 16:54:33','2026-06-18 00:00:00');
/*!40000 ALTER TABLE `visitaactividad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'proyecto'
--

--
-- Dumping routines for database 'proyecto'
--
/*!50003 DROP PROCEDURE IF EXISTS `Cobrar_Cuota_Socio` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Cobrar_Cuota_Socio`(

    IN p_idSocio INT,

    IN p_fechaPago DATETIME,

    OUT r_respuesta INT

)
BEGIN

    DECLARE v_idCuota INT;

    DECLARE v_idPlan INT;

    DECLARE v_monto DECIMAL(10,2);

    DECLARE v_fechaVencimiento DATE;

    DECLARE v_descripcion VARCHAR(100);



    DECLARE v_nuevaFechaInicio DATE;

    DECLARE v_nuevaFechaVencimiento DATE;



    DECLARE EXIT HANDLER FOR SQLEXCEPTION

    BEGIN

        ROLLBACK;

        SET r_respuesta = -1;

    END;



    START TRANSACTION;



    -- Buscar cuota pendiente más próxima

    SELECT

        c.idCuota,

        c.idPlan,

        c.monto,

        c.fechaVencimiento

    INTO

        v_idCuota,

        v_idPlan,

        v_monto,

        v_fechaVencimiento

    FROM cuota c

    WHERE c.idSocio = p_idSocio

      AND c.pagada = 0

    ORDER BY c.fechaVencimiento

    LIMIT 1;



    -- No existe deuda pendiente

    IF v_idCuota IS NULL THEN

        ROLLBACK;

        SET r_respuesta = 0;



    ELSE



        -- Registrar pago

        UPDATE cuota

        SET

            pagada = 1,

            fechaPago = p_fechaPago

        WHERE idCuota = v_idCuota;



        -- Reactivar socio

        UPDATE socio

        SET estadoActivo = 1

        WHERE idSocio = p_idSocio;



        -- Obtener tipo de plan

        SELECT descripcion

        INTO v_descripcion

        FROM planpago

        WHERE idPlan = v_idPlan;



        -- Regla del TP:

        -- el nuevo período comienza al día siguiente

        -- del vencimiento anterior

        SET v_nuevaFechaInicio =

            DATE_ADD(v_fechaVencimiento, INTERVAL 1 DAY);



        IF v_descripcion = 'Quincenal' THEN



            SET v_nuevaFechaVencimiento =

                DATE_ADD(v_fechaVencimiento, INTERVAL 15 DAY);



        ELSEIF v_descripcion = 'Mensual' THEN



            SET v_nuevaFechaVencimiento =

                DATE_ADD(v_fechaVencimiento, INTERVAL 1 MONTH);



        ELSE



            SET v_nuevaFechaVencimiento =

                DATE_ADD(v_fechaVencimiento, INTERVAL 1 MONTH);



        END IF;



        -- Generar siguiente cuota pendiente

        INSERT INTO cuota (

            idSocio,

            idPlan,

            monto,

            fechaPago,

            fechaVencimiento,

            pagada

        )

        VALUES (

            p_idSocio,

            v_idPlan,

            v_monto,

            NULL,

            v_nuevaFechaVencimiento,

            0

        );



        COMMIT;



        SET r_respuesta = 1;



    END IF;



END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `Cobrar_Visita_NoSocio` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Cobrar_Visita_NoSocio`(

    IN p_idVisitaActividad INT,

    IN p_fechaPago DATETIME,

    OUT r_respuesta INT

)
BEGIN

    DECLARE v_pagado INT DEFAULT 0;



    DECLARE EXIT HANDLER FOR SQLEXCEPTION

    BEGIN

        ROLLBACK;

        SET r_respuesta = -1;

    END;



    START TRANSACTION;



    SELECT pagado

    INTO v_pagado

    FROM visitaactividad

    WHERE idVisitaActividad = p_idVisitaActividad;



    IF v_pagado IS NULL THEN



        ROLLBACK;

        SET r_respuesta = 0;



    ELSEIF v_pagado = 1 THEN



        ROLLBACK;

        SET r_respuesta = 0;



    ELSE



        UPDATE visitaactividad

        SET

            pagado = 1,

            fechaPago = p_fechaPago

        WHERE idVisitaActividad = p_idVisitaActividad;



        COMMIT;



        SET r_respuesta = 1;



    END IF;



END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `IngresoLogin` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE PROCEDURE `IngresoLogin`(IN Usu VARCHAR(50))
BEGIN
    -- La contraseña se guarda como resumen (PBKDF2) y se compara en el programa
    SELECT rol, nombreUsuario, clave
    FROM Usuario
    WHERE nombreUsuario = Usu;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `Inhabilitar_Socios_Vencidos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Inhabilitar_Socios_Vencidos`(

    OUT r_respuesta INT

)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION

    BEGIN

        ROLLBACK;

        SET r_respuesta = -1;

    END;



    START TRANSACTION;



    UPDATE socio s

    INNER JOIN cuota c

        ON s.idSocio = c.idSocio

    SET s.estadoActivo = 0

    WHERE c.pagada = 0

      AND c.fechaVencimiento < CURDATE();



    COMMIT;



    SET r_respuesta = ROW_COUNT();

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `Nuevo_NoSocio_Visita` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Nuevo_NoSocio_Visita`(

  IN p_dni VARCHAR(15),

  IN p_nombre VARCHAR(50),

  IN p_apellido VARCHAR(50),

  IN p_telefono VARCHAR(20),

  IN p_idHorario INT,

  IN p_fechaAsistencia DATE,

  IN p_importe DECIMAL(10,2),

  OUT r_respuesta INT

)
BEGIN

  DECLARE v_existe INT DEFAULT 0;

  DECLARE v_nroVisita INT DEFAULT 0;



  DECLARE EXIT HANDLER FOR SQLEXCEPTION

  BEGIN

    ROLLBACK;

    SET r_respuesta = -1;

  END;



  START TRANSACTION;



  -- Crear persona si no existe

  SELECT COUNT(*)

  INTO v_existe

  FROM persona

  WHERE dni = p_dni;



  IF v_existe = 0 THEN



    INSERT INTO persona (

      dni,

      nombre,

      apellido,

      telefono

    )

    VALUES (

      p_dni,

      p_nombre,

      p_apellido,

      p_telefono

    );



  END IF;



  -- Registrar visita

  INSERT INTO nosocio (

    persona_dni

  )

  VALUES (

    p_dni

  );



  SELECT LAST_INSERT_ID()

  INTO v_nroVisita;



  -- Registrar actividad elegida y deuda pendiente

  INSERT INTO visitaactividad (

    nroVisita,

    idHorario,

    fechaAsistencia,

    importe,

    pagado,

    fechaPago

  )

  VALUES (

    v_nroVisita,

    p_idHorario,

    p_fechaAsistencia,

    p_importe,

    0,

    NULL

  );



  COMMIT;



  SET r_respuesta = v_nroVisita;



END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `Nuevo_Socio_Inscripcion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Nuevo_Socio_Inscripcion`(

  IN p_dni VARCHAR(15),

  IN p_nombre VARCHAR(50),

  IN p_apellido VARCHAR(50),

  IN p_telefono VARCHAR(20),

  IN p_idHorario INT,

  IN p_idPlan INT,

  IN p_fechaInicio DATE,

  IN p_fechaEntregaCarnet DATE,

  IN p_aptoFisico TINYINT,

  OUT r_respuesta INT

)
BEGIN

  DECLARE v_existe INT DEFAULT 0;

  DECLARE v_lastSocioId INT DEFAULT 0;



  DECLARE v_importe DECIMAL(10,2);

  DECLARE v_descripcion VARCHAR(100);

  DECLARE v_fechaVencimiento DATE;



  DECLARE EXIT HANDLER FOR SQLEXCEPTION

  BEGIN

    ROLLBACK;

    SET r_respuesta = -1;

  END;



  SELECT COUNT(*)

  INTO v_existe

  FROM persona

  WHERE dni = p_dni;



  IF v_existe > 0 THEN



    SET r_respuesta = 0;



  ELSEIF COALESCE(p_aptoFisico, 0) <> 1 THEN



    -- El apto físico es obligatorio

    SET r_respuesta = -2;



  ELSE



    START TRANSACTION;



    INSERT INTO persona (

      dni,

      nombre,

      apellido,

      telefono

    )

    VALUES (

      p_dni,

      p_nombre,

      p_apellido,

      p_telefono

    );



    INSERT INTO socio (

      persona_dni,

      carnetEntregado,

      estadoActivo,

      fechaEntregaCarnet,

      aptoFisico

    )

    VALUES (

      p_dni,

      0,

      1,

      p_fechaEntregaCarnet,

      1

    );



    SELECT LAST_INSERT_ID()

    INTO v_lastSocioId;



    INSERT INTO inscripcion (

      idSocio,

      idHorario,

      idPlan,

      fechaInicio

    )

    VALUES (

      v_lastSocioId,

      p_idHorario,

      p_idPlan,

      p_fechaInicio

    );



    SELECT descripcion, importe

    INTO v_descripcion, v_importe

    FROM planpago

    WHERE idPlan = p_idPlan;



    IF v_descripcion = 'Quincenal' THEN

      SET v_fechaVencimiento = DATE_ADD(p_fechaInicio, INTERVAL 15 DAY);



    ELSEIF v_descripcion = 'Mensual' THEN

      SET v_fechaVencimiento = DATE_ADD(p_fechaInicio, INTERVAL 1 MONTH);



    ELSE

      SET v_fechaVencimiento = DATE_ADD(p_fechaInicio, INTERVAL 1 MONTH);

    END IF;



    INSERT INTO cuota (

      idSocio,

      idPlan,

      monto,

      fechaPago,

      fechaVencimiento,

      pagada

    )

    VALUES (

      v_lastSocioId,

      p_idPlan,

      v_importe,

      NULL,

      v_fechaVencimiento,

      0

    );



    COMMIT;



    SET r_respuesta = v_lastSocioId;



  END IF;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `RegistrarAptoFisico` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE PROCEDURE `RegistrarAptoFisico`(IN p_dni VARCHAR(15), OUT r_rta INT)
BEGIN
    DECLARE v_idSocio INT DEFAULT 0;
    
    -- Buscamos si la persona existe y es socio
    SELECT idSocio INTO v_idSocio FROM socio WHERE persona_dni = p_dni LIMIT 1;
    
    IF v_idSocio > 0 THEN
        UPDATE socio SET aptoFisico = 1 WHERE idSocio = v_idSocio;
        SET r_rta = 1; -- Éxito
    ELSE
        SET r_rta = 0; -- No se encontró el socio
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-18 17:21:12
