CREATE DATABASE  IF NOT EXISTS `bibli_teste` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `bibli_teste`;
-- MySQL dump 10.13  Distrib 8.0.33, for Win64 (x86_64)
--
-- Host: localhost    Database: bibli_teste
-- ------------------------------------------------------
-- Server version	8.0.31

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
-- Table structure for table `acervos`
--

DROP TABLE IF EXISTS `acervos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acervos` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acervos`
--

LOCK TABLES `acervos` WRITE;
/*!40000 ALTER TABLE `acervos` DISABLE KEYS */;
INSERT INTO `acervos` VALUES (5,'Literatura Infantil'),(6,'Literatura Brasileira'),(7,'Romance'),(8,'Poema');
/*!40000 ALTER TABLE `acervos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `acesso_cliente`
--

DROP TABLE IF EXISTS `acesso_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acesso_cliente` (
  `usuários_Id` int NOT NULL,
  `acervo_Id` int NOT NULL,
  PRIMARY KEY (`usuários_Id`,`acervo_Id`),
  KEY `fk_usuários_has_acervo_acervo1_idx` (`acervo_Id`),
  KEY `fk_usuários_has_acervo_usuários1_idx` (`usuários_Id`),
  CONSTRAINT `fk_usuários_has_acervo_acervo1` FOREIGN KEY (`acervo_Id`) REFERENCES `acervos` (`Id`),
  CONSTRAINT `fk_usuários_has_acervo_usuários1` FOREIGN KEY (`usuários_Id`) REFERENCES `cliente` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acesso_cliente`
--

LOCK TABLES `acesso_cliente` WRITE;
/*!40000 ALTER TABLE `acesso_cliente` DISABLE KEYS */;
INSERT INTO `acesso_cliente` VALUES (2,5),(2,6),(1,8);
/*!40000 ALTER TABLE `acesso_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `acesso_funcionário`
--

DROP TABLE IF EXISTS `acesso_funcionário`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acesso_funcionário` (
  `funcionario_Id` int NOT NULL,
  `acervo_Id` int NOT NULL,
  PRIMARY KEY (`funcionario_Id`,`acervo_Id`),
  KEY `fk_funcionario_has_acervo_acervo1_idx` (`acervo_Id`),
  KEY `fk_funcionario_has_acervo_funcionario1_idx` (`funcionario_Id`),
  CONSTRAINT `fk_funcionario_has_acervo_acervo1` FOREIGN KEY (`acervo_Id`) REFERENCES `acervos` (`Id`),
  CONSTRAINT `fk_funcionario_has_acervo_funcionario1` FOREIGN KEY (`funcionario_Id`) REFERENCES `funcionario` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acesso_funcionário`
--

LOCK TABLES `acesso_funcionário` WRITE;
/*!40000 ALTER TABLE `acesso_funcionário` DISABLE KEYS */;
INSERT INTO `acesso_funcionário` VALUES (3,5),(4,6),(4,7),(3,8);
/*!40000 ALTER TABLE `acesso_funcionário` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `autores`
--

DROP TABLE IF EXISTS `autores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `autores` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(30) NOT NULL,
  `nacionalidade` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `autores`
--

LOCK TABLES `autores` WRITE;
/*!40000 ALTER TABLE `autores` DISABLE KEYS */;
INSERT INTO `autores` VALUES (1,'Homero','Grécia'),(2,'Machado de Assis','Brasil'),(3,'Jane Austen','Inglaterra'),(4,'Jenna Evans Welch',NULL);
/*!40000 ALTER TABLE `autores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `cpf` varchar(11) NOT NULL,
  `nome` varchar(30) DEFAULT NULL,
  `Id` int NOT NULL AUTO_INCREMENT,
  `endereços_Id` int NOT NULL,
  PRIMARY KEY (`Id`,`endereços_Id`),
  KEY `fk_usuários_endereços1_idx` (`endereços_Id`),
  CONSTRAINT `fk_usuários_endereços1` FOREIGN KEY (`endereços_Id`) REFERENCES `endereço_cliente` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES ('33333333333','Pedro',1,2),('44444444444','Carmen',2,1);
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `editora`
--

DROP TABLE IF EXISTS `editora`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `editora` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(30) NOT NULL,
  `contato` int DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `editora`
--

LOCK TABLES `editora` WRITE;
/*!40000 ALTER TABLE `editora` DISABLE KEYS */;
INSERT INTO `editora` VALUES (3,'Editora Abril',987563548),(4,'Intriseca',986315266);
/*!40000 ALTER TABLE `editora` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `endereço_cliente`
--

DROP TABLE IF EXISTS `endereço_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `endereço_cliente` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Rua` varchar(45) DEFAULT NULL,
  `Bairro` varchar(45) DEFAULT NULL,
  `Cidade` varchar(45) DEFAULT NULL,
  `Número` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `endereço_cliente`
--

LOCK TABLES `endereço_cliente` WRITE;
/*!40000 ALTER TABLE `endereço_cliente` DISABLE KEYS */;
INSERT INTO `endereço_cliente` VALUES (1,'Cap. Noé de Carvalho','Juazeiro','Santa Izabel','2327'),(2,'Arthur Soares','Fonte Boa','Castanhal','84');
/*!40000 ALTER TABLE `endereço_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `endereço_funcionário`
--

DROP TABLE IF EXISTS `endereço_funcionário`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `endereço_funcionário` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Rua` varchar(45) DEFAULT NULL,
  `Bairro` varchar(45) DEFAULT NULL,
  `Cidade` varchar(45) DEFAULT NULL,
  `Número` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `endereço_funcionário`
--

LOCK TABLES `endereço_funcionário` WRITE;
/*!40000 ALTER TABLE `endereço_funcionário` DISABLE KEYS */;
INSERT INTO `endereço_funcionário` VALUES (1,'Ramal do Itaqui','Apeu','Castanhal','35'),(2,'Vilhena Ribeiro','Betania','Castanhal','91');
/*!40000 ALTER TABLE `endereço_funcionário` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `escreve`
--

DROP TABLE IF EXISTS `escreve`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `escreve` (
  `autores_Id` int NOT NULL,
  `livro_Id` int NOT NULL,
  PRIMARY KEY (`autores_Id`,`livro_Id`),
  KEY `fk_autores_has_livro_livro1_idx` (`livro_Id`),
  KEY `fk_autores_has_livro_autores1_idx` (`autores_Id`),
  CONSTRAINT `fk_autores_has_livro_autores1` FOREIGN KEY (`autores_Id`) REFERENCES `autores` (`Id`),
  CONSTRAINT `fk_autores_has_livro_livro1` FOREIGN KEY (`livro_Id`) REFERENCES `livro` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `escreve`
--

LOCK TABLES `escreve` WRITE;
/*!40000 ALTER TABLE `escreve` DISABLE KEYS */;
INSERT INTO `escreve` VALUES (2,23),(4,24),(3,25),(1,26);
/*!40000 ALTER TABLE `escreve` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `funcionario`
--

DROP TABLE IF EXISTS `funcionario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `funcionario` (
  `funcao` varchar(20) DEFAULT NULL,
  `nome` varchar(45) DEFAULT NULL,
  `cpf` varchar(11) DEFAULT NULL,
  `Id` int NOT NULL AUTO_INCREMENT,
  `endereço_funcionário_Id` int NOT NULL,
  PRIMARY KEY (`Id`,`endereço_funcionário_Id`),
  KEY `fk_funcionario_endereço_funcionário1_idx` (`endereço_funcionário_Id`),
  CONSTRAINT `fk_funcionario_endereço_funcionário1` FOREIGN KEY (`endereço_funcionário_Id`) REFERENCES `endereço_funcionário` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcionario`
--

LOCK TABLES `funcionario` WRITE;
/*!40000 ALTER TABLE `funcionario` DISABLE KEYS */;
INSERT INTO `funcionario` VALUES ('Bibliotecario','Fernando','00000000000',3,1),('Bibliotecaria','Bruna','11111111111',4,2);
/*!40000 ALTER TABLE `funcionario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `livro`
--

DROP TABLE IF EXISTS `livro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `livro` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(50) DEFAULT NULL,
  `edicao` varchar(50) DEFAULT NULL,
  `genero` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `livro`
--

LOCK TABLES `livro` WRITE;
/*!40000 ALTER TABLE `livro` DISABLE KEYS */;
INSERT INTO `livro` VALUES (23,'Memorias Postumas de Bras Cubas','2010','Literatura Brasileir'),(24,'Amor e Gelato','2017','Romance'),(25,'Orgulho e Preconceito','2010','Romance'),(26,'Odisseia','2010','Poema');
/*!40000 ALTER TABLE `livro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `possui`
--

DROP TABLE IF EXISTS `possui`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `possui` (
  `acervos_Id` int NOT NULL,
  `livro_Id` int NOT NULL,
  PRIMARY KEY (`acervos_Id`,`livro_Id`),
  KEY `fk_acervos_has_livro_livro1_idx` (`livro_Id`),
  KEY `fk_acervos_has_livro_acervos1_idx` (`acervos_Id`),
  CONSTRAINT `fk_acervos_has_livro_acervos1` FOREIGN KEY (`acervos_Id`) REFERENCES `acervos` (`Id`),
  CONSTRAINT `fk_acervos_has_livro_livro1` FOREIGN KEY (`livro_Id`) REFERENCES `livro` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `possui`
--

LOCK TABLES `possui` WRITE;
/*!40000 ALTER TABLE `possui` DISABLE KEYS */;
INSERT INTO `possui` VALUES (6,23),(7,24),(7,25),(8,26);
/*!40000 ALTER TABLE `possui` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `publica`
--

DROP TABLE IF EXISTS `publica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publica` (
  `livro_Id` int NOT NULL,
  `editora_Id` int NOT NULL,
  PRIMARY KEY (`livro_Id`,`editora_Id`),
  KEY `fk_livro_has_editora_editora1_idx` (`editora_Id`),
  KEY `fk_livro_has_editora_livro1_idx` (`livro_Id`),
  CONSTRAINT `fk_livro_has_editora_editora1` FOREIGN KEY (`editora_Id`) REFERENCES `editora` (`Id`),
  CONSTRAINT `fk_livro_has_editora_livro1` FOREIGN KEY (`livro_Id`) REFERENCES `livro` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `publica`
--

LOCK TABLES `publica` WRITE;
/*!40000 ALTER TABLE `publica` DISABLE KEYS */;
INSERT INTO `publica` VALUES (23,3),(25,3),(26,3),(24,4);
/*!40000 ALTER TABLE `publica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `telefone_cliente`
--

DROP TABLE IF EXISTS `telefone_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `telefone_cliente` (
  `número_cel` varchar(11) DEFAULT NULL,
  `cliente_Id` int NOT NULL,
  PRIMARY KEY (`cliente_Id`),
  CONSTRAINT `fk_telefone_usuários1` FOREIGN KEY (`cliente_Id`) REFERENCES `cliente` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `telefone_cliente`
--

LOCK TABLES `telefone_cliente` WRITE;
/*!40000 ALTER TABLE `telefone_cliente` DISABLE KEYS */;
INSERT INTO `telefone_cliente` VALUES ('987586514',1),('965873264',2);
/*!40000 ALTER TABLE `telefone_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `telefone_funcionário`
--

DROP TABLE IF EXISTS `telefone_funcionário`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `telefone_funcionário` (
  `número_cel` varchar(11) DEFAULT NULL,
  `funcionario_Id` int NOT NULL,
  PRIMARY KEY (`funcionario_Id`),
  CONSTRAINT `fk_telefone_funcionário_funcionario1` FOREIGN KEY (`funcionario_Id`) REFERENCES `funcionario` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `telefone_funcionário`
--

LOCK TABLES `telefone_funcionário` WRITE;
/*!40000 ALTER TABLE `telefone_funcionário` DISABLE KEYS */;
INSERT INTO `telefone_funcionário` VALUES ('989999999',3),('986666666',4);
/*!40000 ALTER TABLE `telefone_funcionário` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-06-17 18:24:13
