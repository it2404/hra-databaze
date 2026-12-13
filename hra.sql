-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Počítač: 127.0.0.1
-- Vytvořeno: Ned 13. pro 2026, 19:42
-- Verze serveru: 10.4.32-MariaDB
-- Verze PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Databáze: `hra`
--

-- --------------------------------------------------------

--
-- Struktura tabulky `hrac`
--

CREATE TABLE `hrac` (
  `id_hrace` int(11) NOT NULL,
  `prezdivka` varchar(50) NOT NULL,
  `email` varchar(120) NOT NULL,
  `datum_registrace` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktura tabulky `klan`
--

CREATE TABLE `klan` (
  `id_klanu` int(11) NOT NULL,
  `nazev_klanu` varchar(80) NOT NULL,
  `obrazek` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktura tabulky `postava`
--

CREATE TABLE `postava` (
  `id_postava` int(11) NOT NULL,
  `jmeno_postavy` varchar(80) NOT NULL,
  `uroven` int(11) NOT NULL DEFAULT 1,
  `id_hrace` int(11) DEFAULT NULL,
  `id_klanu` int(11) DEFAULT NULL,
  `id_specializace` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktura tabulky `predmet`
--

CREATE TABLE `predmet` (
  `id_predmetu` int(11) NOT NULL,
  `nazev` varchar(80) NOT NULL,
  `typ` varchar(50) DEFAULT NULL,
  `hodnota` int(11) DEFAULT NULL,
  `id_postava` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktura tabulky `specializace`
--

CREATE TABLE `specializace` (
  `id_specializace` int(11) NOT NULL,
  `nazev` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktura tabulky `ukol`
--

CREATE TABLE `ukol` (
  `id_ukol` int(11) NOT NULL,
  `nazev` varchar(120) NOT NULL,
  `odmena` int(11) DEFAULT NULL,
  `stav` varchar(40) DEFAULT NULL,
  `id_postava` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexy pro exportované tabulky
--

--
-- Indexy pro tabulku `hrac`
--
ALTER TABLE `hrac`
  ADD PRIMARY KEY (`id_hrace`);

--
-- Indexy pro tabulku `klan`
--
ALTER TABLE `klan`
  ADD PRIMARY KEY (`id_klanu`);

--
-- Indexy pro tabulku `postava`
--
ALTER TABLE `postava`
  ADD PRIMARY KEY (`id_postava`),
  ADD KEY `fk_postava_hrac` (`id_hrace`),
  ADD KEY `fk_postava_klan` (`id_klanu`),
  ADD KEY `fk_postava_specializace` (`id_specializace`);

--
-- Indexy pro tabulku `predmet`
--
ALTER TABLE `predmet`
  ADD PRIMARY KEY (`id_predmetu`),
  ADD KEY `fk_predmet_postava` (`id_postava`);

--
-- Indexy pro tabulku `specializace`
--
ALTER TABLE `specializace`
  ADD PRIMARY KEY (`id_specializace`);

--
-- Indexy pro tabulku `ukol`
--
ALTER TABLE `ukol`
  ADD PRIMARY KEY (`id_ukol`),
  ADD KEY `fk_ukol_postava` (`id_postava`);

--
-- AUTO_INCREMENT pro tabulky
--

--
-- AUTO_INCREMENT pro tabulku `hrac`
--
ALTER TABLE `hrac`
  MODIFY `id_hrace` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pro tabulku `klan`
--
ALTER TABLE `klan`
  MODIFY `id_klanu` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pro tabulku `postava`
--
ALTER TABLE `postava`
  MODIFY `id_postava` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pro tabulku `predmet`
--
ALTER TABLE `predmet`
  MODIFY `id_predmetu` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pro tabulku `specializace`
--
ALTER TABLE `specializace`
  MODIFY `id_specializace` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pro tabulku `ukol`
--
ALTER TABLE `ukol`
  MODIFY `id_ukol` int(11) NOT NULL AUTO_INCREMENT;

--
-- Omezení pro exportované tabulky
--

--
-- Omezení pro tabulku `postava`
--
ALTER TABLE `postava`
  ADD CONSTRAINT `fk_postava_hrac` FOREIGN KEY (`id_hrace`) REFERENCES `hrac` (`id_hrace`),
  ADD CONSTRAINT `fk_postava_klan` FOREIGN KEY (`id_klanu`) REFERENCES `klan` (`id_klanu`),
  ADD CONSTRAINT `fk_postava_specializace` FOREIGN KEY (`id_specializace`) REFERENCES `specializace` (`id_specializace`);

--
-- Omezení pro tabulku `predmet`
--
ALTER TABLE `predmet`
  ADD CONSTRAINT `fk_predmet_postava` FOREIGN KEY (`id_postava`) REFERENCES `postava` (`id_postava`);

--
-- Omezení pro tabulku `ukol`
--
ALTER TABLE `ukol`
  ADD CONSTRAINT `fk_ukol_postava` FOREIGN KEY (`id_postava`) REFERENCES `postava` (`id_postava`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
