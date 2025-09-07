-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : dim. 07 sep. 2025 à 14:43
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
-- Base de données : `portail_pnc`
--

-- --------------------------------------------------------

--
-- Structure de la table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','gestionnaire','utilisateur') NOT NULL DEFAULT 'utilisateur',
  `email` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`, `role`, `email`) VALUES
(16, 'mouhamed', '$2y$10$JUIowiG0q7JNXznfBJCz7OLsub384ZZ7xe4VoNQj5NVqSJjp.o8Lm', 'admin', 'mouhamed@gmail.com'),
(17, 'gestionnaire', '$2y$10$jsVX8tWvP.mudZot7hytWOwOeH9AhMY5.f7PIHogCWQRd/xdyfUMC', 'gestionnaire', 'gestionnaire@gmail.com'),
(18, 'user', '$2y$10$zFJOXbltZymcp3iLtGrqxO.9h2du04Sdh8nZDIXCU5uqs.DqyUJ0.', 'utilisateur', 'user@gmail.com');

-- --------------------------------------------------------

--
-- Structure de la table `convention`
--

CREATE TABLE `convention` (
  `id` int(11) NOT NULL,
  `titre` varchar(255) NOT NULL,
  `nom` varchar(255) NOT NULL,
  `date_debut` date NOT NULL,
  `date_fin` date NOT NULL,
  `description` text DEFAULT NULL,
  `responsable` varchar(255) DEFAULT NULL,
  `tel` varchar(50) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `piece_jointe` varchar(255) DEFAULT NULL,
  `type_id` int(11) DEFAULT NULL,
  `adresse` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `infos_sup` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `convention`
--

INSERT INTO `convention` (`id`, `titre`, `nom`, `date_debut`, `date_fin`, `description`, `responsable`, `tel`, `image`, `piece_jointe`, `type_id`, `adresse`, `email`, `infos_sup`) VALUES
(49, 'Séjour', 'marhaba', '2025-08-03', '2025-08-31', '', 'latifa ben helal', '20587715', 'images/689d86ca81ccd_hotel.jpg', '', 22, 'نهج التمور حي البرارجة رواد اريانة', 'latifa@gmail.com', ''),
(51, 'opérateurs', 'oredoo', '2025-07-31', '2025-09-07', '', 'nesrine', '94086064', 'images/68ac4377f3f24_oredoo.jpg', 'pieces/68ac4378007fb_AnnexeA.pdf;pieces/68ac437800c47_AnnexeB.pdf', 6, '', 'seketnesrine@gamil.com', ''),
(52, 'assurances', 'lloyd', '2025-08-02', '2025-08-31', '', 'aziz gharby', '20105604', 'images/68b068aed5fc6_lloyd.jpg;images/68b068aedda51_loyd.webp', 'pieces/68b068aedde10_Guide-Stage-dinitiation-2018_2019-1__1_.pdf', 26, '', 'aziz@gmail.com', '');

-- --------------------------------------------------------

--
-- Structure de la table `historique`
--

CREATE TABLE `historique` (
  `id` int(11) NOT NULL,
  `action` varchar(50) DEFAULT NULL,
  `champ_modifie` varchar(100) DEFAULT NULL,
  `ancien_valeur` text DEFAULT NULL,
  `nouvelle_valeur` text DEFAULT NULL,
  `titre_convention` varchar(255) DEFAULT NULL,
  `type_convention` varchar(255) DEFAULT NULL,
  `date_action` datetime DEFAULT current_timestamp(),
  `utilisateur` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `historique`
--

INSERT INTO `historique` (`id`, `action`, `champ_modifie`, `ancien_valeur`, `nouvelle_valeur`, `titre_convention`, `type_convention`, `date_action`, `utilisateur`) VALUES
(2, 'Ajout', NULL, NULL, NULL, 'Séjour', 'Hôtel', '2025-08-11 13:07:05', NULL),
(3, 'Modification', NULL, NULL, NULL, 'Séjour', '', '2025-08-11 13:17:23', NULL),
(4, 'Modification', 'nom', 'tunisie télécom', 'télécom', NULL, 'Opérateurs', '2025-08-11 13:32:05', NULL),
(5, 'Modification', 'image', 'images/télécom.jpeg', NULL, NULL, 'Opérateurs', '2025-08-11 13:32:05', NULL),
(6, 'Modification', 'piece_jointe', 'pieces/guide2024.pdf', NULL, NULL, 'Opérateurs', '2025-08-11 13:32:05', NULL),
(7, 'Modification', 'image', 'images/télécom.jpeg', '', NULL, '', '2025-08-11 13:37:28', NULL),
(8, 'Modification', 'piece_jointe', 'pieces/guide2024.pdf', '', NULL, '', '2025-08-11 13:37:28', NULL),
(9, 'Modification', 'titre', 'promotions', 'promotionsss', NULL, 'Magasins', '2025-08-11 13:47:15', NULL),
(10, 'Modification', 'titre', 'mmmmm', 'moumou', NULL, 'Médical', '2025-08-11 13:52:17', NULL),
(11, 'Modification', 'nom', 'nnnnn', 'nesrine', NULL, 'Médical', '2025-08-11 13:53:19', NULL),
(12, 'Modification', 'nom', 'nesrine', 'nesrina', NULL, 'Médical', '2025-08-11 13:55:37', NULL),
(13, 'Ajout', NULL, NULL, NULL, 'Séjour', 'Hôtel', '2025-08-11 14:37:00', NULL),
(14, 'Ajout Type', NULL, NULL, NULL, 'médiaquery', 'media', '2025-08-12 12:36:10', NULL),
(15, 'Ajout', NULL, NULL, NULL, 'vacances', 'Hôtel', '2025-08-12 12:45:26', NULL),
(16, 'Ajout', NULL, NULL, NULL, 'vacances', 'Restaurants', '2025-08-12 14:15:28', NULL),
(17, 'Modification', 'nom', 'Bilel', 'Bilell', NULL, 'Restaurants', '2025-08-12 16:41:33', NULL),
(18, 'Ajout', NULL, NULL, NULL, 'Séjour', 'Assurances', '2025-08-12 16:42:33', NULL),
(19, 'Modification', 'date_debut', '0000-00-00', '', NULL, 'Assurances', '2025-08-12 16:42:55', NULL),
(20, 'Modification', 'date_fin', '0000-00-00', '', NULL, 'Assurances', '2025-08-12 16:42:55', NULL),
(21, 'Ajout', NULL, NULL, NULL, 'Séjour', 'Restaurants', '2025-08-12 21:20:29', NULL),
(22, 'Ajout', NULL, NULL, NULL, 'Séjour', 'Restaurants', '2025-08-12 22:06:57', NULL),
(23, 'Ajout', NULL, NULL, NULL, 'Séjour', 'Assurances', '2025-08-13 00:17:54', NULL),
(24, 'Ajout', NULL, NULL, NULL, 'Séjour', 'Magasins', '2025-08-13 10:57:26', NULL),
(25, 'Ajout', NULL, NULL, NULL, 'Séjour', 'Magasins', '2025-08-13 14:50:56', NULL),
(26, 'Suppression de convention ID 40', NULL, NULL, NULL, NULL, NULL, '2025-08-13 15:07:11', 'mouhamed'),
(27, 'Ajout', NULL, NULL, NULL, 'Séjour', 'Magasins', '2025-08-13 20:28:43', NULL),
(28, 'Suppression de convention ID 41', NULL, NULL, NULL, NULL, NULL, '2025-08-13 20:29:14', 'mouhamed'),
(29, 'Ajout Type', NULL, NULL, NULL, 'divertissement', 'diver', '2025-08-13 20:30:08', NULL),
(30, 'Ajout', NULL, NULL, NULL, 'Séjour', 'Magasins', '2025-08-13 20:34:41', NULL),
(31, 'Suppression de convention ID 42', NULL, NULL, NULL, NULL, NULL, '2025-08-13 20:35:13', 'mouhamed'),
(32, 'Ajout', NULL, NULL, NULL, 'Séjour', 'Magasins', '2025-08-13 20:42:03', NULL),
(33, 'Suppression de convention ID 43', NULL, NULL, NULL, NULL, NULL, '2025-08-13 20:42:32', 'mouhamed'),
(34, 'Ajout', NULL, NULL, NULL, 'Séjour', 'Médical', '2025-08-13 20:53:55', NULL),
(35, 'Suppression de convention ID 44', NULL, NULL, NULL, NULL, NULL, '2025-08-13 20:54:21', 'mouhamed'),
(36, 'Suppression de type ID 9, libelle=Docteur', NULL, NULL, NULL, NULL, NULL, '2025-08-13 20:54:41', 'mouhamed'),
(37, 'Ajout', NULL, NULL, NULL, 'Séjour', 'Assurances', '2025-08-13 21:02:00', NULL),
(38, 'Suppression de convention ID 45', NULL, NULL, NULL, NULL, NULL, '2025-08-13 21:02:37', 'mouhamed'),
(39, 'Ajout', NULL, NULL, NULL, 'Séjour', 'Assurances', '2025-08-13 21:07:07', NULL),
(40, 'Modification', 'image', '', 'images/cap9.jpg', NULL, 'Assurances', '2025-08-13 21:28:43', NULL),
(41, 'Ajout', NULL, NULL, NULL, 'promotions', 'Assurances', '2025-08-13 22:49:47', NULL),
(42, 'Ajout', NULL, NULL, NULL, 'assurances', 'Assurances', '2025-08-14 07:31:05', NULL),
(43, 'Modification', 'nom', 'marhaba', 'BH', NULL, 'Assurances', '2025-08-14 07:39:09', NULL),
(44, 'Modification', 'image', '', 'images/bh.png', NULL, 'Assurances', '2025-08-14 07:39:09', NULL),
(45, 'Modification', 'piece_jointe', '', 'pieces/portail_pnc (2).sql', NULL, 'Assurances', '2025-08-14 07:39:09', NULL),
(46, 'Ajout Type', NULL, NULL, NULL, 'divertissement', 'TYPE006', '2025-08-14 07:40:13', NULL),
(47, 'Ajout Type', NULL, NULL, NULL, 'sport', 'TYPE007', '2025-08-14 07:40:23', NULL),
(48, 'Ajout Type', NULL, NULL, NULL, 'hotel', 'TYPE008', '2025-08-14 07:41:05', NULL),
(49, 'Ajout Type', NULL, NULL, NULL, 'docteur', 'TYPE009', '2025-08-14 07:41:10', NULL),
(50, 'Ajout Type', NULL, NULL, NULL, 'assurance', 'TYPE010', '2025-08-14 07:41:27', NULL),
(51, 'Ajout Type', NULL, NULL, NULL, 'assu', 'TYPE011', '2025-08-14 07:41:41', NULL),
(52, 'Suppression de type ID 25, libelle=assu', NULL, NULL, NULL, NULL, NULL, '2025-08-14 07:45:15', 'mouhamed'),
(53, 'Suppression de convention ID 46', NULL, NULL, NULL, NULL, NULL, '2025-08-14 07:45:52', 'mouhamed'),
(54, 'Ajout', NULL, NULL, NULL, 'Séjour', 'hotel', '2025-08-14 07:48:42', NULL),
(55, 'Ajout', NULL, NULL, NULL, 'opérateurs', 'Opérateurs', '2025-08-14 07:52:44', NULL),
(56, 'Modification', 'image', 'images/689d87bc07e67_oredoo.jpg', 'images/oredoo.jpg', NULL, 'Opérateurs', '2025-08-25 08:22:36', NULL),
(57, 'Modification', 'piece_jointe', 'pieces/689d87bc08670_portail_pnc__1_.sql;pieces/689d87bc08ff4_portail_pnc__2_.sql', 'pieces/Guide-Stage-dinitiation-2018_2019-1 (2).pdf', NULL, 'Opérateurs', '2025-08-25 08:22:36', NULL),
(58, 'Suppression de type ID 24, libelle=assurance', NULL, NULL, NULL, NULL, NULL, '2025-08-25 08:23:51', 'mouhamed'),
(59, 'Suppression de convention ID 50', NULL, NULL, NULL, NULL, NULL, '2025-08-25 08:24:31', 'mouhamed'),
(60, 'Modification', 'piece_jointe', '', 'pieces/Guide-Stage-dinitiation-2018_2019-1.pdf (1).pdf', NULL, 'Assurances', '2025-08-25 08:49:53', NULL),
(61, 'Modification', 'piece_jointe', 'pieces/Guide-Stage-dinitiation-2018_2019-1.pdf (1).pdf', '', NULL, 'Assurances', '2025-08-25 09:01:38', NULL),
(62, 'Modification', 'piece_jointe', '', 'pieces/Guide-Stage-dinitiation-2018_2019-1 (1).pdf', NULL, 'Assurances', '2025-08-25 09:03:36', NULL),
(63, 'Modification', 'piece_jointe', 'pieces/Guide-Stage-dinitiation-2018_2019-1 (1).pdf', 'pieces/avis_négatifs.txt;pieces/avis_positifs.txt', NULL, 'Assurances', '2025-08-25 09:09:09', NULL),
(64, 'Ajout', NULL, NULL, NULL, 'opérateurs', 'Opérateurs', '2025-08-25 12:05:28', NULL),
(65, 'Suppression de type ID 5, libelle=Assurances', NULL, NULL, NULL, NULL, NULL, '2025-08-26 09:08:19', 'mouhamed'),
(66, 'Ajout Type', NULL, NULL, NULL, 'assurance', 'assurance', '2025-08-28 15:31:48', NULL),
(67, 'Ajout', NULL, NULL, NULL, 'assurances', 'assurance', '2025-08-28 15:33:18', NULL),
(68, 'Ajout Type', NULL, NULL, NULL, 'dance', 'dnc', '2025-09-01 11:23:19', NULL),
(69, 'Ajout', NULL, NULL, NULL, 'dance', 'dance', '2025-09-01 11:25:32', NULL),
(70, 'Modification', 'date_fin', '2025-09-28', '2025-09-30', NULL, 'dance', '2025-09-01 11:26:25', NULL),
(71, 'Ajout', NULL, NULL, NULL, 'dance', 'dance', '2025-09-01 11:40:28', NULL),
(72, 'Ajout', NULL, NULL, NULL, 'dance', 'dance', '2025-09-04 16:08:57', NULL),
(73, 'Modification', 'date_fin', '2025-08-10', '2025-08-31', NULL, 'Opérateurs', '2025-09-04 16:10:20', NULL),
(74, 'Modification', 'date_fin', '2025-08-31', '2025-09-07', NULL, 'Opérateurs', '2025-09-04 16:11:18', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `type_convention`
--

CREATE TABLE `type_convention` (
  `id` int(11) NOT NULL,
  `code` varchar(10) DEFAULT NULL,
  `libelle` varchar(255) NOT NULL,
  `date_ajout` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `type_convention`
--

INSERT INTO `type_convention` (`id`, `code`, `libelle`, `date_ajout`) VALUES
(1, 'MED', 'Médical', '2025-08-06'),
(6, 'OPE', 'Opérateurs', '2025-08-06'),
(8, 'CLI', 'Clinique', '2025-08-06'),
(10, 'PARA', 'Paramédical', '2025-08-06'),
(21, 'TYPE007', 'sport', '2025-08-14'),
(22, 'TYPE008', 'hotel', '2025-08-14'),
(23, 'TYPE009', 'docteur', '2025-08-14'),
(26, 'assurance', 'assurance', '2025-08-28'),
(27, 'dnc', 'dance', '2025-09-01');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Index pour la table `convention`
--
ALTER TABLE `convention`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `titre` (`titre`),
  ADD KEY `type_id` (`type_id`);

--
-- Index pour la table `historique`
--
ALTER TABLE `historique`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `type_convention`
--
ALTER TABLE `type_convention`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT pour la table `convention`
--
ALTER TABLE `convention`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT pour la table `historique`
--
ALTER TABLE `historique`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT pour la table `type_convention`
--
ALTER TABLE `type_convention`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `convention`
--
ALTER TABLE `convention`
  ADD CONSTRAINT `convention_ibfk_1` FOREIGN KEY (`type_id`) REFERENCES `type_convention` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
