-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : jeu. 12 déc. 2024 à 15:03
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `ecole_primaire`
--

-- --------------------------------------------------------

--
-- Structure de la table `result`
--

CREATE TABLE `result` (
  `Id_S` int(11) NOT NULL,
  `id_subject` int(11) NOT NULL,
  `note` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `student`
--

CREATE TABLE `student` (
  `Id_S` int(11) NOT NULL,
  `nameS` varchar(50) NOT NULL,
  `last_nameS` varchar(50) NOT NULL,
  `class_degreeS` varchar(50) NOT NULL,
  `class_numberS` int(11) NOT NULL,
  `moyenne` double NOT NULL,
  `statut` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `student`
--

INSERT INTO `student` (`Id_S`, `nameS`, `last_nameS`, `class_degreeS`, `class_numberS`, `moyenne`, `statut`) VALUES
(1122, 'jawher', 'ch', 'Second year', 1, 0, 'null'),
(1920, 'jandoubi', 'ouss', 'First year', 3, 18, 'admis'),
(2222, 'sofien', 'harry', 'First year ', 3, 0, 'refuse'),
(3333, 'adam', 'mezrani', 'First year ', 3, 16, 'admis'),
(3434, 'SOFF', 'har', 'First year', 3, 16, 'admis'),
(4444, 'AYOUB', 'MEZ', 'First year', 3, 7, 'refuse');

-- --------------------------------------------------------

--
-- Structure de la table `subjects`
--

CREATE TABLE `subjects` (
  `id_subject` int(11) NOT NULL,
  `name_subject` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `subjects`
--

INSERT INTO `subjects` (`id_subject`, `name_subject`) VALUES
(1, 'math'),
(2, 'physic'),
(3, 'science'),
(4, 'english');

-- --------------------------------------------------------

--
-- Structure de la table `teacher`
--

CREATE TABLE `teacher` (
  `id_T` int(11) NOT NULL,
  `nameT` varchar(50) NOT NULL,
  `family_nameT` varchar(50) NOT NULL,
  `subject` varchar(50) NOT NULL
) ;

--
-- Déchargement des données de la table `teacher`
--

INSERT INTO `teacher` (`id_T`, `nameT`, `family_nameT`, `subject`) VALUES
(6789, 'AZERTY', 'AA', 'math');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `result`
--
ALTER TABLE `result`
  ADD KEY `id_subject` (`id_subject`),
  ADD KEY `Id_S` (`Id_S`,`id_subject`) USING BTREE,
  ADD KEY `Id_S_2` (`Id_S`);

--
-- Index pour la table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`Id_S`);

--
-- Index pour la table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id_subject`);

--
-- Index pour la table `teacher`
--
ALTER TABLE `teacher`
  ADD PRIMARY KEY (`id_T`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `result`
--
ALTER TABLE `result`
  ADD CONSTRAINT `FK_Student` FOREIGN KEY (`Id_S`) REFERENCES `student` (`Id_S`),
  ADD CONSTRAINT `result_ibfk_1` FOREIGN KEY (`id_subject`) REFERENCES `subjects` (`id_subject`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
