-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: websiteevaluation
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `accessibility_breakdown`
--

DROP TABLE IF EXISTS `accessibility_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accessibility_breakdown` (
  `AccessibilityID` varchar(5) NOT NULL,
  `CategoryID` varchar(5) NOT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `CurrentStatus` varchar(20) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`AccessibilityID`),
  KEY `FK_Accessibility_Category` (`CategoryID`),
  CONSTRAINT `FK_Accessibility_Category` FOREIGN KEY (`CategoryID`) REFERENCES `website_evaluation` (`CategoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accessibility_breakdown`
--

LOCK TABLES `accessibility_breakdown` WRITE;
/*!40000 ALTER TABLE `accessibility_breakdown` DISABLE KEYS */;
INSERT INTO `accessibility_breakdown` VALUES ('A1','C2','Image Alternative Text','Availability of descriptive alt text for informative images.','Good',80.00,'Add meaningful alt text for all informative images and use empty alt=\"\" for decorative images.'),('A2','C2','Form Accessibility','Proper labeling and accessibility of form controls.','Good',80.00,'Associate all input fields with descriptive <label> elements.'),('A3','C2','Color Contrast','Readability of text against background colors.','Fair',76.00,'Improve text-to-background contrast to meet WCAG 2.1 AA standards (4.5:1).'),('A4','C2','Keyboard Navigation','Accessibility of interactive elements using keyboard only.','Good',82.00,'Ensure all interactive elements are keyboard accessible with visible focus indicators.'),('A5','C2','ARIA & Semantic Structure','Use of ARIA attributes and semantic HTML elements.','Excellent',95.00,'Use semantic HTML and apply ARIA labels only where necessary for assistive technologies.');
/*!40000 ALTER TABLE `accessibility_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `best_practices_breakdown`
--

DROP TABLE IF EXISTS `best_practices_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `best_practices_breakdown` (
  `BestPracticeID` varchar(5) NOT NULL,
  `CategoryID` varchar(5) NOT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `CurrentStatus` varchar(20) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`BestPracticeID`),
  KEY `FK_BestPractices_Category` (`CategoryID`),
  CONSTRAINT `FK_BestPractices_Category` FOREIGN KEY (`CategoryID`) REFERENCES `website_evaluation` (`CategoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `best_practices_breakdown`
--

LOCK TABLES `best_practices_breakdown` WRITE;
/*!40000 ALTER TABLE `best_practices_breakdown` DISABLE KEYS */;
INSERT INTO `best_practices_breakdown` VALUES ('BP1','C3','HTTPS Security','Secure communication using HTTPS protocol.','Excellent',100.00,'Maintain valid SSL/TLS certificates and enforce HTTPS across all pages.'),('BP2','C3','Browser Console Errors','Presence of JavaScript errors and warnings.','Excellent',98.00,'Monitor console logs and remove unnecessary warnings or errors.'),('BP3','C3','Vulnerable Libraries','Security status of third-party JavaScript libraries.','Excellent',97.00,'Keep all external libraries updated to the latest secure versions.'),('BP4','C3','Deprecated APIs','Usage of outdated browser APIs.','Excellent',98.00,'Continue avoiding deprecated APIs and follow modern web standards.'),('BP5','C3','Secure Resource Loading','Safe loading of external resources.','Excellent',96.00,'Ensure all external scripts, fonts, and resources use secure protocols.');
/*!40000 ALTER TABLE `best_practices_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `browser_console_errors_breakdown`
--

DROP TABLE IF EXISTS `browser_console_errors_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `browser_console_errors_breakdown` (
  `ConsoleID` varchar(5) NOT NULL,
  `BestPracticeID` varchar(5) DEFAULT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `MinThreshold` int DEFAULT NULL,
  `MaxScore` int DEFAULT NULL,
  `CurrentValue` int DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`ConsoleID`),
  KEY `BestPracticeID` (`BestPracticeID`),
  CONSTRAINT `browser_console_errors_breakdown_ibfk_1` FOREIGN KEY (`BestPracticeID`) REFERENCES `best_practices_breakdown` (`BestPracticeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `browser_console_errors_breakdown`
--

LOCK TABLES `browser_console_errors_breakdown` WRITE;
/*!40000 ALTER TABLE `browser_console_errors_breakdown` DISABLE KEYS */;
INSERT INTO `browser_console_errors_breakdown` VALUES ('BC1','BP2','JavaScript Errors',90,100,98,'Excellent'),('BC2','BP2','Console Warnings',85,100,97,'Excellent'),('BC3','BP2','Runtime Stability',90,100,99,'Excellent'),('BC4','BP2','Error Handling',85,100,98,'Excellent');
/*!40000 ALTER TABLE `browser_console_errors_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `color_contrast_breakdown`
--

DROP TABLE IF EXISTS `color_contrast_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `color_contrast_breakdown` (
  `ContrastID` varchar(5) NOT NULL,
  `AccessibilityID` varchar(5) DEFAULT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `MinThreshold` int DEFAULT NULL,
  `MaxScore` int DEFAULT NULL,
  `CurrentValue` int DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`ContrastID`),
  KEY `AccessibilityID` (`AccessibilityID`),
  CONSTRAINT `color_contrast_breakdown_ibfk_1` FOREIGN KEY (`AccessibilityID`) REFERENCES `accessibility_breakdown` (`AccessibilityID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `color_contrast_breakdown`
--

LOCK TABLES `color_contrast_breakdown` WRITE;
/*!40000 ALTER TABLE `color_contrast_breakdown` DISABLE KEYS */;
INSERT INTO `color_contrast_breakdown` VALUES ('CC1','A3','Body Text',90,100,80,'Good'),('CC2','A3','Navigation Menu',85,100,75,'Fair'),('CC3','A3','Buttons',85,100,78,'Fair'),('CC4','A3','Footer Text',80,100,71,'Fair');
/*!40000 ALTER TABLE `color_contrast_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `css_delivery_breakdown`
--

DROP TABLE IF EXISTS `css_delivery_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `css_delivery_breakdown` (
  `CSSID` varchar(5) NOT NULL,
  `FCPID` varchar(5) DEFAULT NULL,
  `SubFactor` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`CSSID`),
  KEY `FCPID` (`FCPID`),
  CONSTRAINT `css_delivery_breakdown_ibfk_1` FOREIGN KEY (`FCPID`) REFERENCES `fcp_breakdown` (`FCPID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `css_delivery_breakdown`
--

LOCK TABLES `css_delivery_breakdown` WRITE;
/*!40000 ALTER TABLE `css_delivery_breakdown` DISABLE KEYS */;
INSERT INTO `css_delivery_breakdown` VALUES ('CD1','F2','Critical CSS','CSS required for above-the-fold content.',93.00,'Inline critical CSS.'),('CD2','F2','CSS File Size','Total size of CSS resources.',92.00,'Minify and compress CSS files.'),('CD3','F2','Unused CSS','Presence of unused CSS rules.',91.00,'Remove unused CSS using optimization tools.'),('CD4','F2','Render-Blocking CSS','External stylesheets delaying page rendering.',92.00,'Load non-critical CSS asynchronously.');
/*!40000 ALTER TABLE `css_delivery_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `css_rendering_breakdown`
--

DROP TABLE IF EXISTS `css_rendering_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `css_rendering_breakdown` (
  `CSS_ID` int NOT NULL,
  `LCPID` varchar(5) DEFAULT NULL,
  `Sub_Factor` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Score` int DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`CSS_ID`),
  KEY `LCPID` (`LCPID`),
  CONSTRAINT `css_rendering_breakdown_ibfk_1` FOREIGN KEY (`LCPID`) REFERENCES `lcp_breakdown` (`LCPID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `css_rendering_breakdown`
--

LOCK TABLES `css_rendering_breakdown` WRITE;
/*!40000 ALTER TABLE `css_rendering_breakdown` DISABLE KEYS */;
INSERT INTO `css_rendering_breakdown` VALUES (1,'L3','Critical CSS','Essential CSS required for initial rendering.',88,'Inline above-the-fold CSS.'),(2,'L3','Unused CSS','Presence of unnecessary CSS rules.',86,'Remove unused CSS using build tools.'),(3,'L3','CSS Minification','Compression of CSS files.',87,'Minify CSS before deployment.'),(4,'L3','Render-Blocking Stylesheets','External CSS delaying rendering.',87,'Load non-critical CSS asynchronously.');
/*!40000 ALTER TABLE `css_rendering_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deprecated_apis_breakdown`
--

DROP TABLE IF EXISTS `deprecated_apis_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deprecated_apis_breakdown` (
  `APIID` varchar(5) NOT NULL,
  `BestPracticeID` varchar(5) DEFAULT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `MinThreshold` int DEFAULT NULL,
  `MaxScore` int DEFAULT NULL,
  `CurrentValue` int DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`APIID`),
  KEY `BestPracticeID` (`BestPracticeID`),
  CONSTRAINT `deprecated_apis_breakdown_ibfk_1` FOREIGN KEY (`BestPracticeID`) REFERENCES `best_practices_breakdown` (`BestPracticeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deprecated_apis_breakdown`
--

LOCK TABLES `deprecated_apis_breakdown` WRITE;
/*!40000 ALTER TABLE `deprecated_apis_breakdown` DISABLE KEYS */;
INSERT INTO `deprecated_apis_breakdown` VALUES ('DA1','BP4','Deprecated API Usage',90,100,98,'Excellent'),('DA2','BP4','Modern Web Standards',90,100,97,'Excellent'),('DA3','BP4','Browser Compatibility',85,100,98,'Excellent'),('DA4','BP4','Future Compatibility',85,100,97,'Excellent');
/*!40000 ALTER TABLE `deprecated_apis_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fcp_breakdown`
--

DROP TABLE IF EXISTS `fcp_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fcp_breakdown` (
  `FCPID` varchar(5) NOT NULL,
  `PerformanceID` varchar(5) NOT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `CurrentStatus` varchar(20) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`FCPID`),
  KEY `FK_FCP_Performance` (`PerformanceID`),
  CONSTRAINT `FK_FCP_Performance` FOREIGN KEY (`PerformanceID`) REFERENCES `performance_breakdown` (`PerformanceID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fcp_breakdown`
--

LOCK TABLES `fcp_breakdown` WRITE;
/*!40000 ALTER TABLE `fcp_breakdown` DISABLE KEYS */;
INSERT INTO `fcp_breakdown` VALUES ('F1','P2','HTML Response','Time taken to receive the initial HTML document.','Excellent',94.00,'Optimize server response and HTML delivery.'),('F2','P2','CSS Delivery','Speed of loading CSS required for first paint.','Excellent',93.00,'Inline critical CSS and remove unused CSS.'),('F3','P2','Initial JavaScript','Impact of JavaScript before first paint.','Good',90.00,'Reduce render-blocking JavaScript.'),('F4','P2','Font Rendering','Loading of fonts before first content appears.','Excellent',93.00,'Preload fonts and use font-display:swap.');
/*!40000 ALTER TABLE `fcp_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `font_loading_breakdown`
--

DROP TABLE IF EXISTS `font_loading_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `font_loading_breakdown` (
  `Font_ID` int NOT NULL,
  `LCPID` varchar(5) DEFAULT NULL,
  `Sub_Factor` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Score` int DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Font_ID`),
  KEY `LCPID` (`LCPID`),
  CONSTRAINT `font_loading_breakdown_ibfk_1` FOREIGN KEY (`LCPID`) REFERENCES `lcp_breakdown` (`LCPID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `font_loading_breakdown`
--

LOCK TABLES `font_loading_breakdown` WRITE;
/*!40000 ALTER TABLE `font_loading_breakdown` DISABLE KEYS */;
INSERT INTO `font_loading_breakdown` VALUES (1,'L4','Font File Size','Size of downloaded font files.',84,'Use compressed WOFF2 font format.'),(2,'L4','Font Display Strategy','Method used while fonts are loading.',86,'Apply font-display: swap.'),(3,'L4','Font Preloading','Priority loading of critical fonts.',85,'Preload commonly used fonts.'),(4,'L4','Number of Font Requests','Total font files requested by the page.',85,'Reduce font families and weights.');
/*!40000 ALTER TABLE `font_loading_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `font_rendering_breakdown`
--

DROP TABLE IF EXISTS `font_rendering_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `font_rendering_breakdown` (
  `FontID` varchar(5) NOT NULL,
  `FCPID` varchar(5) DEFAULT NULL,
  `SubFactor` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`FontID`),
  KEY `FCPID` (`FCPID`),
  CONSTRAINT `font_rendering_breakdown_ibfk_1` FOREIGN KEY (`FCPID`) REFERENCES `fcp_breakdown` (`FCPID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `font_rendering_breakdown`
--

LOCK TABLES `font_rendering_breakdown` WRITE;
/*!40000 ALTER TABLE `font_rendering_breakdown` DISABLE KEYS */;
INSERT INTO `font_rendering_breakdown` VALUES ('FR1','F4','Font File Size','Size of downloaded font files.',93.00,'Use compressed WOFF2 fonts.'),('FR2','F4','Font Loading Strategy','Method used while fonts are loading.',94.00,'Apply font-display: swap.'),('FR3','F4','Font Preloading','Priority loading of important fonts.',92.00,'Preload primary fonts.'),('FR4','F4','Number of Font Requests','Total font resources requested.',93.00,'Reduce unnecessary font families and weights.');
/*!40000 ALTER TABLE `font_rendering_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `form_accessibility_breakdown`
--

DROP TABLE IF EXISTS `form_accessibility_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `form_accessibility_breakdown` (
  `FormID` varchar(5) NOT NULL,
  `AccessibilityID` varchar(5) DEFAULT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `MinThreshold` int DEFAULT NULL,
  `MaxScore` int DEFAULT NULL,
  `CurrentValue` int DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`FormID`),
  KEY `AccessibilityID` (`AccessibilityID`),
  CONSTRAINT `form_accessibility_breakdown_ibfk_1` FOREIGN KEY (`AccessibilityID`) REFERENCES `accessibility_breakdown` (`AccessibilityID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `form_accessibility_breakdown`
--

LOCK TABLES `form_accessibility_breakdown` WRITE;
/*!40000 ALTER TABLE `form_accessibility_breakdown` DISABLE KEYS */;
INSERT INTO `form_accessibility_breakdown` VALUES ('FA1','A2','Form Labels',90,100,82,'Good'),('FA2','A2','Placeholder Usage',75,100,78,'Fair'),('FA3','A2','Error Messages',85,100,80,'Good'),('FA4','A2','Button Labels',90,100,80,'Good');
/*!40000 ALTER TABLE `form_accessibility_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hero_image_loading_breakdown`
--

DROP TABLE IF EXISTS `hero_image_loading_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hero_image_loading_breakdown` (
  `HeroID` varchar(5) NOT NULL,
  `LCPID` varchar(5) NOT NULL,
  `SubFactor` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`HeroID`),
  KEY `LCPID` (`LCPID`),
  CONSTRAINT `hero_image_loading_breakdown_ibfk_1` FOREIGN KEY (`LCPID`) REFERENCES `lcp_breakdown` (`LCPID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hero_image_loading_breakdown`
--

LOCK TABLES `hero_image_loading_breakdown` WRITE;
/*!40000 ALTER TABLE `hero_image_loading_breakdown` DISABLE KEYS */;
INSERT INTO `hero_image_loading_breakdown` VALUES ('H1','L1','Image File Size','Size of the hero image affects loading speed.',89.00,'Compress images using lossless or lossy optimization.'),('H2','L1','Image Format','Use of modern image formats (WebP/AVIF).',87.00,'Replace JPEG/PNG with WebP or AVIF.'),('H3','L1','Responsive Images','Images adapt to different screen sizes.',88.00,'Implement srcset and sizes attributes.'),('H4','L1','Image Preloading','Hero image is prioritized during page load.',88.00,'Use <link rel=\"preload\">.');
/*!40000 ALTER TABLE `hero_image_loading_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `html_response_breakdown`
--

DROP TABLE IF EXISTS `html_response_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `html_response_breakdown` (
  `HTMLID` varchar(5) NOT NULL,
  `FCPID` varchar(5) NOT NULL,
  `SubFactor` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`HTMLID`),
  KEY `FCPID` (`FCPID`),
  CONSTRAINT `html_response_breakdown_ibfk_1` FOREIGN KEY (`FCPID`) REFERENCES `fcp_breakdown` (`FCPID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `html_response_breakdown`
--

LOCK TABLES `html_response_breakdown` WRITE;
/*!40000 ALTER TABLE `html_response_breakdown` DISABLE KEYS */;
INSERT INTO `html_response_breakdown` VALUES ('HR1','F1','Server Response Time','Time taken by the server to generate the HTML page.',95.00,'Optimize backend processing and database queries.'),('HR2','F1','DNS Resolution','Time required to resolve the website domain.',94.00,'Use a reliable DNS provider.'),('HR3','F1','Network Latency','Delay during data transmission between server and client.',93.00,'Use a CDN to reduce latency.'),('HR4','F1','HTML File Size','Size of the HTML document delivered to the browser.',94.00,'Minify HTML and remove unnecessary markup.');
/*!40000 ALTER TABLE `html_response_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `https_security_breakdown`
--

DROP TABLE IF EXISTS `https_security_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `https_security_breakdown` (
  `HTTPSID` varchar(5) NOT NULL,
  `BestPracticeID` varchar(5) DEFAULT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `MinThreshold` int DEFAULT NULL,
  `MaxScore` int DEFAULT NULL,
  `CurrentValue` int DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`HTTPSID`),
  KEY `BestPracticeID` (`BestPracticeID`),
  CONSTRAINT `https_security_breakdown_ibfk_1` FOREIGN KEY (`BestPracticeID`) REFERENCES `best_practices_breakdown` (`BestPracticeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `https_security_breakdown`
--

LOCK TABLES `https_security_breakdown` WRITE;
/*!40000 ALTER TABLE `https_security_breakdown` DISABLE KEYS */;
INSERT INTO `https_security_breakdown` VALUES ('HS1','BP1','SSL Certificate',90,100,100,'Excellent'),('HS2','BP1','HTTPS Redirect',90,100,100,'Excellent'),('HS3','BP1','Secure Page Loading',95,100,100,'Excellent'),('HS4','BP1','Mixed Content Prevention',90,100,100,'Excellent');
/*!40000 ALTER TABLE `https_security_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `image_alternative_text_breakdown`
--

DROP TABLE IF EXISTS `image_alternative_text_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `image_alternative_text_breakdown` (
  `ImageID` varchar(5) NOT NULL,
  `AccessibilityID` varchar(5) NOT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `MinThreshold` int DEFAULT NULL,
  `MaxScore` int DEFAULT NULL,
  `CurrentValue` int DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`ImageID`),
  KEY `AccessibilityID` (`AccessibilityID`),
  CONSTRAINT `image_alternative_text_breakdown_ibfk_1` FOREIGN KEY (`AccessibilityID`) REFERENCES `accessibility_breakdown` (`AccessibilityID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `image_alternative_text_breakdown`
--

LOCK TABLES `image_alternative_text_breakdown` WRITE;
/*!40000 ALTER TABLE `image_alternative_text_breakdown` DISABLE KEYS */;
INSERT INTO `image_alternative_text_breakdown` VALUES ('IA1','A1','Banner Images',85,100,82,'Good'),('IA2','A1','Faculty & Student Images',80,100,78,'Fair'),('IA3','A1','Icons & Logos',90,100,80,'Good'),('IA4','A1','Gallery Images',85,100,80,'Good');
/*!40000 ALTER TABLE `image_alternative_text_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `initial_javascript_breakdown`
--

DROP TABLE IF EXISTS `initial_javascript_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `initial_javascript_breakdown` (
  `JSID` varchar(5) NOT NULL,
  `FCPID` varchar(5) DEFAULT NULL,
  `SubFactor` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`JSID`),
  KEY `FCPID` (`FCPID`),
  CONSTRAINT `initial_javascript_breakdown_ibfk_1` FOREIGN KEY (`FCPID`) REFERENCES `fcp_breakdown` (`FCPID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `initial_javascript_breakdown`
--

LOCK TABLES `initial_javascript_breakdown` WRITE;
/*!40000 ALTER TABLE `initial_javascript_breakdown` DISABLE KEYS */;
INSERT INTO `initial_javascript_breakdown` VALUES ('JS1','F3','JavaScript File Size','Size of JavaScript resources downloaded.',90.00,'Split large bundles into smaller chunks.'),('JS2','F3','Script Execution Time','Time taken to execute JavaScript.',89.00,'Optimize code and remove unused functions.'),('JS3','F3','Deferred Scripts','Loading of non-critical JavaScript after page render.',91.00,'Use defer or async attributes.'),('JS4','F3','Third-Party Scripts','Impact of external libraries and services.',90.00,'Remove unnecessary third-party scripts.');
/*!40000 ALTER TABLE `initial_javascript_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `javascript_execution_breakdown`
--

DROP TABLE IF EXISTS `javascript_execution_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `javascript_execution_breakdown` (
  `JSID` varchar(5) NOT NULL,
  `TBTID` varchar(5) NOT NULL,
  `SubFactor` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`JSID`),
  KEY `TBTID` (`TBTID`),
  CONSTRAINT `javascript_execution_breakdown_ibfk_1` FOREIGN KEY (`TBTID`) REFERENCES `tbt_breakdown` (`TBTID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `javascript_execution_breakdown`
--

LOCK TABLES `javascript_execution_breakdown` WRITE;
/*!40000 ALTER TABLE `javascript_execution_breakdown` DISABLE KEYS */;
INSERT INTO `javascript_execution_breakdown` VALUES ('JE1','T1','JavaScript Bundle Size','Large JavaScript files increase execution time.',92.00,'Split large bundles using code splitting and lazy loading.'),('JE2','T1','Script Parsing','Time required by the browser to parse JavaScript.',91.00,'Minify and compress JavaScript files.'),('JE3','T1','Script Compilation','Browser compilation of JavaScript before execution.',92.00,'Remove unused code and enable tree shaking.'),('JE4','T1','JavaScript Execution Time','Time spent executing JavaScript on the main thread.',93.00,'Optimize functions and defer non-critical scripts.');
/*!40000 ALTER TABLE `javascript_execution_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `keyboard_navigation_breakdown`
--

DROP TABLE IF EXISTS `keyboard_navigation_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `keyboard_navigation_breakdown` (
  `KeyboardID` varchar(5) NOT NULL,
  `AccessibilityID` varchar(5) DEFAULT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `MinThreshold` int DEFAULT NULL,
  `MaxScore` int DEFAULT NULL,
  `CurrentValue` int DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`KeyboardID`),
  KEY `AccessibilityID` (`AccessibilityID`),
  CONSTRAINT `keyboard_navigation_breakdown_ibfk_1` FOREIGN KEY (`AccessibilityID`) REFERENCES `accessibility_breakdown` (`AccessibilityID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `keyboard_navigation_breakdown`
--

LOCK TABLES `keyboard_navigation_breakdown` WRITE;
/*!40000 ALTER TABLE `keyboard_navigation_breakdown` DISABLE KEYS */;
INSERT INTO `keyboard_navigation_breakdown` VALUES ('KN1','A4','Main Navigation',90,100,84,'Good'),('KN2','A4','Tab Order',85,100,81,'Good'),('KN3','A4','Focus Indicators',90,100,80,'Good'),('KN4','A4','Dialog Navigation',80,100,79,'Fair');
/*!40000 ALTER TABLE `keyboard_navigation_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lcp_breakdown`
--

DROP TABLE IF EXISTS `lcp_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lcp_breakdown` (
  `LCPID` varchar(5) NOT NULL,
  `PerformanceID` varchar(5) NOT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `CurrentStatus` varchar(20) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`LCPID`),
  KEY `FK_LCP_Performance` (`PerformanceID`),
  CONSTRAINT `FK_LCP_Performance` FOREIGN KEY (`PerformanceID`) REFERENCES `performance_breakdown` (`PerformanceID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lcp_breakdown`
--

LOCK TABLES `lcp_breakdown` WRITE;
/*!40000 ALTER TABLE `lcp_breakdown` DISABLE KEYS */;
INSERT INTO `lcp_breakdown` VALUES ('L1','P1','Hero Image Loading','Time taken to load the largest visible image','Good',88.00,'Use WebP/AVIF images and responsive image sizing.'),('L2','P1','Main Banner Rendering','Speed of rendering the homepage banner','Good',86.00,'Preload banner assets to reduce render delay.'),('L3','P1','CSS Rendering','CSS required before displaying content','Good',87.00,'Remove unused CSS and inline critical CSS.'),('L4','P1','Font Loading','Time required to display web fonts','Good',85.00,'Use font-display: swap and preload fonts.'),('L5','P1','Server Processing','Initial server response before rendering','Good',89.00,'Improve server-side caching and CDN usage.');
/*!40000 ALTER TABLE `lcp_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `link_optimization_breakdown`
--

DROP TABLE IF EXISTS `link_optimization_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `link_optimization_breakdown` (
  `LinkID` varchar(5) NOT NULL,
  `SEOID` varchar(5) DEFAULT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `MinThreshold` int DEFAULT NULL,
  `MaxScore` int DEFAULT NULL,
  `CurrentValue` int DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`LinkID`),
  KEY `SEOID` (`SEOID`),
  CONSTRAINT `link_optimization_breakdown_ibfk_1` FOREIGN KEY (`SEOID`) REFERENCES `seo_breakdown` (`SEOID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `link_optimization_breakdown`
--

LOCK TABLES `link_optimization_breakdown` WRITE;
/*!40000 ALTER TABLE `link_optimization_breakdown` DISABLE KEYS */;
INSERT INTO `link_optimization_breakdown` VALUES ('LO1','S5','Internal Linking',90,100,97,'Excellent'),('LO2','S5','External Link Quality',85,100,95,'Excellent'),('LO3','S5','Broken Link Management',90,100,98,'Excellent'),('LO4','S5','Anchor Text Optimization',85,100,96,'Excellent');
/*!40000 ALTER TABLE `link_optimization_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `long_tasks_breakdown`
--

DROP TABLE IF EXISTS `long_tasks_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `long_tasks_breakdown` (
  `LTID` varchar(5) NOT NULL,
  `TBTID` varchar(5) NOT NULL,
  `SubFactor` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`LTID`),
  KEY `TBTID` (`TBTID`),
  CONSTRAINT `long_tasks_breakdown_ibfk_1` FOREIGN KEY (`TBTID`) REFERENCES `tbt_breakdown` (`TBTID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `long_tasks_breakdown`
--

LOCK TABLES `long_tasks_breakdown` WRITE;
/*!40000 ALTER TABLE `long_tasks_breakdown` DISABLE KEYS */;
INSERT INTO `long_tasks_breakdown` VALUES ('LT1','T3','Long Task Duration','Tasks exceeding 50 ms block the main thread.',91.00,'Break long tasks into smaller asynchronous operations.'),('LT2','T3','Task Frequency','Number of long-running tasks detected.',90.00,'Reduce unnecessary JavaScript execution.'),('LT3','T3','UI Blocking','Impact of long tasks on user interaction.',92.00,'Use requestIdleCallback() or Web Workers for heavy processing.'),('LT4','T3','CPU Utilization','Processor usage during long tasks.',91.00,'Optimize computationally expensive operations.');
/*!40000 ALTER TABLE `long_tasks_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_banner_rendering_breakdown`
--

DROP TABLE IF EXISTS `main_banner_rendering_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_banner_rendering_breakdown` (
  `BannerID` varchar(5) NOT NULL,
  `LCPID` varchar(5) NOT NULL,
  `SubFactor` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`BannerID`),
  KEY `LCPID` (`LCPID`),
  CONSTRAINT `main_banner_rendering_breakdown_ibfk_1` FOREIGN KEY (`LCPID`) REFERENCES `lcp_breakdown` (`LCPID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_banner_rendering_breakdown`
--

LOCK TABLES `main_banner_rendering_breakdown` WRITE;
/*!40000 ALTER TABLE `main_banner_rendering_breakdown` DISABLE KEYS */;
INSERT INTO `main_banner_rendering_breakdown` VALUES ('B1','L2','Banner Asset Size','Total size of banner images and media.',85.00,'Reduce asset size through compression.'),('B2','L2','Render Priority','Browser prioritization of banner resources.',86.00,'Preload critical banner resources.'),('B3','L2','JavaScript Dependency','Banner rendering affected by JavaScript execution.',87.00,'Reduce render-blocking JavaScript.'),('B4','L2','CSS Styling Efficiency','CSS required to display the banner.',86.00,'Inline critical banner CSS.');
/*!40000 ALTER TABLE `main_banner_rendering_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_thread_activity_breakdown`
--

DROP TABLE IF EXISTS `main_thread_activity_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_thread_activity_breakdown` (
  `MTID` varchar(5) NOT NULL,
  `TBTID` varchar(5) NOT NULL,
  `SubFactor` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`MTID`),
  KEY `TBTID` (`TBTID`),
  CONSTRAINT `main_thread_activity_breakdown_ibfk_1` FOREIGN KEY (`TBTID`) REFERENCES `tbt_breakdown` (`TBTID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_thread_activity_breakdown`
--

LOCK TABLES `main_thread_activity_breakdown` WRITE;
/*!40000 ALTER TABLE `main_thread_activity_breakdown` DISABLE KEYS */;
INSERT INTO `main_thread_activity_breakdown` VALUES ('MT1','T4','Script Processing','Main thread time spent processing JavaScript.',91.00,'Optimize JavaScript execution and defer non-critical scripts.'),('MT2','T4','Style Calculation','Time spent calculating CSS styles.',91.00,'Simplify CSS selectors and remove unused styles.'),('MT3','T4','Layout Processing','Browser layout and reflow operations.',92.00,'Reduce layout shifts and unnecessary DOM updates.'),('MT4','T4','Rendering Operations','Time spent painting and rendering content.',90.00,'Optimize rendering and minimize repaint operations.');
/*!40000 ALTER TABLE `main_thread_activity_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meta_information_breakdown`
--

DROP TABLE IF EXISTS `meta_information_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meta_information_breakdown` (
  `MetaID` varchar(5) NOT NULL,
  `SEOID` varchar(5) DEFAULT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `MinThreshold` int DEFAULT NULL,
  `MaxScore` int DEFAULT NULL,
  `CurrentValue` int DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`MetaID`),
  KEY `SEOID` (`SEOID`),
  CONSTRAINT `meta_information_breakdown_ibfk_1` FOREIGN KEY (`SEOID`) REFERENCES `seo_breakdown` (`SEOID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meta_information_breakdown`
--

LOCK TABLES `meta_information_breakdown` WRITE;
/*!40000 ALTER TABLE `meta_information_breakdown` DISABLE KEYS */;
INSERT INTO `meta_information_breakdown` VALUES ('MI1','S1','Page Titles',90,100,98,'Excellent'),('MI2','S1','Meta Descriptions',90,100,96,'Excellent'),('MI3','S1','Heading Structure (H1-H6)',85,100,95,'Excellent'),('MI4','S1','Keyword Optimization',85,100,97,'Excellent');
/*!40000 ALTER TABLE `meta_information_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mobile_seo_breakdown`
--

DROP TABLE IF EXISTS `mobile_seo_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mobile_seo_breakdown` (
  `MobileID` varchar(5) NOT NULL,
  `SEOID` varchar(5) DEFAULT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `MinThreshold` int DEFAULT NULL,
  `MaxScore` int DEFAULT NULL,
  `CurrentValue` int DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`MobileID`),
  KEY `SEOID` (`SEOID`),
  CONSTRAINT `mobile_seo_breakdown_ibfk_1` FOREIGN KEY (`SEOID`) REFERENCES `seo_breakdown` (`SEOID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mobile_seo_breakdown`
--

LOCK TABLES `mobile_seo_breakdown` WRITE;
/*!40000 ALTER TABLE `mobile_seo_breakdown` DISABLE KEYS */;
INSERT INTO `mobile_seo_breakdown` VALUES ('MS1','S3','Mobile Responsiveness',90,100,97,'Excellent'),('MS2','S3','Mobile Page Layout',85,100,95,'Excellent'),('MS3','S3','Touch Element Optimization',85,100,94,'Excellent'),('MS4','S3','Mobile Loading Experience',90,100,98,'Excellent');
/*!40000 ALTER TABLE `mobile_seo_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `performance_breakdown`
--

DROP TABLE IF EXISTS `performance_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `performance_breakdown` (
  `PerformanceID` varchar(5) NOT NULL,
  `CategoryID` varchar(5) NOT NULL,
  `SubFactor` varchar(150) DEFAULT NULL,
  `Weight` decimal(5,2) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`PerformanceID`),
  KEY `FK_Performance_Category` (`CategoryID`),
  CONSTRAINT `FK_Performance_Category` FOREIGN KEY (`CategoryID`) REFERENCES `website_evaluation` (`CategoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `performance_breakdown`
--

LOCK TABLES `performance_breakdown` WRITE;
/*!40000 ALTER TABLE `performance_breakdown` DISABLE KEYS */;
INSERT INTO `performance_breakdown` VALUES ('P1','C1','Largest Contentful Paint (LCP)',15.00,87.00,'Good'),('P10','C1','Resource Compression',6.00,96.00,'Excellent'),('P2','C1','First Contentful Paint (FCP)',10.00,92.00,'Excellent'),('P3','C1','Speed Index',10.00,90.00,'Good'),('P4','C1','Total Blocking Time (TBT)',15.00,91.00,'Excellent'),('P5','C1','Cumulative Layout Shift (CLS)',10.00,94.00,'Excellent'),('P6','C1','Time to Interactive (TTI)',10.00,89.00,'Good'),('P7','C1','Server Response Time',10.00,88.00,'Good'),('P8','C1','Image Optimization',8.00,90.00,'Good'),('P9','C1','Browser Caching',6.00,95.00,'Excellent');
/*!40000 ALTER TABLE `performance_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seo_breakdown`
--

DROP TABLE IF EXISTS `seo_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seo_breakdown` (
  `SEOID` varchar(5) NOT NULL,
  `CategoryID` varchar(5) NOT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `CurrentStatus` varchar(20) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`SEOID`),
  KEY `FK_SEO_Category` (`CategoryID`),
  CONSTRAINT `FK_SEO_Category` FOREIGN KEY (`CategoryID`) REFERENCES `website_evaluation` (`CategoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seo_breakdown`
--

LOCK TABLES `seo_breakdown` WRITE;
/*!40000 ALTER TABLE `seo_breakdown` DISABLE KEYS */;
INSERT INTO `seo_breakdown` VALUES ('S1','C4','Meta Information','Availability and optimization of title and meta description tags.','Excellent',97.00,'Ensure every page has unique and descriptive title tags and meta descriptions.'),('S2','C4','Crawlability','Search engine ability to access and index website pages.','Excellent',96.00,'Maintain proper robots.txt configuration and avoid blocking important pages.'),('S3','C4','Mobile SEO','Mobile-friendly design and responsive behavior.','Excellent',96.00,'Continue optimizing mobile usability and responsive layouts.'),('S4','C4','Structured Data','Use of schema markup for enhanced search visibility.','Good',94.00,'Add and validate structured data markup for organization, courses, and educational content.'),('S5','C4','Link Optimization','Internal and external linking structure.','Excellent',97.00,'Improve internal linking between important pages for better navigation and SEO ranking.');
/*!40000 ALTER TABLE `seo_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `structured_data_breakdown`
--

DROP TABLE IF EXISTS `structured_data_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `structured_data_breakdown` (
  `StructureID` varchar(5) NOT NULL,
  `SEOID` varchar(5) DEFAULT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `MinThreshold` int DEFAULT NULL,
  `MaxScore` int DEFAULT NULL,
  `CurrentValue` int DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`StructureID`),
  KEY `SEOID` (`SEOID`),
  CONSTRAINT `structured_data_breakdown_ibfk_1` FOREIGN KEY (`SEOID`) REFERENCES `seo_breakdown` (`SEOID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `structured_data_breakdown`
--

LOCK TABLES `structured_data_breakdown` WRITE;
/*!40000 ALTER TABLE `structured_data_breakdown` DISABLE KEYS */;
INSERT INTO `structured_data_breakdown` VALUES ('SD1','S4','Schema Markup Usage',85,100,94,'Excellent'),('SD2','S4','Organization Schema',80,100,92,'Excellent'),('SD3','S4','Educational Content Markup',80,100,95,'Excellent'),('SD4','S4','Rich Result Compatibility',85,100,95,'Excellent');
/*!40000 ALTER TABLE `structured_data_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbt_breakdown`
--

DROP TABLE IF EXISTS `tbt_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbt_breakdown` (
  `TBTID` varchar(5) NOT NULL,
  `PerformanceID` varchar(5) NOT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `CurrentStatus` varchar(20) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`TBTID`),
  KEY `FK_TBT_Performance` (`PerformanceID`),
  CONSTRAINT `FK_TBT_Performance` FOREIGN KEY (`PerformanceID`) REFERENCES `performance_breakdown` (`PerformanceID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbt_breakdown`
--

LOCK TABLES `tbt_breakdown` WRITE;
/*!40000 ALTER TABLE `tbt_breakdown` DISABLE KEYS */;
INSERT INTO `tbt_breakdown` VALUES ('T1','P4','JavaScript Execution','Time spent executing JavaScript on the main thread.','Excellent',92.00,'Reduce JavaScript execution using code splitting and lazy loading.'),('T2','P4','Third-party Scripts','Impact of external scripts on blocking time.','Good',90.00,'Load third-party scripts asynchronously.'),('T3','P4','Long Tasks','Long-running tasks blocking the browser main thread.','Excellent',91.00,'Break long tasks into smaller asynchronous operations.'),('T4','P4','Main Thread Activity','Main thread processing time during page load.','Good',91.00,'Optimize rendering and defer non-critical processing.');
/*!40000 ALTER TABLE `tbt_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `third_party_scripts_breakdown`
--

DROP TABLE IF EXISTS `third_party_scripts_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `third_party_scripts_breakdown` (
  `TPSID` varchar(5) NOT NULL,
  `TBTID` varchar(5) NOT NULL,
  `SubFactor` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`TPSID`),
  KEY `TBTID` (`TBTID`),
  CONSTRAINT `third_party_scripts_breakdown_ibfk_1` FOREIGN KEY (`TBTID`) REFERENCES `tbt_breakdown` (`TBTID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `third_party_scripts_breakdown`
--

LOCK TABLES `third_party_scripts_breakdown` WRITE;
/*!40000 ALTER TABLE `third_party_scripts_breakdown` DISABLE KEYS */;
INSERT INTO `third_party_scripts_breakdown` VALUES ('TP1','T2','External Script Count','Number of third-party scripts loaded.',90.00,'Remove unnecessary third-party scripts.'),('TP2','T2','Third-party Execution Time','Time consumed by external scripts.',89.00,'Load third-party scripts asynchronously or defer them.'),('TP3','T2','Network Requests','Requests generated by third-party resources.',91.00,'Reduce external requests and combine services where possible.'),('TP4','T2','Third-party Resource Size','Total size of downloaded third-party assets.',90.00,'Use lightweight alternatives and optimize external resources.');
/*!40000 ALTER TABLE `third_party_scripts_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vulnerable_libraries_breakdown`
--

DROP TABLE IF EXISTS `vulnerable_libraries_breakdown`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vulnerable_libraries_breakdown` (
  `LibraryID` varchar(5) NOT NULL,
  `BestPracticeID` varchar(5) DEFAULT NULL,
  `Component` varchar(100) DEFAULT NULL,
  `MinThreshold` int DEFAULT NULL,
  `MaxScore` int DEFAULT NULL,
  `CurrentValue` int DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`LibraryID`),
  KEY `BestPracticeID` (`BestPracticeID`),
  CONSTRAINT `vulnerable_libraries_breakdown_ibfk_1` FOREIGN KEY (`BestPracticeID`) REFERENCES `best_practices_breakdown` (`BestPracticeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vulnerable_libraries_breakdown`
--

LOCK TABLES `vulnerable_libraries_breakdown` WRITE;
/*!40000 ALTER TABLE `vulnerable_libraries_breakdown` DISABLE KEYS */;
INSERT INTO `vulnerable_libraries_breakdown` VALUES ('VL1','BP3','Library Security',90,100,97,'Excellent'),('VL2','BP3','Library Version Updates',85,100,96,'Excellent'),('VL3','BP3','Third-party Dependency Safety',90,100,98,'Excellent'),('VL4','BP3','External Script Validation',85,100,97,'Excellent');
/*!40000 ALTER TABLE `vulnerable_libraries_breakdown` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `website_evaluation`
--

DROP TABLE IF EXISTS `website_evaluation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `website_evaluation` (
  `CategoryID` varchar(10) NOT NULL,
  `CategoryName` varchar(100) NOT NULL,
  `Weight` decimal(5,2) DEFAULT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  `Status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`CategoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `website_evaluation`
--

LOCK TABLES `website_evaluation` WRITE;
/*!40000 ALTER TABLE `website_evaluation` DISABLE KEYS */;
INSERT INTO `website_evaluation` VALUES ('C1','Performance',25.00,90.60,'Excellent'),('C2','Accessibility',25.00,94.80,'Excellent'),('C3','Best Practices',25.00,97.10,'Excellent'),('C4','SEO',25.00,96.00,'Excellent');
/*!40000 ALTER TABLE `website_evaluation` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-20 21:46:31
