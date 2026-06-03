-- MySQL dump 10.13  Distrib 8.4.8, for Linux (x86_64)
--
-- Host: localhost    Database: clinica_psicologica
-- ------------------------------------------------------
-- Server version	8.4.8-0ubuntu1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `Atendimentos`
--

DROP TABLE IF EXISTS `Atendimentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Atendimentos` (
  `id_atendimento` int NOT NULL AUTO_INCREMENT,
  `data` date NOT NULL,
  `hora` time NOT NULL,
  `id_paciente` int DEFAULT NULL,
  `id_profissional` int DEFAULT NULL,
  `tipo_atendimento` enum('presencial','online') DEFAULT NULL,
  `status` enum('agendado','confirmado','realizado','cancelado','faltou') DEFAULT NULL,
  `observacoes` text,
  PRIMARY KEY (`id_atendimento`),
  KEY `id_paciente` (`id_paciente`),
  KEY `id_profissional` (`id_profissional`),
  CONSTRAINT `Atendimentos_ibfk_1` FOREIGN KEY (`id_paciente`) REFERENCES `Pacientes` (`id_paciente`),
  CONSTRAINT `Atendimentos_ibfk_2` FOREIGN KEY (`id_profissional`) REFERENCES `Profissionais` (`id_profissional`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Atendimentos`
--

LOCK TABLES `Atendimentos` WRITE;
/*!40000 ALTER TABLE `Atendimentos` DISABLE KEYS */;
INSERT INTO `Atendimentos` VALUES (1,'2026-05-01','09:00:00',8,1,'presencial','realizado','Primeira sessão'),(2,'2026-05-03','10:00:00',9,1,'online','realizado','Paciente relatou ansiedade'),(3,'2026-05-05','11:00:00',10,2,'presencial','realizado','Sessão de acompanhamento'),(4,'2026-05-07','14:00:00',11,2,'online','cancelado','Paciente cancelou no dia'),(5,'2026-05-10','15:00:00',12,1,'presencial','realizado','Evolução positiva'),(6,'2026-05-12','09:30:00',13,2,'online','confirmado','Aguardando confirmação'),(7,'2026-05-14','16:00:00',8,1,'presencial','agendado',NULL),(8,'2026-05-15','10:00:00',9,2,'online','faltou','Paciente não compareceu'),(9,'2026-05-17','11:00:00',10,1,'presencial','realizado','Sessão produtiva'),(10,'2026-05-20','14:30:00',12,2,'presencial','realizado','Discussão sobre rotina');
/*!40000 ALTER TABLE `Atendimentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ContatoDeEmergencia`
--

DROP TABLE IF EXISTS `ContatoDeEmergencia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ContatoDeEmergencia` (
  `id_contato` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `relacao` varchar(100) NOT NULL,
  `id_paciente` int DEFAULT NULL,
  PRIMARY KEY (`id_contato`),
  KEY `id_paciente` (`id_paciente`),
  CONSTRAINT `ContatoDeEmergencia_ibfk_1` FOREIGN KEY (`id_paciente`) REFERENCES `Pacientes` (`id_paciente`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ContatoDeEmergencia`
--

LOCK TABLES `ContatoDeEmergencia` WRITE;
/*!40000 ALTER TABLE `ContatoDeEmergencia` DISABLE KEYS */;
INSERT INTO `ContatoDeEmergencia` VALUES (1,'monika silva','81966666666','namorada',1),(2,'lucario','448','é o mais proximo de um amigo',8),(3,'justin bieber','16463679808','ela acha que são namorados',9),(4,'josuke higashikata','09044441983','o cara é goat dms',10),(5,'emanuel adilson','81992914511','irmão',11),(6,'gilmar','81986340922','noivo',12),(7,'maria adriana','81977777777','mãe',13);
/*!40000 ALTER TABLE `ContatoDeEmergencia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Despesas`
--

DROP TABLE IF EXISTS `Despesas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Despesas` (
  `id_despesa` int NOT NULL AUTO_INCREMENT,
  `data` date NOT NULL,
  `descricao` text,
  `categoria` varchar(30) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_despesa`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Despesas`
--

LOCK TABLES `Despesas` WRITE;
/*!40000 ALTER TABLE `Despesas` DISABLE KEYS */;
INSERT INTO `Despesas` VALUES (1,'2026-06-01','Aluguel da clínica','Aluguel',2500.00),(2,'2026-06-03','Conta de internet fibra','Internet',150.00),(3,'2026-06-05','Compra de papel A4','Material',90.00),(4,'2026-06-07','Compra de canetas e marcadores','Material',66.00),(5,'2026-06-10','Anúncio patrocinado Instagram','Marketing',180.00),(6,'2026-06-12','Cartões de visita','Marketing',120.00),(7,'2026-06-15','Produtos de limpeza','Outros',75.00),(8,'2026-06-18','Manutenção do ar-condicionado','Outros',250.00),(9,'2026-06-22','Reposição de álcool em gel','Material',45.00),(10,'2026-06-25','Impressão de fichas de anamnese','Material',95.00);
/*!40000 ALTER TABLE `Despesas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Pacientes`
--

DROP TABLE IF EXISTS `Pacientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Pacientes` (
  `id_paciente` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) NOT NULL,
  `DataNascimento` date NOT NULL,
  `cpf` varchar(14) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `email` varchar(50) NOT NULL,
  `endereco` varchar(50) NOT NULL,
  `profissao` varchar(50) DEFAULT NULL,
  `estado_civil` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_paciente`),
  UNIQUE KEY `cpf` (`cpf`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Pacientes`
--

LOCK TABLES `Pacientes` WRITE;
/*!40000 ALTER TABLE `Pacientes` DISABLE KEYS */;
INSERT INTO `Pacientes` VALUES (1,'Lucas Gabriel','2006-11-11','676.967.696-69','81967676767','lucasgabriel@gmail.com','rua da aura n67','pedreiro','solteiro(a)'),(8,'Caio Henrique','2007-08-28','658.076.389-23','8199125-4408','caioreidela@gmail.com','sapucaio n1111','professor','casado(a)'),(9,'sophia nascimento','2007-11-26','000.000.000-00','8199348-9022','sophiaausente@gmail.com','rua naoexiste n00','desempregado','solteiro(a)'),(10,'camila belarmino','2007-03-16','000.000.00-01','8798811-6630','pokemonlover@hotmail.com','Av. República do Líbano n251','desenhista','solteiro(a)'),(11,'geovanna adilson','2007-09-12','091.132.341-48','8799102-7745','geovannamarx@gmail.com','rua vermelha n42','perder aura','solteiro(a)'),(12,'paula roberta','2007-10-10','713.952.650-86','8198765-3091','paulinhagameplays@gmail.com','rua dos gamers n57','autonomo','casado(a)'),(13,'emanuel adilson','2006-08-26','400.533.475-07','81992914511','euvoutrancarocurso@gmail.com','rua tranca curso n05','programador','solteiro(a)');
/*!40000 ALTER TABLE `Pacientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Produtos`
--

DROP TABLE IF EXISTS `Produtos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Produtos` (
  `id_produto` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) NOT NULL,
  `categoria` varchar(20) NOT NULL,
  `QuantidadeAtual` int NOT NULL,
  `QuantidadeMinima` int NOT NULL,
  `DataEntrega` date NOT NULL,
  `fornecedor` varchar(20) NOT NULL,
  PRIMARY KEY (`id_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Produtos`
--

LOCK TABLES `Produtos` WRITE;
/*!40000 ALTER TABLE `Produtos` DISABLE KEYS */;
INSERT INTO `Produtos` VALUES (1,'Papel A4','Papelaria',500,100,'2026-06-01','Papelaria Central'),(2,'Caneta Azul','Papelaria',80,20,'2026-06-01','Papelaria Central'),(3,'Caneta Preta','Papelaria',60,15,'2026-06-01','Papelaria Central'),(4,'Prancheta','Escritorio',12,3,'2026-06-03','OfficeMix'),(5,'Ficha de Anamnese','Impresso',300,50,'2026-06-05','Grafica Recife'),(6,'Papel A4','Papelaria',500,100,'2026-06-01','Papelaria Central'),(7,'Caneta Azul','Papelaria',80,20,'2026-06-01','Papelaria Central'),(8,'Caneta Preta','Papelaria',60,15,'2026-06-01','Papelaria Central'),(9,'Prancheta','Escritorio',12,3,'2026-06-03','OfficeMix'),(10,'Ficha de Anamnese','Impresso',300,50,'2026-06-05','Grafica Recife'),(11,'Papel A4','Papelaria',500,100,'2026-06-01','Papelaria Central'),(12,'Caneta Azul','Papelaria',80,20,'2026-06-01','Papelaria Central'),(13,'Caneta Preta','Papelaria',60,15,'2026-06-01','Papelaria Central'),(14,'Prancheta','Escritorio',12,3,'2026-06-03','OfficeMix'),(15,'Ficha de Anamnese','Impresso',300,50,'2026-06-05','Grafica Recife'),(16,'Teste Psicologico Infantil','Teste Psicologico',15,5,'2026-06-08','PsiTestes'),(17,'Teste de Personalidade','Teste Psicologico',10,3,'2026-06-08','PsiTestes'),(18,'Alcool em Gel','Higiene',25,5,'2026-06-12','Higiene Brasil'),(19,'Papel Toalha','Higiene',40,10,'2026-06-12','Higiene Brasil'),(20,'Lenco de Papel','Higiene',35,10,'2026-06-12','Higiene Brasil');
/*!40000 ALTER TABLE `Produtos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Profissionais`
--

DROP TABLE IF EXISTS `Profissionais`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Profissionais` (
  `id_profissional` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) NOT NULL,
  `DataNascimento` date NOT NULL,
  `cpf` varchar(14) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `email` varchar(50) NOT NULL,
  `endereco` varchar(50) NOT NULL,
  `funcao` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_profissional`),
  UNIQUE KEY `cpf` (`cpf`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Profissionais`
--

LOCK TABLES `Profissionais` WRITE;
/*!40000 ALTER TABLE `Profissionais` DISABLE KEYS */;
INSERT INTO `Profissionais` VALUES (1,'arthur nascimento','2007-06-01','035.361.144-15','81988767729','arthurnascimento@gmail.com','rua dos doidos N66 tabajara','psicologo'),(2,'thais seilaoq','2008-03-13','111.991.014-51','8198834-5721','thaisseilaoq@gmail.com','rua da aura negativa n42 tabajara','psicologo'),(3,'fandango tuco','2020-11-01','123.456.789-10','81984051509','tucoprimeirofandango@gmail.com','rua primeira aurora n1','administrador'),(14,'Ana Paula Santos','1995-03-15','111.111.111-11','81988880001','ana.paula@gmail.com','Rua das Flores 10','Recepcionista'),(15,'Carlos Eduardo Lima','1990-07-22','222.222.222-22','81988880002','carlos.lima@gmail.com','Rua Central 25','Secretário'),(16,'Fernanda Alves','1988-11-08','333.333.333-33','81988880003','fernanda.alves@gmail.com','Av. Boa Vista 100','Auxiliar Administrativo'),(17,'Marcos Vinicius','1992-01-19','444.444.444-44','81988880004','marcos.v@gmail.com','Rua do Sol 50','Assistente Financeiro'),(18,'Juliana Ribeiro','1997-09-30','555.555.555-55','81988880005','juliana.r@gmail.com','Rua Aurora 88','Recepcionista'),(19,'Paulo Henrique','1985-05-11','666.666.666-66','81988880006','paulo.h@gmail.com','Rua do Futuro 42','Auxiliar de Limpeza'),(20,'Mariana Costa','1994-12-04','777.777.777-77','81988880007','mariana.costa@gmail.com','Rua da Paz 15','Assistente Administrativo'),(21,'Ricardo Gomes','1989-08-17','888.888.888-88','81988880008','ricardo.g@gmail.com','Av. Recife 500','Contador'),(22,'Beatriz Fernandes','1996-02-27','999.999.999-99','81988880009','beatriz.f@gmail.com','Rua Imperial 77','Estagiária de Psicologia'),(23,'João Pedro Martins','1998-10-13','123.456.789-11','81988880010','joao.m@gmail.com','Rua da Concórdia 31','Técnico de TI');
/*!40000 ALTER TABLE `Profissionais` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Receitas`
--

DROP TABLE IF EXISTS `Receitas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Receitas` (
  `id_receita` int NOT NULL AUTO_INCREMENT,
  `data` date NOT NULL,
  `id_paciente` int DEFAULT NULL,
  `servico` varchar(50) NOT NULL,
  `FormaPagamento` enum('pix','cartão','dinheiro') DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `status` enum('pago','pendente') DEFAULT NULL,
  PRIMARY KEY (`id_receita`),
  KEY `id_paciente` (`id_paciente`),
  CONSTRAINT `Receitas_ibfk_1` FOREIGN KEY (`id_paciente`) REFERENCES `Pacientes` (`id_paciente`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Receitas`
--

LOCK TABLES `Receitas` WRITE;
/*!40000 ALTER TABLE `Receitas` DISABLE KEYS */;
INSERT INTO `Receitas` VALUES (1,'2026-04-26',1,'sessão','cartão',200.00,'pago'),(2,'2026-05-01',8,'sessão','pix',150.00,'pago'),(3,'2026-05-03',9,'sessão','cartão',150.00,'pago'),(4,'2026-05-05',10,'sessão','dinheiro',150.00,'pago'),(5,'2026-05-07',11,'sessão','pix',150.00,'pendente'),(6,'2026-05-10',12,'avaliação','cartão',200.00,'pago'),(7,'2026-05-12',13,'sessão','pix',150.00,'pendente'),(8,'2026-05-14',8,'sessão','dinheiro',150.00,'pendente'),(9,'2026-05-17',10,'sessão','cartão',150.00,'pago'),(10,'2026-05-20',12,'avaliação','pix',200.00,'pago'),(11,'2026-05-15',9,'sessão','dinheiro',150.00,'pendente');
/*!40000 ALTER TABLE `Receitas` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`emanuel`@`localhost`*/ /*!50003 TRIGGER `receita_valida` BEFORE INSERT ON `Receitas` FOR EACH ROW BEGIN

    IF NEW.valor <= 0 THEN

        SIGNAL SQLSTATE '45000'

        set MESSAGE_TEXT =
        'Valor invalido';

    END IF;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `anamnese`
--

DROP TABLE IF EXISTS `anamnese`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `anamnese` (
  `id_anamnese` int NOT NULL AUTO_INCREMENT,
  `id_paciente` int DEFAULT NULL,
  `id_contato` int DEFAULT NULL,
  `MotivoDaConsulta` varchar(50) NOT NULL,
  `historico_consulta` varchar(50) DEFAULT NULL,
  `DoencasFisicas` varchar(100) DEFAULT NULL,
  `historico_medicamentos` text,
  `HistoricoPsiquiatrico` text,
  `HistoricoPsiquiatricoFamiliar` text,
  `RelacaoComFamilia` text,
  `sono` varchar(50) DEFAULT NULL,
  `alimentacao` varchar(50) DEFAULT NULL,
  `Uso_alcool_drogas` text,
  `AtividadeFisica` text,
  `ansiedade` enum('leve','moderada','intensa') DEFAULT NULL,
  `humor` varchar(20) DEFAULT NULL,
  `estresse` varchar(25) DEFAULT NULL,
  `PensamentosRecorrentes` text,
  `objetivo` text,
  `observacoes` text,
  `tempo_queixa` varchar(50) DEFAULT NULL,
  `id_profissional` int DEFAULT NULL,
  PRIMARY KEY (`id_anamnese`),
  KEY `id_paciente` (`id_paciente`),
  KEY `id_contato` (`id_contato`),
  KEY `id_profissional` (`id_profissional`),
  CONSTRAINT `anamnese_ibfk_1` FOREIGN KEY (`id_paciente`) REFERENCES `Pacientes` (`id_paciente`),
  CONSTRAINT `anamnese_ibfk_2` FOREIGN KEY (`id_contato`) REFERENCES `ContatoDeEmergencia` (`id_contato`),
  CONSTRAINT `anamnese_ibfk_3` FOREIGN KEY (`id_profissional`) REFERENCES `Profissionais` (`id_profissional`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `anamnese`
--

LOCK TABLES `anamnese` WRITE;
/*!40000 ALTER TABLE `anamnese` DISABLE KEYS */;
INSERT INTO `anamnese` VALUES (1,1,1,'ouvindo vozes recorrentemente','faz terapia à 3 meses','nenhuma','não tem tomado nenhum medicamento ultimamente','nunca fez psiquiata','tem um tio esquisofrenico e a mãe tem suspeita de autismo','tem uma relaçao boa com os irmãos mas diz que recebe cobrança excessiva com os pais','dorme 8 horas','não se alimenta muito bem','ingere alcool e fuma maconha socialmente','faz academia por 5 dias na semana','moderada','varia bastante','estresse moderado','ele pensa que farma muita aura e está sempre preocupado com essas vozes na cabeça, ele diz que elas ameaçam ele','um jeito de controlar as vozes que ele ouve','me preocupo com essas vozes dele já que ele diz sofrer ameaças quando elas aparecem, preciso investigar melhor\nobs:ele ta sempre falando sobre farmar aura e brainhots também preciso investigar isso','2 anos',2),(14,8,2,'Dificuldade em lidar com pressão profissional','Nunca realizou terapia','Nenhuma','Nenhum medicamento','Sem histórico','Pai apresentou ansiedade','Boa relação familiar','Dorme cerca de 7 horas','Alimentação equilibrada','Álcool ocasionalmente','Caminhada 3 vezes por semana','moderada','estável','médio','Preocupação constante com desempenho profissional','Melhorar controle emocional','Paciente colaborativo','6 meses',1),(15,9,3,'Baixa autoestima e insegurança social','Fez acompanhamento psicológico por 6 meses','Nenhuma','Vitaminas','Sem histórico','Sem histórico relevante','Boa relação com a mãe','Dorme aproximadamente 5 horas','Alimentação irregular','Não utiliza','Sedentária','intensa','oscilante','alto','Medo excessivo de julgamento','Desenvolver autoconfiança','Mostrou interesse no processo terapêutico','2 meses',2),(16,10,4,'Dificuldade de adaptação à rotina acadêmica','Nunca realizou terapia','Rinite','Antialérgico','Sem histórico','Tia com depressão','Boa convivência familiar','Dorme cerca de 8 horas','Alimentação adequada','Não utiliza','Academia 4 vezes por semana','leve','bom','baixo','Preocupações relacionadas aos estudos','Melhor organização emocional','Paciente comunicativa','4 anos',1),(17,11,5,'Conflitos familiares e estresse emocional','Realizou terapia na adolescência','Hipertensão leve','Losartana','Histórico de ansiedade','Mãe com depressão','Conflitos frequentes','Sono irregular','Alimentação razoável','Consumo social de álcool','Caminhadas ocasionais','intensa','triste','alto','Pensamentos negativos recorrentes','Reduzir conflitos e melhorar qualidade de vida','Necessita acompanhamento contínuo','1 ano',2),(18,12,6,'Estresse relacionado ao trabalho','Nunca realizou terapia','Nenhuma','Nenhum medicamento','Sem histórico','Sem histórico familiar relevante','Boa relação familiar','Dorme aproximadamente 6 horas','Alimentação equilibrada','Não utiliza','Pratica corrida','moderada','levemente irritada','médio','Excesso de preocupações profissionais','Aprender técnicas de gerenciamento do estresse','Boa disposição para o tratamento','6 anos',1),(19,13,7,'Ansiedade em relação ao futuro profissional','Nunca realizou terapia','Miopia','Nenhum medicamento','Sem histórico','Sem histórico familiar','Boa relação familiar','Dorme cerca de 7 horas','Alimentação adequada','Não utiliza','Musculação 5 vezes por semana','leve','bom','baixo','Preocupação com carreira e estudos','Desenvolver confiança e planejamento pessoal','Paciente motivado e participativo','5 meses',2);
/*!40000 ALTER TABLE `anamnese` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `anamnese_completa`
--

DROP TABLE IF EXISTS `anamnese_completa`;
/*!50001 DROP VIEW IF EXISTS `anamnese_completa`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `anamnese_completa` AS SELECT 
 1 AS `id_anamnese`,
 1 AS `id_paciente`,
 1 AS `paciente`,
 1 AS `id_contato`,
 1 AS `contato_emergencia`,
 1 AS `telefone_contato`,
 1 AS `relacao`,
 1 AS `id_profissional`,
 1 AS `profissional`,
 1 AS `MotivoDaConsulta`,
 1 AS `historico_consulta`,
 1 AS `DoencasFisicas`,
 1 AS `historico_medicamentos`,
 1 AS `HistoricoPsiquiatrico`,
 1 AS `HistoricoPsiquiatricoFamiliar`,
 1 AS `RelacaoComFamilia`,
 1 AS `sono`,
 1 AS `alimentacao`,
 1 AS `Uso_alcool_drogas`,
 1 AS `AtividadeFisica`,
 1 AS `ansiedade`,
 1 AS `humor`,
 1 AS `estresse`,
 1 AS `PensamentosRecorrentes`,
 1 AS `objetivo`,
 1 AS `observacoes`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `lucro_liquido`
--

DROP TABLE IF EXISTS `lucro_liquido`;
/*!50001 DROP VIEW IF EXISTS `lucro_liquido`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `lucro_liquido` AS SELECT 
 1 AS `ReceitasPagas`,
 1 AS `valor_total_despesas`,
 1 AS `lucro_liquido`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `total_despesas`
--

DROP TABLE IF EXISTS `total_despesas`;
/*!50001 DROP VIEW IF EXISTS `total_despesas`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `total_despesas` AS SELECT 
 1 AS `ValorTotal`,
 1 AS `quantidade_despesas`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `total_receitas`
--

DROP TABLE IF EXISTS `total_receitas`;
/*!50001 DROP VIEW IF EXISTS `total_receitas`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `total_receitas` AS SELECT 
 1 AS `ValorTotal`,
 1 AS `quantidade_sessoes`,
 1 AS `total_pago`,
 1 AS `total_pendente`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'clinica_psicologica'
--
/*!50003 DROP FUNCTION IF EXISTS `calcular_idade` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`emanuel`@`localhost` FUNCTION `calcular_idade`(
    nascimento DATE
) RETURNS int
    DETERMINISTIC
BEGIN

    RETURN TIMESTAMPDIFF(
        YEAR,
        nascimento,
        CURDATE()
    );

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `agendar_atendimento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`emanuel`@`localhost` PROCEDURE `agendar_atendimento`(
a_data date,
a_hora time,
a_id_paciente int,
a_id_profissional int,
a_tipo_atendimento enum('presencial','confirmado','realizado','cancelado','faltou'),
a_observacoes text
)
begin
	insert into Atendimentos(
	data,
	hora,
	id_paciente,
	id_profissional,
	tipo_atendimento,
	observacoes
	)
	values(
	a_data,
	a_id_paciente,
	a_id_profissional,
	a_tipo_atendimento,
	a_observacoes
	);
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `criar_anamnese` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`emanuel`@`localhost` PROCEDURE `criar_anamnese`(
	a_id_paciente int,
	a_id_contato int,
	a_MotivoDaConsulta varchar(50),
	a_historico_consulta varchar(50),
	a_DoencasFisicas varchar(100),
	a_historico_medicamentos text,
	a_HistoricoPsiquiatrico text,
	a_HistoricoPsiquiatricoFamiliar text,
	a_RelacaoComFamilia text,
	a_sono varchar(50),
	a_alimentacao varchar(50),
	a_Uso_alcool_drogas text,
	a_AtividadeFisica text,
	a_ansiedade enum('leve','moderada','intensa'),
	a_humor varchar(15),
	a_estresse varchar(25),
	a_PensamentosRecorrentes text,
	a_objetivo text,
	a_observacoes text
)
begin
	insert into anamnese(
	id_paciente,
	id_contato,
	MotivoDaConsulta,
	historico_consulta,
	DoencasFisicas,
	historico_medicamentos,
	HistoricoPsiquiatrico,
	HistoricoPsiquiatricoFamiliar,
	RelacaoComFamilia,
	sono,
	alimentacao,
	Uso_alcool_drogas,
	AtividadeFisica,
	ansiedade,
	humor,
	estresse,
	PensamentosRecorrentes,
	objetivo,
	observacoes
)
values(
	a_id_paciente,
	a_id_contato,
	a_MotivoDaConsulta,
	a_historico_consulta,
	a_DoencasFisicas,
	a_historico_medicamentos,
	a_HistoricoPsiquiatrico,
	a_HistoricoPsiquiatricoFamiliar,
	a_RelacaoComFamilia,
	a_sono,
	a_alimentacao,
	a_Uso_alcool_drogas,
	a_AtividadeFisica,
	a_ansiedade,
	a_humor,
	a_estresse,
	a_PensamentosRecorrentes,
	a_objetivo,
	a_observacoes
);
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `inserir_paciente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`emanuel`@`localhost` PROCEDURE `inserir_paciente`(
    p_nome varchar(50),
    p_datanascimento date,
    p_cpf varchar(14),
    p_telefone varchar(20),
    p_email varchar(50),
    p_endereco varchar(50),
    p_profissao varchar(20),
    p_estado_civil varchar(20)
)
BEGIN

    INSERT INTO Pacientes(
        nome,
        DataNascimento,
        cpf,
        telefone,
        email,
        endereco,
        profissao,
        estado_civil
    )
    VALUES(
        p_nome,
        p_datanascimento,
        p_cpf,
        p_telefone,
        p_email,
        p_endereco,
        p_profissao,
        p_estado_civil
    );

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `inserir_profissional` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`emanuel`@`localhost` PROCEDURE `inserir_profissional`(
f_nome varchar(50),
f_DataNascimento date,
f_cpf varchar(14),
f_telefone varchar(20),
f_email varchar(50),
f_endereco varchar(50),
f_funcao varchar(50)
)
begin
	insert into Profissionais(
	nome,
	DataNascimento,
	cpf,
	telefone,
	email,
	endereco,
	funcao)
	
	values(
	f_nome,
	f_DataNascimento,
	f_cpf,
	f_telefone,
	f_email,
	f_endereco,
	f_funcao
	);
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `anamnese_completa`
--

/*!50001 DROP VIEW IF EXISTS `anamnese_completa`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`emanuel`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `anamnese_completa` AS select `a`.`id_anamnese` AS `id_anamnese`,`p`.`id_paciente` AS `id_paciente`,`p`.`nome` AS `paciente`,`c`.`id_contato` AS `id_contato`,`c`.`nome` AS `contato_emergencia`,`c`.`telefone` AS `telefone_contato`,`c`.`relacao` AS `relacao`,`pr`.`id_profissional` AS `id_profissional`,`pr`.`nome` AS `profissional`,`a`.`MotivoDaConsulta` AS `MotivoDaConsulta`,`a`.`historico_consulta` AS `historico_consulta`,`a`.`DoencasFisicas` AS `DoencasFisicas`,`a`.`historico_medicamentos` AS `historico_medicamentos`,`a`.`HistoricoPsiquiatrico` AS `HistoricoPsiquiatrico`,`a`.`HistoricoPsiquiatricoFamiliar` AS `HistoricoPsiquiatricoFamiliar`,`a`.`RelacaoComFamilia` AS `RelacaoComFamilia`,`a`.`sono` AS `sono`,`a`.`alimentacao` AS `alimentacao`,`a`.`Uso_alcool_drogas` AS `Uso_alcool_drogas`,`a`.`AtividadeFisica` AS `AtividadeFisica`,`a`.`ansiedade` AS `ansiedade`,`a`.`humor` AS `humor`,`a`.`estresse` AS `estresse`,`a`.`PensamentosRecorrentes` AS `PensamentosRecorrentes`,`a`.`objetivo` AS `objetivo`,`a`.`observacoes` AS `observacoes` from (((`anamnese` `a` join `Pacientes` `p` on((`a`.`id_paciente` = `p`.`id_paciente`))) join `ContatoDeEmergencia` `c` on((`a`.`id_contato` = `c`.`id_contato`))) join `Profissionais` `pr` on((`a`.`id_profissional` = `pr`.`id_profissional`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `lucro_liquido`
--

/*!50001 DROP VIEW IF EXISTS `lucro_liquido`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`emanuel`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `lucro_liquido` AS select (select sum(`Receitas`.`valor`) from `Receitas` where (`Receitas`.`status` = 'pago')) AS `ReceitasPagas`,(select sum(`Despesas`.`valor`) from `Despesas`) AS `valor_total_despesas`,((select sum(`Receitas`.`valor`) from `Receitas` where (`Receitas`.`status` = 'pago')) - (select sum(`Despesas`.`valor`) from `Despesas`)) AS `lucro_liquido` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `total_despesas`
--

/*!50001 DROP VIEW IF EXISTS `total_despesas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`emanuel`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `total_despesas` AS select sum(`Despesas`.`valor`) AS `ValorTotal`,count(0) AS `quantidade_despesas` from `Despesas` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `total_receitas`
--

/*!50001 DROP VIEW IF EXISTS `total_receitas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`emanuel`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `total_receitas` AS select sum(`Receitas`.`valor`) AS `ValorTotal`,count(0) AS `quantidade_sessoes`,sum((case when (`Receitas`.`status` = 'pago') then `Receitas`.`valor` else 0 end)) AS `total_pago`,sum((case when (`Receitas`.`status` = 'pendente') then `Receitas`.`valor` else 0 end)) AS `total_pendente` from `Receitas` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-02 20:54:20
