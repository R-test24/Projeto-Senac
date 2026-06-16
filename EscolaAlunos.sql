-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: escola
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `alunos`
--

DROP TABLE IF EXISTS `alunos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alunos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `curso` varchar(50) NOT NULL,
  `cidade` varchar(100) NOT NULL,
  `estado` varchar(2) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alunos`
--

LOCK TABLES `alunos` WRITE;
/*!40000 ALTER TABLE `alunos` DISABLE KEYS */;
INSERT INTO `alunos` VALUES (1,'Ana Silva','Turma A','Canoinhas','SC'),(2,'Bruno Souza','Turma B','Joinville','SC'),(3,'Carla Mendes','Turma C','Blumenau','SC'),(4,'Daniel Rocha','Turma A','Curitiba','PR'),(5,'Eduarda Lima','Turma B','Ponta Grossa','PR'),(6,'Felipe Costa','Turma C','Londrina','PR'),(7,'Gabriela Alves','Turma A','Mafra','SC'),(8,'Henrique Martins','Turma B','Rio Negrinho','SC'),(9,'Isabela Ferreira','Turma C','São Bento do Sul','SC'),(10,'João Pereira','Turma A','Porto Alegre','RS'),(11,'Karen Oliveira','Turma B','Caxias do Sul','RS'),(12,'Lucas Santos','Turma C','Pelotas','RS'),(13,'Mariana Gomes','Turma A','Chapecó','SC'),(14,'Nathan Ribeiro','Turma B','Lages','SC'),(15,'Olivia Carvalho','Turma C','Jaraguá do Sul','SC'),(16,'Pedro Fernandes','Turma A','Florianópolis','SC'),(17,'Quezia Moreira','Turma B','Itajaí','SC'),(18,'Rafael Barbosa','Turma C','Balneário Camboriú','SC'),(19,'Sabrina Dias','Turma A','Araquari','SC'),(20,'Tiago Nunes','Turma B','São José','SC'),(21,'Ursula Teixeira','Turma C','Criciúma','SC'),(22,'Vinicius Araujo','Turma A','Tubarão','SC'),(23,'Wesley Pinto','Turma B','Brusque','SC'),(24,'Xênia Castro','Turma C','Videira','SC'),(25,'Yasmin Melo','Turma A','Concórdia','SC'),(26,'Zeca Lopes','Turma B','Campos Novos','SC'),(27,'Aline Ribeiro','Turma C','Fraiburgo','SC'),(28,'Caio Duarte','Turma A','União da Vitória','PR'),(29,'Bianca Farias','Turma B','Irati','PR'),(30,'Diego Moretti','Turma C','Guarapuava','PR');
/*!40000 ALTER TABLE `alunos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-16 20:15:37
