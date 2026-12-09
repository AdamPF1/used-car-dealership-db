-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Dec 09, 2026 at 03:14 PM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `autoplac`
--

-- --------------------------------------------------------

--
-- Table structure for table `grad`
--

CREATE TABLE `grad` (
  `grad_id` int(11) NOT NULL,
  `naziv` varchar(50) NOT NULL,
  `postanski_broj` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `grad`
--

INSERT INTO `grad` (`grad_id`, `naziv`, `postanski_broj`) VALUES
(1, 'Beograd', '11000'),
(2, 'Novi Sad', '21000'),
(3, 'Niš', '18000'),
(4, 'Kragujevac', '34000'),
(5, 'Subotica', '24000'),
(6, 'Čačak', '32000'),
(7, 'Kraljevo', '36000'),
(8, 'Šabac', '15000'),
(9, 'Valjevo', '14000'),
(10, 'Smederevo', '11300'),
(11, 'Pančevo', '26000'),
(12, 'Zrenjanin', '23000');

-- --------------------------------------------------------

--
-- Table structure for table `klijent`
--

CREATE TABLE `klijent` (
  `klijent_id` int(11) NOT NULL,
  `ime` varchar(50) DEFAULT NULL,
  `prezime` varchar(50) DEFAULT NULL,
  `naziv_firme` varchar(100) DEFAULT NULL,
  `telefon` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `ulica` varchar(100) NOT NULL,
  `broj_ulice` varchar(10) NOT NULL,
  `tip_lica_id` int(11) NOT NULL,
  `grad_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `klijent`
--

INSERT INTO `klijent` (`klijent_id`, `ime`, `prezime`, `naziv_firme`, `telefon`, `email`, `ulica`, `broj_ulice`, `tip_lica_id`, `grad_id`) VALUES
(1, 'Petar', 'Milosavljević', NULL, '+381641234567', 'petar.milosavljevic@gmail.com', 'Bulevar oslobođenja', '45', 1, 2),
(2, 'Jovana', 'Stanković', NULL, '+381652345678', 'jovana.stankovic@gmail.com', 'Knez Mihailova', '12', 1, 1),
(3, 'Miloš', 'Radovanović', NULL, '+381633456789', 'milos.radovanovic@yahoo.com', 'Obrenovićeva', '8', 1, 3),
(4, 'Tamara', 'Lazić', NULL, '+381604567890', 'tamara.lazic@gmail.com', 'Kralja Petra I', '21', 1, 4),
(5, 'Nemanja', 'Vasić', NULL, '+381615678901', 'nemanja.vasic@outlook.com', 'Korzo', '5', 1, 5),
(6, 'Dušan', 'Popović', NULL, '+381626789012', 'dusan.popovic@gmail.com', 'Gospodar Jovanova', '14', 1, 6),
(7, 'Sanja', 'Milenković', NULL, '+381647890123', 'sanja.milenkovic@gmail.com', 'Omladinska', '33', 1, 7),
(8, 'Uroš', 'Simić', NULL, '+381658901234', 'uros.simic@yahoo.com', 'Masarikova', '9', 1, 8),
(9, 'Bojana', 'Đurić', NULL, '+381639012345', 'bojana.djuric@gmail.com', 'Karađorđeva', '17', 1, 9),
(10, 'Luka', 'Pešić', NULL, '+381600123456', 'luka.pesic@gmail.com', 'Karađorđeva', '52', 1, 10),
(11, 'Katarina', 'Živković', NULL, '+381612233445', 'katarina.zivkovic@outlook.com', 'Vojvode Radomira Putnika', '4', 1, 11),
(12, 'Aleksandar', 'Mitrović', NULL, '+381623344556', 'aleksandar.mitrovic@gmail.com', 'Kralja Aleksandra', '28', 1, 12),
(13, NULL, NULL, 'Flota Rent d.o.o.', '+381113456789', 'kontakt@flotarent.rs', 'Bulevar Mihajla Pupina', '10', 2, 1),
(14, NULL, NULL, 'Panon Transport d.o.o.', '+381214567890', 'office@panontransport.rs', 'Futoški put', '93', 2, 2),
(15, NULL, NULL, 'Morava Logistik d.o.o.', '+381185678901', 'nabavka@moravalogistik.rs', 'Bulevar Nemanjića', '70', 2, 3),
(16, NULL, NULL, 'Šumadija Agrar d.o.o.', '+381346789012', 'info@sumadijaagrar.rs', 'Kneza Miloša', '101', 2, 4);

-- --------------------------------------------------------

--
-- Table structure for table `kupoprodajni_ugovor`
--

CREATE TABLE `kupoprodajni_ugovor` (
  `kupoprodajni_ugovor_id` int(11) NOT NULL,
  `broj_ugovora` varchar(20) NOT NULL,
  `datum` datetime NOT NULL,
  `cena` decimal(10,2) NOT NULL,
  `garancija_meseci` int(11) DEFAULT NULL,
  `kupac_id` int(11) NOT NULL,
  `referent_prodaje_id` int(11) NOT NULL,
  `nacin_finansiranja_id` int(11) NOT NULL,
  `vozilo_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `kupoprodajni_ugovor`
--

INSERT INTO `kupoprodajni_ugovor` (`kupoprodajni_ugovor_id`, `broj_ugovora`, `datum`, `cena`, `garancija_meseci`, `kupac_id`, `referent_prodaje_id`, `nacin_finansiranja_id`, `vozilo_id`) VALUES
(1, 'KU-2026-001', '2026-03-03 12:00:00', 8700.00, 6, 10, 8, 1, 1),
(2, 'KU-2026-002', '2026-03-24 13:00:00', 9200.00, 6, 11, 9, 3, 2),
(3, 'KU-2026-003', '2026-04-01 11:00:00', 11000.00, 12, 12, 8, 3, 3),
(4, 'KU-2026-004', '2026-04-08 14:30:00', 7700.00, 6, 7, 9, 1, 4),
(5, 'KU-2026-005', '2026-05-02 10:00:00', 12200.00, 12, 15, 8, 4, 5),
(6, 'KU-2026-006', '2026-05-16 12:30:00', 11500.00, 6, 8, 9, 2, 6),
(7, 'KU-2026-007', '2026-05-28 09:30:00', 17000.00, 12, 16, 8, 2, 7),
(8, 'KU-2026-008', '2026-06-10 15:00:00', 8000.00, 6, 9, 9, 1, 8),
(9, 'KU-2026-009', '2026-06-22 11:15:00', 9700.00, 6, 2, 8, 3, 9),
(10, 'KU-2026-010', '2026-06-30 13:45:00', 10100.00, 12, 5, 9, 1, 10);

-- --------------------------------------------------------

--
-- Table structure for table `marka`
--

CREATE TABLE `marka` (
  `marka_id` int(11) NOT NULL,
  `naziv` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `marka`
--

INSERT INTO `marka` (`marka_id`, `naziv`) VALUES
(1, 'Volkswagen'),
(2, 'Škoda'),
(3, 'Audi'),
(4, 'BMW'),
(5, 'Mercedes-Benz'),
(6, 'Opel'),
(7, 'Peugeot'),
(8, 'Renault'),
(9, 'Toyota'),
(10, 'Fiat'),
(11, 'Ford'),
(12, 'Hyundai');

-- --------------------------------------------------------

--
-- Table structure for table `model`
--

CREATE TABLE `model` (
  `model_id` int(11) NOT NULL,
  `naziv` varchar(45) NOT NULL,
  `marka_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `model`
--

INSERT INTO `model` (`model_id`, `naziv`, `marka_id`) VALUES
(1, 'Golf', 1),
(2, 'Passat', 1),
(3, 'Octavia', 2),
(4, 'Fabia', 2),
(5, 'A4', 3),
(6, 'Serija 3', 4),
(7, 'C klasa', 5),
(8, 'Astra', 6),
(9, '308', 7),
(10, 'Clio', 8),
(11, 'Corolla', 9),
(12, 'Punto', 10),
(13, 'Focus', 11),
(14, 'Tucson', 12);

-- --------------------------------------------------------

--
-- Table structure for table `nacin_finansiranja`
--

CREATE TABLE `nacin_finansiranja` (
  `nacin_finansiranja_id` int(11) NOT NULL,
  `naziv` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `nacin_finansiranja`
--

INSERT INTO `nacin_finansiranja` (`nacin_finansiranja_id`, `naziv`) VALUES
(1, 'Gotovina'),
(2, 'Virmanski prenos'),
(3, 'Kredit'),
(4, 'Lizing');

-- --------------------------------------------------------

--
-- Table structure for table `nacin_upita`
--

CREATE TABLE `nacin_upita` (
  `nacin_upita_id` int(11) NOT NULL,
  `naziv` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `nacin_upita`
--

INSERT INTO `nacin_upita` (`nacin_upita_id`, `naziv`) VALUES
(2, 'Email'),
(3, 'Lično'),
(4, 'Poruka preko platforme'),
(1, 'Telefon');

-- --------------------------------------------------------

--
-- Table structure for table `nalog_deo`
--

CREATE TABLE `nalog_deo` (
  `kolicina` int(11) NOT NULL,
  `cena_po_komadu` decimal(10,2) NOT NULL,
  `servisni_nalog_id` int(11) NOT NULL,
  `rezervni_deo_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `nalog_deo`
--

INSERT INTO `nalog_deo` (`kolicina`, `cena_po_komadu`, `servisni_nalog_id`, `rezervni_deo_id`) VALUES
(1, 210.00, 1, 1),
(1, 36.00, 1, 5),
(1, 175.00, 2, 2),
(1, 9.00, 3, 3),
(1, 14.00, 3, 4),
(1, 36.00, 3, 5),
(1, 11.00, 3, 11),
(1, 35.00, 4, 6),
(1, 9.00, 6, 3),
(1, 36.00, 6, 5),
(1, 18.00, 6, 9),
(1, 12.00, 7, 10),
(1, 85.00, 8, 8),
(1, 9.00, 9, 3),
(1, 38.00, 9, 5),
(1, 9.00, 10, 3),
(1, 14.00, 10, 4),
(1, 38.00, 10, 5),
(2, 35.00, 11, 6),
(1, 75.00, 11, 7),
(1, 16.00, 12, 12);

-- --------------------------------------------------------

--
-- Table structure for table `oglas`
--

CREATE TABLE `oglas` (
  `oglas_id` int(11) NOT NULL,
  `datum_objave` datetime NOT NULL,
  `datum_isteka` datetime DEFAULT NULL,
  `cena` decimal(10,2) NOT NULL,
  `aktivan` tinyint(1) NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `vozilo_id` int(11) NOT NULL,
  `platforma_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `oglas`
--

INSERT INTO `oglas` (`oglas_id`, `datum_objave`, `datum_isteka`, `cena`, `aktivan`, `link`, `vozilo_id`, `platforma_id`) VALUES
(1, '2026-02-14 10:00:00', '2026-03-03 18:00:00', 8900.00, 0, 'https://www.polovniautomobili.com/auto-oglasi/26010451/volkswagen-golf', 1, 1),
(2, '2026-02-14 10:05:00', '2026-03-03 18:00:00', 8900.00, 0, 'https://www.kupujemprodajem.com/automobili/volkswagen/golf/oglas/180234511', 1, 2),
(3, '2026-02-21 11:00:00', '2026-03-24 18:00:00', 9400.00, 0, 'https://www.polovniautomobili.com/auto-oglasi/26011873/volkswagen-passat', 2, 1),
(4, '2026-03-06 09:00:00', '2026-04-01 18:00:00', 11200.00, 0, 'https://www.autoplac-primer.rs/vozila/3', 3, 3),
(5, '2026-03-17 12:00:00', '2026-04-08 18:00:00', 7900.00, 0, 'https://www.kupujemprodajem.com/automobili/skoda/fabia/oglas/180411278', 4, 2),
(6, '2026-04-02 10:00:00', '2026-05-02 18:00:00', 12500.00, 0, 'https://www.polovniautomobili.com/auto-oglasi/26014520/audi-a4', 5, 1),
(7, '2026-04-12 10:00:00', '2026-05-16 18:00:00', 11800.00, 0, 'https://www.polovniautomobili.com/auto-oglasi/26015987/bmw-320', 6, 1),
(8, '2026-04-24 09:30:00', '2026-05-28 18:00:00', 17500.00, 0, 'https://www.autoplac-primer.rs/vozila/7', 7, 3),
(9, '2026-05-09 11:00:00', '2026-06-10 18:00:00', 8200.00, 0, 'https://www.kupujemprodajem.com/automobili/opel/astra/oglas/180702394', 8, 2),
(10, '2026-05-23 10:00:00', '2026-06-22 18:00:00', 9900.00, 0, NULL, 9, 4),
(11, '2026-06-06 10:00:00', '2026-06-30 18:00:00', 10300.00, 0, 'https://www.polovniautomobili.com/auto-oglasi/26019034/renault-clio', 10, 1),
(12, '2026-08-15 10:00:00', NULL, 18500.00, 1, 'https://www.polovniautomobili.com/auto-oglasi/26024418/toyota-corolla', 11, 1),
(13, '2026-08-15 10:10:00', NULL, 18500.00, 1, 'https://www.autoplac-primer.rs/vozila/11', 11, 3),
(14, '2026-09-05 12:00:00', NULL, 4900.00, 1, 'https://www.kupujemprodajem.com/automobili/fiat/punto/oglas/181209865', 12, 2),
(15, '2026-09-28 10:00:00', NULL, 10900.00, 1, 'https://www.polovniautomobili.com/auto-oglasi/26027651/ford-focus', 13, 1),
(16, '2026-10-01 18:00:00', NULL, 10900.00, 1, NULL, 13, 5);

-- --------------------------------------------------------

--
-- Table structure for table `otkup`
--

CREATE TABLE `otkup` (
  `otkup_id` int(11) NOT NULL,
  `datum` datetime NOT NULL,
  `ponudjena_cena` decimal(10,2) NOT NULL,
  `otkupna_cena` decimal(10,2) DEFAULT NULL,
  `prihvacen` tinyint(1) NOT NULL,
  `napomena` varchar(255) DEFAULT NULL,
  `vozilo_id` int(11) NOT NULL,
  `procenitelj_id` int(11) NOT NULL,
  `prodavac_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `otkup`
--

INSERT INTO `otkup` (`otkup_id`, `datum`, `ponudjena_cena`, `otkupna_cena`, `prihvacen`, `napomena`, `vozilo_id`, `procenitelj_id`, `prodavac_id`) VALUES
(1, '2026-02-10 10:00:00', 7500.00, 7200.00, 1, 'Potrebna zamena kvačila', 1, 1, 1),
(2, '2026-02-18 11:30:00', 8000.00, 7600.00, 1, 'Vozilo iz firmine flote', 2, 2, 13),
(3, '2026-03-03 09:15:00', 9500.00, 9200.00, 1, 'Servisna knjižica uredna', 3, 1, 2),
(4, '2026-03-15 12:00:00', 6500.00, 6300.00, 1, NULL, 4, 2, 3),
(5, '2026-03-28 10:45:00', 10500.00, 10000.00, 1, 'Ogrebotine na zadnjem braniku', 5, 1, 14),
(6, '2026-04-09 13:20:00', 9800.00, 9500.00, 1, NULL, 6, 2, 4),
(7, '2026-04-22 09:00:00', 14500.00, 14000.00, 1, 'Jedan vlasnik, garažirano', 7, 1, 15),
(8, '2026-05-06 14:10:00', 6800.00, 6500.00, 1, 'Atestiran TNG uređaj', 8, 2, 5),
(9, '2026-05-20 10:30:00', 8200.00, 8000.00, 1, NULL, 9, 1, 6),
(10, '2026-06-04 11:00:00', 8500.00, 8300.00, 1, 'Vozilo iz firmine flote', 10, 2, 16),
(11, '2026-08-12 12:15:00', 15500.00, 15000.00, 1, 'Fabrička garancija na hibridnu bateriju', 11, 1, 13),
(12, '2026-09-02 10:00:00', 3800.00, 3600.00, 1, 'Metanski uređaj, atest važi do 2027.', 12, 2, 7),
(13, '2026-09-25 09:40:00', 9000.00, 8700.00, 1, NULL, 13, 1, 8),
(14, '2026-11-30 13:00:00', 17000.00, 16500.00, 1, 'Potrebna zamena pakni i diskova', 14, 2, 14),
(15, '2026-11-28 15:30:00', 4500.00, NULL, 0, 'Prodavac traži 5.200 EUR, pregovori u toku', 15, 1, 9);

-- --------------------------------------------------------

--
-- Table structure for table `platforma`
--

CREATE TABLE `platforma` (
  `platforma_id` int(11) NOT NULL,
  `naziv` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `platforma`
--

INSERT INTO `platforma` (`platforma_id`, `naziv`) VALUES
(1, 'Polovni automobili'),
(2, 'KupujemProdajem'),
(3, 'Sajt autoplaca'),
(4, 'Facebook Marketplace'),
(5, 'Instagram');

-- --------------------------------------------------------

--
-- Table structure for table `rezervni_deo`
--

CREATE TABLE `rezervni_deo` (
  `rezervni_deo_id` int(11) NOT NULL,
  `sifra` varchar(30) NOT NULL,
  `naziv` varchar(100) NOT NULL,
  `cena` decimal(10,2) NOT NULL,
  `kolicina_na_stanju` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `rezervni_deo`
--

INSERT INTO `rezervni_deo` (`rezervni_deo_id`, `sifra`, `naziv`, `cena`, `kolicina_na_stanju`) VALUES
(1, 'KV-VW-001', 'Komplet kvačila (VW 1.6 TDI)', 210.00, 3),
(2, 'ZK-VW-002', 'Komplet zupčastog kaiša sa pumpom za vodu', 180.00, 4),
(3, 'UF-UNI-003', 'Uljni filter', 9.00, 40),
(4, 'VF-UNI-004', 'Vazdušni filter', 14.00, 30),
(5, 'MU-530-005', 'Motorno ulje 5W-30 (5 l)', 38.00, 25),
(6, 'PK-PR-006', 'Prednje kočione pakne', 35.00, 20),
(7, 'KD-PR-007', 'Prednji kočioni diskovi (par)', 75.00, 10),
(8, 'AK-12V-008', 'Akumulator 12V 60Ah', 85.00, 6),
(9, 'MB-PAR-009', 'Metlice brisača (par)', 18.00, 15),
(10, 'FG-TNG-010', 'Filter gasne faze TNG', 12.00, 12),
(11, 'FK-UNI-011', 'Filter kabine', 11.00, 25),
(12, 'SR-UNI-012', 'Semering radilice', 16.00, 8);

-- --------------------------------------------------------

--
-- Table structure for table `servisni_nalog`
--

CREATE TABLE `servisni_nalog` (
  `servisni_nalog_id` int(11) NOT NULL,
  `dorada` tinyint(1) NOT NULL,
  `datum_otvaranja` datetime NOT NULL,
  `datum_zatvaranja` datetime DEFAULT NULL,
  `nalaz_dijagnostike` varchar(255) DEFAULT NULL,
  `opis` varchar(255) DEFAULT NULL,
  `trosak_rada` decimal(10,2) NOT NULL,
  `vozilo_id` int(11) NOT NULL,
  `serviser_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `servisni_nalog`
--

INSERT INTO `servisni_nalog` (`servisni_nalog_id`, `dorada`, `datum_otvaranja`, `datum_zatvaranja`, `nalaz_dijagnostike`, `opis`, `trosak_rada`, `vozilo_id`, `serviser_id`) VALUES
(1, 1, '2026-02-11 08:00:00', '2026-02-13 16:00:00', 'Proklizava kvačilo', 'Zamena kompleta kvačila i motornog ulja', 120.00, 1, 3),
(2, 1, '2026-02-19 08:00:00', '2026-02-20 15:00:00', 'Istekao rok za veliki servis', 'Zamena zupčastog kaiša i pumpe za vodu', 150.00, 2, 4),
(3, 1, '2026-03-04 08:30:00', '2026-03-05 12:00:00', 'Redovno održavanje', 'Mali servis: ulje i svi filteri', 50.00, 3, 5),
(4, 1, '2026-03-16 09:00:00', '2026-03-16 14:00:00', 'Istrošene prednje pakne', 'Zamena prednjih kočionih pakni', 40.00, 4, 3),
(5, 1, '2026-03-30 08:00:00', '2026-04-01 17:00:00', 'Oštećen lak na zadnjem braniku', 'Farbanje i poliranje zadnjeg branika', 180.00, 5, 4),
(6, 1, '2026-04-10 08:00:00', '2026-04-11 13:00:00', 'Redovno održavanje', 'Mali servis i zamena metlica brisača', 60.00, 6, 5),
(7, 1, '2026-05-07 09:00:00', '2026-05-08 12:00:00', 'Kontrola TNG uređaja', 'Zamena filtera gasne faze i podešavanje smeše', 70.00, 8, 3),
(8, 1, '2026-05-21 08:30:00', '2026-05-22 10:00:00', 'Slab akumulator', 'Zamena akumulatora', 30.00, 9, 4),
(9, 1, '2026-08-13 08:00:00', '2026-08-13 15:00:00', 'Bez kvarova', 'Tehnički pregled i mali servis', 50.00, 11, 5),
(10, 1, '2026-09-26 08:00:00', '2026-09-27 11:00:00', 'Redovno održavanje', 'Mali servis: ulje, uljni i vazdušni filter', 50.00, 13, 3),
(11, 1, '2026-12-01 08:30:00', NULL, 'Istrošene pakne i diskovi', 'Zamena prednjih diskova i pakni (u toku)', 90.00, 14, 4),
(12, 0, '2026-04-20 09:00:00', '2026-04-20 16:00:00', 'Kupac prijavio curenje ulja', 'Zamena semeringa radilice (garancijski popravak)', 0.00, 1, 5);

-- --------------------------------------------------------

--
-- Table structure for table `status_vozila`
--

CREATE TABLE `status_vozila` (
  `status_vozila_id` int(11) NOT NULL,
  `naziv` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `status_vozila`
--

INSERT INTO `status_vozila` (`status_vozila_id`, `naziv`) VALUES
(1, 'Na proceni'),
(3, 'Na prodaji'),
(2, 'Na servisu'),
(5, 'Prodato'),
(4, 'Rezervisano');

-- --------------------------------------------------------

--
-- Table structure for table `tip_goriva`
--

CREATE TABLE `tip_goriva` (
  `tip_goriva_id` int(11) NOT NULL,
  `naziv` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tip_goriva`
--

INSERT INTO `tip_goriva` (`tip_goriva_id`, `naziv`) VALUES
(1, 'Benzin'),
(2, 'Dizel'),
(3, 'Benzin + TNG'),
(4, 'Benzin + metan (CNG)'),
(5, 'Hibrid'),
(6, 'Električni');

-- --------------------------------------------------------

--
-- Table structure for table `tip_lica`
--

CREATE TABLE `tip_lica` (
  `tip_lica_id` int(11) NOT NULL,
  `naziv` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tip_lica`
--

INSERT INTO `tip_lica` (`tip_lica_id`, `naziv`) VALUES
(1, 'Fizičko lice'),
(2, 'Pravno lice');

-- --------------------------------------------------------

--
-- Table structure for table `uloga`
--

CREATE TABLE `uloga` (
  `uloga_id` int(11) NOT NULL,
  `naziv` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `uloga`
--

INSERT INTO `uloga` (`uloga_id`, `naziv`) VALUES
(1, 'Procenitelj'),
(2, 'Serviser'),
(3, 'Komercijalista'),
(4, 'Referent prodaje'),
(5, 'Menadžer autoplaca');

-- --------------------------------------------------------

--
-- Table structure for table `upit`
--

CREATE TABLE `upit` (
  `upit_id` int(11) NOT NULL,
  `datum` datetime NOT NULL,
  `tekst` varchar(500) DEFAULT NULL,
  `ozbiljan_kupac` tinyint(1) DEFAULT NULL,
  `kupac_id` int(11) NOT NULL,
  `komercijalista_id` int(11) NOT NULL,
  `vozilo_id` int(11) NOT NULL,
  `nacin_upita_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `upit`
--

INSERT INTO `upit` (`upit_id`, `datum`, `tekst`, `ozbiljan_kupac`, `kupac_id`, `komercijalista_id`, `vozilo_id`, `nacin_upita_id`) VALUES
(1, '2026-02-20 17:20:00', 'Da li je moguća probna vožnja u subotu?', 1, 10, 6, 1, 1),
(2, '2026-02-25 09:45:00', 'Koja je konačna cena za Golf?', 0, 8, 7, 1, 2),
(3, '2026-03-01 20:10:00', 'Da li je vozilo uvezeno ili kupljeno u Srbiji?', 1, 11, 6, 2, 4),
(4, '2026-03-10 12:00:00', 'Interesuje me kupovina Octavije na kredit.', 1, 12, 7, 3, 3),
(5, '2026-03-20 16:30:00', 'Da li je Fabia imala udes?', 1, 7, 6, 4, 1),
(6, '2026-04-05 10:15:00', 'Potrebna nam je ponuda za pravno lice, plaćanje preko lizinga.', 1, 15, 7, 5, 2),
(7, '2026-04-15 18:00:00', 'Da li je moguća zamena za moj stari automobil?', 1, 8, 6, 6, 1),
(8, '2026-04-28 11:30:00', 'Molimo predračun za Mercedes C klasu.', 1, 16, 7, 7, 2),
(9, '2026-05-12 21:05:00', 'Da li TNG uređaj ima važeći atest?', 1, 9, 6, 8, 4),
(10, '2026-05-26 13:40:00', 'Kolika je prosečna potrošnja goriva?', 1, 2, 7, 9, 1),
(11, '2026-06-10 10:00:00', 'Dolazim sutra da pogledam vozilo.', 1, 5, 6, 10, 3),
(12, '2026-08-20 19:25:00', 'Koliko je ostalo garancije na hibridnu bateriju?', 0, 3, 7, 11, 2),
(13, '2026-09-30 15:50:00', 'Želim da rezervišem Focus, da li može kapara?', 1, 4, 6, 13, 1),
(14, '2026-10-05 22:15:00', 'Da li je metanski uređaj upisan u saobraćajnu dozvolu?', 0, 7, 7, 12, 4);

-- --------------------------------------------------------

--
-- Table structure for table `vozilo`
--

CREATE TABLE `vozilo` (
  `vozilo_id` int(11) NOT NULL,
  `vin` varchar(17) NOT NULL,
  `godiste` int(11) NOT NULL,
  `kilometraza` int(11) NOT NULL,
  `boja` varchar(30) DEFAULT NULL,
  `model_id` int(11) NOT NULL,
  `tip_goriva_id` int(11) NOT NULL,
  `status_vozila_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `vozilo`
--

INSERT INTO `vozilo` (`vozilo_id`, `vin`, `godiste`, `kilometraza`, `boja`, `model_id`, `tip_goriva_id`, `status_vozila_id`) VALUES
(1, 'WVWZZZAUZGW104512', 2016, 168000, 'Siva', 1, 2, 5),
(2, 'WVWZZZ3CZFE087341', 2015, 210000, 'Crna', 2, 2, 5),
(3, 'TMBJG7NE3H0123987', 2017, 185000, 'Bela', 3, 2, 5),
(4, 'TMBEP6NJ5JZ045612', 2018, 92000, 'Crvena', 4, 1, 5),
(5, 'WAUZZZF41GA034871', 2016, 176000, 'Crna', 5, 2, 5),
(6, 'WBA8E11050K402318', 2015, 198000, 'Plava', 6, 2, 5),
(7, 'WDD2050041R238764', 2017, 154000, 'Srebrna', 7, 2, 5),
(8, 'W0LBF6EC4HG091273', 2017, 134000, 'Bela', 8, 3, 5),
(9, 'VF3LBYHZHJS128456', 2018, 121000, 'Siva', 9, 2, 5),
(10, 'VF1RJA00163874521', 2019, 67000, 'Crvena', 10, 1, 5),
(11, 'SB1Z93BE10E047812', 2020, 58000, 'Bela', 11, 5, 3),
(12, 'ZFA19900001983245', 2014, 142000, 'Plava', 12, 4, 3),
(13, 'WF0NXXGCHNJA61237', 2018, 139000, 'Siva', 13, 2, 4),
(14, 'TMAJ381AAKJ872341', 2019, 97000, 'Crna', 14, 2, 2),
(15, 'WVWZZZ3CZCE215478', 2012, 248000, 'Braon', 2, 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `zaposleni`
--

CREATE TABLE `zaposleni` (
  `zaposleni_id` int(11) NOT NULL,
  `ime` varchar(50) NOT NULL,
  `prezime` varchar(50) NOT NULL,
  `uloga_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `zaposleni`
--

INSERT INTO `zaposleni` (`zaposleni_id`, `ime`, `prezime`, `uloga_id`) VALUES
(1, 'Marko', 'Jovanović', 1),
(2, 'Nikola', 'Petrović', 1),
(3, 'Dragan', 'Ilić', 2),
(4, 'Stefan', 'Đorđević', 2),
(5, 'Milan', 'Stojanović', 2),
(6, 'Jelena', 'Marković', 3),
(7, 'Ana', 'Nikolić', 3),
(8, 'Ivana', 'Pavlović', 4),
(9, 'Milica', 'Kostić', 4),
(10, 'Vladimir', 'Todorović', 5);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `grad`
--
ALTER TABLE `grad`
  ADD PRIMARY KEY (`grad_id`);

--
-- Indexes for table `klijent`
--
ALTER TABLE `klijent`
  ADD PRIMARY KEY (`klijent_id`),
  ADD UNIQUE KEY `email_UNIQUE` (`email`),
  ADD UNIQUE KEY `telefon_UNIQUE` (`telefon`),
  ADD KEY `fk_klijent_tip_lica1_idx` (`tip_lica_id`),
  ADD KEY `fk_klijent_grad1_idx` (`grad_id`);

--
-- Indexes for table `kupoprodajni_ugovor`
--
ALTER TABLE `kupoprodajni_ugovor`
  ADD PRIMARY KEY (`kupoprodajni_ugovor_id`),
  ADD UNIQUE KEY `broj_ugovora_UNIQUE` (`broj_ugovora`),
  ADD UNIQUE KEY `vozilo_id_UNIQUE` (`vozilo_id`),
  ADD KEY `fk_kupoprodajni_ugovor_kupac1_idx` (`kupac_id`),
  ADD KEY `fk_kupoprodajni_ugovor_zaposleni1_idx` (`referent_prodaje_id`),
  ADD KEY `fk_kupoprodajni_ugovor_nacin_finansiranja1_idx` (`nacin_finansiranja_id`),
  ADD KEY `fk_kupoprodajni_ugovor_vozilo1_idx` (`vozilo_id`);

--
-- Indexes for table `marka`
--
ALTER TABLE `marka`
  ADD PRIMARY KEY (`marka_id`);

--
-- Indexes for table `model`
--
ALTER TABLE `model`
  ADD PRIMARY KEY (`model_id`),
  ADD KEY `fk_model_marka1_idx` (`marka_id`);

--
-- Indexes for table `nacin_finansiranja`
--
ALTER TABLE `nacin_finansiranja`
  ADD PRIMARY KEY (`nacin_finansiranja_id`);

--
-- Indexes for table `nacin_upita`
--
ALTER TABLE `nacin_upita`
  ADD PRIMARY KEY (`nacin_upita_id`),
  ADD UNIQUE KEY `naziv_UNIQUE` (`naziv`);

--
-- Indexes for table `nalog_deo`
--
ALTER TABLE `nalog_deo`
  ADD PRIMARY KEY (`servisni_nalog_id`,`rezervni_deo_id`),
  ADD KEY `fk_nalog_deo_rezervni_deo1_idx` (`rezervni_deo_id`);

--
-- Indexes for table `oglas`
--
ALTER TABLE `oglas`
  ADD PRIMARY KEY (`oglas_id`),
  ADD KEY `fk_oglas_vozilo1_idx` (`vozilo_id`),
  ADD KEY `fk_oglas_platforma1_idx` (`platforma_id`);

--
-- Indexes for table `otkup`
--
ALTER TABLE `otkup`
  ADD PRIMARY KEY (`otkup_id`),
  ADD KEY `fk_otkup_vozilo1_idx` (`vozilo_id`),
  ADD KEY `fk_otkup_zaposleni1_idx` (`procenitelj_id`),
  ADD KEY `fk_otkup_klijent1_idx` (`prodavac_id`);

--
-- Indexes for table `platforma`
--
ALTER TABLE `platforma`
  ADD PRIMARY KEY (`platforma_id`);

--
-- Indexes for table `rezervni_deo`
--
ALTER TABLE `rezervni_deo`
  ADD PRIMARY KEY (`rezervni_deo_id`),
  ADD UNIQUE KEY `sifra_UNIQUE` (`sifra`);

--
-- Indexes for table `servisni_nalog`
--
ALTER TABLE `servisni_nalog`
  ADD PRIMARY KEY (`servisni_nalog_id`),
  ADD KEY `fk_servisni_nalog_vozilo1_idx` (`vozilo_id`),
  ADD KEY `fk_servisni_nalog_zaposleni1_idx` (`serviser_id`);

--
-- Indexes for table `status_vozila`
--
ALTER TABLE `status_vozila`
  ADD PRIMARY KEY (`status_vozila_id`),
  ADD UNIQUE KEY `naziv_UNIQUE` (`naziv`);

--
-- Indexes for table `tip_goriva`
--
ALTER TABLE `tip_goriva`
  ADD PRIMARY KEY (`tip_goriva_id`);

--
-- Indexes for table `tip_lica`
--
ALTER TABLE `tip_lica`
  ADD PRIMARY KEY (`tip_lica_id`),
  ADD UNIQUE KEY `naziv_UNIQUE` (`naziv`);

--
-- Indexes for table `uloga`
--
ALTER TABLE `uloga`
  ADD PRIMARY KEY (`uloga_id`);

--
-- Indexes for table `upit`
--
ALTER TABLE `upit`
  ADD PRIMARY KEY (`upit_id`),
  ADD KEY `fk_upit_kupac1_idx` (`kupac_id`),
  ADD KEY `fk_upit_zaposleni1_idx` (`komercijalista_id`),
  ADD KEY `fk_upit_vozilo1_idx` (`vozilo_id`),
  ADD KEY `fk_upit_nacin_upita1_idx` (`nacin_upita_id`);

--
-- Indexes for table `vozilo`
--
ALTER TABLE `vozilo`
  ADD PRIMARY KEY (`vozilo_id`),
  ADD UNIQUE KEY `vin_UNIQUE` (`vin`),
  ADD KEY `fk_vozilo_model1_idx` (`model_id`),
  ADD KEY `fk_vozilo_tip_goriva1_idx` (`tip_goriva_id`),
  ADD KEY `fk_vozilo_status_vozila1_idx` (`status_vozila_id`);

--
-- Indexes for table `zaposleni`
--
ALTER TABLE `zaposleni`
  ADD PRIMARY KEY (`zaposleni_id`),
  ADD KEY `fk_zaposleni_uloga1_idx` (`uloga_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `grad`
--
ALTER TABLE `grad`
  MODIFY `grad_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `klijent`
--
ALTER TABLE `klijent`
  MODIFY `klijent_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `kupoprodajni_ugovor`
--
ALTER TABLE `kupoprodajni_ugovor`
  MODIFY `kupoprodajni_ugovor_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `marka`
--
ALTER TABLE `marka`
  MODIFY `marka_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `model`
--
ALTER TABLE `model`
  MODIFY `model_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `nacin_finansiranja`
--
ALTER TABLE `nacin_finansiranja`
  MODIFY `nacin_finansiranja_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `nacin_upita`
--
ALTER TABLE `nacin_upita`
  MODIFY `nacin_upita_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `oglas`
--
ALTER TABLE `oglas`
  MODIFY `oglas_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `otkup`
--
ALTER TABLE `otkup`
  MODIFY `otkup_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `platforma`
--
ALTER TABLE `platforma`
  MODIFY `platforma_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `rezervni_deo`
--
ALTER TABLE `rezervni_deo`
  MODIFY `rezervni_deo_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `servisni_nalog`
--
ALTER TABLE `servisni_nalog`
  MODIFY `servisni_nalog_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `status_vozila`
--
ALTER TABLE `status_vozila`
  MODIFY `status_vozila_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tip_goriva`
--
ALTER TABLE `tip_goriva`
  MODIFY `tip_goriva_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tip_lica`
--
ALTER TABLE `tip_lica`
  MODIFY `tip_lica_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `uloga`
--
ALTER TABLE `uloga`
  MODIFY `uloga_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `upit`
--
ALTER TABLE `upit`
  MODIFY `upit_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `vozilo`
--
ALTER TABLE `vozilo`
  MODIFY `vozilo_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `zaposleni`
--
ALTER TABLE `zaposleni`
  MODIFY `zaposleni_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `klijent`
--
ALTER TABLE `klijent`
  ADD CONSTRAINT `fk_klijent_grad1` FOREIGN KEY (`grad_id`) REFERENCES `grad` (`grad_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_klijent_tip_lica1` FOREIGN KEY (`tip_lica_id`) REFERENCES `tip_lica` (`tip_lica_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `kupoprodajni_ugovor`
--
ALTER TABLE `kupoprodajni_ugovor`
  ADD CONSTRAINT `fk_kupoprodajni_ugovor_kupac1` FOREIGN KEY (`kupac_id`) REFERENCES `klijent` (`klijent_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_kupoprodajni_ugovor_nacin_finansiranja1` FOREIGN KEY (`nacin_finansiranja_id`) REFERENCES `nacin_finansiranja` (`nacin_finansiranja_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_kupoprodajni_ugovor_vozilo1` FOREIGN KEY (`vozilo_id`) REFERENCES `vozilo` (`vozilo_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_kupoprodajni_ugovor_zaposleni1` FOREIGN KEY (`referent_prodaje_id`) REFERENCES `zaposleni` (`zaposleni_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `model`
--
ALTER TABLE `model`
  ADD CONSTRAINT `fk_model_marka1` FOREIGN KEY (`marka_id`) REFERENCES `marka` (`marka_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `nalog_deo`
--
ALTER TABLE `nalog_deo`
  ADD CONSTRAINT `fk_nalog_deo_rezervni_deo1` FOREIGN KEY (`rezervni_deo_id`) REFERENCES `rezervni_deo` (`rezervni_deo_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_nalog_deo_servisni_nalog1` FOREIGN KEY (`servisni_nalog_id`) REFERENCES `servisni_nalog` (`servisni_nalog_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `oglas`
--
ALTER TABLE `oglas`
  ADD CONSTRAINT `fk_oglas_platforma1` FOREIGN KEY (`platforma_id`) REFERENCES `platforma` (`platforma_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_oglas_vozilo1` FOREIGN KEY (`vozilo_id`) REFERENCES `vozilo` (`vozilo_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `otkup`
--
ALTER TABLE `otkup`
  ADD CONSTRAINT `fk_otkup_klijent1` FOREIGN KEY (`prodavac_id`) REFERENCES `klijent` (`klijent_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_otkup_vozilo1` FOREIGN KEY (`vozilo_id`) REFERENCES `vozilo` (`vozilo_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_otkup_zaposleni1` FOREIGN KEY (`procenitelj_id`) REFERENCES `zaposleni` (`zaposleni_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `servisni_nalog`
--
ALTER TABLE `servisni_nalog`
  ADD CONSTRAINT `fk_servisni_nalog_vozilo1` FOREIGN KEY (`vozilo_id`) REFERENCES `vozilo` (`vozilo_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_servisni_nalog_zaposleni1` FOREIGN KEY (`serviser_id`) REFERENCES `zaposleni` (`zaposleni_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `upit`
--
ALTER TABLE `upit`
  ADD CONSTRAINT `fk_upit_kupac1` FOREIGN KEY (`kupac_id`) REFERENCES `klijent` (`klijent_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_upit_nacin_upita1` FOREIGN KEY (`nacin_upita_id`) REFERENCES `nacin_upita` (`nacin_upita_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_upit_vozilo1` FOREIGN KEY (`vozilo_id`) REFERENCES `vozilo` (`vozilo_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_upit_zaposleni1` FOREIGN KEY (`komercijalista_id`) REFERENCES `zaposleni` (`zaposleni_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `vozilo`
--
ALTER TABLE `vozilo`
  ADD CONSTRAINT `fk_vozilo_model1` FOREIGN KEY (`model_id`) REFERENCES `model` (`model_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_vozilo_status_vozila1` FOREIGN KEY (`status_vozila_id`) REFERENCES `status_vozila` (`status_vozila_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_vozilo_tip_goriva1` FOREIGN KEY (`tip_goriva_id`) REFERENCES `tip_goriva` (`tip_goriva_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `zaposleni`
--
ALTER TABLE `zaposleni`
  ADD CONSTRAINT `fk_zaposleni_uloga1` FOREIGN KEY (`uloga_id`) REFERENCES `uloga` (`uloga_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
