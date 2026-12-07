-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : lun. 07 déc. 2026 à 06:38
-- Version du serveur : 8.4.7
-- Version de PHP : 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `gpi`
--
CREATE DATABASE IF NOT EXISTS `gpi` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `gpi`;

-- --------------------------------------------------------

--
-- Structure de la table `achats`
--

DROP TABLE IF EXISTS `achats`;
CREATE TABLE IF NOT EXISTS `achats` (
  `id_achat` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `reference_achat` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_achat` date DEFAULT NULL,
  `numero_facture` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bon_commande` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `montant_total` decimal(14,2) DEFAULT NULL,
  `appreciation` tinyint UNSIGNED DEFAULT NULL,
  `appreciation_commentaire` text COLLATE utf8mb4_unicode_ci,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `statut` enum('commande','livre_partiel','livre','annule') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'commande',
  `id_fournisseur` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_achat`),
  UNIQUE KEY `achats_reference_achat_unique` (`reference_achat`),
  KEY `achats_id_fournisseur_foreign` (`id_fournisseur`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `achats`
--

INSERT INTO `achats` (`id_achat`, `reference_achat`, `date_achat`, `numero_facture`, `bon_commande`, `montant_total`, `appreciation`, `appreciation_commentaire`, `description`, `statut`, `id_fournisseur`, `created_at`, `updated_at`) VALUES
(1, 'ACH-2025-001', '2025-02-14', 'FAC-2025-0142', 'BC-2025-0031', 38380000.00, NULL, NULL, 'Acquisition d\'équipements informatiques', 'livre', 1, '2026-09-19 10:36:11', '2026-11-06 04:04:52'),
(2, 'ACH-2025-002', '2025-05-03', 'FAC-2025-0311', 'BC-2025-0074', 70180000.00, NULL, NULL, 'Acquisition d\'équipements informatiques', 'livre', 2, '2026-09-19 10:36:11', '2026-11-06 04:04:52'),
(3, 'ACH-2026-001', '2026-01-20', 'FAC-2026-0102', 'BC-2026-0012', 21910000.00, NULL, NULL, 'Acquisition d\'équipements informatiques', 'livre', 3, '2026-09-19 10:36:11', '2026-11-06 04:04:52'),
(4, 'ACH-2026-002', '2026-08-11', 'FAC-2026-0488', 'BC-2026-0144', 29550000.00, NULL, NULL, 'Acquisition d\'équipements informatiques', 'commande', 4, '2026-09-19 10:36:11', '2026-11-06 04:04:52');

-- --------------------------------------------------------

--
-- Structure de la table `affectations`
--

DROP TABLE IF EXISTS `affectations`;
CREATE TABLE IF NOT EXISTS `affectations` (
  `id_affectation` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `date_affectation` date NOT NULL,
  `date_fin` date DEFAULT NULL,
  `motif` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `commentaire` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `id_equipement` bigint UNSIGNED NOT NULL,
  `id_agent` bigint UNSIGNED DEFAULT NULL,
  `id_direction` bigint UNSIGNED DEFAULT NULL,
  `id_service` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_affectation`),
  KEY `affectations_id_equipement_foreign` (`id_equipement`),
  KEY `affectations_id_agent_foreign` (`id_agent`),
  KEY `affectations_date_fin_index` (`date_fin`),
  KEY `affectations_id_direction_index` (`id_direction`),
  KEY `affectations_id_service_index` (`id_service`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `affectations`
--

INSERT INTO `affectations` (`id_affectation`, `date_affectation`, `date_fin`, `motif`, `commentaire`, `id_equipement`, `id_agent`, `id_direction`, `id_service`, `created_at`, `updated_at`) VALUES
(2, '2026-02-11', '2026-10-21', 'Besoin de service', 'Réaffecté', 2, 2, 2, 1, '2026-09-19 10:36:12', '2026-10-21 03:18:53'),
(3, '2026-08-17', NULL, 'Besoin de service', 'Affectation en cours', 5, 3, 2, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(4, '2025-12-09', NULL, 'Besoin de service', 'Affectation en cours', 7, 4, 2, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(5, '2025-12-08', NULL, 'Besoin de service', 'Affectation en cours', 10, 5, 1, 2, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(6, '2026-06-22', NULL, 'Besoin de service', 'Affectation en cours', 11, 6, 2, 3, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(7, '2026-02-23', NULL, 'Besoin de service', 'Affectation en cours', 12, 7, 3, 5, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(8, '2026-06-09', NULL, 'Besoin de service', 'Affectation en cours', 15, 8, 3, 5, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(9, '2026-02-19', NULL, 'Besoin de service', 'Affectation en cours', 17, 9, 3, NULL, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(10, '2025-12-22', NULL, 'Besoin de service', 'Affectation en cours', 20, 10, 3, 7, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(11, '2026-05-27', NULL, 'Besoin de service', 'Affectation en cours', 21, 11, 4, 8, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(12, '2026-05-01', NULL, 'Besoin de service', 'Affectation en cours', 22, 12, 4, 9, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(13, '2026-10-21', '2026-10-21', NULL, 'Restitution', 2, 7, 3, 5, '2026-10-21 03:18:53', '2026-10-21 03:18:54'),
(14, '2026-11-25', NULL, 'Dotation', 'i', 13, NULL, 2, NULL, '2026-11-25 06:32:15', '2026-11-25 06:32:15');

-- --------------------------------------------------------

--
-- Structure de la table `agents`
--

DROP TABLE IF EXISTS `agents`;
CREATE TABLE IF NOT EXISTS `agents` (
  `id_agent` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `matricule` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom_naiss` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `prenom` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sexe` enum('M','F') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'M',
  `fonction` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telephone` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_embauche` date DEFAULT NULL,
  `statut` enum('actif','inactif','conge','mutation') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'actif',
  `id_direction` bigint UNSIGNED NOT NULL,
  `id_service` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `deleted_by` bigint UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id_agent`),
  UNIQUE KEY `agents_matricule_unique` (`matricule`),
  KEY `agents_id_direction_foreign` (`id_direction`),
  KEY `agents_id_service_foreign` (`id_service`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `agents`
--

INSERT INTO `agents` (`id_agent`, `matricule`, `nom_naiss`, `prenom`, `sexe`, `fonction`, `telephone`, `email`, `date_embauche`, `statut`, `id_direction`, `id_service`, `created_at`, `updated_at`, `deleted_at`, `deleted_by`) VALUES
(1, 'AG-2024-001', 'RAKOTO', 'Jean', 'M', 'Chef de service', '+261 34 86 286 31', 'jean.rakoto@dgsr.mg', '2014-01-27', 'actif', 1, 1, '2026-09-19 10:36:08', '2026-10-26 04:42:45', '2026-10-26 04:42:45', 1),
(2, 'AG-2024-002', 'RASOA', 'Marie', 'F', 'Gestionnaire de parc', '+261 34 22 340 70', 'marie.rasoa@dgsr.mg', '2007-06-09', 'actif', 2, 1, '2026-09-19 10:36:08', '2026-11-25 04:03:01', NULL, NULL),
(3, 'AG-2024-003', 'RANDRIA', 'Hery', 'M', 'Technicien informatique', NULL, 'hery.randria@dgsr.mg', '2019-05-10', 'actif', 2, 1, '2026-09-19 10:36:08', '2026-11-25 04:03:01', NULL, NULL),
(4, 'AG-2024-004', 'RAVELO', 'Noro', 'M', 'Ingénieur systèmes', '+261 34 80 782 23', 'noro.ravelo@dgsr.mg', '2022-11-30', 'actif', 2, 1, '2026-09-19 10:36:08', '2026-11-25 04:03:01', NULL, NULL),
(5, 'AG-2024-005', 'RAKOTOARISOA', 'Tojo', 'F', 'Agent de bureau', '+261 34 61 208 59', 'tojo.rakotoarisoa@dgsr.mg', '2007-04-26', 'actif', 1, 2, '2026-09-19 10:36:08', '2026-09-19 10:36:08', NULL, NULL),
(6, 'AG-2024-006', 'RAZAFI', 'Lalao', 'M', 'Chef de service', '+261 34 45 891 15', 'lalao.razafi@dgsr.mg', '2012-12-08', 'actif', 3, 3, '2026-09-19 10:36:09', '2026-12-02 05:55:21', NULL, NULL),
(7, 'AG-2024-007', 'ANDRIA', 'Rivo', 'M', 'Contrôleur technique', '+261 34 64 527 56', 'rivo.andria@dgsr.mg', '2019-05-10', 'actif', 3, 5, '2026-09-19 10:36:09', '2026-10-19 08:25:49', NULL, NULL),
(8, 'AG-2024-008', 'RAKOTONDRA', 'Fanja', 'F', 'Agent de bureau', '+261 34 78 452 14', 'fanja.rakotondra@dgsr.mg', '2020-07-02', 'conge', 3, 5, '2026-09-19 10:36:09', '2026-09-19 10:36:09', NULL, NULL),
(9, 'AG-2024-009', 'RANAIVO', 'Mamy', 'M', 'Contrôleur technique', '+261 34 39 478 55', 'mamy.ranaivo@dgsr.mg', '2011-03-07', 'actif', 3, NULL, '2026-09-19 10:36:09', '2026-09-19 10:36:09', NULL, NULL),
(10, 'AG-2024-010', 'RASOLO', 'Hasina', 'M', 'Agent de bureau', '+261 34 84 756 32', 'hasina.rasolo@dgsr.mg', '2013-09-18', 'actif', 3, 7, '2026-09-19 10:36:09', '2026-09-19 10:36:09', NULL, NULL),
(11, 'AG-2024-011', 'RAKOTO', 'Jean', 'F', 'Chef de service', '+261 34 20 922 56', 'jean.rakoto@dgsr.mg', '2011-09-02', 'actif', 4, 8, '2026-09-19 10:36:09', '2026-09-19 10:36:09', NULL, NULL),
(12, 'AG-2024-012', 'RASOA', 'Marie', 'M', 'Gestionnaire de parc', '+261 34 64 387 32', 'marie.rasoa@dgsr.mg', '2015-09-17', 'actif', 4, 9, '2026-09-19 10:36:09', '2026-09-19 10:36:09', NULL, NULL),
(13, 'AG-2024-013', 'RANDRIA', 'Hery', 'M', 'Technicien informatique', '+261 34 83 708 15', 'hery.randria@dgsr.mg', '2013-07-09', 'actif', 2, 4, '2026-09-19 10:36:09', '2026-09-19 10:36:09', NULL, NULL),
(14, 'AG-2024-014', 'RAVELO', 'Noro', 'F', 'Assistant administratif', '+261 34 11 926 67', 'noro.ravelo@dgsr.mg', '2014-01-28', 'actif', 1, 2, '2026-09-19 10:36:09', '2026-09-19 10:36:09', NULL, NULL),
(15, 'AG-2024-015', 'RAKOTOARISOA', 'Tojo', 'M', 'Contrôleur technique', '+261 34 23 971 71', 'tojo.rakotoarisoa@dgsr.mg', '2008-08-24', 'actif', 3, 7, '2026-09-19 10:36:09', '2026-09-19 10:36:09', NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `batiments`
--

DROP TABLE IF EXISTS `batiments`;
CREATE TABLE IF NOT EXISTS `batiments` (
  `id_batiment` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `code_batiment` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom_batiment` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `statut` enum('actif','inactif') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'actif',
  `id_site` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_batiment`),
  UNIQUE KEY `batiments_code_batiment_unique` (`code_batiment`),
  KEY `batiments_id_site_foreign` (`id_site`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `batiments`
--

INSERT INTO `batiments` (`id_batiment`, `code_batiment`, `nom_batiment`, `description`, `statut`, `id_site`, `created_at`, `updated_at`) VALUES
(1, 'BAT-A', 'Bâtiment A - Administration', NULL, 'actif', 1, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(2, 'BAT-B', 'Bâtiment B - Technique', NULL, 'actif', 1, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(3, 'BAT-CRT1', 'Hall de réception 1', NULL, 'actif', 2, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(4, 'BAT-CRT2', 'Bâtiment bureaux CRT', NULL, 'actif', 2, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(5, 'BAT-MAH1', 'Bâtiment principal', NULL, 'actif', 3, '2026-09-19 10:36:11', '2026-09-19 10:36:11');

-- --------------------------------------------------------

--
-- Structure de la table `cache`
--

DROP TABLE IF EXISTS `cache`;
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('gpi-dgsr-cache-356a192b7913b04c54574d18c28d46e6395428ab', 'i:1;', 1796192791),
('gpi-dgsr-cache-356a192b7913b04c54574d18c28d46e6395428ab:timer', 'i:1796192791;', 1796192791),
('gpi-dgsr-cache-5c785c036466adea360111aa28563bfd556b5fba', 'i:2;', 1796625467),
('gpi-dgsr-cache-5c785c036466adea360111aa28563bfd556b5fba:timer', 'i:1796625467;', 1796625467);
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('gpi-dgsr-cache-roster:project:v3:58ce9010d77200a37a062a8a62d586a6', 'O:26:\"Laravel\\Roster\\ProjectScan\":8:{s:8:\"basePath\";s:7:\"D:\\gpi\\\";s:3:\"php\";O:35:\"Laravel\\Roster\\Ecosystems\\Ecosystem\":2:{s:9:\"\0*\0byName\";a:122:{s:23:\"barryvdh/laravel-dompdf\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"barryvdh/laravel-dompdf\";s:10:\"\0*\0version\";s:5:\"3.1.2\";s:9:\"\0*\0source\";E:43:\"Laravel\\Roster\\Enums\\PackageSource:Composer\";s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^3.1\";s:7:\"\0*\0path\";s:37:\"D:\\gpi\\vendor\\barryvdh\\laravel-dompdf\";}s:10:\"brick/math\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"brick/math\";s:10:\"\0*\0version\";s:6:\"0.19.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:24:\"D:\\gpi\\vendor\\brick\\math\";}s:31:\"carbonphp/carbon-doctrine-types\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:31:\"carbonphp/carbon-doctrine-types\";s:10:\"\0*\0version\";s:5:\"3.2.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:45:\"D:\\gpi\\vendor\\carbonphp\\carbon-doctrine-types\";}s:23:\"dflydev/dot-access-data\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"dflydev/dot-access-data\";s:10:\"\0*\0version\";s:5:\"3.0.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:37:\"D:\\gpi\\vendor\\dflydev\\dot-access-data\";}s:18:\"doctrine/inflector\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"doctrine/inflector\";s:10:\"\0*\0version\";s:5:\"2.1.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\vendor\\doctrine\\inflector\";}s:14:\"doctrine/lexer\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"doctrine/lexer\";s:10:\"\0*\0version\";s:5:\"3.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:28:\"D:\\gpi\\vendor\\doctrine\\lexer\";}s:13:\"dompdf/dompdf\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"dompdf/dompdf\";s:10:\"\0*\0version\";s:5:\"3.1.6\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:27:\"D:\\gpi\\vendor\\dompdf\\dompdf\";}s:19:\"dompdf/php-font-lib\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"dompdf/php-font-lib\";s:10:\"\0*\0version\";s:5:\"1.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:33:\"D:\\gpi\\vendor\\dompdf\\php-font-lib\";}s:18:\"dompdf/php-svg-lib\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"dompdf/php-svg-lib\";s:10:\"\0*\0version\";s:5:\"1.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\vendor\\dompdf\\php-svg-lib\";}s:29:\"dragonmantank/cron-expression\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"dragonmantank/cron-expression\";s:10:\"\0*\0version\";s:5:\"3.6.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:43:\"D:\\gpi\\vendor\\dragonmantank\\cron-expression\";}s:23:\"egulias/email-validator\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"egulias/email-validator\";s:10:\"\0*\0version\";s:5:\"4.0.4\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:37:\"D:\\gpi\\vendor\\egulias\\email-validator\";}s:18:\"fruitcake/php-cors\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"fruitcake/php-cors\";s:10:\"\0*\0version\";s:5:\"1.4.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\vendor\\fruitcake\\php-cors\";}s:27:\"graham-campbell/result-type\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"graham-campbell/result-type\";s:10:\"\0*\0version\";s:5:\"1.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:41:\"D:\\gpi\\vendor\\graham-campbell\\result-type\";}s:17:\"guzzlehttp/guzzle\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"guzzlehttp/guzzle\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\vendor\\guzzlehttp\\guzzle\";}s:19:\"guzzlehttp/promises\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"guzzlehttp/promises\";s:10:\"\0*\0version\";s:5:\"3.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:33:\"D:\\gpi\\vendor\\guzzlehttp\\promises\";}s:15:\"guzzlehttp/psr7\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"guzzlehttp/psr7\";s:10:\"\0*\0version\";s:5:\"3.1.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\vendor\\guzzlehttp\\psr7\";}s:23:\"guzzlehttp/uri-template\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"guzzlehttp/uri-template\";s:10:\"\0*\0version\";s:5:\"2.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:37:\"D:\\gpi\\vendor\\guzzlehttp\\uri-template\";}s:17:\"laravel/framework\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"laravel/framework\";s:10:\"\0*\0version\";s:7:\"13.32.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^13.17\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\vendor\\laravel\\framework\";}s:15:\"laravel/prompts\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"laravel/prompts\";s:10:\"\0*\0version\";s:6:\"0.3.24\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\vendor\\laravel\\prompts\";}s:15:\"laravel/sanctum\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"laravel/sanctum\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^4.0\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\vendor\\laravel\\sanctum\";}s:28:\"laravel/serializable-closure\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:28:\"laravel/serializable-closure\";s:10:\"\0*\0version\";s:6:\"2.0.16\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:42:\"D:\\gpi\\vendor\\laravel\\serializable-closure\";}s:14:\"laravel/tinker\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"laravel/tinker\";s:10:\"\0*\0version\";s:5:\"3.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^3.0\";s:7:\"\0*\0path\";s:28:\"D:\\gpi\\vendor\\laravel\\tinker\";}s:17:\"league/commonmark\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"league/commonmark\";s:10:\"\0*\0version\";s:6:\"2.10.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\vendor\\league\\commonmark\";}s:13:\"league/config\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"league/config\";s:10:\"\0*\0version\";s:5:\"1.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:27:\"D:\\gpi\\vendor\\league\\config\";}s:16:\"league/flysystem\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"league/flysystem\";s:10:\"\0*\0version\";s:6:\"3.36.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\vendor\\league\\flysystem\";}s:22:\"league/flysystem-local\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"league/flysystem-local\";s:10:\"\0*\0version\";s:6:\"3.35.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:36:\"D:\\gpi\\vendor\\league\\flysystem-local\";}s:26:\"league/mime-type-detection\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:26:\"league/mime-type-detection\";s:10:\"\0*\0version\";s:6:\"1.17.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:40:\"D:\\gpi\\vendor\\league\\mime-type-detection\";}s:10:\"league/uri\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"league/uri\";s:10:\"\0*\0version\";s:5:\"7.8.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:24:\"D:\\gpi\\vendor\\league\\uri\";}s:21:\"league/uri-interfaces\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"league/uri-interfaces\";s:10:\"\0*\0version\";s:5:\"7.8.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:35:\"D:\\gpi\\vendor\\league\\uri-interfaces\";}s:17:\"masterminds/html5\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"masterminds/html5\";s:10:\"\0*\0version\";s:6:\"2.11.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\vendor\\masterminds\\html5\";}s:15:\"monolog/monolog\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"monolog/monolog\";s:10:\"\0*\0version\";s:6:\"3.12.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\vendor\\monolog\\monolog\";}s:13:\"nesbot/carbon\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"nesbot/carbon\";s:10:\"\0*\0version\";s:6:\"3.14.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:27:\"D:\\gpi\\vendor\\nesbot\\carbon\";}s:12:\"nette/schema\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"nette/schema\";s:10:\"\0*\0version\";s:5:\"1.3.6\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:26:\"D:\\gpi\\vendor\\nette\\schema\";}s:11:\"nette/utils\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"nette/utils\";s:10:\"\0*\0version\";s:5:\"4.1.5\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:25:\"D:\\gpi\\vendor\\nette\\utils\";}s:16:\"nikic/php-parser\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"nikic/php-parser\";s:10:\"\0*\0version\";s:5:\"5.9.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\vendor\\nikic\\php-parser\";}s:19:\"nunomaduro/termwind\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"nunomaduro/termwind\";s:10:\"\0*\0version\";s:5:\"2.4.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:33:\"D:\\gpi\\vendor\\nunomaduro\\termwind\";}s:19:\"phpoption/phpoption\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"phpoption/phpoption\";s:10:\"\0*\0version\";s:6:\"1.10.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:33:\"D:\\gpi\\vendor\\phpoption\\phpoption\";}s:9:\"psr/clock\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"psr/clock\";s:10:\"\0*\0version\";s:5:\"1.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:23:\"D:\\gpi\\vendor\\psr\\clock\";}s:13:\"psr/container\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"psr/container\";s:10:\"\0*\0version\";s:5:\"2.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:27:\"D:\\gpi\\vendor\\psr\\container\";}s:20:\"psr/event-dispatcher\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"psr/event-dispatcher\";s:10:\"\0*\0version\";s:5:\"1.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:34:\"D:\\gpi\\vendor\\psr\\event-dispatcher\";}s:15:\"psr/http-client\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"psr/http-client\";s:10:\"\0*\0version\";s:5:\"1.0.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\vendor\\psr\\http-client\";}s:16:\"psr/http-factory\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"psr/http-factory\";s:10:\"\0*\0version\";s:5:\"1.1.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\vendor\\psr\\http-factory\";}s:16:\"psr/http-message\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"psr/http-message\";s:10:\"\0*\0version\";s:3:\"2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\vendor\\psr\\http-message\";}s:7:\"psr/log\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:7:\"psr/log\";s:10:\"\0*\0version\";s:5:\"3.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:21:\"D:\\gpi\\vendor\\psr\\log\";}s:16:\"psr/simple-cache\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"psr/simple-cache\";s:10:\"\0*\0version\";s:5:\"3.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\vendor\\psr\\simple-cache\";}s:9:\"psy/psysh\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"psy/psysh\";s:10:\"\0*\0version\";s:7:\"0.12.24\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:23:\"D:\\gpi\\vendor\\psy\\psysh\";}s:17:\"ramsey/collection\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"ramsey/collection\";s:10:\"\0*\0version\";s:5:\"2.1.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\vendor\\ramsey\\collection\";}s:11:\"ramsey/uuid\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"ramsey/uuid\";s:10:\"\0*\0version\";s:5:\"4.9.4\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:25:\"D:\\gpi\\vendor\\ramsey\\uuid\";}s:25:\"sabberworm/php-css-parser\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"sabberworm/php-css-parser\";s:10:\"\0*\0version\";s:5:\"9.5.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:39:\"D:\\gpi\\vendor\\sabberworm\\php-css-parser\";}s:13:\"symfony/clock\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"symfony/clock\";s:10:\"\0*\0version\";s:5:\"7.4.8\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:27:\"D:\\gpi\\vendor\\symfony\\clock\";}s:15:\"symfony/console\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"symfony/console\";s:10:\"\0*\0version\";s:6:\"7.4.19\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\vendor\\symfony\\console\";}s:20:\"symfony/css-selector\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"symfony/css-selector\";s:10:\"\0*\0version\";s:6:\"7.4.18\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:34:\"D:\\gpi\\vendor\\symfony\\css-selector\";}s:29:\"symfony/deprecation-contracts\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"symfony/deprecation-contracts\";s:10:\"\0*\0version\";s:5:\"3.7.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:43:\"D:\\gpi\\vendor\\symfony\\deprecation-contracts\";}s:21:\"symfony/error-handler\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"symfony/error-handler\";s:10:\"\0*\0version\";s:6:\"7.4.17\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:35:\"D:\\gpi\\vendor\\symfony\\error-handler\";}s:24:\"symfony/event-dispatcher\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:24:\"symfony/event-dispatcher\";s:10:\"\0*\0version\";s:6:\"7.4.17\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:38:\"D:\\gpi\\vendor\\symfony\\event-dispatcher\";}s:34:\"symfony/event-dispatcher-contracts\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:34:\"symfony/event-dispatcher-contracts\";s:10:\"\0*\0version\";s:5:\"3.7.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:48:\"D:\\gpi\\vendor\\symfony\\event-dispatcher-contracts\";}s:14:\"symfony/finder\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"symfony/finder\";s:10:\"\0*\0version\";s:6:\"7.4.19\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:28:\"D:\\gpi\\vendor\\symfony\\finder\";}s:23:\"symfony/http-foundation\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"symfony/http-foundation\";s:10:\"\0*\0version\";s:6:\"7.4.19\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:37:\"D:\\gpi\\vendor\\symfony\\http-foundation\";}s:19:\"symfony/http-kernel\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"symfony/http-kernel\";s:10:\"\0*\0version\";s:6:\"7.4.19\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:33:\"D:\\gpi\\vendor\\symfony\\http-kernel\";}s:14:\"symfony/mailer\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"symfony/mailer\";s:10:\"\0*\0version\";s:6:\"7.4.19\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:28:\"D:\\gpi\\vendor\\symfony\\mailer\";}s:12:\"symfony/mime\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"symfony/mime\";s:10:\"\0*\0version\";s:6:\"7.4.19\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:26:\"D:\\gpi\\vendor\\symfony\\mime\";}s:22:\"symfony/polyfill-ctype\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-ctype\";s:10:\"\0*\0version\";s:6:\"1.37.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:36:\"D:\\gpi\\vendor\\symfony\\polyfill-ctype\";}s:30:\"symfony/polyfill-intl-grapheme\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:30:\"symfony/polyfill-intl-grapheme\";s:10:\"\0*\0version\";s:6:\"1.41.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:44:\"D:\\gpi\\vendor\\symfony\\polyfill-intl-grapheme\";}s:25:\"symfony/polyfill-intl-idn\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"symfony/polyfill-intl-idn\";s:10:\"\0*\0version\";s:6:\"1.42.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:39:\"D:\\gpi\\vendor\\symfony\\polyfill-intl-idn\";}s:32:\"symfony/polyfill-intl-normalizer\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:32:\"symfony/polyfill-intl-normalizer\";s:10:\"\0*\0version\";s:6:\"1.42.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:46:\"D:\\gpi\\vendor\\symfony\\polyfill-intl-normalizer\";}s:25:\"symfony/polyfill-mbstring\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"symfony/polyfill-mbstring\";s:10:\"\0*\0version\";s:6:\"1.38.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:39:\"D:\\gpi\\vendor\\symfony\\polyfill-mbstring\";}s:22:\"symfony/polyfill-php80\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php80\";s:10:\"\0*\0version\";s:6:\"1.37.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:36:\"D:\\gpi\\vendor\\symfony\\polyfill-php80\";}s:22:\"symfony/polyfill-php82\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php82\";s:10:\"\0*\0version\";s:6:\"1.38.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:36:\"D:\\gpi\\vendor\\symfony\\polyfill-php82\";}s:22:\"symfony/polyfill-php83\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php83\";s:10:\"\0*\0version\";s:6:\"1.41.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:36:\"D:\\gpi\\vendor\\symfony\\polyfill-php83\";}s:22:\"symfony/polyfill-php84\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php84\";s:10:\"\0*\0version\";s:6:\"1.38.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:36:\"D:\\gpi\\vendor\\symfony\\polyfill-php84\";}s:22:\"symfony/polyfill-php85\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php85\";s:10:\"\0*\0version\";s:6:\"1.41.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:36:\"D:\\gpi\\vendor\\symfony\\polyfill-php85\";}s:22:\"symfony/polyfill-php86\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php86\";s:10:\"\0*\0version\";s:6:\"1.41.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:36:\"D:\\gpi\\vendor\\symfony\\polyfill-php86\";}s:21:\"symfony/polyfill-uuid\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"symfony/polyfill-uuid\";s:10:\"\0*\0version\";s:6:\"1.37.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:35:\"D:\\gpi\\vendor\\symfony\\polyfill-uuid\";}s:15:\"symfony/process\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"symfony/process\";s:10:\"\0*\0version\";s:6:\"7.4.19\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\vendor\\symfony\\process\";}s:15:\"symfony/routing\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"symfony/routing\";s:10:\"\0*\0version\";s:6:\"7.4.18\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\vendor\\symfony\\routing\";}s:25:\"symfony/service-contracts\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"symfony/service-contracts\";s:10:\"\0*\0version\";s:5:\"3.7.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:39:\"D:\\gpi\\vendor\\symfony\\service-contracts\";}s:14:\"symfony/string\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"symfony/string\";s:10:\"\0*\0version\";s:6:\"7.4.19\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:28:\"D:\\gpi\\vendor\\symfony\\string\";}s:19:\"symfony/translation\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"symfony/translation\";s:10:\"\0*\0version\";s:6:\"7.4.17\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:33:\"D:\\gpi\\vendor\\symfony\\translation\";}s:29:\"symfony/translation-contracts\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"symfony/translation-contracts\";s:10:\"\0*\0version\";s:5:\"3.7.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:43:\"D:\\gpi\\vendor\\symfony\\translation-contracts\";}s:11:\"symfony/uid\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"symfony/uid\";s:10:\"\0*\0version\";s:6:\"7.4.17\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:25:\"D:\\gpi\\vendor\\symfony\\uid\";}s:18:\"symfony/var-dumper\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"symfony/var-dumper\";s:10:\"\0*\0version\";s:6:\"7.4.18\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\vendor\\symfony\\var-dumper\";}s:33:\"tijsverkoyen/css-to-inline-styles\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:33:\"tijsverkoyen/css-to-inline-styles\";s:10:\"\0*\0version\";s:5:\"2.4.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:47:\"D:\\gpi\\vendor\\tijsverkoyen\\css-to-inline-styles\";}s:16:\"vlucas/phpdotenv\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"vlucas/phpdotenv\";s:10:\"\0*\0version\";s:5:\"5.7.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\vendor\\vlucas\\phpdotenv\";}s:19:\"voku/portable-ascii\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"voku/portable-ascii\";s:10:\"\0*\0version\";s:5:\"2.1.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:33:\"D:\\gpi\\vendor\\voku\\portable-ascii\";}s:15:\"composer/semver\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"composer/semver\";s:10:\"\0*\0version\";s:5:\"3.5.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\vendor\\composer\\semver\";}s:14:\"fakerphp/faker\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"fakerphp/faker\";s:10:\"\0*\0version\";s:6:\"1.24.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:5:\"^1.23\";s:7:\"\0*\0path\";s:28:\"D:\\gpi\\vendor\\fakerphp\\faker\";}s:11:\"filp/whoops\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"filp/whoops\";s:10:\"\0*\0version\";s:6:\"2.18.5\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:25:\"D:\\gpi\\vendor\\filp\\whoops\";}s:21:\"hamcrest/hamcrest-php\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"hamcrest/hamcrest-php\";s:10:\"\0*\0version\";s:5:\"3.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:35:\"D:\\gpi\\vendor\\hamcrest\\hamcrest-php\";}s:22:\"laravel/agent-detector\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"laravel/agent-detector\";s:10:\"\0*\0version\";s:5:\"2.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:36:\"D:\\gpi\\vendor\\laravel\\agent-detector\";}s:13:\"laravel/boost\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"laravel/boost\";s:10:\"\0*\0version\";s:6:\"2.10.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:1:\"*\";s:7:\"\0*\0path\";s:27:\"D:\\gpi\\vendor\\laravel\\boost\";}s:11:\"laravel/mcp\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"laravel/mcp\";s:10:\"\0*\0version\";s:5:\"1.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:25:\"D:\\gpi\\vendor\\laravel\\mcp\";}s:12:\"laravel/pail\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"laravel/pail\";s:10:\"\0*\0version\";s:5:\"1.2.7\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^1.2.5\";s:7:\"\0*\0path\";s:26:\"D:\\gpi\\vendor\\laravel\\pail\";}s:11:\"laravel/pao\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"laravel/pao\";s:10:\"\0*\0version\";s:5:\"1.1.5\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^1.0.6\";s:7:\"\0*\0path\";s:25:\"D:\\gpi\\vendor\\laravel\\pao\";}s:12:\"laravel/pint\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"laravel/pint\";s:10:\"\0*\0version\";s:6:\"1.32.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:5:\"^1.27\";s:7:\"\0*\0path\";s:26:\"D:\\gpi\\vendor\\laravel\\pint\";}s:14:\"laravel/roster\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"laravel/roster\";s:10:\"\0*\0version\";s:5:\"1.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:28:\"D:\\gpi\\vendor\\laravel\\roster\";}s:15:\"mockery/mockery\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"mockery/mockery\";s:10:\"\0*\0version\";s:6:\"1.6.15\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^1.6\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\vendor\\mockery\\mockery\";}s:17:\"myclabs/deep-copy\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"myclabs/deep-copy\";s:10:\"\0*\0version\";s:6:\"1.14.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\vendor\\myclabs\\deep-copy\";}s:20:\"nunomaduro/collision\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"nunomaduro/collision\";s:10:\"\0*\0version\";s:5:\"8.9.5\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^8.6\";s:7:\"\0*\0path\";s:34:\"D:\\gpi\\vendor\\nunomaduro\\collision\";}s:16:\"phar-io/manifest\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"phar-io/manifest\";s:10:\"\0*\0version\";s:5:\"2.0.4\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\vendor\\phar-io\\manifest\";}s:15:\"phar-io/version\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"phar-io/version\";s:10:\"\0*\0version\";s:5:\"3.2.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\vendor\\phar-io\\version\";}s:25:\"phpunit/php-code-coverage\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"phpunit/php-code-coverage\";s:10:\"\0*\0version\";s:6:\"12.5.7\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:39:\"D:\\gpi\\vendor\\phpunit\\php-code-coverage\";}s:25:\"phpunit/php-file-iterator\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"phpunit/php-file-iterator\";s:10:\"\0*\0version\";s:5:\"6.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:39:\"D:\\gpi\\vendor\\phpunit\\php-file-iterator\";}s:19:\"phpunit/php-invoker\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"phpunit/php-invoker\";s:10:\"\0*\0version\";s:5:\"6.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:33:\"D:\\gpi\\vendor\\phpunit\\php-invoker\";}s:25:\"phpunit/php-text-template\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"phpunit/php-text-template\";s:10:\"\0*\0version\";s:5:\"5.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:39:\"D:\\gpi\\vendor\\phpunit\\php-text-template\";}s:17:\"phpunit/php-timer\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"phpunit/php-timer\";s:10:\"\0*\0version\";s:5:\"8.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\vendor\\phpunit\\php-timer\";}s:15:\"phpunit/phpunit\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"phpunit/phpunit\";s:10:\"\0*\0version\";s:7:\"12.5.35\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:8:\"^12.5.12\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\vendor\\phpunit\\phpunit\";}s:20:\"sebastian/cli-parser\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"sebastian/cli-parser\";s:10:\"\0*\0version\";s:5:\"4.2.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:34:\"D:\\gpi\\vendor\\sebastian\\cli-parser\";}s:20:\"sebastian/comparator\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"sebastian/comparator\";s:10:\"\0*\0version\";s:5:\"7.1.8\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:34:\"D:\\gpi\\vendor\\sebastian\\comparator\";}s:20:\"sebastian/complexity\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"sebastian/complexity\";s:10:\"\0*\0version\";s:5:\"5.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:34:\"D:\\gpi\\vendor\\sebastian\\complexity\";}s:14:\"sebastian/diff\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"sebastian/diff\";s:10:\"\0*\0version\";s:5:\"7.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:28:\"D:\\gpi\\vendor\\sebastian\\diff\";}s:21:\"sebastian/environment\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"sebastian/environment\";s:10:\"\0*\0version\";s:5:\"8.1.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:35:\"D:\\gpi\\vendor\\sebastian\\environment\";}s:18:\"sebastian/exporter\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"sebastian/exporter\";s:10:\"\0*\0version\";s:5:\"7.0.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\vendor\\sebastian\\exporter\";}s:22:\"sebastian/global-state\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"sebastian/global-state\";s:10:\"\0*\0version\";s:5:\"8.0.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:36:\"D:\\gpi\\vendor\\sebastian\\global-state\";}s:23:\"sebastian/lines-of-code\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"sebastian/lines-of-code\";s:10:\"\0*\0version\";s:5:\"4.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:37:\"D:\\gpi\\vendor\\sebastian\\lines-of-code\";}s:27:\"sebastian/object-enumerator\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"sebastian/object-enumerator\";s:10:\"\0*\0version\";s:5:\"7.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:41:\"D:\\gpi\\vendor\\sebastian\\object-enumerator\";}s:26:\"sebastian/object-reflector\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:26:\"sebastian/object-reflector\";s:10:\"\0*\0version\";s:5:\"5.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:40:\"D:\\gpi\\vendor\\sebastian\\object-reflector\";}s:27:\"sebastian/recursion-context\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"sebastian/recursion-context\";s:10:\"\0*\0version\";s:5:\"7.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:41:\"D:\\gpi\\vendor\\sebastian\\recursion-context\";}s:14:\"sebastian/type\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"sebastian/type\";s:10:\"\0*\0version\";s:5:\"6.0.4\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:28:\"D:\\gpi\\vendor\\sebastian\\type\";}s:17:\"sebastian/version\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"sebastian/version\";s:10:\"\0*\0version\";s:5:\"6.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\vendor\\sebastian\\version\";}s:28:\"staabm/side-effects-detector\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:28:\"staabm/side-effects-detector\";s:10:\"\0*\0version\";s:5:\"1.0.5\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:42:\"D:\\gpi\\vendor\\staabm\\side-effects-detector\";}s:12:\"symfony/yaml\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"symfony/yaml\";s:10:\"\0*\0version\";s:5:\"8.1.8\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:26:\"D:\\gpi\\vendor\\symfony\\yaml\";}s:17:\"theseer/tokenizer\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"theseer/tokenizer\";s:10:\"\0*\0version\";s:5:\"2.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\vendor\\theseer\\tokenizer\";}}s:11:\"\0*\0packages\";O:32:\"Laravel\\Roster\\PackageCollection\":2:{s:8:\"\0*\0items\";a:122:{i:0;r:5;i:1;r:13;i:2;r:21;i:3;r:29;i:4;r:37;i:5;r:45;i:6;r:53;i:7;r:61;i:8;r:69;i:9;r:77;i:10;r:85;i:11;r:93;i:12;r:101;i:13;r:109;i:14;r:117;i:15;r:125;i:16;r:133;i:17;r:141;i:18;r:149;i:19;r:157;i:20;r:165;i:21;r:173;i:22;r:181;i:23;r:189;i:24;r:197;i:25;r:205;i:26;r:213;i:27;r:221;i:28;r:229;i:29;r:237;i:30;r:245;i:31;r:253;i:32;r:261;i:33;r:269;i:34;r:277;i:35;r:285;i:36;r:293;i:37;r:301;i:38;r:309;i:39;r:317;i:40;r:325;i:41;r:333;i:42;r:341;i:43;r:349;i:44;r:357;i:45;r:365;i:46;r:373;i:47;r:381;i:48;r:389;i:49;r:397;i:50;r:405;i:51;r:413;i:52;r:421;i:53;r:429;i:54;r:437;i:55;r:445;i:56;r:453;i:57;r:461;i:58;r:469;i:59;r:477;i:60;r:485;i:61;r:493;i:62;r:501;i:63;r:509;i:64;r:517;i:65;r:525;i:66;r:533;i:67;r:541;i:68;r:549;i:69;r:557;i:70;r:565;i:71;r:573;i:72;r:581;i:73;r:589;i:74;r:597;i:75;r:605;i:76;r:613;i:77;r:621;i:78;r:629;i:79;r:637;i:80;r:645;i:81;r:653;i:82;r:661;i:83;r:669;i:84;r:677;i:85;r:685;i:86;r:693;i:87;r:701;i:88;r:709;i:89;r:717;i:90;r:725;i:91;r:733;i:92;r:741;i:93;r:749;i:94;r:757;i:95;r:765;i:96;r:773;i:97;r:781;i:98;r:789;i:99;r:797;i:100;r:805;i:101;r:813;i:102;r:821;i:103;r:829;i:104;r:837;i:105;r:845;i:106;r:853;i:107;r:861;i:108;r:869;i:109;r:877;i:110;r:885;i:111;r:893;i:112;r:901;i:113;r:909;i:114;r:917;i:115;r:925;i:116;r:933;i:117;r:941;i:118;r:949;i:119;r:957;i:120;r:965;i:121;r:973;}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}}s:2:\"js\";O:37:\"Laravel\\Roster\\Ecosystems\\JsEcosystem\":3:{s:9:\"\0*\0byName\";a:155:{s:24:\"@alcalzone/ansi-tokenize\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:24:\"@alcalzone/ansi-tokenize\";s:10:\"\0*\0version\";s:5:\"0.3.0\";s:9:\"\0*\0source\";E:38:\"Laravel\\Roster\\Enums\\PackageSource:Npm\";s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:44:\"D:\\gpi\\node_modules\\@alcalzone\\ansi-tokenize\";}s:18:\"@laravel/multiplex\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"@laravel/multiplex\";s:10:\"\0*\0version\";s:5:\"0.4.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^0.4.1\";s:7:\"\0*\0path\";s:38:\"D:\\gpi\\node_modules\\@laravel\\multiplex\";}s:10:\"agent-base\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"agent-base\";s:10:\"\0*\0version\";s:5:\"6.0.2\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\node_modules\\agent-base\";}s:12:\"ansi-escapes\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"ansi-escapes\";s:10:\"\0*\0version\";s:5:\"7.3.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\node_modules\\ansi-escapes\";}s:10:\"ansi-regex\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"ansi-regex\";s:10:\"\0*\0version\";s:5:\"6.3.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\node_modules\\ansi-regex\";}s:11:\"ansi-styles\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"ansi-styles\";s:10:\"\0*\0version\";s:5:\"6.2.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\node_modules\\ansi-styles\";}s:8:\"asynckit\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:8:\"asynckit\";s:10:\"\0*\0version\";s:5:\"0.4.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:28:\"D:\\gpi\\node_modules\\asynckit\";}s:9:\"auto-bind\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"auto-bind\";s:10:\"\0*\0version\";s:5:\"5.0.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\node_modules\\auto-bind\";}s:5:\"axios\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:5:\"axios\";s:10:\"\0*\0version\";s:6:\"1.20.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:7:\"^1.20.0\";s:7:\"\0*\0path\";s:25:\"D:\\gpi\\node_modules\\axios\";}s:23:\"call-bind-apply-helpers\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"call-bind-apply-helpers\";s:10:\"\0*\0version\";s:5:\"1.0.2\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:43:\"D:\\gpi\\node_modules\\call-bind-apply-helpers\";}s:5:\"chalk\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:5:\"chalk\";s:10:\"\0*\0version\";s:5:\"5.6.2\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:25:\"D:\\gpi\\node_modules\\chalk\";}s:9:\"cli-boxes\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"cli-boxes\";s:10:\"\0*\0version\";s:5:\"4.0.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\node_modules\\cli-boxes\";}s:10:\"cli-cursor\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"cli-cursor\";s:10:\"\0*\0version\";s:5:\"4.0.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\node_modules\\cli-cursor\";}s:12:\"cli-truncate\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"cli-truncate\";s:10:\"\0*\0version\";s:5:\"6.1.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\node_modules\\cli-truncate\";}s:12:\"code-excerpt\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"code-excerpt\";s:10:\"\0*\0version\";s:5:\"4.0.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\node_modules\\code-excerpt\";}s:15:\"combined-stream\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"combined-stream\";s:10:\"\0*\0version\";s:5:\"1.0.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:35:\"D:\\gpi\\node_modules\\combined-stream\";}s:9:\"commander\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"commander\";s:10:\"\0*\0version\";s:6:\"15.0.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\node_modules\\commander\";}s:17:\"convert-to-spaces\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"convert-to-spaces\";s:10:\"\0*\0version\";s:5:\"2.0.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:37:\"D:\\gpi\\node_modules\\convert-to-spaces\";}s:6:\"cookie\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:6:\"cookie\";s:10:\"\0*\0version\";s:5:\"1.1.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:26:\"D:\\gpi\\node_modules\\cookie\";}s:5:\"debug\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:5:\"debug\";s:10:\"\0*\0version\";s:5:\"4.4.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:25:\"D:\\gpi\\node_modules\\debug\";}s:14:\"delayed-stream\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"delayed-stream\";s:10:\"\0*\0version\";s:5:\"1.0.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:34:\"D:\\gpi\\node_modules\\delayed-stream\";}s:12:\"dunder-proto\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"dunder-proto\";s:10:\"\0*\0version\";s:5:\"1.0.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\node_modules\\dunder-proto\";}s:11:\"environment\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"environment\";s:10:\"\0*\0version\";s:5:\"1.1.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\node_modules\\environment\";}s:18:\"es-define-property\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"es-define-property\";s:10:\"\0*\0version\";s:5:\"1.0.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:38:\"D:\\gpi\\node_modules\\es-define-property\";}s:9:\"es-errors\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"es-errors\";s:10:\"\0*\0version\";s:5:\"1.3.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\node_modules\\es-errors\";}s:15:\"es-object-atoms\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"es-object-atoms\";s:10:\"\0*\0version\";s:5:\"1.1.2\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:35:\"D:\\gpi\\node_modules\\es-object-atoms\";}s:18:\"es-set-tostringtag\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"es-set-tostringtag\";s:10:\"\0*\0version\";s:5:\"2.1.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:38:\"D:\\gpi\\node_modules\\es-set-tostringtag\";}s:10:\"es-toolkit\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"es-toolkit\";s:10:\"\0*\0version\";s:6:\"1.52.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\node_modules\\es-toolkit\";}s:20:\"escape-string-regexp\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"escape-string-regexp\";s:10:\"\0*\0version\";s:5:\"2.0.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:40:\"D:\\gpi\\node_modules\\escape-string-regexp\";}s:16:\"follow-redirects\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"follow-redirects\";s:10:\"\0*\0version\";s:6:\"1.16.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:36:\"D:\\gpi\\node_modules\\follow-redirects\";}s:9:\"form-data\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"form-data\";s:10:\"\0*\0version\";s:5:\"4.0.6\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\node_modules\\form-data\";}s:13:\"function-bind\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"function-bind\";s:10:\"\0*\0version\";s:5:\"1.1.2\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:33:\"D:\\gpi\\node_modules\\function-bind\";}s:20:\"get-east-asian-width\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"get-east-asian-width\";s:10:\"\0*\0version\";s:5:\"1.6.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:40:\"D:\\gpi\\node_modules\\get-east-asian-width\";}s:13:\"get-intrinsic\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"get-intrinsic\";s:10:\"\0*\0version\";s:5:\"1.3.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:33:\"D:\\gpi\\node_modules\\get-intrinsic\";}s:9:\"get-proto\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"get-proto\";s:10:\"\0*\0version\";s:5:\"1.0.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\node_modules\\get-proto\";}s:4:\"gopd\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:4:\"gopd\";s:10:\"\0*\0version\";s:5:\"1.2.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:24:\"D:\\gpi\\node_modules\\gopd\";}s:11:\"has-symbols\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"has-symbols\";s:10:\"\0*\0version\";s:5:\"1.1.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\node_modules\\has-symbols\";}s:15:\"has-tostringtag\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"has-tostringtag\";s:10:\"\0*\0version\";s:5:\"1.0.2\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:35:\"D:\\gpi\\node_modules\\has-tostringtag\";}s:6:\"hasown\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:6:\"hasown\";s:10:\"\0*\0version\";s:5:\"2.0.4\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:26:\"D:\\gpi\\node_modules\\hasown\";}s:17:\"https-proxy-agent\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"https-proxy-agent\";s:10:\"\0*\0version\";s:5:\"5.0.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:37:\"D:\\gpi\\node_modules\\https-proxy-agent\";}s:13:\"indent-string\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"indent-string\";s:10:\"\0*\0version\";s:5:\"5.0.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:33:\"D:\\gpi\\node_modules\\indent-string\";}s:3:\"ink\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:3:\"ink\";s:10:\"\0*\0version\";s:5:\"7.1.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:23:\"D:\\gpi\\node_modules\\ink\";}s:23:\"is-fullwidth-code-point\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"is-fullwidth-code-point\";s:10:\"\0*\0version\";s:5:\"5.1.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:43:\"D:\\gpi\\node_modules\\is-fullwidth-code-point\";}s:8:\"is-in-ci\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:8:\"is-in-ci\";s:10:\"\0*\0version\";s:5:\"2.0.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:28:\"D:\\gpi\\node_modules\\is-in-ci\";}s:12:\"lucide-react\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"lucide-react\";s:10:\"\0*\0version\";s:6:\"1.47.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:7:\"^1.47.0\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\node_modules\\lucide-react\";}s:15:\"math-intrinsics\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"math-intrinsics\";s:10:\"\0*\0version\";s:5:\"1.1.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:35:\"D:\\gpi\\node_modules\\math-intrinsics\";}s:7:\"mime-db\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:7:\"mime-db\";s:10:\"\0*\0version\";s:6:\"1.52.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:27:\"D:\\gpi\\node_modules\\mime-db\";}s:10:\"mime-types\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"mime-types\";s:10:\"\0*\0version\";s:6:\"2.1.35\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\node_modules\\mime-types\";}s:8:\"mimic-fn\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:8:\"mimic-fn\";s:10:\"\0*\0version\";s:5:\"2.1.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:28:\"D:\\gpi\\node_modules\\mimic-fn\";}s:2:\"ms\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:2:\"ms\";s:10:\"\0*\0version\";s:5:\"2.1.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:22:\"D:\\gpi\\node_modules\\ms\";}s:7:\"onetime\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:7:\"onetime\";s:10:\"\0*\0version\";s:5:\"5.1.2\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:27:\"D:\\gpi\\node_modules\\onetime\";}s:13:\"patch-console\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"patch-console\";s:10:\"\0*\0version\";s:5:\"2.0.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:33:\"D:\\gpi\\node_modules\\patch-console\";}s:14:\"proxy-from-env\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"proxy-from-env\";s:10:\"\0*\0version\";s:5:\"2.1.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:34:\"D:\\gpi\\node_modules\\proxy-from-env\";}s:5:\"react\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:5:\"react\";s:10:\"\0*\0version\";s:6:\"19.3.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:7:\"^19.3.0\";s:7:\"\0*\0path\";s:25:\"D:\\gpi\\node_modules\\react\";}s:9:\"react-dom\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"react-dom\";s:10:\"\0*\0version\";s:6:\"19.3.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:7:\"^19.3.0\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\node_modules\\react-dom\";}s:16:\"react-reconciler\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"react-reconciler\";s:10:\"\0*\0version\";s:6:\"0.33.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:36:\"D:\\gpi\\node_modules\\react-reconciler\";}s:12:\"react-router\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"react-router\";s:10:\"\0*\0version\";s:6:\"7.18.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\node_modules\\react-router\";}s:16:\"react-router-dom\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"react-router-dom\";s:10:\"\0*\0version\";s:6:\"7.18.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:7:\"^7.18.3\";s:7:\"\0*\0path\";s:36:\"D:\\gpi\\node_modules\\react-router-dom\";}s:14:\"restore-cursor\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"restore-cursor\";s:10:\"\0*\0version\";s:5:\"4.0.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:34:\"D:\\gpi\\node_modules\\restore-cursor\";}s:9:\"scheduler\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"scheduler\";s:10:\"\0*\0version\";s:6:\"0.27.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\node_modules\\scheduler\";}s:17:\"set-cookie-parser\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"set-cookie-parser\";s:10:\"\0*\0version\";s:5:\"2.7.2\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:37:\"D:\\gpi\\node_modules\\set-cookie-parser\";}s:11:\"signal-exit\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"signal-exit\";s:10:\"\0*\0version\";s:5:\"3.0.7\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\node_modules\\signal-exit\";}s:10:\"slice-ansi\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"slice-ansi\";s:10:\"\0*\0version\";s:5:\"9.0.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\node_modules\\slice-ansi\";}s:11:\"stack-utils\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"stack-utils\";s:10:\"\0*\0version\";s:5:\"2.0.6\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\node_modules\\stack-utils\";}s:12:\"string-width\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"string-width\";s:10:\"\0*\0version\";s:5:\"8.2.2\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\node_modules\\string-width\";}s:10:\"strip-ansi\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"strip-ansi\";s:10:\"\0*\0version\";s:5:\"7.2.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\node_modules\\strip-ansi\";}s:10:\"tagged-tag\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"tagged-tag\";s:10:\"\0*\0version\";s:5:\"1.0.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\node_modules\\tagged-tag\";}s:13:\"terminal-size\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"terminal-size\";s:10:\"\0*\0version\";s:5:\"4.0.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:33:\"D:\\gpi\\node_modules\\terminal-size\";}s:9:\"type-fest\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"type-fest\";s:10:\"\0*\0version\";s:5:\"5.9.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\node_modules\\type-fest\";}s:11:\"widest-line\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"widest-line\";s:10:\"\0*\0version\";s:5:\"6.0.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\node_modules\\widest-line\";}s:9:\"wrap-ansi\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"wrap-ansi\";s:10:\"\0*\0version\";s:6:\"10.0.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\node_modules\\wrap-ansi\";}s:2:\"ws\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:2:\"ws\";s:10:\"\0*\0version\";s:6:\"8.21.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:22:\"D:\\gpi\\node_modules\\ws\";}s:11:\"yoga-layout\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"yoga-layout\";s:10:\"\0*\0version\";s:5:\"3.2.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\node_modules\\yoga-layout\";}s:23:\"@jridgewell/gen-mapping\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"@jridgewell/gen-mapping\";s:10:\"\0*\0version\";s:6:\"0.3.13\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:43:\"D:\\gpi\\node_modules\\@jridgewell\\gen-mapping\";}s:21:\"@jridgewell/remapping\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"@jridgewell/remapping\";s:10:\"\0*\0version\";s:5:\"2.3.5\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:41:\"D:\\gpi\\node_modules\\@jridgewell\\remapping\";}s:23:\"@jridgewell/resolve-uri\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"@jridgewell/resolve-uri\";s:10:\"\0*\0version\";s:5:\"3.1.2\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:43:\"D:\\gpi\\node_modules\\@jridgewell\\resolve-uri\";}s:27:\"@jridgewell/sourcemap-codec\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"@jridgewell/sourcemap-codec\";s:10:\"\0*\0version\";s:5:\"1.6.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:47:\"D:\\gpi\\node_modules\\@jridgewell\\sourcemap-codec\";}s:25:\"@jridgewell/trace-mapping\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"@jridgewell/trace-mapping\";s:10:\"\0*\0version\";s:6:\"0.3.31\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:45:\"D:\\gpi\\node_modules\\@jridgewell\\trace-mapping\";}s:18:\"@oxc-project/types\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"@oxc-project/types\";s:10:\"\0*\0version\";s:7:\"0.149.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:38:\"D:\\gpi\\node_modules\\@oxc-project\\types\";}s:34:\"@rolldown/binding-android-arm-eabi\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:34:\"@rolldown/binding-android-arm-eabi\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:54:\"D:\\gpi\\node_modules\\@rolldown\\binding-android-arm-eabi\";}s:31:\"@rolldown/binding-android-arm64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:31:\"@rolldown/binding-android-arm64\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:51:\"D:\\gpi\\node_modules\\@rolldown\\binding-android-arm64\";}s:30:\"@rolldown/binding-darwin-arm64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:30:\"@rolldown/binding-darwin-arm64\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:50:\"D:\\gpi\\node_modules\\@rolldown\\binding-darwin-arm64\";}s:28:\"@rolldown/binding-darwin-x64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:28:\"@rolldown/binding-darwin-x64\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:48:\"D:\\gpi\\node_modules\\@rolldown\\binding-darwin-x64\";}s:29:\"@rolldown/binding-freebsd-x64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"@rolldown/binding-freebsd-x64\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:49:\"D:\\gpi\\node_modules\\@rolldown\\binding-freebsd-x64\";}s:37:\"@rolldown/binding-linux-arm-gnueabihf\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:37:\"@rolldown/binding-linux-arm-gnueabihf\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:57:\"D:\\gpi\\node_modules\\@rolldown\\binding-linux-arm-gnueabihf\";}s:33:\"@rolldown/binding-linux-arm64-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:33:\"@rolldown/binding-linux-arm64-gnu\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:53:\"D:\\gpi\\node_modules\\@rolldown\\binding-linux-arm64-gnu\";}s:34:\"@rolldown/binding-linux-arm64-musl\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:34:\"@rolldown/binding-linux-arm64-musl\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:54:\"D:\\gpi\\node_modules\\@rolldown\\binding-linux-arm64-musl\";}s:33:\"@rolldown/binding-linux-ppc64-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:33:\"@rolldown/binding-linux-ppc64-gnu\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:53:\"D:\\gpi\\node_modules\\@rolldown\\binding-linux-ppc64-gnu\";}s:33:\"@rolldown/binding-linux-s390x-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:33:\"@rolldown/binding-linux-s390x-gnu\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:53:\"D:\\gpi\\node_modules\\@rolldown\\binding-linux-s390x-gnu\";}s:31:\"@rolldown/binding-linux-x64-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:31:\"@rolldown/binding-linux-x64-gnu\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:51:\"D:\\gpi\\node_modules\\@rolldown\\binding-linux-x64-gnu\";}s:32:\"@rolldown/binding-linux-x64-musl\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:32:\"@rolldown/binding-linux-x64-musl\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:52:\"D:\\gpi\\node_modules\\@rolldown\\binding-linux-x64-musl\";}s:35:\"@rolldown/binding-openharmony-arm64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:35:\"@rolldown/binding-openharmony-arm64\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:55:\"D:\\gpi\\node_modules\\@rolldown\\binding-openharmony-arm64\";}s:34:\"@rolldown/binding-win32-arm64-msvc\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:34:\"@rolldown/binding-win32-arm64-msvc\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:54:\"D:\\gpi\\node_modules\\@rolldown\\binding-win32-arm64-msvc\";}s:32:\"@rolldown/binding-win32-x64-msvc\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:32:\"@rolldown/binding-win32-x64-msvc\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:52:\"D:\\gpi\\node_modules\\@rolldown\\binding-win32-x64-msvc\";}s:21:\"@rolldown/pluginutils\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"@rolldown/pluginutils\";s:10:\"\0*\0version\";s:5:\"1.0.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:41:\"D:\\gpi\\node_modules\\@rolldown\\pluginutils\";}s:17:\"@tailwindcss/node\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"@tailwindcss/node\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:37:\"D:\\gpi\\node_modules\\@tailwindcss\\node\";}s:18:\"@tailwindcss/oxide\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"@tailwindcss/oxide\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:38:\"D:\\gpi\\node_modules\\@tailwindcss\\oxide\";}s:32:\"@tailwindcss/oxide-android-arm64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:32:\"@tailwindcss/oxide-android-arm64\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:52:\"D:\\gpi\\node_modules\\@tailwindcss\\oxide-android-arm64\";}s:31:\"@tailwindcss/oxide-darwin-arm64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:31:\"@tailwindcss/oxide-darwin-arm64\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:51:\"D:\\gpi\\node_modules\\@tailwindcss\\oxide-darwin-arm64\";}s:29:\"@tailwindcss/oxide-darwin-x64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"@tailwindcss/oxide-darwin-x64\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:49:\"D:\\gpi\\node_modules\\@tailwindcss\\oxide-darwin-x64\";}s:30:\"@tailwindcss/oxide-freebsd-x64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:30:\"@tailwindcss/oxide-freebsd-x64\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:50:\"D:\\gpi\\node_modules\\@tailwindcss\\oxide-freebsd-x64\";}s:38:\"@tailwindcss/oxide-linux-arm-gnueabihf\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:38:\"@tailwindcss/oxide-linux-arm-gnueabihf\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:58:\"D:\\gpi\\node_modules\\@tailwindcss\\oxide-linux-arm-gnueabihf\";}s:34:\"@tailwindcss/oxide-linux-arm64-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:34:\"@tailwindcss/oxide-linux-arm64-gnu\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:54:\"D:\\gpi\\node_modules\\@tailwindcss\\oxide-linux-arm64-gnu\";}s:35:\"@tailwindcss/oxide-linux-arm64-musl\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:35:\"@tailwindcss/oxide-linux-arm64-musl\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:55:\"D:\\gpi\\node_modules\\@tailwindcss\\oxide-linux-arm64-musl\";}s:32:\"@tailwindcss/oxide-linux-x64-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:32:\"@tailwindcss/oxide-linux-x64-gnu\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:52:\"D:\\gpi\\node_modules\\@tailwindcss\\oxide-linux-x64-gnu\";}s:33:\"@tailwindcss/oxide-linux-x64-musl\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:33:\"@tailwindcss/oxide-linux-x64-musl\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:53:\"D:\\gpi\\node_modules\\@tailwindcss\\oxide-linux-x64-musl\";}s:30:\"@tailwindcss/oxide-wasm32-wasi\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:30:\"@tailwindcss/oxide-wasm32-wasi\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:50:\"D:\\gpi\\node_modules\\@tailwindcss\\oxide-wasm32-wasi\";}s:35:\"@tailwindcss/oxide-win32-arm64-msvc\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:35:\"@tailwindcss/oxide-win32-arm64-msvc\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:55:\"D:\\gpi\\node_modules\\@tailwindcss\\oxide-win32-arm64-msvc\";}s:33:\"@tailwindcss/oxide-win32-x64-msvc\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:33:\"@tailwindcss/oxide-win32-x64-msvc\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:53:\"D:\\gpi\\node_modules\\@tailwindcss\\oxide-win32-x64-msvc\";}s:17:\"@tailwindcss/vite\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"@tailwindcss/vite\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^4.0.0\";s:7:\"\0*\0path\";s:37:\"D:\\gpi\\node_modules\\@tailwindcss\\vite\";}s:20:\"@vitejs/plugin-react\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"@vitejs/plugin-react\";s:10:\"\0*\0version\";s:5:\"6.1.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^6.1.1\";s:7:\"\0*\0path\";s:40:\"D:\\gpi\\node_modules\\@vitejs\\plugin-react\";}s:5:\"cliui\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:5:\"cliui\";s:10:\"\0*\0version\";s:5:\"9.0.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:25:\"D:\\gpi\\node_modules\\cliui\";}s:12:\"concurrently\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"concurrently\";s:10:\"\0*\0version\";s:6:\"10.0.5\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:7:\"^10.0.3\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\node_modules\\concurrently\";}s:11:\"detect-libc\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"detect-libc\";s:10:\"\0*\0version\";s:5:\"2.1.2\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\node_modules\\detect-libc\";}s:11:\"emoji-regex\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"emoji-regex\";s:10:\"\0*\0version\";s:6:\"10.6.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\node_modules\\emoji-regex\";}s:16:\"enhanced-resolve\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"enhanced-resolve\";s:10:\"\0*\0version\";s:6:\"5.25.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:36:\"D:\\gpi\\node_modules\\enhanced-resolve\";}s:8:\"escalade\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:8:\"escalade\";s:10:\"\0*\0version\";s:5:\"3.2.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:28:\"D:\\gpi\\node_modules\\escalade\";}s:4:\"fdir\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:4:\"fdir\";s:10:\"\0*\0version\";s:5:\"6.5.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:24:\"D:\\gpi\\node_modules\\fdir\";}s:8:\"fsevents\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:8:\"fsevents\";s:10:\"\0*\0version\";s:5:\"2.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:28:\"D:\\gpi\\node_modules\\fsevents\";}s:15:\"get-caller-file\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"get-caller-file\";s:10:\"\0*\0version\";s:5:\"2.0.5\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:35:\"D:\\gpi\\node_modules\\get-caller-file\";}s:11:\"graceful-fs\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"graceful-fs\";s:10:\"\0*\0version\";s:6:\"4.2.11\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\node_modules\\graceful-fs\";}s:4:\"jiti\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:4:\"jiti\";s:10:\"\0*\0version\";s:5:\"2.7.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:24:\"D:\\gpi\\node_modules\\jiti\";}s:19:\"laravel-vite-plugin\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"laravel-vite-plugin\";s:10:\"\0*\0version\";s:5:\"3.2.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^3.1\";s:7:\"\0*\0path\";s:39:\"D:\\gpi\\node_modules\\laravel-vite-plugin\";}s:12:\"lightningcss\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"lightningcss\";s:10:\"\0*\0version\";s:6:\"1.32.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\node_modules\\lightningcss\";}s:26:\"lightningcss-android-arm64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:26:\"lightningcss-android-arm64\";s:10:\"\0*\0version\";s:6:\"1.32.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:46:\"D:\\gpi\\node_modules\\lightningcss-android-arm64\";}s:25:\"lightningcss-darwin-arm64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"lightningcss-darwin-arm64\";s:10:\"\0*\0version\";s:6:\"1.32.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:45:\"D:\\gpi\\node_modules\\lightningcss-darwin-arm64\";}s:23:\"lightningcss-darwin-x64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"lightningcss-darwin-x64\";s:10:\"\0*\0version\";s:6:\"1.32.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:43:\"D:\\gpi\\node_modules\\lightningcss-darwin-x64\";}s:24:\"lightningcss-freebsd-x64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:24:\"lightningcss-freebsd-x64\";s:10:\"\0*\0version\";s:6:\"1.32.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:44:\"D:\\gpi\\node_modules\\lightningcss-freebsd-x64\";}s:32:\"lightningcss-linux-arm-gnueabihf\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:32:\"lightningcss-linux-arm-gnueabihf\";s:10:\"\0*\0version\";s:6:\"1.32.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:52:\"D:\\gpi\\node_modules\\lightningcss-linux-arm-gnueabihf\";}s:28:\"lightningcss-linux-arm64-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:28:\"lightningcss-linux-arm64-gnu\";s:10:\"\0*\0version\";s:6:\"1.32.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:48:\"D:\\gpi\\node_modules\\lightningcss-linux-arm64-gnu\";}s:29:\"lightningcss-linux-arm64-musl\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"lightningcss-linux-arm64-musl\";s:10:\"\0*\0version\";s:6:\"1.32.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:49:\"D:\\gpi\\node_modules\\lightningcss-linux-arm64-musl\";}s:26:\"lightningcss-linux-x64-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:26:\"lightningcss-linux-x64-gnu\";s:10:\"\0*\0version\";s:6:\"1.32.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:46:\"D:\\gpi\\node_modules\\lightningcss-linux-x64-gnu\";}s:27:\"lightningcss-linux-x64-musl\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"lightningcss-linux-x64-musl\";s:10:\"\0*\0version\";s:6:\"1.32.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:47:\"D:\\gpi\\node_modules\\lightningcss-linux-x64-musl\";}s:29:\"lightningcss-win32-arm64-msvc\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"lightningcss-win32-arm64-msvc\";s:10:\"\0*\0version\";s:6:\"1.32.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:49:\"D:\\gpi\\node_modules\\lightningcss-win32-arm64-msvc\";}s:27:\"lightningcss-win32-x64-msvc\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"lightningcss-win32-x64-msvc\";s:10:\"\0*\0version\";s:6:\"1.32.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:47:\"D:\\gpi\\node_modules\\lightningcss-win32-x64-msvc\";}s:12:\"magic-string\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"magic-string\";s:10:\"\0*\0version\";s:7:\"0.30.21\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\node_modules\\magic-string\";}s:6:\"nanoid\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:6:\"nanoid\";s:10:\"\0*\0version\";s:6:\"3.3.19\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:26:\"D:\\gpi\\node_modules\\nanoid\";}s:10:\"picocolors\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"picocolors\";s:10:\"\0*\0version\";s:5:\"1.1.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\node_modules\\picocolors\";}s:9:\"picomatch\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"picomatch\";s:10:\"\0*\0version\";s:5:\"4.0.7\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\node_modules\\picomatch\";}s:7:\"postcss\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:7:\"postcss\";s:10:\"\0*\0version\";s:6:\"8.5.28\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:27:\"D:\\gpi\\node_modules\\postcss\";}s:8:\"rolldown\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:8:\"rolldown\";s:10:\"\0*\0version\";s:5:\"1.2.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:28:\"D:\\gpi\\node_modules\\rolldown\";}s:4:\"rxjs\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:4:\"rxjs\";s:10:\"\0*\0version\";s:5:\"7.8.2\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:24:\"D:\\gpi\\node_modules\\rxjs\";}s:11:\"shell-quote\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"shell-quote\";s:10:\"\0*\0version\";s:5:\"1.9.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\node_modules\\shell-quote\";}s:13:\"source-map-js\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"source-map-js\";s:10:\"\0*\0version\";s:5:\"1.2.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:33:\"D:\\gpi\\node_modules\\source-map-js\";}s:14:\"supports-color\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"supports-color\";s:10:\"\0*\0version\";s:6:\"10.2.2\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:34:\"D:\\gpi\\node_modules\\supports-color\";}s:11:\"tailwindcss\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"tailwindcss\";s:10:\"\0*\0version\";s:5:\"4.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^4.0.0\";s:7:\"\0*\0path\";s:31:\"D:\\gpi\\node_modules\\tailwindcss\";}s:7:\"tapable\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:7:\"tapable\";s:10:\"\0*\0version\";s:5:\"2.3.3\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:27:\"D:\\gpi\\node_modules\\tapable\";}s:10:\"tinyglobby\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"tinyglobby\";s:10:\"\0*\0version\";s:6:\"0.2.17\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:30:\"D:\\gpi\\node_modules\\tinyglobby\";}s:9:\"tree-kill\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"tree-kill\";s:10:\"\0*\0version\";s:5:\"1.2.2\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:29:\"D:\\gpi\\node_modules\\tree-kill\";}s:5:\"tslib\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:5:\"tslib\";s:10:\"\0*\0version\";s:5:\"2.8.1\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:25:\"D:\\gpi\\node_modules\\tslib\";}s:4:\"vite\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:4:\"vite\";s:10:\"\0*\0version\";s:5:\"8.3.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^8.0.0\";s:7:\"\0*\0path\";s:24:\"D:\\gpi\\node_modules\\vite\";}s:23:\"vite-plugin-full-reload\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"vite-plugin-full-reload\";s:10:\"\0*\0version\";s:5:\"1.2.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:43:\"D:\\gpi\\node_modules\\vite-plugin-full-reload\";}s:4:\"y18n\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:4:\"y18n\";s:10:\"\0*\0version\";s:5:\"5.0.8\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:24:\"D:\\gpi\\node_modules\\y18n\";}s:5:\"yargs\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:5:\"yargs\";s:10:\"\0*\0version\";s:6:\"18.0.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:25:\"D:\\gpi\\node_modules\\yargs\";}s:12:\"yargs-parser\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"yargs-parser\";s:10:\"\0*\0version\";s:6:\"22.0.0\";s:9:\"\0*\0source\";r:1111;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:32:\"D:\\gpi\\node_modules\\yargs-parser\";}}s:11:\"\0*\0packages\";O:32:\"Laravel\\Roster\\PackageCollection\":2:{s:8:\"\0*\0items\";a:155:{i:0;r:1108;i:1;r:1116;i:2;r:1124;i:3;r:1132;i:4;r:1140;i:5;r:1148;i:6;r:1156;i:7;r:1164;i:8;r:1172;i:9;r:1180;i:10;r:1188;i:11;r:1196;i:12;r:1204;i:13;r:1212;i:14;r:1220;i:15;r:1228;i:16;r:1236;i:17;r:1244;i:18;r:1252;i:19;r:1260;i:20;r:1268;i:21;r:1276;i:22;r:1284;i:23;r:1292;i:24;r:1300;i:25;r:1308;i:26;r:1316;i:27;r:1324;i:28;r:1332;i:29;r:1340;i:30;r:1348;i:31;r:1356;i:32;r:1364;i:33;r:1372;i:34;r:1380;i:35;r:1388;i:36;r:1396;i:37;r:1404;i:38;r:1412;i:39;r:1420;i:40;r:1428;i:41;r:1436;i:42;r:1444;i:43;r:1452;i:44;r:1460;i:45;r:1468;i:46;r:1476;i:47;r:1484;i:48;r:1492;i:49;r:1500;i:50;r:1508;i:51;r:1516;i:52;r:1524;i:53;r:1532;i:54;r:1540;i:55;r:1548;i:56;r:1556;i:57;r:1564;i:58;r:1572;i:59;r:1580;i:60;r:1588;i:61;r:1596;i:62;r:1604;i:63;r:1612;i:64;r:1620;i:65;r:1628;i:66;r:1636;i:67;r:1644;i:68;r:1652;i:69;r:1660;i:70;r:1668;i:71;r:1676;i:72;r:1684;i:73;r:1692;i:74;r:1700;i:75;r:1708;i:76;r:1716;i:77;r:1724;i:78;r:1732;i:79;r:1740;i:80;r:1748;i:81;r:1756;i:82;r:1764;i:83;r:1772;i:84;r:1780;i:85;r:1788;i:86;r:1796;i:87;r:1804;i:88;r:1812;i:89;r:1820;i:90;r:1828;i:91;r:1836;i:92;r:1844;i:93;r:1852;i:94;r:1860;i:95;r:1868;i:96;r:1876;i:97;r:1884;i:98;r:1892;i:99;r:1900;i:100;r:1908;i:101;r:1916;i:102;r:1924;i:103;r:1932;i:104;r:1940;i:105;r:1948;i:106;r:1956;i:107;r:1964;i:108;r:1972;i:109;r:1980;i:110;r:1988;i:111;r:1996;i:112;r:2004;i:113;r:2012;i:114;r:2020;i:115;r:2028;i:116;r:2036;i:117;r:2044;i:118;r:2052;i:119;r:2060;i:120;r:2068;i:121;r:2076;i:122;r:2084;i:123;r:2092;i:124;r:2100;i:125;r:2108;i:126;r:2116;i:127;r:2124;i:128;r:2132;i:129;r:2140;i:130;r:2148;i:131;r:2156;i:132;r:2164;i:133;r:2172;i:134;r:2180;i:135;r:2188;i:136;r:2196;i:137;r:2204;i:138;r:2212;i:139;r:2220;i:140;r:2228;i:141;r:2236;i:142;r:2244;i:143;r:2252;i:144;r:2260;i:145;r:2268;i:146;r:2276;i:147;r:2284;i:148;r:2292;i:149;r:2300;i:150;r:2308;i:151;r:2316;i:152;r:2324;i:153;r:2332;i:154;r:2340;}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:17:\"\0*\0packageManager\";E:41:\"Laravel\\Roster\\Enums\\JsPackageManager:Npm\";}s:6:\"stacks\";O:30:\"Laravel\\Roster\\Support\\EnumSet\":1:{s:8:\"\0*\0cases\";a:1:{i:0;E:30:\"Laravel\\Roster\\Enums\\Stack:Api\";}}s:21:\"browserTestFrameworks\";O:30:\"Laravel\\Roster\\Support\\EnumSet\":1:{s:8:\"\0*\0cases\";a:0:{}}s:9:\"frontends\";O:30:\"Laravel\\Roster\\Support\\EnumSet\":1:{s:8:\"\0*\0cases\";a:1:{i:0;E:35:\"Laravel\\Roster\\Enums\\Frontend:React\";}}s:6:\"agents\";O:30:\"Laravel\\Roster\\Support\\EnumSet\":1:{s:8:\"\0*\0cases\";a:2:{i:0;E:37:\"Laravel\\Roster\\Enums\\Agent:ClaudeCode\";i:1;E:32:\"Laravel\\Roster\\Enums\\Agent:Codex\";}}s:7:\"editors\";O:30:\"Laravel\\Roster\\Support\\EnumSet\":1:{s:8:\"\0*\0cases\";a:0:{}}}', 1795600927);

-- --------------------------------------------------------

--
-- Structure de la table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `categories`
--

DROP TABLE IF EXISTS `categories`;
CREATE TABLE IF NOT EXISTS `categories` (
  `id_categorie` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `code_categorie` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom_categorie` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `statut` enum('actif','inactif') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'actif',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_categorie`),
  UNIQUE KEY `categories_code_categorie_unique` (`code_categorie`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `categories`
--

INSERT INTO `categories` (`id_categorie`, `code_categorie`, `nom_categorie`, `description`, `statut`, `created_at`, `updated_at`) VALUES
(1, 'ORDI', 'Ordinateur', 'Ordinateurs de bureau et portables', 'actif', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(2, 'IMPR', 'Imprimante', 'Imprimantes et multifonctions', 'actif', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(3, 'RESE', 'Équipement réseau', 'Switchs, routeurs, points d\'accès', 'actif', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(4, 'SERV', 'Serveur', 'Serveurs physiques', 'actif', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(5, 'SCAN', 'Scanner', 'Scanners et périphériques d\'acquisition', 'actif', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(6, 'TEL', 'Téléphonie', 'Téléphones fixes et IP', 'actif', '2026-09-19 10:36:11', '2026-09-19 10:36:11');

-- --------------------------------------------------------

--
-- Structure de la table `detail_achats`
--

DROP TABLE IF EXISTS `detail_achats`;
CREATE TABLE IF NOT EXISTS `detail_achats` (
  `id_detail_achat` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `quantite` int NOT NULL DEFAULT '1',
  `prix_unitaire` decimal(14,2) DEFAULT NULL,
  `montant` decimal(14,2) DEFAULT NULL,
  `date_livraison` date NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `id_achat` bigint UNSIGNED NOT NULL,
  `id_equipement` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_detail_achat`),
  KEY `detail_achats_id_achat_foreign` (`id_achat`),
  KEY `detail_achats_id_equipement_foreign` (`id_equipement`)
) ENGINE=InnoDB AUTO_INCREMENT=173 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `detail_achats`
--

INSERT INTO `detail_achats` (`id_detail_achat`, `quantite`, `prix_unitaire`, `montant`, `date_livraison`, `description`, `id_achat`, `id_equipement`, `created_at`, `updated_at`) VALUES
(149, 3, 4850000.00, 14550000.00, '2025-05-24', 'HP EliteBook 450 G9', 2, NULL, '2026-11-09 03:50:50', '2026-11-09 03:50:52'),
(150, 2, 4200000.00, 8400000.00, '2025-03-07', 'Lenovo ThinkPad E14', 1, NULL, '2026-11-09 03:50:50', '2026-11-09 03:50:51'),
(151, 1, 18500000.00, 18500000.00, '2026-09-19', 'HP ProLiant DL380 Gen10', 4, NULL, '2026-11-09 03:50:50', '2026-11-09 03:50:50'),
(152, 2, 480000.00, 960000.00, '2026-02-10', 'TP-Link EAP225', 3, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:51'),
(153, 1, 3150000.00, 3150000.00, '2025-03-07', 'HP ProDesk 400 G7', 1, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:51'),
(154, 2, 3150000.00, 6300000.00, '2025-05-24', 'HP ProDesk 400 G7', 2, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:52'),
(155, 1, 1850000.00, 1850000.00, '2026-09-19', 'HP LaserJet Pro M404dn', 4, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:51'),
(156, 2, 1850000.00, 3700000.00, '2025-05-24', 'HP LaserJet Pro M404dn', 2, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:52'),
(157, 3, 4850000.00, 14550000.00, '2026-02-10', 'HP EliteBook 450 G9', 3, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:52'),
(158, 1, 480000.00, 480000.00, '2025-03-07', 'TP-Link EAP225', 1, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:51'),
(159, 1, 3950000.00, 3950000.00, '2026-09-19', 'Dell Latitude 3520', 4, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:51'),
(160, 1, 2450000.00, 2450000.00, '2025-03-07', 'Lenovo ThinkCentre M720q', 1, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:51'),
(161, 1, 4200000.00, 4200000.00, '2025-05-24', 'Lenovo ThinkPad E14', 2, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:51'),
(162, 1, 3600000.00, 3600000.00, '2026-02-10', 'Dell OptiPlex 7010', 3, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:51'),
(163, 2, 6900000.00, 13800000.00, '2025-03-07', 'Canon imageRUNNER 2625', 1, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:51'),
(164, 1, 1650000.00, 1650000.00, '2026-09-19', 'Canon DR-C2580U', 4, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:51'),
(165, 1, 1650000.00, 1650000.00, '2025-03-07', 'Canon DR-C2580U', 1, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:51'),
(166, 2, 18500000.00, 37000000.00, '2025-05-24', 'HP ProLiant DL380 Gen10', 2, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:52'),
(167, 1, 3600000.00, 3600000.00, '2026-09-19', 'Dell OptiPlex 7010', 4, NULL, '2026-11-09 03:50:51', '2026-11-09 03:50:51'),
(168, 1, 3600000.00, 3600000.00, '2025-03-07', 'Dell OptiPlex 7010', 1, NULL, '2026-11-09 03:50:52', '2026-11-09 03:50:52'),
(169, 1, 480000.00, 480000.00, '2025-05-24', 'TP-Link EAP225', 2, NULL, '2026-11-09 03:50:52', '2026-11-09 03:50:52'),
(170, 1, 4850000.00, 4850000.00, '2025-03-07', 'HP EliteBook 450 G9', 1, NULL, '2026-11-09 03:50:52', '2026-11-09 03:50:52'),
(171, 1, 3950000.00, 3950000.00, '2025-05-24', 'Dell Latitude 3520', 2, NULL, '2026-11-09 03:50:52', '2026-11-09 03:50:52'),
(172, 1, 2800000.00, 2800000.00, '2026-02-10', 'Cisco Catalyst 2960-X', 3, NULL, '2026-11-09 03:50:52', '2026-11-09 03:50:52');

-- --------------------------------------------------------

--
-- Structure de la table `directions`
--

DROP TABLE IF EXISTS `directions`;
CREATE TABLE IF NOT EXISTS `directions` (
  `id_direction` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `code_direction` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom_direction` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `telephone` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `statut` enum('actif','inactif') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'actif',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_direction`),
  UNIQUE KEY `directions_code_direction_unique` (`code_direction`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `directions`
--

INSERT INTO `directions` (`id_direction`, `code_direction`, `nom_direction`, `description`, `telephone`, `email`, `statut`, `created_at`, `updated_at`) VALUES
(1, 'CAB', 'Direction Générale', 'Pilotage et coordination de la DGSR', '+261 20 22 362 22', 'cab@dgsr.mg', 'actif', '2026-09-19 10:36:08', '2026-11-02 05:24:29'),
(2, 'DT', 'Direction Technique', 'Systèmes d\'information, réception technique et immatriculation', '+261 20 22 324 97', 'dt@dgsr.mg', 'actif', '2026-09-19 10:36:08', '2026-09-19 10:36:08'),
(3, 'DOR', 'Direction des Opérations Routières', 'Centres de réception technique et CENSERO', '+261 20 22 377 90', 'dor@dgsr.mg', 'actif', '2026-09-19 10:36:08', '2026-09-19 10:36:08'),
(4, 'DAF', 'Direction Administrative et Financière', 'Ressources humaines, finances et logistique', '+261 34 12 345 67', 'daf@dgsr.mg', 'actif', '2026-09-19 10:36:08', '2026-09-21 04:44:53'),
(5, 'AC', 'Agence Comptable', NULL, '+261 38 14 528 36', 'ac@dgsr.mg', 'actif', '2026-11-02 05:06:18', '2026-11-02 05:08:06');

-- --------------------------------------------------------

--
-- Structure de la table `documents`
--

DROP TABLE IF EXISTS `documents`;
CREATE TABLE IF NOT EXISTS `documents` (
  `id_document` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `nom_document` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type_document` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `chemin_fichier` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `taille_fichier` bigint UNSIGNED DEFAULT NULL,
  `mime_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `id_equipement` bigint UNSIGNED DEFAULT NULL,
  `id_utilisateur` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_document`),
  KEY `documents_id_equipement_foreign` (`id_equipement`),
  KEY `documents_id_utilisateur_foreign` (`id_utilisateur`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `equipements`
--

DROP TABLE IF EXISTS `equipements`;
CREATE TABLE IF NOT EXISTS `equipements` (
  `id_equipement` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `code_inventaire` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_serie` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `designation` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `processeur` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ram` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disque` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `date_acquisition` date DEFAULT NULL,
  `date_mise_service` date DEFAULT NULL,
  `prix_acquisition` decimal(14,2) DEFAULT NULL,
  `garantie_debut` date DEFAULT NULL,
  `garantie_fin` date DEFAULT NULL,
  `statut` enum('en_service','en_stock','en_maintenance','reforme','perdu','reserve') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en_stock',
  `id_modele` bigint UNSIGNED DEFAULT NULL,
  `id_categorie` bigint UNSIGNED DEFAULT NULL,
  `id_marque` bigint UNSIGNED DEFAULT NULL,
  `id_direction` bigint UNSIGNED DEFAULT NULL,
  `id_service` bigint UNSIGNED DEFAULT NULL,
  `id_fournisseur` bigint UNSIGNED DEFAULT NULL,
  `id_detail_achat` bigint UNSIGNED DEFAULT NULL,
  `id_localisation` bigint UNSIGNED DEFAULT NULL,
  `id_etat` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `deleted_by` bigint UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id_equipement`),
  UNIQUE KEY `equipements_code_inventaire_unique` (`code_inventaire`),
  UNIQUE KEY `equipements_numero_serie_unique` (`numero_serie`),
  KEY `equipements_id_modele_foreign` (`id_modele`),
  KEY `equipements_id_categorie_foreign` (`id_categorie`),
  KEY `equipements_id_marque_foreign` (`id_marque`),
  KEY `equipements_id_direction_foreign` (`id_direction`),
  KEY `equipements_id_service_foreign` (`id_service`),
  KEY `equipements_id_localisation_foreign` (`id_localisation`),
  KEY `equipements_id_etat_foreign` (`id_etat`),
  KEY `equipements_statut_index` (`statut`),
  KEY `equipements_id_fournisseur_foreign` (`id_fournisseur`),
  KEY `equipements_id_detail_achat_index` (`id_detail_achat`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `equipements`
--

INSERT INTO `equipements` (`id_equipement`, `code_inventaire`, `numero_serie`, `designation`, `processeur`, `ram`, `disque`, `description`, `date_acquisition`, `date_mise_service`, `prix_acquisition`, `garantie_debut`, `garantie_fin`, `statut`, `id_modele`, `id_categorie`, `id_marque`, `id_direction`, `id_service`, `id_fournisseur`, `id_detail_achat`, `id_localisation`, `id_etat`, `created_at`, `updated_at`, `deleted_at`, `deleted_by`) VALUES
(1, 'GPI-00001', 'SN000719061B', 'HP EliteBook 450 G9', 'Intel Core i5-1235U (10 cœurs, 3,3 GHz Turbo)', '16 Go DDR4 3200 MHz', 'SSD NVMe 512 Go', 'HP EliteBook 450 G9 — Intel Core i5-1235U, 16 Go DDR4, SSD 512 Go, Windows 11 Pro', '2025-05-24', '2025-05-31', 4850000.00, '2025-05-24', '2028-05-24', 'en_service', 1, 1, 1, 4, 9, 2, 149, 4, 2, '2025-05-24 05:00:00', '2026-11-09 03:50:50', NULL, NULL),
(2, 'GPI-00002', 'SN000200578C', 'Lenovo ThinkPad E14', 'AMD Ryzen 5 5625U (6 cœurs, 4,3 GHz Turbo)', '16 Go DDR4 3200 MHz', 'SSD NVMe 512 Go', 'Lenovo ThinkPad E14 — AMD Ryzen 5 5625U, 16 Go DDR4, SSD 512 Go, Windows 11 Pro', '2025-03-07', NULL, 4200000.00, '2025-03-07', '2027-03-07', 'en_stock', 5, 1, 3, NULL, NULL, 1, 150, NULL, 2, '2025-03-07 05:00:00', '2026-11-09 03:50:50', NULL, NULL),
(3, 'GPI-00003', 'SN000528770D', 'HP ProLiant DL380 Gen10', '2x Intel Xeon Gold 6230 (20 cœurs, 2,1 GHz)', '64 Go DDR4 ECC 2933 MHz', '4x SSD SAS 960 Go (RAID 10)', 'HP ProLiant DL380 Gen10 — 2x Intel Xeon Gold 6230, 64 Go DDR4 ECC, 4x SSD 960 Go RAID10', '2026-09-19', NULL, 18500000.00, '2026-09-19', '2029-09-19', 'en_stock', 12, 4, 1, NULL, NULL, 4, 151, NULL, 1, '2026-09-19 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(4, 'GPI-00004', 'SN000514038E', 'HP EliteBook 450 G9', 'Intel Core i5-1235U (10 cœurs, 3,3 GHz Turbo)', '16 Go DDR4 3200 MHz', 'SSD NVMe 512 Go', 'HP EliteBook 450 G9 — Intel Core i5-1235U, 16 Go DDR4, SSD 512 Go, Windows 11 Pro', '2025-05-24', '2025-05-31', 4850000.00, '2025-05-24', '2028-05-24', 'en_maintenance', 1, 1, 1, 2, 1, 2, 149, 5, 4, '2025-05-24 05:00:00', '2026-11-25 04:03:01', NULL, NULL),
(5, 'GPI-00005', 'SN000319651F', 'TP-Link EAP225', 'Processeur Qualcomm 750 MHz', '128 Mo', 'Mémoire flash 16 Mo', 'TP-Link EAP225 — Point d\'accès Wi-Fi AC1350 plafonnier, PoE', '2026-02-10', '2026-02-17', 480000.00, '2026-02-10', '2028-02-10', 'en_service', 11, 3, 6, 2, 4, 3, 152, 6, 2, '2026-02-10 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(6, 'GPI-00006', 'SN000193581G', 'HP ProDesk 400 G7', 'Intel Core i5-10500 (6 cœurs, 3,1 GHz)', '8 Go DDR4 2666 MHz', 'SSD SATA 256 Go', 'HP ProDesk 400 G7 — Intel Core i5-10500, 8 Go DDR4, SSD 256 Go, Windows 11 Pro', '2025-03-07', '2025-03-14', 3150000.00, '2025-03-07', '2027-03-07', 'reforme', 2, 1, 1, 3, 5, 1, 153, 7, 5, '2025-03-07 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(7, 'GPI-00007', 'SN000324621H', 'HP ProDesk 400 G7', 'Intel Core i5-10500 (6 cœurs, 3,1 GHz)', '8 Go DDR4 2666 MHz', 'SSD SATA 256 Go', 'HP ProDesk 400 G7 — Intel Core i5-10500, 8 Go DDR4, SSD 256 Go, Windows 11 Pro', '2025-05-24', '2025-05-31', 3150000.00, '2025-05-24', '2027-05-24', 'en_service', 2, 1, 1, 3, 5, 2, 154, 7, 2, '2025-05-24 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(8, 'GPI-00008', 'SN000306219I', 'TP-Link EAP225', 'Processeur Qualcomm 750 MHz', '128 Mo', 'Mémoire flash 16 Mo', 'TP-Link EAP225 — Point d\'accès Wi-Fi AC1350 plafonnier, PoE', '2026-02-10', '2026-02-17', 480000.00, '2026-02-10', '2028-02-10', 'reserve', 11, 3, 6, 3, 5, 3, 152, 9, 2, '2026-02-10 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(9, 'GPI-00009', 'SN000174819J', 'HP LaserJet Pro M404dn', 'Processeur 800 MHz', '256 Mo', 'Mémoire interne 256 Mo', 'HP LaserJet Pro M404dn — Imprimante laser monochrome recto-verso, 38 ppm, réseau Ethernet', '2026-09-19', NULL, 1850000.00, '2026-09-19', '2027-09-19', 'en_stock', 7, 2, 1, NULL, NULL, 4, 155, NULL, 1, '2026-09-19 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(10, 'GPI-00010', 'SN000690989K', 'HP LaserJet Pro M404dn', 'Processeur 800 MHz', '256 Mo', 'Mémoire interne 256 Mo', 'HP LaserJet Pro M404dn — Imprimante laser monochrome recto-verso, 38 ppm, réseau Ethernet', '2025-05-24', '2025-05-31', 1850000.00, '2025-05-24', '2026-05-24', 'en_service', 7, 2, 1, 3, 5, 2, 156, 8, 2, '2025-05-24 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(11, 'GPI-00011', 'SN000885880L', 'HP EliteBook 450 G9', 'Intel Core i5-1235U (10 cœurs, 3,3 GHz Turbo)', '16 Go DDR4 3200 MHz', 'SSD NVMe 512 Go', 'HP EliteBook 450 G9 — Intel Core i5-1235U, 16 Go DDR4, SSD 512 Go, Windows 11 Pro', '2026-02-10', '2026-02-17', 4850000.00, '2026-02-10', '2029-02-10', 'en_service', 1, 1, 1, 3, 5, 3, 157, 9, 2, '2026-02-10 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(12, 'GPI-00012', 'SN000139560M', 'TP-Link EAP225', 'Processeur Qualcomm 750 MHz', '128 Mo', 'Mémoire flash 16 Mo', 'TP-Link EAP225 — Point d\'accès Wi-Fi AC1350 plafonnier, PoE', '2025-03-07', '2025-03-14', 480000.00, '2025-03-07', '2027-03-07', 'en_service', 11, 3, 6, 4, 8, 1, 158, 3, 2, '2025-03-07 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(13, 'GPI-00013', 'SN000599991N', 'Dell Latitude 3520', 'Intel Core i5-1135G7 (4 cœurs, 4,2 GHz Turbo)', '8 Go DDR4 3200 MHz', 'SSD NVMe 512 Go', 'Dell Latitude 3520 — Intel Core i5-1135G7, 8 Go DDR4, SSD 512 Go, Windows 11 Pro', '2026-09-19', NULL, 3950000.00, '2026-09-19', '2028-09-19', 'en_service', 3, 1, 2, NULL, NULL, 4, 159, NULL, 1, '2026-09-19 05:00:00', '2026-11-25 06:32:15', NULL, NULL),
(14, 'GPI-00014', 'SN000859824O', 'HP EliteBook 450 G9', 'Intel Core i5-1235U (10 cœurs, 3,3 GHz Turbo)', '16 Go DDR4 3200 MHz', 'SSD NVMe 512 Go', 'HP EliteBook 450 G9 — Intel Core i5-1235U, 16 Go DDR4, SSD 512 Go, Windows 11 Pro', '2026-02-10', '2026-02-17', 4850000.00, '2026-02-10', '2029-02-10', 'en_maintenance', 1, 1, 1, 2, 1, 3, 157, 5, 4, '2026-02-10 05:00:00', '2026-11-25 04:03:01', NULL, NULL),
(15, 'GPI-00015', 'SN000132415P', 'Lenovo ThinkCentre M720q', 'Intel Core i5-8400T (6 cœurs, 3,3 GHz Turbo)', '8 Go DDR4 2666 MHz', 'SSD SATA 256 Go', 'Lenovo ThinkCentre M720q — Intel Core i5-8400T, 8 Go DDR4, SSD 256 Go, Windows 10 Pro', '2025-03-07', '2025-03-14', 2450000.00, '2025-03-07', '2026-03-07', 'en_service', 6, 1, 3, 2, 4, 1, 160, 6, 2, '2025-03-07 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(16, 'GPI-00016', 'SN000860967Q', 'Lenovo ThinkPad E14', 'AMD Ryzen 5 5625U (6 cœurs, 4,3 GHz Turbo)', '16 Go DDR4 3200 MHz', 'SSD NVMe 512 Go', 'Lenovo ThinkPad E14 — AMD Ryzen 5 5625U, 16 Go DDR4, SSD 512 Go, Windows 11 Pro', '2025-05-24', '2025-05-31', 4200000.00, '2025-05-24', '2027-05-24', 'reforme', 5, 1, 3, 3, 5, 2, 161, 7, 5, '2025-05-24 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(17, 'GPI-00017', 'SN000783616R', 'Dell OptiPlex 7010', 'Intel Core i5-13500 (14 cœurs, 4,8 GHz Turbo)', '16 Go DDR5 4800 MHz', 'SSD NVMe 512 Go', 'Dell OptiPlex 7010 — Intel Core i5-13500, 16 Go DDR5, SSD 512 Go, Windows 11 Pro', '2026-02-10', '2026-02-17', 3600000.00, '2026-02-10', '2028-02-10', 'en_service', 4, 1, 2, 3, 5, 3, 162, 8, 2, '2026-02-10 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(18, 'GPI-00018', 'SN000407884S', 'Canon imageRUNNER 2625', 'Processeur dual-core 1,6 GHz', '2 Go', 'Disque dur 320 Go', 'Canon imageRUNNER 2625 — Multifonction A3 copie/impression/scan, 25 ppm, recto-verso', '2025-03-07', '2025-03-14', 6900000.00, '2025-03-07', '2026-03-07', 'reserve', 8, 2, 4, 3, 5, 1, 163, 9, 2, '2025-03-07 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(19, 'GPI-00019', 'SN000494845T', 'Canon DR-C2580U', 'Processeur image 600 MHz', '512 Mo', 'Mémoire flash 128 Mo', 'Canon DR-C2580U — Scanner documentaire A4 recto-verso USB 3.0, 80 ppm', '2026-09-19', NULL, 1650000.00, '2026-09-19', '2027-09-19', 'en_stock', 13, 5, 4, NULL, NULL, 4, 164, NULL, 1, '2026-09-19 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(20, 'GPI-00020', 'SN000119302U', 'Canon DR-C2580U', 'Processeur image 600 MHz', '512 Mo', 'Mémoire flash 128 Mo', 'Canon DR-C2580U — Scanner documentaire A4 recto-verso USB 3.0, 80 ppm', '2025-03-07', '2025-03-14', 1650000.00, '2025-03-07', '2026-03-07', 'en_service', 13, 5, 4, 1, 2, 1, 165, 1, 2, '2025-03-07 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(21, 'GPI-00021', 'SN000899524V', 'Lenovo ThinkPad E14', 'AMD Ryzen 5 5625U (6 cœurs, 4,3 GHz Turbo)', '16 Go DDR4 3200 MHz', 'SSD NVMe 512 Go', 'Lenovo ThinkPad E14 — AMD Ryzen 5 5625U, 16 Go DDR4, SSD 512 Go, Windows 11 Pro', '2025-03-07', '2025-03-14', 4200000.00, '2025-03-07', '2027-03-07', 'en_service', 5, 1, 3, 2, 1, 1, 150, 2, 2, '2025-03-07 05:00:00', '2026-11-25 04:03:01', NULL, NULL),
(22, 'GPI-00022', 'SN000572606W', 'HP ProLiant DL380 Gen10', '2x Intel Xeon Gold 6230 (20 cœurs, 2,1 GHz)', '64 Go DDR4 ECC 2933 MHz', '4x SSD SAS 960 Go (RAID 10)', 'HP ProLiant DL380 Gen10 — 2x Intel Xeon Gold 6230, 64 Go DDR4 ECC, 4x SSD 960 Go RAID10', '2025-05-24', '2025-05-31', 18500000.00, '2025-05-24', '2028-05-24', 'en_service', 12, 4, 1, 4, 8, 2, 166, 3, 2, '2025-05-24 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(23, 'GPI-00023', 'SN000650214X', 'Dell OptiPlex 7010', 'Intel Core i5-13500 (14 cœurs, 4,8 GHz Turbo)', '16 Go DDR5 4800 MHz', 'SSD NVMe 512 Go', 'Dell OptiPlex 7010 — Intel Core i5-13500, 16 Go DDR5, SSD 512 Go, Windows 11 Pro', '2026-09-19', NULL, 3600000.00, '2026-09-19', '2028-09-19', 'en_stock', 4, 1, 2, NULL, NULL, 4, 167, NULL, 1, '2026-09-19 05:00:00', '2026-11-09 03:50:51', NULL, NULL),
(24, 'GPI-00024', 'SN000183237Y', 'Canon imageRUNNER 2625', 'Processeur dual-core 1,6 GHz', '2 Go', 'Disque dur 320 Go', 'Canon imageRUNNER 2625 — Multifonction A3 copie/impression/scan, 25 ppm, recto-verso', '2025-03-07', '2025-03-14', 6900000.00, '2025-03-07', '2026-03-07', 'en_maintenance', 8, 2, 4, 2, 1, 1, 163, 5, 4, '2025-03-07 05:00:00', '2026-11-25 04:03:01', NULL, NULL),
(25, 'GPI-00025', 'SN000464849Z', 'HP ProDesk 400 G7', 'Intel Core i5-10500 (6 cœurs, 3,1 GHz)', '8 Go DDR4 2666 MHz', 'SSD SATA 256 Go', 'HP ProDesk 400 G7 — Intel Core i5-10500, 8 Go DDR4, SSD 256 Go, Windows 11 Pro', '2025-05-24', '2025-05-31', 3150000.00, '2025-05-24', '2027-05-24', 'en_service', 2, 1, 1, 2, 4, 2, 154, 6, 2, '2025-05-24 05:00:00', '2026-11-09 03:50:52', NULL, NULL),
(26, 'GPI-00026', 'SN000726628A', 'HP EliteBook 450 G9', 'Intel Core i5-1235U (10 cœurs, 3,3 GHz Turbo)', '16 Go DDR4 3200 MHz', 'SSD NVMe 512 Go', 'HP EliteBook 450 G9 — Intel Core i5-1235U, 16 Go DDR4, SSD 512 Go, Windows 11 Pro', '2026-02-10', '2026-02-17', 4850000.00, '2026-02-10', '2029-02-10', 'reforme', 1, 1, 1, 3, 5, 3, 157, 7, 5, '2026-02-10 05:00:00', '2026-11-09 03:50:52', NULL, NULL),
(27, 'GPI-00027', 'SN000439004B', 'Dell OptiPlex 7010', 'Intel Core i5-13500 (14 cœurs, 4,8 GHz Turbo)', '16 Go DDR5 4800 MHz', 'SSD NVMe 512 Go', 'Dell OptiPlex 7010 — Intel Core i5-13500, 16 Go DDR5, SSD 512 Go, Windows 11 Pro', '2025-03-07', '2025-03-14', 3600000.00, '2025-03-07', '2027-03-07', 'en_service', 4, 1, 2, 3, 5, 1, 168, 8, 2, '2025-03-07 05:00:00', '2026-11-09 03:50:52', NULL, NULL),
(28, 'GPI-00028', 'SN000392889C', 'TP-Link EAP225', 'Processeur Qualcomm 750 MHz', '128 Mo', 'Mémoire flash 16 Mo', 'TP-Link EAP225 — Point d\'accès Wi-Fi AC1350 plafonnier, PoE', '2025-05-24', '2025-05-31', 480000.00, '2025-05-24', '2027-05-24', 'reserve', 11, 3, 6, 3, 5, 2, 169, 9, 2, '2025-05-24 05:00:00', '2026-11-09 03:50:52', NULL, NULL),
(29, 'GPI-00029', 'SN000975898D', 'HP ProLiant DL380 Gen10', '2x Intel Xeon Gold 6230 (20 cœurs, 2,1 GHz)', '64 Go DDR4 ECC 2933 MHz', '4x SSD SAS 960 Go (RAID 10)', 'HP ProLiant DL380 Gen10 — 2x Intel Xeon Gold 6230, 64 Go DDR4 ECC, 4x SSD 960 Go RAID10', '2025-05-24', NULL, 18500000.00, '2025-05-24', '2028-05-24', 'en_stock', 12, 4, 1, NULL, NULL, 2, 166, NULL, 2, '2025-05-24 05:00:00', '2026-11-09 03:50:52', NULL, NULL),
(30, 'GPI-00030', 'SN000893017E', 'HP EliteBook 450 G9', 'Intel Core i5-1235U (10 cœurs, 3,3 GHz Turbo)', '16 Go DDR4 3200 MHz', 'SSD NVMe 512 Go', 'HP EliteBook 450 G9 — Intel Core i5-1235U, 16 Go DDR4, SSD 512 Go, Windows 11 Pro', '2025-03-07', '2025-03-14', 4850000.00, '2025-03-07', '2028-03-07', 'en_service', 1, 1, 1, 1, 2, 1, 170, 1, 2, '2025-03-07 05:00:00', '2026-11-09 03:50:52', NULL, NULL),
(31, 'GPI-00031', 'SN000628890F', 'HP EliteBook 450 G9', 'Intel Core i5-1235U (10 cœurs, 3,3 GHz Turbo)', '16 Go DDR4 3200 MHz', 'SSD NVMe 512 Go', 'HP EliteBook 450 G9 — Intel Core i5-1235U, 16 Go DDR4, SSD 512 Go, Windows 11 Pro', '2025-05-24', '2025-05-31', 4850000.00, '2025-05-24', '2028-05-24', 'en_service', 1, 1, 1, 2, 1, 2, 149, 2, 2, '2025-05-24 05:00:00', '2026-11-25 04:03:01', NULL, NULL),
(32, 'GPI-00032', 'SN000850196G', 'Dell Latitude 3520', 'Intel Core i5-1135G7 (4 cœurs, 4,2 GHz Turbo)', '8 Go DDR4 3200 MHz', 'SSD NVMe 512 Go', 'Dell Latitude 3520 — Intel Core i5-1135G7, 8 Go DDR4, SSD 512 Go, Windows 11 Pro', '2025-05-24', '2025-05-31', 3950000.00, '2025-05-24', '2027-05-24', 'en_service', 3, 1, 2, 4, 8, 2, 171, 3, 2, '2025-05-24 05:00:00', '2026-11-09 03:50:52', NULL, NULL),
(33, 'GPI-00033', 'SN000238504H', 'Cisco Catalyst 2960-X', 'Processeur ARM 800 MHz', '256 Mo DRAM', 'Mémoire flash 128 Mo', 'Cisco Catalyst 2960-X — Switch 24 ports Gigabit + 2 SFP, manageable, IOS LAN Base', '2026-02-10', NULL, 2800000.00, '2026-02-10', '2028-02-10', 'en_stock', 10, 3, 5, NULL, NULL, 3, 172, NULL, 2, '2026-02-10 05:00:00', '2026-11-09 03:50:52', NULL, NULL),
(34, 'GPI-00034', 'SN000500676I', 'HP LaserJet Pro M404dn', 'Processeur 800 MHz', '256 Mo', 'Mémoire interne 256 Mo', 'HP LaserJet Pro M404dn — Imprimante laser monochrome recto-verso, 38 ppm, réseau Ethernet', '2025-05-24', '2025-05-31', 1850000.00, '2025-05-24', '2026-05-24', 'en_maintenance', 7, 2, 1, 2, 1, 2, 156, 5, 4, '2025-05-24 05:00:00', '2026-11-25 04:03:01', NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `etat_equipements`
--

DROP TABLE IF EXISTS `etat_equipements`;
CREATE TABLE IF NOT EXISTS `etat_equipements` (
  `id_etat` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `nom_etat` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_etat`),
  UNIQUE KEY `etat_equipements_nom_etat_unique` (`nom_etat`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `etat_equipements`
--

INSERT INTO `etat_equipements` (`id_etat`, `nom_etat`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Neuf', 'Équipement neuf, jamais utilisé', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(2, 'Bon état', 'Équipement en bon état de fonctionnement', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(3, 'Passable', 'Équipement fonctionnel avec traces d\'usure', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(4, 'Dégradé', 'Équipement nécessitant une intervention', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(5, 'Hors service', 'Équipement inutilisable', '2026-09-19 10:36:11', '2026-09-19 10:36:11');

-- --------------------------------------------------------

--
-- Structure de la table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `fournisseurs`
--

DROP TABLE IF EXISTS `fournisseurs`;
CREATE TABLE IF NOT EXISTS `fournisseurs` (
  `id_fournisseur` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `raison_sociale` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telephone` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `adresse` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rcs` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nif` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stat` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `statut` enum('actif','inactif') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'actif',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_fournisseur`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `fournisseurs`
--

INSERT INTO `fournisseurs` (`id_fournisseur`, `raison_sociale`, `contact`, `telephone`, `email`, `adresse`, `rcs`, `nif`, `stat`, `statut`, `created_at`, `updated_at`) VALUES
(1, 'ANTANANARIVO INFORMATIQUE SARL', 'M. Rakotobe', '+261 20 22 345 67', 'contact@antanainfo.mg', 'Lot II M 45, Ankorondrano, Antananarivo', '2014B01234', NULL, NULL, 'actif', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(2, 'TECHNOLOGIES PLUS', 'Mme Razanamalala', '+261 20 22 654 32', 'ventes@techplus.mg', 'Immeuble Sky, Ankorondrano, Antananarivo', '2018B04567', NULL, NULL, 'actif', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(3, 'MADATECH DISTRIBUTION', 'M. Rajaonarivelo', '+261 32 40 123 45', 'info@madatech.mg', 'Route des Hydrocarbures, Toamasina', '2016B07890', NULL, NULL, 'actif', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(4, 'GLOBAL PRINT MALAGASY', 'Mme Ranaivoson', '+261 20 22 987 65', 'contact@globalprint.mg', 'Analakely, Antananarivo', '2020B03211', NULL, NULL, 'actif', '2026-09-19 10:36:11', '2026-09-19 10:36:11');

-- --------------------------------------------------------

--
-- Structure de la table `installation_logiciels`
--

DROP TABLE IF EXISTS `installation_logiciels`;
CREATE TABLE IF NOT EXISTS `installation_logiciels` (
  `id_installation` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `date_installation` date DEFAULT NULL,
  `version_installee` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `licence` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `statut` enum('installe','desinstalle','erreur') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'installe',
  `id_logiciel` bigint UNSIGNED NOT NULL,
  `id_equipement` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_installation`),
  UNIQUE KEY `installation_logiciels_id_logiciel_id_equipement_unique` (`id_logiciel`,`id_equipement`),
  KEY `installation_logiciels_id_equipement_foreign` (`id_equipement`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `installation_logiciels`
--

INSERT INTO `installation_logiciels` (`id_installation`, `date_installation`, `version_installee`, `licence`, `statut`, `id_logiciel`, `id_equipement`, `created_at`, `updated_at`) VALUES
(1, '2026-05-31', '23H2', 'LIC-W11-001', 'installe', 1, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(2, '2026-04-04', 'LTSC', 'LIC-W11-001', 'installe', 2, 2, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(3, '2026-08-06', 'v12', 'LIC-W11-001', 'installe', 3, 5, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(4, '2026-03-05', '2024', 'LIC-W11-001', 'installe', 4, 7, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(5, '2026-05-12', 'v3.2', 'LIC-W11-001', 'installe', 5, 10, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(6, '2026-07-19', '23H2', 'LIC-W11-001', 'installe', 1, 11, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(7, '2026-05-18', 'LTSC', 'LIC-W11-001', 'installe', 2, 12, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(8, '2026-04-16', 'v12', 'LIC-W11-001', 'installe', 3, 15, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(9, '2026-06-09', '2024', 'LIC-W11-001', 'installe', 4, 17, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(10, '2026-06-02', 'v3.2', 'LIC-W11-001', 'installe', 5, 20, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(11, '2025-06-08', 'LTSC', NULL, 'installe', 2, 1, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(12, '2025-06-13', 'v12', NULL, 'installe', 3, 1, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(13, '2025-06-03', '23H2', NULL, 'installe', 1, 4, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(14, '2025-06-08', 'LTSC', NULL, 'installe', 2, 4, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(15, '2025-06-13', 'v12', NULL, 'installe', 3, 4, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(16, '2025-03-17', '23H2', NULL, 'installe', 1, 6, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(17, '2025-03-22', 'LTSC', NULL, 'installe', 2, 6, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(18, '2025-03-27', 'v12', NULL, 'installe', 3, 6, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(19, '2025-04-01', 'v3.2', NULL, 'installe', 5, 6, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(20, '2025-06-03', '23H2', NULL, 'installe', 1, 7, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(21, '2025-06-08', 'LTSC', NULL, 'installe', 2, 7, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(22, '2025-06-13', 'v12', NULL, 'installe', 3, 7, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(23, '2025-06-18', 'v3.2', NULL, 'installe', 5, 7, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(24, '2026-02-25', 'LTSC', NULL, 'installe', 2, 11, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(25, '2026-03-02', 'v12', NULL, 'installe', 3, 11, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(26, '2026-03-07', 'v3.2', NULL, 'installe', 5, 11, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(27, '2026-02-20', '23H2', NULL, 'installe', 1, 14, '2026-11-06 04:04:52', '2026-11-06 04:04:52'),
(28, '2026-02-25', 'LTSC', NULL, 'installe', 2, 14, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(29, '2026-03-02', 'v12', NULL, 'installe', 3, 14, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(30, '2025-03-17', '23H2', NULL, 'installe', 1, 15, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(31, '2025-03-22', 'LTSC', NULL, 'installe', 2, 15, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(32, '2025-06-03', '23H2', NULL, 'installe', 1, 16, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(33, '2025-06-08', 'LTSC', NULL, 'installe', 2, 16, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(34, '2025-06-13', 'v12', NULL, 'installe', 3, 16, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(35, '2025-06-18', 'v3.2', NULL, 'installe', 5, 16, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(36, '2026-02-20', '23H2', NULL, 'installe', 1, 17, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(37, '2026-02-25', 'LTSC', NULL, 'installe', 2, 17, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(38, '2026-03-02', 'v12', NULL, 'installe', 3, 17, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(39, '2026-03-07', 'v3.2', NULL, 'installe', 5, 17, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(40, '2025-03-17', '23H2', NULL, 'installe', 1, 21, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(41, '2025-03-22', 'LTSC', NULL, 'installe', 2, 21, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(42, '2025-03-27', 'v12', NULL, 'installe', 3, 21, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(43, '2025-06-03', '23H2', NULL, 'installe', 1, 25, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(44, '2025-06-08', 'LTSC', NULL, 'installe', 2, 25, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(45, '2025-06-13', 'v12', NULL, 'installe', 3, 25, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(46, '2026-02-20', '23H2', NULL, 'installe', 1, 26, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(47, '2026-02-25', 'LTSC', NULL, 'installe', 2, 26, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(48, '2026-03-02', 'v12', NULL, 'installe', 3, 26, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(49, '2026-03-07', 'v3.2', NULL, 'installe', 5, 26, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(50, '2025-03-17', '23H2', NULL, 'installe', 1, 27, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(51, '2025-03-22', 'LTSC', NULL, 'installe', 2, 27, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(52, '2025-03-27', 'v12', NULL, 'installe', 3, 27, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(53, '2025-04-01', 'v3.2', NULL, 'installe', 5, 27, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(54, '2025-03-17', '23H2', NULL, 'installe', 1, 30, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(55, '2025-03-22', 'LTSC', NULL, 'installe', 2, 30, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(56, '2025-03-27', 'v12', NULL, 'installe', 3, 30, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(57, '2025-06-03', '23H2', NULL, 'installe', 1, 31, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(58, '2025-06-08', 'LTSC', NULL, 'installe', 2, 31, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(59, '2025-06-13', 'v12', NULL, 'installe', 3, 31, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(60, '2025-06-03', '23H2', NULL, 'installe', 1, 32, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(61, '2025-06-08', 'LTSC', NULL, 'installe', 2, 32, '2026-11-06 04:04:53', '2026-11-06 04:04:53'),
(62, '2025-06-13', 'v12', NULL, 'installe', 3, 32, '2026-11-06 04:04:53', '2026-11-06 04:04:53');

-- --------------------------------------------------------

--
-- Structure de la table `inventaires`
--

DROP TABLE IF EXISTS `inventaires`;
CREATE TABLE IF NOT EXISTS `inventaires` (
  `id_inventaire` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `reference` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_debut` date NOT NULL,
  `date_fin` date DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `statut` enum('planifie','en_cours','cloture','annule') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'planifie',
  `id_utilisateur` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_inventaire`),
  UNIQUE KEY `inventaires_reference_unique` (`reference`),
  KEY `inventaires_id_utilisateur_foreign` (`id_utilisateur`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `inventaires`
--

INSERT INTO `inventaires` (`id_inventaire`, `reference`, `date_debut`, `date_fin`, `description`, `statut`, `id_utilisateur`, `created_at`, `updated_at`) VALUES
(1, 'INV-2026-ANNUEL', '2026-09-04', NULL, 'Inventaire annuel du parc informatique', 'en_cours', 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12');

-- --------------------------------------------------------

--
-- Structure de la table `inventaire_details`
--

DROP TABLE IF EXISTS `inventaire_details`;
CREATE TABLE IF NOT EXISTS `inventaire_details` (
  `id_detail` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `presence` tinyint(1) NOT NULL DEFAULT '1',
  `date_constat` date DEFAULT NULL,
  `observation` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `date_verification` date DEFAULT NULL,
  `statut` enum('a_verifier','verifie','ecart') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'a_verifier',
  `id_inventaire` bigint UNSIGNED NOT NULL,
  `id_equipement` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_detail`),
  UNIQUE KEY `inventaire_details_id_inventaire_id_equipement_unique` (`id_inventaire`,`id_equipement`),
  KEY `inventaire_details_id_equipement_foreign` (`id_equipement`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `inventaire_details`
--

INSERT INTO `inventaire_details` (`id_detail`, `presence`, `date_constat`, `observation`, `date_verification`, `statut`, `id_inventaire`, `id_equipement`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-09-12', 'Équipement présent et fonctionnel', '2026-09-19', 'verifie', 1, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(2, 1, '2026-09-15', 'Équipement présent et fonctionnel', '2026-09-17', 'verifie', 1, 2, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(3, 1, '2026-09-11', 'Équipement présent et fonctionnel', '2026-09-17', 'verifie', 1, 5, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(4, 1, '2026-09-13', 'Équipement présent et fonctionnel', '2026-09-19', 'verifie', 1, 7, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(5, 1, '2026-09-16', 'Équipement présent et fonctionnel', '2026-09-14', 'verifie', 1, 10, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(6, 1, '2026-09-18', 'Équipement présent et fonctionnel', '2026-09-19', 'verifie', 1, 11, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(7, 1, '2026-09-09', 'Équipement présent et fonctionnel', '2026-09-16', 'verifie', 1, 12, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(8, 1, '2026-09-09', 'Équipement présent et fonctionnel', '2026-09-17', 'verifie', 1, 15, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(9, 1, '2026-09-09', 'Équipement présent et fonctionnel', '2026-09-14', 'verifie', 1, 17, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(10, 0, '2026-09-15', 'Équipement introuvable au poste déclaré', '2026-09-14', 'ecart', 1, 20, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(11, 1, '2026-09-18', 'Équipement présent et fonctionnel', '2026-09-14', 'verifie', 1, 21, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(12, 1, '2026-09-12', 'Équipement présent et fonctionnel', '2026-09-14', 'verifie', 1, 22, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(13, 1, '2026-09-16', 'Équipement présent et fonctionnel', '2026-09-17', 'verifie', 1, 25, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(14, 1, '2026-09-16', 'Équipement présent et fonctionnel', '2026-09-15', 'verifie', 1, 27, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(15, 1, '2026-09-12', 'Équipement présent et fonctionnel', '2026-09-14', 'verifie', 1, 30, '2026-09-19 10:36:12', '2026-09-19 10:36:12');

-- --------------------------------------------------------

--
-- Structure de la table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `journal_activites`
--

DROP TABLE IF EXISTS `journal_activites`;
CREATE TABLE IF NOT EXISTS `journal_activites` (
  `id_log` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `action` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `table_concernee` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_element` bigint UNSIGNED DEFAULT NULL,
  `anciennes_valeurs` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `nouvelles_valeurs` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `adresse_ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_action` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_utilisateur` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_log`),
  KEY `journal_activites_id_utilisateur_foreign` (`id_utilisateur`),
  KEY `journal_activites_table_concernee_id_element_index` (`table_concernee`,`id_element`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `journal_activites`
--

INSERT INTO `journal_activites` (`id_log`, `action`, `table_concernee`, `id_element`, `anciennes_valeurs`, `nouvelles_valeurs`, `adresse_ip`, `date_action`, `id_utilisateur`, `created_at`, `updated_at`) VALUES
(1, 'création ticket', 'tickets', 6, NULL, '{\"titre\":\"repar\",\"description\":\"test\",\"priorite\":\"moyenne\",\"id_equipement\":\"17\",\"reference_ticket\":\"TCK-2026-006\",\"date_creation\":\"2026-09-19 00:00:00\",\"updated_at\":\"2026-09-19 15:36:51\",\"created_at\":\"2026-09-19 15:36:51\",\"id_ticket\":6}', '127.0.0.1', '2026-09-19 15:36:51', 1, '2026-09-19 12:36:51', '2026-09-19 12:36:51'),
(2, 'suppression maintenance', 'maintenances', 8, NULL, '{\"id_maintenance\":8,\"date_demande\":\"2026-08-22\",\"date_debut\":\"2026-09-15\",\"date_fin\":null,\"description_probleme\":\"\\u00c9cran HS\",\"diagnostic\":null,\"technicien\":\"Noro RAVELO\",\"statut\":\"en_cours\",\"id_equipement\":6,\"id_type_maintenance\":1,\"id_agent\":8,\"created_at\":\"2026-09-19 13:36:11\",\"updated_at\":\"2026-09-19 13:36:11\"}', '127.0.0.1', '2026-09-21 08:30:53', 1, '2026-09-21 05:30:53', '2026-09-21 05:30:53'),
(3, 'modification maintenance', 'maintenances', 7, NULL, '{\"id_maintenance\":7,\"date_demande\":\"2026-08-31 00:00:00\",\"date_debut\":null,\"date_fin\":null,\"description_probleme\":\"Lenteur excessive\",\"diagnostic\":null,\"technicien\":\"Hery RANDRIA\",\"statut\":\"planifiee\",\"id_equipement\":20,\"id_type_maintenance\":\"3\",\"id_agent\":7,\"created_at\":\"2026-09-19 13:36:11\",\"updated_at\":\"2026-09-21 08:31:06\"}', '127.0.0.1', '2026-09-21 08:31:06', 1, '2026-09-21 05:31:06', '2026-09-21 05:31:06'),
(4, 'création ticket', 'tickets', 7, NULL, '{\"titre\":\"Imprimante ne repond plus\",\"description\":\"Panne service RH\",\"priorite\":\"haute\",\"id_equipement\":10,\"id_agent\":5,\"date_creation\":\"2026-10-19 00:00:00\",\"reference_ticket\":\"TCK-2026-007\",\"updated_at\":\"2026-10-19 09:08:56\",\"created_at\":\"2026-10-19 09:08:56\",\"id_ticket\":7}', '127.0.0.1', '2026-10-19 09:08:56', 1, '2026-10-19 06:08:56', '2026-10-19 06:08:56'),
(5, 'modification ticket', 'tickets', 7, NULL, '{\"id_ticket\":7,\"reference_ticket\":\"TCK-2026-007\",\"titre\":\"Imprimante ne repond plus\",\"description\":\"Panne service RH\",\"priorite\":\"haute\",\"date_creation\":\"2026-10-19\",\"date_cloture\":null,\"statut\":\"en_cours\",\"id_equipement\":10,\"id_agent\":4,\"created_at\":\"2026-10-19 09:08:56\",\"updated_at\":\"2026-10-19 09:09:47\"}', '127.0.0.1', '2026-10-19 09:09:47', 1, '2026-10-19 06:09:47', '2026-10-19 06:09:47'),
(6, 'suppression agent', 'agents', 7, NULL, '{\"id_agent\":7,\"matricule\":\"AG-2024-007\",\"nom_naiss\":\"ANDRIA\",\"prenom\":\"Rivo\",\"sexe\":\"M\",\"fonction\":\"Contr\\u00f4leur technique\",\"telephone\":\"+261 34 64 527 56\",\"email\":\"rivo.andria@dgsr.mg\",\"date_embauche\":\"2019-05-10\",\"statut\":\"actif\",\"id_direction\":3,\"id_service\":5,\"created_at\":\"2026-09-19 13:36:09\",\"updated_at\":\"2026-10-19 11:25:27\",\"deleted_at\":\"2026-10-19 11:25:27\",\"deleted_by\":1}', '127.0.0.1', '2026-10-19 11:25:27', 1, '2026-10-19 08:25:27', '2026-10-19 08:25:27'),
(7, 'restauration corbeille agents', 'agents', 7, NULL, '{\"id_agent\":7,\"matricule\":\"AG-2024-007\",\"nom_naiss\":\"ANDRIA\",\"prenom\":\"Rivo\",\"sexe\":\"M\",\"fonction\":\"Contr\\u00f4leur technique\",\"telephone\":\"+261 34 64 527 56\",\"email\":\"rivo.andria@dgsr.mg\",\"date_embauche\":\"2019-05-10\",\"statut\":\"actif\",\"id_direction\":3,\"id_service\":5,\"created_at\":\"2026-09-19 13:36:09\",\"updated_at\":\"2026-10-19 11:25:49\",\"deleted_at\":null,\"deleted_by\":null}', '127.0.0.1', '2026-10-19 11:25:49', 1, '2026-10-19 08:25:49', '2026-10-19 08:25:49'),
(8, 'création équipement', 'equipements', 35, NULL, '{\"code_inventaire\":\"BUG-TST-1\",\"designation\":\"Test general\",\"statut\":\"en_stock\",\"updated_at\":\"2026-10-21 06:12:18\",\"created_at\":\"2026-10-21 06:12:18\",\"id_equipement\":35}', '127.0.0.1', '2026-10-21 06:12:18', 1, '2026-10-21 03:12:18', '2026-10-21 03:12:18'),
(9, 'création ticket', 'tickets', 8, NULL, '{\"titre\":\"Bug test general\",\"description\":\"Ticket automatique du test\",\"priorite\":\"haute\",\"id_equipement\":1,\"date_creation\":\"2026-10-21 00:00:00\",\"reference_ticket\":\"TCK-2026-008\",\"updated_at\":\"2026-10-21 06:12:38\",\"created_at\":\"2026-10-21 06:12:38\",\"id_ticket\":8}', '127.0.0.1', '2026-10-21 06:12:38', 5, '2026-10-21 03:12:38', '2026-10-21 03:12:38'),
(10, 'modification ticket', 'tickets', 8, NULL, '{\"id_ticket\":8,\"reference_ticket\":\"TCK-2026-008\",\"titre\":\"Bug test general\",\"description\":\"Ticket automatique du test\",\"priorite\":\"haute\",\"date_creation\":\"2026-10-21\",\"date_cloture\":null,\"statut\":\"en_cours\",\"id_equipement\":1,\"id_agent\":null,\"created_at\":\"2026-10-21 06:12:38\",\"updated_at\":\"2026-10-21 06:14:47\"}', '127.0.0.1', '2026-10-21 06:14:47', 1, '2026-10-21 03:14:47', '2026-10-21 03:14:47'),
(11, 'modification ticket', 'tickets', 8, NULL, '{\"id_ticket\":8,\"reference_ticket\":\"TCK-2026-008\",\"titre\":\"Bug test general\",\"description\":\"Ticket automatique du test\",\"priorite\":\"haute\",\"date_creation\":\"2026-10-21\",\"date_cloture\":null,\"statut\":\"en_cours\",\"id_equipement\":1,\"id_agent\":null,\"created_at\":\"2026-10-21 06:12:38\",\"updated_at\":\"2026-10-21 06:14:47\"}', '127.0.0.1', '2026-10-21 06:15:52', 1, '2026-10-21 03:15:52', '2026-10-21 03:15:52'),
(12, 'création ticket', 'tickets', 9, NULL, '{\"titre\":\"Test declarant\",\"description\":\"Verification\",\"priorite\":\"moyenne\",\"id_equipement\":1,\"date_creation\":\"2026-10-21 00:00:00\",\"id_agent\":7,\"reference_ticket\":\"TCK-2026-009\",\"updated_at\":\"2026-10-21 06:17:51\",\"created_at\":\"2026-10-21 06:17:51\",\"id_ticket\":9}', '127.0.0.1', '2026-10-21 06:17:51', 5, '2026-10-21 03:17:51', '2026-10-21 03:17:51'),
(13, 'modification ticket', 'tickets', 9, NULL, '{\"id_ticket\":9,\"reference_ticket\":\"TCK-2026-009\",\"titre\":\"Test declarant\",\"description\":\"Verification\",\"priorite\":\"moyenne\",\"date_creation\":\"2026-10-21\",\"date_cloture\":null,\"statut\":\"en_cours\",\"id_equipement\":1,\"id_agent\":7,\"created_at\":\"2026-10-21 06:17:51\",\"updated_at\":\"2026-10-21 06:18:00\"}', '127.0.0.1', '2026-10-21 06:18:00', 1, '2026-10-21 03:18:00', '2026-10-21 03:18:00'),
(14, 'création maintenance', 'maintenances', 9, NULL, '{\"description_probleme\":\"Test general\",\"statut\":\"en_cours\",\"id_equipement\":2,\"id_type_maintenance\":1,\"date_demande\":\"2026-10-21 00:00:00\",\"updated_at\":\"2026-10-21 06:18:24\",\"created_at\":\"2026-10-21 06:18:24\",\"id_maintenance\":9}', '127.0.0.1', '2026-10-21 06:18:24', 3, '2026-10-21 03:18:24', '2026-10-21 03:18:24'),
(15, 'modification maintenance', 'maintenances', 9, NULL, '{\"id_maintenance\":9,\"date_demande\":\"2026-10-21\",\"date_debut\":null,\"date_fin\":null,\"description_probleme\":\"Test general\",\"diagnostic\":null,\"technicien\":null,\"statut\":\"terminee\",\"id_equipement\":2,\"id_type_maintenance\":1,\"id_agent\":null,\"created_at\":\"2026-10-21 06:18:24\",\"updated_at\":\"2026-10-21 06:18:40\"}', '127.0.0.1', '2026-10-21 06:18:40', 3, '2026-10-21 03:18:40', '2026-10-21 03:18:40'),
(16, 'création affectation', 'affectations', 13, NULL, '{\"date_affectation\":\"2026-10-21 00:00:00\",\"id_equipement\":2,\"id_agent\":7,\"updated_at\":\"2026-10-21 06:18:53\",\"created_at\":\"2026-10-21 06:18:53\",\"id_affectation\":13}', '127.0.0.1', '2026-10-21 06:18:53', 1, '2026-10-21 03:18:53', '2026-10-21 03:18:53'),
(17, 'modification affectation', 'affectations', 13, NULL, '{\"id_affectation\":13,\"date_affectation\":\"2026-10-21\",\"date_fin\":\"2026-10-21 00:00:00\",\"motif\":null,\"commentaire\":\"Restitution\",\"id_equipement\":2,\"id_agent\":7,\"created_at\":\"2026-10-21 06:18:53\",\"updated_at\":\"2026-10-21 06:18:54\"}', '127.0.0.1', '2026-10-21 06:18:54', 1, '2026-10-21 03:18:54', '2026-10-21 03:18:54'),
(18, 'suppression équipement', 'equipements', 35, NULL, '{\"id_equipement\":35,\"code_inventaire\":\"BUG-TST-1\",\"numero_serie\":null,\"designation\":\"Test general\",\"description\":null,\"date_acquisition\":null,\"date_mise_service\":null,\"prix_acquisition\":null,\"garantie_debut\":null,\"garantie_fin\":null,\"statut\":\"en_stock\",\"id_modele\":null,\"id_categorie\":null,\"id_marque\":null,\"id_direction\":null,\"id_service\":null,\"id_fournisseur\":null,\"id_detail_achat\":null,\"id_localisation\":null,\"id_etat\":null,\"created_at\":\"2026-10-21 06:12:18\",\"updated_at\":\"2026-10-21 06:20:12\",\"deleted_at\":\"2026-10-21 06:20:12\",\"deleted_by\":1}', '127.0.0.1', '2026-10-21 06:20:12', 1, '2026-10-21 03:20:12', '2026-10-21 03:20:12'),
(19, 'restauration corbeille equipements', 'equipements', 35, NULL, '{\"id_equipement\":35,\"code_inventaire\":\"BUG-TST-1\",\"numero_serie\":null,\"designation\":\"Test general\",\"description\":null,\"date_acquisition\":null,\"date_mise_service\":null,\"prix_acquisition\":null,\"garantie_debut\":null,\"garantie_fin\":null,\"statut\":\"en_stock\",\"id_modele\":null,\"id_categorie\":null,\"id_marque\":null,\"id_direction\":null,\"id_service\":null,\"id_fournisseur\":null,\"id_detail_achat\":null,\"id_localisation\":null,\"id_etat\":null,\"created_at\":\"2026-10-21 06:12:18\",\"updated_at\":\"2026-10-21 06:20:12\",\"deleted_at\":null,\"deleted_by\":null}', '127.0.0.1', '2026-10-21 06:20:12', 1, '2026-10-21 03:20:12', '2026-10-21 03:20:12'),
(20, 'suppression équipement', 'equipements', 35, NULL, '{\"id_equipement\":35,\"code_inventaire\":\"BUG-TST-1\",\"numero_serie\":null,\"designation\":\"Test general\",\"description\":null,\"date_acquisition\":null,\"date_mise_service\":null,\"prix_acquisition\":null,\"garantie_debut\":null,\"garantie_fin\":null,\"statut\":\"en_stock\",\"id_modele\":null,\"id_categorie\":null,\"id_marque\":null,\"id_direction\":null,\"id_service\":null,\"id_fournisseur\":null,\"id_detail_achat\":null,\"id_localisation\":null,\"id_etat\":null,\"created_at\":\"2026-10-21 06:12:18\",\"updated_at\":\"2026-10-21 06:20:31\",\"deleted_at\":\"2026-10-21 06:20:31\",\"deleted_by\":1}', '127.0.0.1', '2026-10-21 06:20:31', 1, '2026-10-21 03:20:31', '2026-10-21 03:20:31'),
(21, 'suppression définitive corbeille equipements', 'equipements', 35, NULL, '{\"id_equipement\":35,\"code_inventaire\":\"BUG-TST-1\",\"numero_serie\":null,\"designation\":\"Test general\",\"description\":null,\"date_acquisition\":null,\"date_mise_service\":null,\"prix_acquisition\":null,\"garantie_debut\":null,\"garantie_fin\":null,\"statut\":\"en_stock\",\"id_modele\":null,\"id_categorie\":null,\"id_marque\":null,\"id_direction\":null,\"id_service\":null,\"id_fournisseur\":null,\"id_detail_achat\":null,\"id_localisation\":null,\"id_etat\":null,\"created_at\":\"2026-10-21 06:12:18\",\"updated_at\":\"2026-10-21 06:20:31\",\"deleted_at\":\"2026-10-21 06:20:31\",\"deleted_by\":1}', '127.0.0.1', '2026-10-21 06:20:31', 1, '2026-10-21 03:20:31', '2026-10-21 03:20:31'),
(22, 'suppression ticket', 'tickets', 8, NULL, '{\"id_ticket\":8,\"reference_ticket\":\"TCK-2026-008\",\"titre\":\"Bug test general\",\"description\":\"Ticket automatique du test\",\"priorite\":\"haute\",\"date_creation\":\"2026-10-21\",\"date_cloture\":null,\"statut\":\"en_cours\",\"id_equipement\":1,\"id_agent\":null,\"created_at\":\"2026-10-21 06:12:38\",\"updated_at\":\"2026-10-21 06:14:47\"}', '127.0.0.1', '2026-10-21 06:22:32', 1, '2026-10-21 03:22:32', '2026-10-21 03:22:32'),
(23, 'suppression ticket', 'tickets', 9, NULL, '{\"id_ticket\":9,\"reference_ticket\":\"TCK-2026-009\",\"titre\":\"Test declarant\",\"description\":\"Verification\",\"priorite\":\"moyenne\",\"date_creation\":\"2026-10-21\",\"date_cloture\":null,\"statut\":\"en_cours\",\"id_equipement\":1,\"id_agent\":7,\"created_at\":\"2026-10-21 06:17:51\",\"updated_at\":\"2026-10-21 06:18:00\"}', '127.0.0.1', '2026-10-21 06:22:32', 1, '2026-10-21 03:22:32', '2026-10-21 03:22:32'),
(24, 'suppression agent', 'agents', 1, NULL, '{\"id_agent\":1,\"matricule\":\"AG-2024-001\",\"nom_naiss\":\"RAKOTO\",\"prenom\":\"Jean\",\"sexe\":\"M\",\"fonction\":\"Chef de service\",\"telephone\":\"+261 34 86 286 31\",\"email\":\"jean.rakoto@dgsr.mg\",\"date_embauche\":\"2014-01-27\",\"statut\":\"actif\",\"id_direction\":1,\"id_service\":1,\"created_at\":\"2026-09-19 13:36:08\",\"updated_at\":\"2026-10-26 07:42:45\",\"deleted_at\":\"2026-10-26 07:42:45\",\"deleted_by\":1}', '127.0.0.1', '2026-10-26 07:42:45', 1, '2026-10-26 04:42:45', '2026-10-26 04:42:45'),
(32, 'création ticket', 'tickets', 10, NULL, '{\"titre\":\"Test historique ticket\",\"motif\":\"V\\u00e9rification de la fiche de vie\",\"description\":\"Cr\\u00e9ation de contr\\u00f4le.\",\"etat_probleme_avant\":\"\\u00c9cran noir au d\\u00e9marrage.\",\"id_etat_appareil_avant\":2,\"priorite\":\"moyenne\",\"id_equipement\":1,\"id_agent\":11,\"id_direction\":4,\"id_service\":8,\"id_site\":1,\"date_creation\":\"2026-11-09 00:00:00\",\"reference_ticket\":\"TCK-2026-010\",\"updated_at\":\"2026-11-09 06:45:56\",\"created_at\":\"2026-11-09 06:45:56\",\"id_ticket\":10}', '127.0.0.1', '2026-11-09 06:45:56', 1, '2026-11-09 03:45:56', '2026-11-09 03:45:56'),
(33, 'suppression ticket', 'tickets', 10, NULL, '{\"id_ticket\":10,\"reference_ticket\":\"TCK-2026-010\",\"titre\":\"Test historique ticket\",\"motif\":\"V\\u00e9rification de la fiche de vie\",\"description\":\"Cr\\u00e9ation de contr\\u00f4le.\",\"etat_probleme_avant\":\"\\u00c9cran noir au d\\u00e9marrage.\",\"id_etat_appareil_avant\":2,\"priorite\":\"moyenne\",\"date_creation\":\"2026-11-09\",\"date_cloture\":null,\"statut\":\"ouvert\",\"id_equipement\":1,\"id_agent\":11,\"id_direction\":4,\"id_service\":8,\"id_site\":1,\"created_at\":\"2026-11-09 06:45:56\",\"updated_at\":\"2026-11-09 06:45:56\"}', '127.0.0.1', '2026-11-09 06:45:56', 1, '2026-11-09 03:45:56', '2026-11-09 03:45:56'),
(34, 'création ticket', 'tickets', 11, NULL, '{\"titre\":\"Test fiche de vie\",\"motif\":\"Contr\\u00f4le du p\\u00e9rim\\u00e8tre\",\"etat_probleme_avant\":\"\\u00c9cran noir.\",\"priorite\":\"moyenne\",\"id_equipement\":1,\"id_agent\":11,\"id_direction\":4,\"id_service\":9,\"id_site\":1,\"id_etat_appareil_avant\":2,\"date_creation\":\"2026-11-09 00:00:00\",\"reference_ticket\":\"TCK-2026-011\",\"updated_at\":\"2026-11-09 06:47:00\",\"created_at\":\"2026-11-09 06:47:00\",\"id_ticket\":11}', '127.0.0.1', '2026-11-09 06:47:00', 1, '2026-11-09 03:47:00', '2026-11-09 03:47:00'),
(35, 'suppression ticket', 'tickets', 11, NULL, '{\"id_ticket\":11,\"reference_ticket\":\"TCK-2026-011\",\"titre\":\"Test fiche de vie\",\"motif\":\"Contr\\u00f4le du p\\u00e9rim\\u00e8tre\",\"description\":null,\"etat_probleme_avant\":\"\\u00c9cran noir.\",\"id_etat_appareil_avant\":2,\"priorite\":\"moyenne\",\"date_creation\":\"2026-11-09\",\"date_cloture\":null,\"statut\":\"ouvert\",\"id_equipement\":1,\"id_agent\":11,\"id_direction\":4,\"id_service\":9,\"id_site\":1,\"created_at\":\"2026-11-09 06:47:00\",\"updated_at\":\"2026-11-09 06:47:00\"}', '127.0.0.1', '2026-11-09 06:47:05', 1, '2026-11-09 03:47:05', '2026-11-09 03:47:05'),
(36, 'modification ticket', 'tickets', 1, NULL, '{\"id_ticket\":1,\"reference_ticket\":\"TCK-2026-001\",\"titre\":\"Ordinateur ne d\\u00e9marre plus\",\"motif\":\"Ordinateur ne d\\u00e9marre plus\",\"description\":\"Signal\\u00e9 par un agent du service. Merci d\'intervenir rapidement.\",\"etat_probleme_avant\":\"Aucun voyant, aucun affichage au d\\u00e9marrage ; alimentation test\\u00e9e sans effet.\",\"id_etat_appareil_avant\":2,\"priorite\":\"haute\",\"date_creation\":\"2026-09-05\",\"date_cloture\":null,\"statut\":\"en_cours\",\"id_equipement\":30,\"id_agent\":4,\"id_direction\":1,\"id_service\":2,\"id_site\":1,\"created_at\":\"2026-09-19 13:36:11\",\"updated_at\":\"2026-11-09 06:48:25\"}', '127.0.0.1', '2026-11-09 06:48:25', 1, '2026-11-09 03:48:25', '2026-11-09 03:48:25'),
(37, 'modification ticket', 'tickets', 1, NULL, '{\"id_ticket\":1,\"reference_ticket\":\"TCK-2026-001\",\"titre\":\"Ordinateur ne d\\u00e9marre plus\",\"motif\":\"Ordinateur ne d\\u00e9marre plus\",\"description\":\"Signal\\u00e9 par un agent du service. Merci d\'intervenir rapidement.\",\"etat_probleme_avant\":\"Aucun voyant, aucun affichage au d\\u00e9marrage ; alimentation test\\u00e9e sans effet.\",\"id_etat_appareil_avant\":2,\"priorite\":\"haute\",\"date_creation\":\"2026-09-05\",\"date_cloture\":null,\"statut\":\"ouvert\",\"id_equipement\":30,\"id_agent\":4,\"id_direction\":1,\"id_service\":2,\"id_site\":1,\"created_at\":\"2026-09-19 13:36:11\",\"updated_at\":\"2026-11-09 06:48:25\"}', '127.0.0.1', '2026-11-09 06:48:25', 1, '2026-11-09 03:48:25', '2026-11-09 03:48:25'),
(42, 'création affectation', 'affectations', 14, NULL, '{\"date_affectation\":\"2026-11-25 00:00:00\",\"date_fin\":null,\"motif\":\"Dotation\",\"commentaire\":\"i\",\"id_equipement\":13,\"id_direction\":2,\"id_service\":null,\"updated_at\":\"2026-11-25 09:32:15\",\"created_at\":\"2026-11-25 09:32:15\",\"id_affectation\":14}', '127.0.0.1', '2026-11-25 09:32:15', 1, '2026-11-25 06:32:15', '2026-11-25 06:32:15'),
(43, 'création équipement', 'equipements', 36, NULL, '{\"code_inventaire\":\"GPI-AUD-AUDMX5QR2IH\",\"designation\":\"Equipement AUDMX5QR2IH\",\"statut\":\"en_stock\",\"id_modele\":null,\"id_categorie\":null,\"id_marque\":9,\"id_fournisseur\":5,\"updated_at\":\"2026-12-02 06:24:56\",\"created_at\":\"2026-12-02 06:24:56\",\"id_equipement\":36}', '127.0.0.1', '2026-12-02 06:24:56', 1, '2026-12-02 03:24:56', '2026-12-02 03:24:56'),
(44, 'modification équipement', 'equipements', 36, NULL, '{\"id_equipement\":36,\"code_inventaire\":\"GPI-AUD-AUDMX5QR2IH\",\"numero_serie\":null,\"designation\":\"Equipement AUDMX5QR2IH modifi\\u00e9\",\"processeur\":null,\"ram\":null,\"disque\":null,\"description\":null,\"date_acquisition\":null,\"date_mise_service\":null,\"prix_acquisition\":123456,\"garantie_debut\":null,\"garantie_fin\":null,\"statut\":\"en_stock\",\"id_modele\":null,\"id_categorie\":null,\"id_marque\":9,\"id_direction\":null,\"id_service\":null,\"id_fournisseur\":5,\"id_detail_achat\":null,\"id_localisation\":1,\"id_etat\":null,\"created_at\":\"2026-12-02 06:24:56\",\"updated_at\":\"2026-12-02 06:24:57\",\"deleted_at\":null,\"deleted_by\":null}', '127.0.0.1', '2026-12-02 06:24:57', 1, '2026-12-02 03:24:57', '2026-12-02 03:24:57'),
(45, 'modification équipement', 'equipements', 36, NULL, '{\"id_equipement\":36,\"code_inventaire\":\"GPI-AUD-AUDMX5QR2IH\",\"numero_serie\":null,\"designation\":\"Equipement AUDMX5QR2IH modifi\\u00e9\",\"processeur\":null,\"ram\":null,\"disque\":null,\"description\":null,\"date_acquisition\":null,\"date_mise_service\":null,\"prix_acquisition\":\"123456.00\",\"garantie_debut\":null,\"garantie_fin\":null,\"statut\":\"reforme\",\"id_modele\":null,\"id_categorie\":null,\"id_marque\":9,\"id_direction\":null,\"id_service\":null,\"id_fournisseur\":5,\"id_detail_achat\":null,\"id_localisation\":1,\"id_etat\":null,\"created_at\":\"2026-12-02 06:24:56\",\"updated_at\":\"2026-12-02 06:24:57\",\"deleted_at\":null,\"deleted_by\":null}', '127.0.0.1', '2026-12-02 06:24:57', 1, '2026-12-02 03:24:57', '2026-12-02 03:24:57'),
(46, 'création agent', 'agents', 16, NULL, '{\"matricule\":\"MAT-AUDMX5QR2IH\",\"nom_naiss\":\"NomAUDMX5QR2IH\",\"prenom\":\"Audit\",\"sexe\":\"M\",\"fonction\":\"Testeur\",\"statut\":\"actif\",\"id_direction\":6,\"id_service\":15,\"updated_at\":\"2026-12-02 06:24:58\",\"created_at\":\"2026-12-02 06:24:58\",\"id_agent\":16}', '127.0.0.1', '2026-12-02 06:24:58', 1, '2026-12-02 03:24:58', '2026-12-02 03:24:58'),
(47, 'modification agent', 'agents', 16, NULL, '{\"id_agent\":16,\"matricule\":\"MAT-AUDMX5QR2IH\",\"nom_naiss\":\"NomAUDMX5QR2IH\",\"prenom\":\"Audit\",\"sexe\":\"M\",\"fonction\":\"Testeur modifi\\u00e9\",\"telephone\":null,\"email\":null,\"date_embauche\":null,\"statut\":\"actif\",\"id_direction\":6,\"id_service\":15,\"created_at\":\"2026-12-02 06:24:58\",\"updated_at\":\"2026-12-02 06:24:58\",\"deleted_at\":null,\"deleted_by\":null}', '127.0.0.1', '2026-12-02 06:24:58', 1, '2026-12-02 03:24:58', '2026-12-02 03:24:58'),
(48, 'création ticket', 'tickets', 14, NULL, '{\"titre\":\"Ticket AUDMX5QR2IH\",\"description\":\"Cr\\u00e9\\u00e9 par audit\",\"priorite\":\"haute\",\"id_equipement\":36,\"id_agent\":16,\"id_direction\":6,\"id_service\":15,\"id_site\":1,\"date_creation\":\"2026-12-02 00:00:00\",\"reference_ticket\":\"TCK-2026-014\",\"updated_at\":\"2026-12-02 06:24:58\",\"created_at\":\"2026-12-02 06:24:58\",\"id_ticket\":14}', '127.0.0.1', '2026-12-02 06:24:58', 1, '2026-12-02 03:24:58', '2026-12-02 03:24:58'),
(49, 'modification ticket', 'tickets', 14, NULL, '{\"id_ticket\":14,\"reference_ticket\":\"TCK-2026-014\",\"titre\":\"Ticket AUDMX5QR2IH\",\"motif\":null,\"description\":\"Cr\\u00e9\\u00e9 par audit\",\"etat_probleme_avant\":null,\"id_etat_appareil_avant\":null,\"priorite\":\"haute\",\"date_creation\":\"2026-12-02\",\"date_cloture\":\"2026-12-02 00:00:00\",\"statut\":\"resolu\",\"id_equipement\":36,\"id_agent\":16,\"id_direction\":6,\"id_service\":15,\"id_site\":1,\"created_at\":\"2026-12-02 06:24:58\",\"updated_at\":\"2026-12-02 06:24:59\"}', '127.0.0.1', '2026-12-02 06:24:59', 1, '2026-12-02 03:24:59', '2026-12-02 03:24:59'),
(50, 'création achat', 'achats', 5, NULL, '{\"reference_achat\":\"ACH-AUDMX5QR2IH\",\"date_achat\":\"2026-12-02 00:00:00\",\"montant_total\":500000,\"statut\":\"commande\",\"id_fournisseur\":5,\"updated_at\":\"2026-12-02 06:24:59\",\"created_at\":\"2026-12-02 06:24:59\",\"id_achat\":5}', '127.0.0.1', '2026-12-02 06:24:59', 1, '2026-12-02 03:24:59', '2026-12-02 03:24:59'),
(51, 'modification achat', 'achats', 5, NULL, '{\"id_achat\":5,\"reference_achat\":\"ACH-AUDMX5QR2IH\",\"date_achat\":\"2026-12-02\",\"numero_facture\":null,\"bon_commande\":null,\"montant_total\":500000,\"appreciation\":5,\"appreciation_commentaire\":null,\"description\":null,\"statut\":\"livre\",\"id_fournisseur\":5,\"created_at\":\"2026-12-02 06:24:59\",\"updated_at\":\"2026-12-02 06:24:59\"}', '127.0.0.1', '2026-12-02 06:24:59', 1, '2026-12-02 03:24:59', '2026-12-02 03:24:59'),
(52, 'suppression achat', 'achats', 5, NULL, '{\"id_achat\":5,\"reference_achat\":\"ACH-AUDMX5QR2IH\",\"date_achat\":\"2026-12-02\",\"numero_facture\":null,\"bon_commande\":null,\"montant_total\":\"500000.00\",\"appreciation\":5,\"appreciation_commentaire\":null,\"description\":null,\"statut\":\"livre\",\"id_fournisseur\":5,\"created_at\":\"2026-12-02 06:24:59\",\"updated_at\":\"2026-12-02 06:24:59\"}', '127.0.0.1', '2026-12-02 06:24:59', 1, '2026-12-02 03:24:59', '2026-12-02 03:24:59'),
(53, 'création maintenance', 'maintenances', 15, NULL, '{\"description_probleme\":\"Panne audit\",\"statut\":\"en_cours\",\"id_equipement\":36,\"id_type_maintenance\":2,\"date_demande\":\"2026-12-02 00:00:00\",\"date_debut\":\"2026-12-02 00:00:00\",\"updated_at\":\"2026-12-02 06:25:00\",\"created_at\":\"2026-12-02 06:25:00\",\"id_maintenance\":15}', '127.0.0.1', '2026-12-02 06:25:00', 1, '2026-12-02 03:25:00', '2026-12-02 03:25:00'),
(54, 'modification maintenance', 'maintenances', 15, NULL, '{\"id_maintenance\":15,\"date_demande\":\"2026-12-02\",\"date_debut\":\"2026-12-02\",\"date_fin\":\"2026-12-02 00:00:00\",\"description_probleme\":\"Panne audit\",\"diagnostic\":null,\"technicien\":null,\"mode_intervention\":null,\"statut\":\"succes\",\"id_equipement\":36,\"id_type_maintenance\":2,\"id_agent\":null,\"created_at\":\"2026-12-02 06:25:00\",\"updated_at\":\"2026-12-02 06:25:00\"}', '127.0.0.1', '2026-12-02 06:25:00', 1, '2026-12-02 03:25:00', '2026-12-02 03:25:00'),
(55, 'création logiciel', 'logiciels', 6, NULL, '{\"nom\":\"Logiciel AUDMX5QR2IH\",\"version\":\"1.0\",\"editeur\":\"Audit\",\"nb_utilisateurs_max\":10,\"id_fournisseur\":5,\"updated_at\":\"2026-12-02 06:25:01\",\"created_at\":\"2026-12-02 06:25:01\",\"id_logiciel\":6}', '127.0.0.1', '2026-12-02 06:25:01', 1, '2026-12-02 03:25:01', '2026-12-02 03:25:01'),
(56, 'création ticket', 'tickets', 15, NULL, '{\"titre\":\"Ticket lecteur AUDMX5QR2IH\",\"priorite\":\"moyenne\",\"statut\":\"ouvert\",\"id_agent\":7,\"id_direction\":3,\"id_service\":5,\"id_site\":2,\"date_creation\":\"2026-12-02 00:00:00\",\"reference_ticket\":\"TCK-2026-015\",\"updated_at\":\"2026-12-02 06:25:33\",\"created_at\":\"2026-12-02 06:25:33\",\"id_ticket\":15}', '127.0.0.1', '2026-12-02 06:25:33', 5, '2026-12-02 03:25:33', '2026-12-02 03:25:33'),
(57, 'création maintenance', 'maintenances', 16, NULL, '{\"statut\":\"demandee\",\"id_equipement\":36,\"id_type_maintenance\":2,\"date_demande\":\"2026-12-02 00:00:00\",\"updated_at\":\"2026-12-02 06:25:33\",\"created_at\":\"2026-12-02 06:25:33\",\"id_maintenance\":16}', '127.0.0.1', '2026-12-02 06:25:33', 3, '2026-12-02 03:25:33', '2026-12-02 03:25:33'),
(58, 'suppression maintenance', 'maintenances', 16, NULL, '{\"id_maintenance\":16,\"date_demande\":\"2026-12-02\",\"date_debut\":null,\"date_fin\":null,\"description_probleme\":null,\"diagnostic\":null,\"technicien\":null,\"mode_intervention\":null,\"statut\":\"demandee\",\"id_equipement\":36,\"id_type_maintenance\":2,\"id_agent\":null,\"created_at\":\"2026-12-02 06:25:33\",\"updated_at\":\"2026-12-02 06:25:33\"}', '127.0.0.1', '2026-12-02 06:25:34', 1, '2026-12-02 03:25:34', '2026-12-02 03:25:34'),
(59, 'suppression ticket', 'tickets', 15, NULL, '{\"id_ticket\":15,\"reference_ticket\":\"TCK-2026-015\",\"titre\":\"Ticket lecteur AUDMX5QR2IH\",\"motif\":null,\"description\":null,\"etat_probleme_avant\":null,\"id_etat_appareil_avant\":null,\"priorite\":\"moyenne\",\"date_creation\":\"2026-12-02\",\"date_cloture\":null,\"statut\":\"ouvert\",\"id_equipement\":null,\"id_agent\":7,\"id_direction\":3,\"id_service\":5,\"id_site\":2,\"created_at\":\"2026-12-02 06:25:33\",\"updated_at\":\"2026-12-02 06:25:33\"}', '127.0.0.1', '2026-12-02 06:25:34', 1, '2026-12-02 03:25:34', '2026-12-02 03:25:34'),
(60, 'suppression logiciel', 'logiciels', 6, NULL, '{\"id_logiciel\":6,\"nom\":\"Logiciel AUDMX5QR2IH\",\"version\":\"1.0\",\"editeur\":\"Audit\",\"nb_utilisateurs_max\":10,\"date_acquisition\":null,\"date_acquisition_licence\":null,\"id_fournisseur\":5,\"description\":null,\"cgu\":null,\"cgv\":null,\"created_at\":\"2026-12-02 06:25:01\",\"updated_at\":\"2026-12-02 06:25:01\"}', '127.0.0.1', '2026-12-02 06:25:34', 1, '2026-12-02 03:25:34', '2026-12-02 03:25:34'),
(61, 'suppression maintenance', 'maintenances', 15, NULL, '{\"id_maintenance\":15,\"date_demande\":\"2026-12-02\",\"date_debut\":\"2026-12-02\",\"date_fin\":\"2026-12-02\",\"description_probleme\":\"Panne audit\",\"diagnostic\":null,\"technicien\":null,\"mode_intervention\":null,\"statut\":\"succes\",\"id_equipement\":36,\"id_type_maintenance\":2,\"id_agent\":null,\"created_at\":\"2026-12-02 06:25:00\",\"updated_at\":\"2026-12-02 06:25:00\"}', '127.0.0.1', '2026-12-02 06:25:34', 1, '2026-12-02 03:25:34', '2026-12-02 03:25:34'),
(62, 'suppression ticket', 'tickets', 14, NULL, '{\"id_ticket\":14,\"reference_ticket\":\"TCK-2026-014\",\"titre\":\"Ticket AUDMX5QR2IH\",\"motif\":null,\"description\":\"Cr\\u00e9\\u00e9 par audit\",\"etat_probleme_avant\":null,\"id_etat_appareil_avant\":null,\"priorite\":\"haute\",\"date_creation\":\"2026-12-02\",\"date_cloture\":\"2026-12-02\",\"statut\":\"resolu\",\"id_equipement\":36,\"id_agent\":16,\"id_direction\":6,\"id_service\":15,\"id_site\":1,\"created_at\":\"2026-12-02 06:24:58\",\"updated_at\":\"2026-12-02 06:24:59\"}', '127.0.0.1', '2026-12-02 06:25:34', 1, '2026-12-02 03:25:34', '2026-12-02 03:25:34'),
(63, 'suppression agent', 'agents', 16, NULL, '{\"id_agent\":16,\"matricule\":\"MAT-AUDMX5QR2IH\",\"nom_naiss\":\"NomAUDMX5QR2IH\",\"prenom\":\"Audit\",\"sexe\":\"M\",\"fonction\":\"Testeur modifi\\u00e9\",\"telephone\":null,\"email\":null,\"date_embauche\":null,\"statut\":\"actif\",\"id_direction\":6,\"id_service\":15,\"created_at\":\"2026-12-02 06:24:58\",\"updated_at\":\"2026-12-02 06:25:34\",\"deleted_at\":\"2026-12-02 06:25:34\",\"deleted_by\":1}', '127.0.0.1', '2026-12-02 06:25:34', 1, '2026-12-02 03:25:34', '2026-12-02 03:25:34'),
(64, 'suppression définitive corbeille agents', 'agents', 16, NULL, '{\"id_agent\":16,\"matricule\":\"MAT-AUDMX5QR2IH\",\"nom_naiss\":\"NomAUDMX5QR2IH\",\"prenom\":\"Audit\",\"sexe\":\"M\",\"fonction\":\"Testeur modifi\\u00e9\",\"telephone\":null,\"email\":null,\"date_embauche\":null,\"statut\":\"actif\",\"id_direction\":6,\"id_service\":15,\"created_at\":\"2026-12-02 06:24:58\",\"updated_at\":\"2026-12-02 06:25:34\",\"deleted_at\":\"2026-12-02 06:25:34\",\"deleted_by\":1}', '127.0.0.1', '2026-12-02 06:25:35', 1, '2026-12-02 03:25:35', '2026-12-02 03:25:35'),
(65, 'suppression équipement', 'equipements', 36, NULL, '{\"id_equipement\":36,\"code_inventaire\":\"GPI-AUD-AUDMX5QR2IH\",\"numero_serie\":null,\"designation\":\"Equipement AUDMX5QR2IH modifi\\u00e9\",\"processeur\":null,\"ram\":null,\"disque\":null,\"description\":null,\"date_acquisition\":null,\"date_mise_service\":null,\"prix_acquisition\":\"123456.00\",\"garantie_debut\":null,\"garantie_fin\":null,\"statut\":\"en_stock\",\"id_modele\":null,\"id_categorie\":null,\"id_marque\":9,\"id_direction\":null,\"id_service\":null,\"id_fournisseur\":5,\"id_detail_achat\":null,\"id_localisation\":1,\"id_etat\":null,\"created_at\":\"2026-12-02 06:24:56\",\"updated_at\":\"2026-12-02 06:25:35\",\"deleted_at\":\"2026-12-02 06:25:35\",\"deleted_by\":1}', '127.0.0.1', '2026-12-02 06:25:35', 1, '2026-12-02 03:25:35', '2026-12-02 03:25:35'),
(66, 'suppression définitive corbeille equipements', 'equipements', 36, NULL, '{\"id_equipement\":36,\"code_inventaire\":\"GPI-AUD-AUDMX5QR2IH\",\"numero_serie\":null,\"designation\":\"Equipement AUDMX5QR2IH modifi\\u00e9\",\"processeur\":null,\"ram\":null,\"disque\":null,\"description\":null,\"date_acquisition\":null,\"date_mise_service\":null,\"prix_acquisition\":\"123456.00\",\"garantie_debut\":null,\"garantie_fin\":null,\"statut\":\"en_stock\",\"id_modele\":null,\"id_categorie\":null,\"id_marque\":9,\"id_direction\":null,\"id_service\":null,\"id_fournisseur\":5,\"id_detail_achat\":null,\"id_localisation\":1,\"id_etat\":null,\"created_at\":\"2026-12-02 06:24:56\",\"updated_at\":\"2026-12-02 06:25:35\",\"deleted_at\":\"2026-12-02 06:25:35\",\"deleted_by\":1}', '127.0.0.1', '2026-12-02 06:25:35', 1, '2026-12-02 03:25:35', '2026-12-02 03:25:35');

-- --------------------------------------------------------

--
-- Structure de la table `licences`
--

DROP TABLE IF EXISTS `licences`;
CREATE TABLE IF NOT EXISTS `licences` (
  `id_licence` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `reference_licence` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type_licence` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nb_licences` int NOT NULL DEFAULT '1',
  `date_acquisition` date DEFAULT NULL,
  `date_expiration` date DEFAULT NULL,
  `numero_serie` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `statut` enum('active','expiree','revoke') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `id_logiciel` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_licence`),
  UNIQUE KEY `licences_reference_licence_unique` (`reference_licence`),
  KEY `licences_id_logiciel_foreign` (`id_logiciel`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `licences`
--

INSERT INTO `licences` (`id_licence`, `reference_licence`, `type_licence`, `nb_licences`, `date_acquisition`, `date_expiration`, `numero_serie`, `statut`, `id_logiciel`, `created_at`, `updated_at`) VALUES
(1, 'LIC-W11-001', 'OEM', 20, '2025-08-19', '2026-12-19', 'XXXX-40C0-ZEC1', 'active', 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(2, 'LIC-O365-001', 'Abonnement annuel', 50, '2025-09-19', '2026-10-19', 'XXXX-5BMC-GDXP', 'active', 2, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(3, 'LIC-ESET-001', 'Abonnement annuel', 35, '2025-10-19', '2026-10-19', 'XXXX-LXX3-AXAW', 'active', 3, '2026-09-19 10:36:12', '2026-09-19 10:36:12');

-- --------------------------------------------------------

--
-- Structure de la table `localisations`
--

DROP TABLE IF EXISTS `localisations`;
CREATE TABLE IF NOT EXISTS `localisations` (
  `id_localisation` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `code_localisation` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom_localisation` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `etage` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bureau` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `statut` enum('actif','inactif') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'actif',
  `id_batiment` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_localisation`),
  UNIQUE KEY `localisations_code_localisation_unique` (`code_localisation`),
  KEY `localisations_id_batiment_foreign` (`id_batiment`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `localisations`
--

INSERT INTO `localisations` (`id_localisation`, `code_localisation`, `nom_localisation`, `etage`, `bureau`, `description`, `statut`, `id_batiment`, `created_at`, `updated_at`) VALUES
(1, 'LOC-RDC-01', 'RDC - Bureau direction générale', 'RDC', 'B01', NULL, 'actif', 1, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(2, 'LOC-RDC-02', 'RDC - Service informatique', 'RDC', 'B04', NULL, 'actif', 1, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(3, 'LOC-ET1-01', '1er étage - Service RH', '1er étage', 'B11', NULL, 'actif', 1, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(4, 'LOC-ET1-02', '1er étage - Service finances', '1er étage', 'B12', NULL, 'actif', 1, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(5, 'LOC-ET2-01', '2e étage - Salle serveurs', '2e étage', 'B21', NULL, 'actif', 2, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(6, 'LOC-ET2-02', '2e étage - Atelier technique', '2e étage', 'B23', NULL, 'actif', 2, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(7, 'LOC-CRT-01', 'CRT - Hall réception poste 1', 'RDC', 'P01', NULL, 'actif', 3, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(8, 'LOC-CRT-02', 'CRT - Hall réception poste 2', 'RDC', 'P02', NULL, 'actif', 3, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(9, 'LOC-CRT-03', 'CRT - Bureau chef de centre', '1er étage', 'B01', NULL, 'actif', 4, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(10, 'LOC-MAH-01', 'Mahajanga - Salle informatique', 'RDC', 'B01', NULL, 'actif', 5, '2026-09-19 10:36:11', '2026-09-19 10:36:11');

-- --------------------------------------------------------

--
-- Structure de la table `logiciels`
--

DROP TABLE IF EXISTS `logiciels`;
CREATE TABLE IF NOT EXISTS `logiciels` (
  `id_logiciel` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `nom` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `version` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `editeur` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nb_utilisateurs_max` int UNSIGNED DEFAULT NULL,
  `date_acquisition` date DEFAULT NULL,
  `date_acquisition_licence` date DEFAULT NULL,
  `id_fournisseur` bigint UNSIGNED DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cgu` text COLLATE utf8mb4_unicode_ci,
  `cgv` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_logiciel`),
  KEY `logiciels_id_fournisseur_foreign` (`id_fournisseur`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `logiciels`
--

INSERT INTO `logiciels` (`id_logiciel`, `nom`, `version`, `editeur`, `nb_utilisateurs_max`, `date_acquisition`, `date_acquisition_licence`, `id_fournisseur`, `description`, `cgu`, `cgv`, `created_at`, `updated_at`) VALUES
(1, 'Windows 11 Pro', '23H2', 'Microsoft', NULL, NULL, NULL, NULL, 'Logiciel standard du socle DGSR', 'EXEMPLE — CONDITIONS GÉNÉRALES D\'UTILISATION\n\nLogiciel : Windows 11 Pro\n\n1. Objet\nLes présentes conditions régissent l\'utilisation du logiciel au sein de la DGSR.\n\n2. Licence d\'utilisation\nLe logiciel est fourni pour un usage professionnel interne, non transférable, dans la limite du nombre de postes autorisés.\n\n3. Obligations de l\'utilisateur\nL\'utilisateur s\'engage à ne pas copier, modifier, revendre ou diffuser le logiciel sans autorisation écrite de l\'éditeur.\n\n4. Données et confidentialité\nLes données traitées restent la propriété de la DGSR. L\'utilisateur doit respecter les règles de sécurité et de confidentialité en vigueur.\n\n5. Support et mises à jour\nLe support et les mises à jour sont assurés selon les conditions du contrat de maintenance ou de licence en vigueur.\n\n6. Durée et résiliation\nL\'utilisation prend fin avec la licence ou en cas de manquement aux présentes conditions.\n\nDocument d\'exemple — à adapter avant toute utilisation contractuelle.', 'EXEMPLE — CONDITIONS GÉNÉRALES DE VENTE\n\nLogiciel : Windows 11 Pro\n\n1. Objet\nLes présentes conditions encadrent la vente, la livraison et la maintenance des licences du logiciel.\n\n2. Commande\nToute commande est formalisée par un bon de commande ou un contrat signé par les parties.\n\n3. Prix et paiement\nLes prix sont indiqués en ariary, hors taxes. Le paiement est effectué selon les modalités du bon de commande.\n\n4. Livraison et installation\nLes licences et supports sont livrés selon le calendrier convenu. L\'installation est réalisée par le service informatique ou le prestataire désigné.\n\n5. Garantie et support\nLa garantie couvre les défauts de conformité du logiciel. Le support est assuré pendant la durée de la licence.\n\n6. Responsabilité\nLe vendeur ne peut être tenu responsable des dommages indirects liés à une utilisation non conforme du logiciel.\n\n7. Litiges\nTout litige relève des juridictions compétentes d\'Antananarivo, après tentative de règlement amiable.\n\nDocument d\'exemple — à adapter avant toute utilisation contractuelle.', '2026-09-19 10:36:12', '2026-11-25 06:09:13'),
(2, 'Microsoft Office 365', 'LTSC', 'Microsoft', NULL, NULL, NULL, NULL, 'Logiciel standard du socle DGSR', 'EXEMPLE — CONDITIONS GÉNÉRALES D\'UTILISATION\n\nLogiciel : Microsoft Office 365\n\n1. Objet\nLes présentes conditions régissent l\'utilisation du logiciel au sein de la DGSR.\n\n2. Licence d\'utilisation\nLe logiciel est fourni pour un usage professionnel interne, non transférable, dans la limite du nombre de postes autorisés.\n\n3. Obligations de l\'utilisateur\nL\'utilisateur s\'engage à ne pas copier, modifier, revendre ou diffuser le logiciel sans autorisation écrite de l\'éditeur.\n\n4. Données et confidentialité\nLes données traitées restent la propriété de la DGSR. L\'utilisateur doit respecter les règles de sécurité et de confidentialité en vigueur.\n\n5. Support et mises à jour\nLe support et les mises à jour sont assurés selon les conditions du contrat de maintenance ou de licence en vigueur.\n\n6. Durée et résiliation\nL\'utilisation prend fin avec la licence ou en cas de manquement aux présentes conditions.\n\nDocument d\'exemple — à adapter avant toute utilisation contractuelle.', 'EXEMPLE — CONDITIONS GÉNÉRALES DE VENTE\n\nLogiciel : Microsoft Office 365\n\n1. Objet\nLes présentes conditions encadrent la vente, la livraison et la maintenance des licences du logiciel.\n\n2. Commande\nToute commande est formalisée par un bon de commande ou un contrat signé par les parties.\n\n3. Prix et paiement\nLes prix sont indiqués en ariary, hors taxes. Le paiement est effectué selon les modalités du bon de commande.\n\n4. Livraison et installation\nLes licences et supports sont livrés selon le calendrier convenu. L\'installation est réalisée par le service informatique ou le prestataire désigné.\n\n5. Garantie et support\nLa garantie couvre les défauts de conformité du logiciel. Le support est assuré pendant la durée de la licence.\n\n6. Responsabilité\nLe vendeur ne peut être tenu responsable des dommages indirects liés à une utilisation non conforme du logiciel.\n\n7. Litiges\nTout litige relève des juridictions compétentes d\'Antananarivo, après tentative de règlement amiable.\n\nDocument d\'exemple — à adapter avant toute utilisation contractuelle.', '2026-09-19 10:36:12', '2026-11-25 06:09:13'),
(3, 'Antivirus ESET', 'v12', 'ESET', NULL, NULL, NULL, NULL, 'Logiciel standard du socle DGSR', 'EXEMPLE — CONDITIONS GÉNÉRALES D\'UTILISATION\n\nLogiciel : Antivirus ESET\n\n1. Objet\nLes présentes conditions régissent l\'utilisation du logiciel au sein de la DGSR.\n\n2. Licence d\'utilisation\nLe logiciel est fourni pour un usage professionnel interne, non transférable, dans la limite du nombre de postes autorisés.\n\n3. Obligations de l\'utilisateur\nL\'utilisateur s\'engage à ne pas copier, modifier, revendre ou diffuser le logiciel sans autorisation écrite de l\'éditeur.\n\n4. Données et confidentialité\nLes données traitées restent la propriété de la DGSR. L\'utilisateur doit respecter les règles de sécurité et de confidentialité en vigueur.\n\n5. Support et mises à jour\nLe support et les mises à jour sont assurés selon les conditions du contrat de maintenance ou de licence en vigueur.\n\n6. Durée et résiliation\nL\'utilisation prend fin avec la licence ou en cas de manquement aux présentes conditions.\n\nDocument d\'exemple — à adapter avant toute utilisation contractuelle.', 'EXEMPLE — CONDITIONS GÉNÉRALES DE VENTE\n\nLogiciel : Antivirus ESET\n\n1. Objet\nLes présentes conditions encadrent la vente, la livraison et la maintenance des licences du logiciel.\n\n2. Commande\nToute commande est formalisée par un bon de commande ou un contrat signé par les parties.\n\n3. Prix et paiement\nLes prix sont indiqués en ariary, hors taxes. Le paiement est effectué selon les modalités du bon de commande.\n\n4. Livraison et installation\nLes licences et supports sont livrés selon le calendrier convenu. L\'installation est réalisée par le service informatique ou le prestataire désigné.\n\n5. Garantie et support\nLa garantie couvre les défauts de conformité du logiciel. Le support est assuré pendant la durée de la licence.\n\n6. Responsabilité\nLe vendeur ne peut être tenu responsable des dommages indirects liés à une utilisation non conforme du logiciel.\n\n7. Litiges\nTout litige relève des juridictions compétentes d\'Antananarivo, après tentative de règlement amiable.\n\nDocument d\'exemple — à adapter avant toute utilisation contractuelle.', '2026-09-19 10:36:12', '2026-11-25 06:09:13'),
(4, 'Adobe Acrobat Reader', '2024', 'Adobe', NULL, NULL, NULL, NULL, 'Logiciel standard du socle DGSR', 'EXEMPLE — CONDITIONS GÉNÉRALES D\'UTILISATION\n\nLogiciel : Adobe Acrobat Reader\n\n1. Objet\nLes présentes conditions régissent l\'utilisation du logiciel au sein de la DGSR.\n\n2. Licence d\'utilisation\nLe logiciel est fourni pour un usage professionnel interne, non transférable, dans la limite du nombre de postes autorisés.\n\n3. Obligations de l\'utilisateur\nL\'utilisateur s\'engage à ne pas copier, modifier, revendre ou diffuser le logiciel sans autorisation écrite de l\'éditeur.\n\n4. Données et confidentialité\nLes données traitées restent la propriété de la DGSR. L\'utilisateur doit respecter les règles de sécurité et de confidentialité en vigueur.\n\n5. Support et mises à jour\nLe support et les mises à jour sont assurés selon les conditions du contrat de maintenance ou de licence en vigueur.\n\n6. Durée et résiliation\nL\'utilisation prend fin avec la licence ou en cas de manquement aux présentes conditions.\n\nDocument d\'exemple — à adapter avant toute utilisation contractuelle.', 'EXEMPLE — CONDITIONS GÉNÉRALES DE VENTE\n\nLogiciel : Adobe Acrobat Reader\n\n1. Objet\nLes présentes conditions encadrent la vente, la livraison et la maintenance des licences du logiciel.\n\n2. Commande\nToute commande est formalisée par un bon de commande ou un contrat signé par les parties.\n\n3. Prix et paiement\nLes prix sont indiqués en ariary, hors taxes. Le paiement est effectué selon les modalités du bon de commande.\n\n4. Livraison et installation\nLes licences et supports sont livrés selon le calendrier convenu. L\'installation est réalisée par le service informatique ou le prestataire désigné.\n\n5. Garantie et support\nLa garantie couvre les défauts de conformité du logiciel. Le support est assuré pendant la durée de la licence.\n\n6. Responsabilité\nLe vendeur ne peut être tenu responsable des dommages indirects liés à une utilisation non conforme du logiciel.\n\n7. Litiges\nTout litige relève des juridictions compétentes d\'Antananarivo, après tentative de règlement amiable.\n\nDocument d\'exemple — à adapter avant toute utilisation contractuelle.', '2026-09-19 10:36:12', '2026-11-25 06:09:13'),
(5, 'Outil Immatriculation DGSR', 'v3.2', 'SIT DGSR', NULL, NULL, NULL, NULL, 'Logiciel standard du socle DGSR', 'EXEMPLE — CONDITIONS GÉNÉRALES D\'UTILISATION\n\nLogiciel : Outil Immatriculation DGSR\n\n1. Objet\nLes présentes conditions régissent l\'utilisation du logiciel au sein de la DGSR.\n\n2. Licence d\'utilisation\nLe logiciel est fourni pour un usage professionnel interne, non transférable, dans la limite du nombre de postes autorisés.\n\n3. Obligations de l\'utilisateur\nL\'utilisateur s\'engage à ne pas copier, modifier, revendre ou diffuser le logiciel sans autorisation écrite de l\'éditeur.\n\n4. Données et confidentialité\nLes données traitées restent la propriété de la DGSR. L\'utilisateur doit respecter les règles de sécurité et de confidentialité en vigueur.\n\n5. Support et mises à jour\nLe support et les mises à jour sont assurés selon les conditions du contrat de maintenance ou de licence en vigueur.\n\n6. Durée et résiliation\nL\'utilisation prend fin avec la licence ou en cas de manquement aux présentes conditions.\n\nDocument d\'exemple — à adapter avant toute utilisation contractuelle.', 'EXEMPLE — CONDITIONS GÉNÉRALES DE VENTE\n\nLogiciel : Outil Immatriculation DGSR\n\n1. Objet\nLes présentes conditions encadrent la vente, la livraison et la maintenance des licences du logiciel.\n\n2. Commande\nToute commande est formalisée par un bon de commande ou un contrat signé par les parties.\n\n3. Prix et paiement\nLes prix sont indiqués en ariary, hors taxes. Le paiement est effectué selon les modalités du bon de commande.\n\n4. Livraison et installation\nLes licences et supports sont livrés selon le calendrier convenu. L\'installation est réalisée par le service informatique ou le prestataire désigné.\n\n5. Garantie et support\nLa garantie couvre les défauts de conformité du logiciel. Le support est assuré pendant la durée de la licence.\n\n6. Responsabilité\nLe vendeur ne peut être tenu responsable des dommages indirects liés à une utilisation non conforme du logiciel.\n\n7. Litiges\nTout litige relève des juridictions compétentes d\'Antananarivo, après tentative de règlement amiable.\n\nDocument d\'exemple — à adapter avant toute utilisation contractuelle.', '2026-09-19 10:36:12', '2026-11-25 06:09:13');

-- --------------------------------------------------------

--
-- Structure de la table `maintenances`
--

DROP TABLE IF EXISTS `maintenances`;
CREATE TABLE IF NOT EXISTS `maintenances` (
  `id_maintenance` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `date_demande` date DEFAULT NULL,
  `date_debut` date DEFAULT NULL,
  `date_fin` date DEFAULT NULL,
  `description_probleme` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `diagnostic` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `technicien` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mode_intervention` enum('interne','externe') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `statut` enum('demandee','planifiee','en_cours','en_attente_piece','terminee','succes','hors_service','annulee') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'demandee',
  `id_equipement` bigint UNSIGNED NOT NULL,
  `id_type_maintenance` bigint UNSIGNED NOT NULL,
  `id_agent` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_maintenance`),
  KEY `maintenances_id_equipement_foreign` (`id_equipement`),
  KEY `maintenances_id_type_maintenance_foreign` (`id_type_maintenance`),
  KEY `maintenances_id_agent_foreign` (`id_agent`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `maintenances`
--

INSERT INTO `maintenances` (`id_maintenance`, `date_demande`, `date_debut`, `date_fin`, `description_probleme`, `diagnostic`, `technicien`, `mode_intervention`, `statut`, `id_equipement`, `id_type_maintenance`, `id_agent`, `created_at`, `updated_at`) VALUES
(1, '2026-09-06', NULL, NULL, 'Panne d\'alimentation', NULL, 'Hery RANDRIA', NULL, 'demandee', 30, 2, 1, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(2, '2026-08-27', NULL, NULL, 'Lenteur excessive', NULL, 'Noro RAVELO', NULL, 'planifiee', 11, 3, 2, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(3, '2026-08-10', '2026-09-15', NULL, 'Écran HS', NULL, 'Hery RANDRIA', NULL, 'en_cours', 33, 4, 3, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(4, '2026-08-20', '2026-09-16', '2026-09-17', 'Périphérique non détecté', 'Composant remplacé, tests OK', 'Noro RAVELO', NULL, 'terminee', 29, 1, 4, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(5, '2026-09-02', '2026-09-14', '2026-09-18', 'Surchauffe', 'Composant remplacé, tests OK', 'Hery RANDRIA', NULL, 'terminee', 5, 2, 5, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(6, '2026-08-26', NULL, NULL, 'Panne d\'alimentation', NULL, 'Noro RAVELO', NULL, 'demandee', 2, 3, 6, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(7, '2026-08-31', NULL, NULL, 'Lenteur excessive', NULL, 'Hery RANDRIA', NULL, 'planifiee', 20, 3, 7, '2026-09-19 10:36:11', '2026-09-21 05:31:06'),
(9, '2026-10-21', NULL, NULL, 'Test general', NULL, NULL, NULL, 'terminee', 2, 1, NULL, '2026-10-21 03:18:24', '2026-10-21 03:18:40');

-- --------------------------------------------------------

--
-- Structure de la table `marques`
--

DROP TABLE IF EXISTS `marques`;
CREATE TABLE IF NOT EXISTS `marques` (
  `id_marque` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `nom_marque` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_marque`),
  UNIQUE KEY `marques_nom_marque_unique` (`nom_marque`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `marques`
--

INSERT INTO `marques` (`id_marque`, `nom_marque`, `description`, `created_at`, `updated_at`) VALUES
(1, 'HP', 'Constructeur HP', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(2, 'Dell', 'Constructeur Dell', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(3, 'Lenovo', 'Constructeur Lenovo', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(4, 'Canon', 'Constructeur Canon', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(5, 'Cisco', 'Constructeur Cisco', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(6, 'TP-Link', 'Constructeur TP-Link', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(7, 'Epson', 'Constructeur Epson', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(8, 'Hikvision', 'Constructeur Hikvision', '2026-09-19 10:36:11', '2026-09-19 10:36:11');

-- --------------------------------------------------------

--
-- Structure de la table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_09_19_131639_create_personal_access_tokens_table', 1),
(5, '2026_09_19_140001_create_organisation_tables', 1),
(6, '2026_09_19_140002_create_localisation_tables', 1),
(7, '2026_09_19_140003_create_parc_tables', 1),
(8, '2026_09_19_140004_create_achats_tables', 1),
(9, '2026_09_19_140005_create_maintenance_tables', 1),
(10, '2026_09_19_140006_create_inventaire_tables', 1),
(11, '2026_09_19_140007_create_logiciels_tables', 1),
(12, '2026_09_19_140008_create_affectations_table', 1),
(13, '2026_09_19_140009_create_mouvements_tables', 1),
(14, '2026_09_19_140010_create_divers_tables', 1),
(15, '2026_09_23_084714_add_id_detail_achat_to_equipements_table', 2),
(16, '2026_09_30_000001_rendre_ville_sites_nullable', 2),
(17, '2026_10_07_000001_ajouter_contact_sites_table', 2),
(18, '2026_10_09_000001_add_soft_deletes_to_equipements_and_agents', 2),
(19, '2026_11_02_000001_ameliorations_parc_inventaire_maintenance', 3),
(20, '2026_11_09_000001_enrichir_tickets', 4),
(21, '2026_11_11_000001_enrichir_achats_et_logiciels', 5),
(22, '2026_11_25_090249_enrichir_fournisseurs_nif_stat', 6),
(23, '2026_11_25_090251_affectations_direction_service', 6),
(24, '2026_11_27_000001_ajouter_cles_etrangeres_affectations', 7);

-- --------------------------------------------------------

--
-- Structure de la table `modeles`
--

DROP TABLE IF EXISTS `modeles`;
CREATE TABLE IF NOT EXISTS `modeles` (
  `id_modele` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `reference_modele` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom_modele` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `id_categorie` bigint UNSIGNED NOT NULL,
  `id_marque` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_modele`),
  UNIQUE KEY `modeles_reference_modele_unique` (`reference_modele`),
  KEY `modeles_id_categorie_foreign` (`id_categorie`),
  KEY `modeles_id_marque_foreign` (`id_marque`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `modeles`
--

INSERT INTO `modeles` (`id_modele`, `reference_modele`, `nom_modele`, `description`, `id_categorie`, `id_marque`, `created_at`, `updated_at`) VALUES
(1, 'HP-450G9', 'HP EliteBook 450 G9', 'Intel Core i5-1235U, 16 Go DDR4, SSD 512 Go, Windows 11 Pro', 1, 1, '2026-09-19 10:36:11', '2026-11-09 03:50:50'),
(2, 'HP-PROD4', 'HP ProDesk 400 G7', 'Intel Core i5-10500, 8 Go DDR4, SSD 256 Go, Windows 11 Pro', 1, 1, '2026-09-19 10:36:11', '2026-11-09 03:50:50'),
(3, 'DEL-LAT3520', 'Dell Latitude 3520', 'Intel Core i5-1135G7, 8 Go DDR4, SSD 512 Go, Windows 11 Pro', 1, 2, '2026-09-19 10:36:11', '2026-11-09 03:50:50'),
(4, 'DEL-OPT7010', 'Dell OptiPlex 7010', 'Intel Core i5-13500, 16 Go DDR5, SSD 512 Go, Windows 11 Pro', 1, 2, '2026-09-19 10:36:11', '2026-11-09 03:50:50'),
(5, 'LEN-THINKE14', 'Lenovo ThinkPad E14', 'AMD Ryzen 5 5625U, 16 Go DDR4, SSD 512 Go, Windows 11 Pro', 1, 3, '2026-09-19 10:36:11', '2026-11-09 03:50:50'),
(6, 'LEN-M720', 'Lenovo ThinkCentre M720q', 'Intel Core i5-8400T, 8 Go DDR4, SSD 256 Go, Windows 10 Pro', 1, 3, '2026-09-19 10:36:11', '2026-11-09 03:50:50'),
(7, 'HP-LJPRO', 'HP LaserJet Pro M404dn', 'Imprimante laser monochrome recto-verso, 38 ppm, réseau Ethernet', 2, 1, '2026-09-19 10:36:11', '2026-11-09 03:50:50'),
(8, 'CAN-IR2625', 'Canon imageRUNNER 2625', 'Multifonction A3 copie/impression/scan, 25 ppm, recto-verso', 2, 4, '2026-09-19 10:36:11', '2026-11-09 03:50:50'),
(9, 'EPS-WF3820', 'Epson WorkForce WF-3820', 'Multifonction jet d\'encre A4 Wi-Fi recto-verso', 2, 7, '2026-09-19 10:36:11', '2026-11-09 03:50:50'),
(10, 'CISCO-2960', 'Cisco Catalyst 2960-X', 'Switch 24 ports Gigabit + 2 SFP, manageable, IOS LAN Base', 3, 5, '2026-09-19 10:36:11', '2026-11-09 03:50:50'),
(11, 'TPL-EAP225', 'TP-Link EAP225', 'Point d\'accès Wi-Fi AC1350 plafonnier, PoE', 3, 6, '2026-09-19 10:36:11', '2026-11-09 03:50:50'),
(12, 'HP-PROL30', 'HP ProLiant DL380 Gen10', '2x Intel Xeon Gold 6230, 64 Go DDR4 ECC, 4x SSD 960 Go RAID10', 4, 1, '2026-09-19 10:36:11', '2026-11-09 03:50:50'),
(13, 'CAN-DR2580', 'Canon DR-C2580U', 'Scanner documentaire A4 recto-verso USB 3.0, 80 ppm', 5, 4, '2026-09-19 10:36:11', '2026-11-09 03:50:50'),
(14, 'HIK-DS2CD', 'Hikvision DS-2CD2143', 'Caméra IP dôme 4 MP PoE, IR 30 m, IP67', 6, 8, '2026-09-19 10:36:11', '2026-11-09 03:50:50');

-- --------------------------------------------------------

--
-- Structure de la table `mouvements`
--

DROP TABLE IF EXISTS `mouvements`;
CREATE TABLE IF NOT EXISTS `mouvements` (
  `id_mouvement` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `type_mouvement` enum('affectation','restitution','transfert','maintenance','reforme','stock') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'stock',
  `motif` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `ancienne_localisation` bigint UNSIGNED DEFAULT NULL,
  `nouvelle_localisation` bigint UNSIGNED DEFAULT NULL,
  `date_mouvement` date NOT NULL,
  `commentaire` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `id_equipement` bigint UNSIGNED NOT NULL,
  `id_utilisateur` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_mouvement`),
  KEY `mouvements_ancienne_localisation_foreign` (`ancienne_localisation`),
  KEY `mouvements_nouvelle_localisation_foreign` (`nouvelle_localisation`),
  KEY `mouvements_id_utilisateur_foreign` (`id_utilisateur`),
  KEY `mouvements_id_equipement_date_mouvement_index` (`id_equipement`,`date_mouvement`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `mouvements`
--

INSERT INTO `mouvements` (`id_mouvement`, `type_mouvement`, `motif`, `ancienne_localisation`, `nouvelle_localisation`, `date_mouvement`, `commentaire`, `id_equipement`, `id_utilisateur`, `created_at`, `updated_at`) VALUES
(1, 'transfert', 'Réorganisation des services', 1, 4, '2026-09-08', 'Transfert inter-service', 1, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(2, 'transfert', 'Réorganisation des services', 2, 5, '2026-07-25', 'Transfert inter-service', 2, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(3, 'transfert', 'Réorganisation des services', 3, 6, '2026-09-02', 'Transfert inter-service', 5, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(4, 'transfert', 'Réorganisation des services', 4, 7, '2026-08-25', 'Transfert inter-service', 7, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(5, 'transfert', 'Réorganisation des services', 5, 8, '2026-08-10', 'Transfert inter-service', 10, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(6, 'transfert', 'Réorganisation des services', 6, 9, '2026-08-04', 'Transfert inter-service', 11, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(8, 'maintenance', 'Entrée en maintenance — Test general', NULL, NULL, '2026-10-21', NULL, 2, 3, '2026-10-21 03:18:24', '2026-10-21 03:18:24'),
(9, 'stock', 'Fin de maintenance — matériel de nouveau disponible', NULL, NULL, '2026-10-21', NULL, 2, 3, '2026-10-21 03:18:40', '2026-10-21 03:18:40'),
(10, 'affectation', 'Affectation à un agent', NULL, NULL, '2026-10-21', NULL, 2, 1, '2026-10-21 03:18:53', '2026-10-21 03:18:53'),
(11, 'restitution', 'Restitution au stock', NULL, NULL, '2026-10-21', NULL, 2, 1, '2026-10-21 03:18:54', '2026-10-21 03:18:54'),
(18, 'affectation', 'Dotation', NULL, NULL, '2026-11-25', NULL, 13, 1, '2026-11-25 06:32:15', '2026-11-25 06:32:15');

-- --------------------------------------------------------

--
-- Structure de la table `mouvement_historiques`
--

DROP TABLE IF EXISTS `mouvement_historiques`;
CREATE TABLE IF NOT EXISTS `mouvement_historiques` (
  `id_historique` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `table_concernee` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_enregistrement` bigint UNSIGNED NOT NULL,
  `champ` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ancienne_valeur` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nouvelle_valeur` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `commentaire` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `id_mouvement` bigint UNSIGNED DEFAULT NULL,
  `id_utilisateur` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_historique`),
  KEY `mouvement_historiques_id_mouvement_foreign` (`id_mouvement`),
  KEY `mouvement_historiques_id_utilisateur_foreign` (`id_utilisateur`),
  KEY `mouvement_historiques_table_concernee_id_enregistrement_index` (`table_concernee`,`id_enregistrement`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `mouvement_historiques`
--

INSERT INTO `mouvement_historiques` (`id_historique`, `table_concernee`, `id_enregistrement`, `champ`, `ancienne_valeur`, `nouvelle_valeur`, `commentaire`, `id_mouvement`, `id_utilisateur`, `created_at`, `updated_at`) VALUES
(1, 'equipements', 1, 'id_localisation', 'LOC-RDC-01', 'LOC-ET1-02', 'Historique du transfert', 1, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(2, 'equipements', 2, 'id_localisation', 'LOC-RDC-02', 'LOC-ET2-01', 'Historique du transfert', 2, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(3, 'equipements', 5, 'id_localisation', 'LOC-ET1-01', 'LOC-ET2-02', 'Historique du transfert', 3, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(4, 'equipements', 7, 'id_localisation', 'LOC-ET1-02', 'LOC-CRT-01', 'Historique du transfert', 4, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(5, 'equipements', 10, 'id_localisation', 'LOC-ET2-01', 'LOC-CRT-02', 'Historique du transfert', 5, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(6, 'equipements', 11, 'id_localisation', 'LOC-ET2-02', 'LOC-CRT-03', 'Historique du transfert', 6, 1, '2026-09-19 10:36:12', '2026-09-19 10:36:12');

-- --------------------------------------------------------

--
-- Structure de la table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
CREATE TABLE IF NOT EXISTS `notifications` (
  `id_notification` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `titre` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `type` enum('info','warning','alerte','succes') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'info',
  `lu` tinyint(1) NOT NULL DEFAULT '0',
  `date_creation` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_utilisateur` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_notification`),
  KEY `notifications_id_utilisateur_lu_index` (`id_utilisateur`,`lu`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `notifications`
--

INSERT INTO `notifications` (`id_notification`, `titre`, `message`, `type`, `lu`, `date_creation`, `id_utilisateur`, `created_at`, `updated_at`) VALUES
(1, 'Nouveau ticket TCK-2026-007', 'GPI-00010 — Imprimante ne repond plus (priorité haute)', 'alerte', 0, '2026-10-19 06:08:56', 2, '2026-10-19 06:08:56', '2026-10-19 06:08:56'),
(2, 'Nouveau ticket TCK-2026-007', 'GPI-00010 — Imprimante ne repond plus (priorité haute)', 'alerte', 0, '2026-10-19 06:08:56', 3, '2026-10-19 06:08:56', '2026-10-19 06:08:56'),
(3, 'Nouveau ticket TCK-2026-007', 'GPI-00010 — Imprimante ne repond plus (priorité haute)', 'alerte', 1, '2026-10-19 06:08:56', 4, '2026-10-19 06:08:56', '2026-10-19 06:16:50'),
(4, 'Ticket TCK-2026-007 en traitement', 'Statut : ouvert → en_cours', 'info', 1, '2026-10-19 06:09:47', 4, '2026-10-19 06:09:47', '2026-10-19 06:17:45'),
(5, 'Nouveau ticket TCK-2026-008', 'GPI-00001 — Bug test general (priorité haute)', 'alerte', 1, '2026-10-21 03:12:38', 1, '2026-10-21 03:12:38', '2026-10-21 03:23:50'),
(6, 'Nouveau ticket TCK-2026-008', 'GPI-00001 — Bug test general (priorité haute)', 'alerte', 0, '2026-10-21 03:12:38', 2, '2026-10-21 03:12:38', '2026-10-21 03:12:38'),
(7, 'Nouveau ticket TCK-2026-008', 'GPI-00001 — Bug test general (priorité haute)', 'alerte', 0, '2026-10-21 03:12:38', 3, '2026-10-21 03:12:38', '2026-10-21 03:12:38'),
(8, 'Nouveau ticket TCK-2026-008', 'GPI-00001 — Bug test general (priorité haute)', 'alerte', 0, '2026-10-21 03:12:38', 4, '2026-10-21 03:12:38', '2026-10-21 03:12:38'),
(9, 'Nouveau ticket TCK-2026-009', 'GPI-00001 — Test declarant (priorité moyenne)', 'info', 1, '2026-10-21 03:17:51', 1, '2026-10-21 03:17:51', '2026-10-21 03:23:50'),
(10, 'Nouveau ticket TCK-2026-009', 'GPI-00001 — Test declarant (priorité moyenne)', 'info', 0, '2026-10-21 03:17:51', 2, '2026-10-21 03:17:51', '2026-10-21 03:17:51'),
(11, 'Nouveau ticket TCK-2026-009', 'GPI-00001 — Test declarant (priorité moyenne)', 'info', 0, '2026-10-21 03:17:51', 3, '2026-10-21 03:17:51', '2026-10-21 03:17:51'),
(12, 'Nouveau ticket TCK-2026-009', 'GPI-00001 — Test declarant (priorité moyenne)', 'info', 0, '2026-10-21 03:17:51', 4, '2026-10-21 03:17:51', '2026-10-21 03:17:51'),
(13, 'Ticket TCK-2026-009 en traitement', 'Statut : ouvert → en_cours', 'info', 1, '2026-10-21 03:18:00', 5, '2026-10-21 03:18:00', '2026-10-21 03:20:58'),
(14, 'Matériel de nouveau disponible — GPI-00002', 'Intervention terminée : l\'équipement redevient disponible au stock.', 'succes', 1, '2026-10-21 03:18:40', 1, '2026-10-21 03:18:40', '2026-11-13 05:26:19'),
(15, 'Matériel de nouveau disponible — GPI-00002', 'Intervention terminée : l\'équipement redevient disponible au stock.', 'succes', 0, '2026-10-21 03:18:40', 2, '2026-10-21 03:18:40', '2026-10-21 03:18:40'),
(20, 'Nouveau ticket TCK-2026-010', 'GPI-00001 — Test historique ticket (priorité moyenne)', 'info', 0, '2026-11-09 03:45:56', 2, '2026-11-09 03:45:56', '2026-11-09 03:45:56'),
(21, 'Nouveau ticket TCK-2026-010', 'GPI-00001 — Test historique ticket (priorité moyenne)', 'info', 0, '2026-11-09 03:45:56', 3, '2026-11-09 03:45:56', '2026-11-09 03:45:56'),
(22, 'Nouveau ticket TCK-2026-010', 'GPI-00001 — Test historique ticket (priorité moyenne)', 'info', 0, '2026-11-09 03:45:56', 4, '2026-11-09 03:45:56', '2026-11-09 03:45:56'),
(23, 'Nouveau ticket TCK-2026-011', 'GPI-00001 — Test fiche de vie (priorité moyenne)', 'info', 0, '2026-11-09 03:47:00', 2, '2026-11-09 03:47:00', '2026-11-09 03:47:00'),
(24, 'Nouveau ticket TCK-2026-011', 'GPI-00001 — Test fiche de vie (priorité moyenne)', 'info', 0, '2026-11-09 03:47:00', 3, '2026-11-09 03:47:00', '2026-11-09 03:47:00'),
(25, 'Nouveau ticket TCK-2026-011', 'GPI-00001 — Test fiche de vie (priorité moyenne)', 'info', 0, '2026-11-09 03:47:00', 4, '2026-11-09 03:47:00', '2026-11-09 03:47:00'),
(26, 'Ticket TCK-2026-001 en traitement', 'Statut : ouvert → en_cours', 'info', 0, '2026-11-09 03:48:25', 4, '2026-11-09 03:48:25', '2026-11-09 03:48:25'),
(27, 'Ticket TCK-2026-001 en traitement', 'Statut : en_cours → ouvert', 'info', 0, '2026-11-09 03:48:25', 4, '2026-11-09 03:48:25', '2026-11-09 03:48:25'),
(42, 'Nouveau ticket TCK-2026-014', 'admin — GPI-AUD-AUDMX5QR2IH — Ticket AUDMX5QR2IH (priorité haute)', 'alerte', 0, '2026-12-02 03:24:58', 2, '2026-12-02 03:24:58', '2026-12-02 03:24:58'),
(43, 'Nouveau ticket TCK-2026-014', 'admin — GPI-AUD-AUDMX5QR2IH — Ticket AUDMX5QR2IH (priorité haute)', 'alerte', 0, '2026-12-02 03:24:58', 3, '2026-12-02 03:24:58', '2026-12-02 03:24:58'),
(44, 'Nouveau ticket TCK-2026-014', 'admin — GPI-AUD-AUDMX5QR2IH — Ticket AUDMX5QR2IH (priorité haute)', 'alerte', 0, '2026-12-02 03:24:58', 4, '2026-12-02 03:24:58', '2026-12-02 03:24:58'),
(45, 'Nouveau commentaire — TCK-2026-014', 'admin : Commentaire audit', 'info', 0, '2026-12-02 03:24:58', 2, '2026-12-02 03:24:58', '2026-12-02 03:24:58'),
(46, 'Nouveau commentaire — TCK-2026-014', 'admin : Commentaire audit', 'info', 0, '2026-12-02 03:24:58', 3, '2026-12-02 03:24:58', '2026-12-02 03:24:58'),
(47, 'Nouveau commentaire — TCK-2026-014', 'admin : Commentaire audit', 'info', 0, '2026-12-02 03:24:58', 4, '2026-12-02 03:24:58', '2026-12-02 03:24:58'),
(48, 'Nouvelle maintenance — GPI-AUD-AUDMX5QR2IH', 'Créée par admin. Panne audit', 'info', 0, '2026-12-02 03:25:00', 2, '2026-12-02 03:25:00', '2026-12-02 03:25:00'),
(49, 'Matériel de nouveau disponible — GPI-AUD-AUDMX5QR2IH', 'Intervention réparée avec succès : l\'équipement redevient disponible au stock.', 'succes', 0, '2026-12-02 03:25:00', 2, '2026-12-02 03:25:00', '2026-12-02 03:25:00'),
(50, 'Nouveau ticket TCK-2026-015', 'Rivo ANDRIA — Ticket lecteur AUDMX5QR2IH (priorité moyenne)', 'info', 0, '2026-12-02 03:25:33', 1, '2026-12-02 03:25:33', '2026-12-02 03:25:33'),
(51, 'Nouveau ticket TCK-2026-015', 'Rivo ANDRIA — Ticket lecteur AUDMX5QR2IH (priorité moyenne)', 'info', 0, '2026-12-02 03:25:33', 2, '2026-12-02 03:25:33', '2026-12-02 03:25:33'),
(52, 'Nouveau ticket TCK-2026-015', 'Rivo ANDRIA — Ticket lecteur AUDMX5QR2IH (priorité moyenne)', 'info', 0, '2026-12-02 03:25:33', 3, '2026-12-02 03:25:33', '2026-12-02 03:25:33'),
(53, 'Nouveau ticket TCK-2026-015', 'Rivo ANDRIA — Ticket lecteur AUDMX5QR2IH (priorité moyenne)', 'info', 0, '2026-12-02 03:25:33', 4, '2026-12-02 03:25:33', '2026-12-02 03:25:33'),
(54, 'Nouvelle maintenance — GPI-AUD-AUDMX5QR2IH', 'Créée par Hery RANDRIA. Intervention enregistrée.', 'info', 0, '2026-12-02 03:25:33', 1, '2026-12-02 03:25:33', '2026-12-02 03:25:33'),
(55, 'Nouvelle maintenance — GPI-AUD-AUDMX5QR2IH', 'Créée par Hery RANDRIA. Intervention enregistrée.', 'info', 0, '2026-12-02 03:25:33', 2, '2026-12-02 03:25:33', '2026-12-02 03:25:33');

-- --------------------------------------------------------

--
-- Structure de la table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=103 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(19, 'App\\Models\\Utilisateur', 3, 'spa', '78bb6db23da82e3da1c94e7993381728ff03b5fc2bc46341fd1f5c43268d33ef', '[\"*\"]', '2026-10-19 06:09:22', NULL, '2026-10-19 06:09:21', '2026-10-19 06:09:22'),
(20, 'App\\Models\\Utilisateur', 4, 'spa', '0b945adc4ee4e01f07509aec7c2a42d7b151d1af01d289f40904baae8c418737', '[\"*\"]', '2026-10-19 06:09:23', NULL, '2026-10-19 06:09:23', '2026-10-19 06:09:23'),
(21, 'App\\Models\\Utilisateur', 4, 'spa', '678f386dd77e49e471ab0130bdb7e37735d4f228a6efa7f8efd22659b59ff19c', '[\"*\"]', '2026-10-19 06:09:48', NULL, '2026-10-19 06:09:47', '2026-10-19 06:09:48'),
(22, 'App\\Models\\Utilisateur', 4, 'spa', '737fa9ba122d4bfc0ef22d5bcbb259c4a8a0386f1037590bb9284ca1cfaf8b67', '[\"*\"]', '2026-10-26 05:14:36', NULL, '2026-10-19 06:11:01', '2026-10-26 05:14:36'),
(23, 'App\\Models\\Utilisateur', 4, 'spa', '69801c7347c47313f70260540bd825f15dda1f2b503d1ffcf1e2ff72c69a8e3a', '[\"*\"]', '2026-10-19 06:17:45', NULL, '2026-10-19 06:17:44', '2026-10-19 06:17:45'),
(27, 'App\\Models\\Utilisateur', 3, 'spa', '3d53ec4436c8e68ddd37ca9537534b4bdfb81b9371f4599fcdf6dcf125d3c54e', '[\"*\"]', '2026-10-21 03:20:10', NULL, '2026-10-21 03:09:34', '2026-10-21 03:20:10'),
(28, 'App\\Models\\Utilisateur', 4, 'spa', '388e2bd36af9bc67d4dbcc6a3b4911097b66db34321414c4db2770b8dcd12f9e', '[\"*\"]', NULL, NULL, '2026-10-21 03:09:34', '2026-10-21 03:09:34'),
(30, 'App\\Models\\Utilisateur', 5, 'spa', 'd8de11de5fba71e113904d17d6c54512b5498e8051a9a76e47f38f6ec67c0429', '[\"*\"]', '2026-10-21 03:20:10', NULL, '2026-10-21 03:10:28', '2026-10-21 03:20:10'),
(32, 'App\\Models\\Utilisateur', 5, 'spa', '5488804056f767efbbecd834f5e22727d3b1234f0b21eeecf4b0c86b05eb9ea3', '[\"*\"]', '2026-10-21 03:20:58', NULL, '2026-10-21 03:20:58', '2026-10-21 03:20:58'),
(86, 'App\\Models\\Utilisateur', 5, 'spa', 'e3f4501e5775f6551b51ffb67202b5f378750da409cdea0c6ab315164d743f64', '[\"*\"]', '2026-12-02 03:25:33', NULL, '2026-12-02 03:25:32', '2026-12-02 03:25:33'),
(87, 'App\\Models\\Utilisateur', 3, 'spa', '8f99ad0082dcd7b2aac3d76132a55d561790cb11dedc521d692f6af1d54ba90f', '[\"*\"]', '2026-12-02 03:25:34', NULL, '2026-12-02 03:25:33', '2026-12-02 03:25:34'),
(102, 'App\\Models\\Utilisateur', 1, 'spa', '05a398465e00d43e39c822c006514a883573f859d22f61bf0eece819a5c927af', '[\"*\"]', '2026-12-07 03:38:28', NULL, '2026-12-07 03:36:57', '2026-12-07 03:38:28');

-- --------------------------------------------------------

--
-- Structure de la table `qr_codes`
--

DROP TABLE IF EXISTS `qr_codes`;
CREATE TABLE IF NOT EXISTS `qr_codes` (
  `id_qrcode` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `contenu` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_generation` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `statut` enum('actif','inactif') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'actif',
  `id_equipement` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_qrcode`),
  UNIQUE KEY `qr_codes_id_equipement_unique` (`id_equipement`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `roles`
--

DROP TABLE IF EXISTS `roles`;
CREATE TABLE IF NOT EXISTS `roles` (
  `id_role` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `nom_role` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_role`),
  UNIQUE KEY `roles_nom_role_unique` (`nom_role`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `roles`
--

INSERT INTO `roles` (`id_role`, `nom_role`, `description`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'Accès complet au système', '2026-09-19 10:36:09', '2026-09-19 10:36:09'),
(2, 'gestionnaire_parc', 'Gestion du parc informatique', '2026-09-19 10:36:09', '2026-09-19 10:36:09'),
(3, 'technicien', 'Interventions de maintenance et tickets', '2026-09-19 10:36:09', '2026-09-19 10:36:09'),
(4, 'utilisateur', 'Consultation et demandes', '2026-09-19 10:36:09', '2026-09-19 10:36:09');

-- --------------------------------------------------------

--
-- Structure de la table `role_utilisateur`
--

DROP TABLE IF EXISTS `role_utilisateur`;
CREATE TABLE IF NOT EXISTS `role_utilisateur` (
  `id_utilisateur` bigint UNSIGNED NOT NULL,
  `id_role` bigint UNSIGNED NOT NULL,
  PRIMARY KEY (`id_utilisateur`,`id_role`),
  KEY `role_utilisateur_id_role_foreign` (`id_role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `role_utilisateur`
--

INSERT INTO `role_utilisateur` (`id_utilisateur`, `id_role`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 3),
(5, 4);

-- --------------------------------------------------------

--
-- Structure de la table `services`
--

DROP TABLE IF EXISTS `services`;
CREATE TABLE IF NOT EXISTS `services` (
  `id_service` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `code_service` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom_service` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `statut` enum('actif','inactif') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'actif',
  `id_direction` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_service`),
  UNIQUE KEY `services_code_service_unique` (`code_service`),
  KEY `services_id_direction_foreign` (`id_direction`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `services`
--

INSERT INTO `services` (`id_service`, `code_service`, `nom_service`, `description`, `statut`, `id_direction`, `created_at`, `updated_at`) VALUES
(1, 'SIT', 'Service Informatique', NULL, 'actif', 2, '2026-09-19 10:36:08', '2026-11-25 04:03:01'),
(2, 'SAC', 'Service de l\'Audit et du Contrôle', NULL, 'actif', 1, '2026-09-19 10:36:08', '2026-12-02 05:46:15'),
(3, 'SPEG', 'Service Planification et Études', NULL, 'actif', 3, '2026-09-19 10:36:08', '2026-12-02 05:55:21'),
(4, 'SS', 'Service Soutien', NULL, 'actif', 2, '2026-09-19 10:36:08', '2026-11-02 05:21:53'),
(5, 'CRT-ANA', 'CRT Antananarivo', NULL, 'actif', 3, '2026-09-19 10:36:08', '2026-09-19 10:36:08'),
(7, 'CEN-ANA', 'CENSERO Antananarivo', NULL, 'actif', 3, '2026-09-19 10:36:08', '2026-12-02 05:54:07'),
(8, 'SRH', 'Service Ressources Humaines', NULL, 'actif', 4, '2026-09-19 10:36:08', '2026-09-19 10:36:08'),
(9, 'SFBL', 'Service Finances et Budget et Logistique', NULL, 'actif', 4, '2026-09-19 10:36:08', '2026-12-02 06:02:10'),
(17, 'SCCG', 'Section Contrôle et Comptabilité Générale', NULL, 'actif', 5, '2026-12-02 05:44:02', '2026-12-02 05:44:23'),
(18, 'UGPM', 'Unité de Gestion Des Projets et Marché', NULL, 'actif', 1, '2026-12-02 05:46:55', '2026-12-02 05:46:55'),
(19, 'SAN', 'Service des Affaires Nationales', NULL, 'actif', 1, '2026-12-02 05:47:43', '2026-12-02 05:47:43'),
(20, 'SPRO', 'Service des Projets et de la Plannifiction', NULL, 'actif', 1, '2026-12-02 05:48:27', '2026-12-02 05:48:27'),
(21, 'SAI', 'Service des Affaires Internationales', NULL, 'actif', 1, '2026-12-02 05:49:07', '2026-12-02 05:49:07'),
(22, 'SRPS', 'Relations Publiques et Suivi-Evaluation', NULL, 'actif', 3, '2026-12-02 05:58:17', '2026-12-02 05:58:17'),
(23, 'SSE', 'Sécurité, Sûreté et Environnement', NULL, 'actif', 3, '2026-12-02 06:00:20', '2026-12-02 06:00:20'),
(24, 'SOCR', 'Secrétaire et Opérations de Contrôle', NULL, 'actif', 3, '2026-12-02 06:01:23', '2026-12-02 06:01:23'),
(25, 'SCO', 'Contrôle et Suivi de l\'Execution Budgétaire', NULL, 'actif', 4, '2026-12-02 06:03:44', '2026-12-02 06:03:44');

-- --------------------------------------------------------

--
-- Structure de la table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('8vvDRTR5epOtwTs6m7WNG2uIfwYNlJeFbKbq6XRh', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', 'eyJfdG9rZW4iOiJucks2RFgxVVdDYnd5aHRoUVF4Z0luVXB3ZjBxS241T1B0U3d1S1ZaIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9jb25uZXhpb24iLCJyb3V0ZSI6InNwYSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1796625383),
('Dtjx71I86qlCJbhs9xwG7UVvYtXaCKhaVNgE1tmd', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Freebuff/0.0.209 Chrome/156.0.8078.109 Electron/45.5.0 Safari/537.36', 'eyJfdG9rZW4iOiIzUnhrWFpROThaYlFnSjQ1QUNROW1mcUtvU2pFd3A2ZUxWZGF1a0dNIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJhY2N1ZWlsIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1796625282),
('DWhyWEWTXSwJvNxLkQy1RHiPu0ziUejk0U3UtF9c', NULL, '127.0.0.1', 'curl/8.22.0', 'eyJfdG9rZW4iOiJBWFlQa0t0TjlONURDTGJQSmZucDQ3V1NxSEowaFVGdDRHV1lTWkNmIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJhY2N1ZWlsIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1796365400),
('FfilyV2y5Ng4zVFZMld2MHSZTnawlTxRhsHEzBhq', NULL, '127.0.0.1', 'curl/8.22.0', 'eyJfdG9rZW4iOiJRWXBrNFY1MGE3YWxJRUFjQ2U4UWJKSG5GYUdCeVJKejRtSkRPaFVXIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJhY2N1ZWlsIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1796365351),
('FqBpksgYXgag9aEoOR078ngWizjDgj4LtKhzz9f7', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJnaURpZzVOSDV0NmtxalA4aVJuc090dTIxanE3N2Uwblh4MjBJNmNmIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJhY2N1ZWlsIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1796372433),
('gXbmlSXjYcBggKLW0edqVtbGyb85e5vcLVjxFOTS', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Freebuff/0.0.209 Chrome/156.0.8078.109 Electron/45.5.0 Safari/537.36', 'eyJfdG9rZW4iOiIxZjl6YXdzU1dJbEpPeUE3b2RlelFBQUREU0RYUUlTbU1naTZkZTNxIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9sb2dpY2llbHMiLCJyb3V0ZSI6InNwYSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1796372450),
('hQdFo27QzIxPtnUJY8tEWMeK8XNoRCzpdGw08eOf', NULL, '127.0.0.1', 'curl/8.22.0', 'eyJfdG9rZW4iOiJmc09wRktWZUxTZDVmTjRpdnBKemw1ak12TldzUXNsYm95RGl1cGVlIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJhY2N1ZWlsIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1796625373),
('IZP73efeGeOTrAbWSbwQuYoaWYKcxs0aJvo4DuFW', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Freebuff/0.0.209 Chrome/156.0.8078.109 Electron/45.5.0 Safari/537.36', 'eyJfdG9rZW4iOiJiQk9xSk9rSjk4bW1oR1hxZUpwU1BBM0xldjIxN2NPWjZzMVUzRk8xIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9jb25uZXhpb24iLCJyb3V0ZSI6InNwYSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1796371607),
('ox3wqQ1N8CPX4udZkCXAD8tv8DLU9Y5KIFQQvOjG', NULL, '127.0.0.1', 'curl/8.22.0', 'eyJfdG9rZW4iOiJvbktCMWZjRnVpeHVZeTZ4bUZNRUVJaXl4TWdKNkVMNDdDZTNCR2loIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJhY2N1ZWlsIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1796368847),
('UIPTWcePbrvJsHsPz90eildaPjBVertlXKJytf8t', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36', 'eyJfdG9rZW4iOiI0a2Mxd2VJZmF1aVh1REtRbHZtMTI1Q0g2bGJzUEs2czVWbDJXU0pmIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9jb25uZXhpb24iLCJyb3V0ZSI6InNwYSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1796372424),
('ViZ0tGbsXU4oDfQdN8PhWeFN4pKPIMtcO8Cyx0Db', NULL, '127.0.0.1', 'curl/8.22.0', 'eyJfdG9rZW4iOiI0N2x1a1pZTm80bTRNcDRJSFZvcE11SEE3QzFBT3dQSm8xN3RYY3lLIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJhY2N1ZWlsIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1796625253);

-- --------------------------------------------------------

--
-- Structure de la table `sites`
--

DROP TABLE IF EXISTS `sites`;
CREATE TABLE IF NOT EXISTS `sites` (
  `id_site` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `code_site` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom_site` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ville` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `adresse` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telephone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `statut` enum('actif','inactif') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'actif',
  `id_direction` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_site`),
  UNIQUE KEY `sites_code_site_unique` (`code_site`),
  KEY `sites_id_direction_foreign` (`id_direction`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `sites`
--

INSERT INTO `sites` (`id_site`, `code_site`, `nom_site`, `ville`, `adresse`, `telephone`, `email`, `description`, `statut`, `id_direction`, `created_at`, `updated_at`) VALUES
(1, 'SIEGE', 'Siège DGSR', 'Antananarivo', NULL, NULL, NULL, NULL, 'actif', 1, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(2, 'CRT-ANA-S', 'CRT Antananarivo', 'Antananarivo', NULL, NULL, NULL, NULL, 'actif', 3, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(3, 'CRT-MAH-S', 'CRT Mahajanga', 'Mahajanga', NULL, NULL, NULL, NULL, 'actif', 3, '2026-09-19 10:36:11', '2026-09-19 10:36:11');

-- --------------------------------------------------------

--
-- Structure de la table `tickets`
--

DROP TABLE IF EXISTS `tickets`;
CREATE TABLE IF NOT EXISTS `tickets` (
  `id_ticket` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `reference_ticket` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `titre` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `motif` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `etat_probleme_avant` text COLLATE utf8mb4_unicode_ci,
  `id_etat_appareil_avant` bigint UNSIGNED DEFAULT NULL,
  `priorite` enum('basse','moyenne','haute','critique') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'moyenne',
  `date_creation` date DEFAULT NULL,
  `date_cloture` date DEFAULT NULL,
  `statut` enum('ouvert','en_cours','resolu','ferme') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ouvert',
  `id_equipement` bigint UNSIGNED DEFAULT NULL,
  `id_agent` bigint UNSIGNED DEFAULT NULL,
  `id_direction` bigint UNSIGNED DEFAULT NULL,
  `id_service` bigint UNSIGNED DEFAULT NULL,
  `id_site` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_ticket`),
  UNIQUE KEY `tickets_reference_ticket_unique` (`reference_ticket`),
  KEY `tickets_id_equipement_foreign` (`id_equipement`),
  KEY `tickets_id_agent_foreign` (`id_agent`),
  KEY `tickets_id_etat_appareil_avant_foreign` (`id_etat_appareil_avant`),
  KEY `tickets_id_direction_foreign` (`id_direction`),
  KEY `tickets_id_service_foreign` (`id_service`),
  KEY `tickets_id_site_foreign` (`id_site`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `tickets`
--

INSERT INTO `tickets` (`id_ticket`, `reference_ticket`, `titre`, `motif`, `description`, `etat_probleme_avant`, `id_etat_appareil_avant`, `priorite`, `date_creation`, `date_cloture`, `statut`, `id_equipement`, `id_agent`, `id_direction`, `id_service`, `id_site`, `created_at`, `updated_at`) VALUES
(1, 'TCK-2026-001', 'Ordinateur ne démarre plus', 'Ordinateur ne démarre plus', 'Signalé par un agent du service. Merci d\'intervenir rapidement.', 'Aucun voyant, aucun affichage au démarrage ; alimentation testée sans effet.', 2, 'haute', '2026-09-05', NULL, 'ouvert', 30, 4, 1, 2, 1, '2026-09-19 10:36:11', '2026-11-09 03:48:25'),
(2, 'TCK-2026-002', 'Imprimante en panne de papier', 'Imprimante en panne de papier', 'Signalé par un agent du service. Merci d\'intervenir rapidement.', 'Bourrage papier récurrent, voyant d’erreur allumé, impression interrompue.', 2, 'moyenne', '2026-09-16', NULL, 'en_cours', 11, 5, 2, 3, 2, '2026-09-19 10:36:11', '2026-11-09 03:43:02'),
(3, 'TCK-2026-003', 'Connexion réseau instable au CRT', 'Connexion réseau instable au CRT', 'Signalé par un agent du service. Merci d\'intervenir rapidement.', 'Déconnexions répétées et perte d’accès au réseau pendant les opérations.', 2, 'haute', '2026-09-01', '2026-09-19', 'resolu', 33, 6, 2, 3, 1, '2026-09-19 10:36:11', '2026-11-09 03:44:58'),
(4, 'TCK-2026-004', 'Mot de passe oublié session Windows', 'Mot de passe oublié session Windows', 'Signalé par un agent du service. Merci d\'intervenir rapidement.', 'Session Windows verrouillée, identifiants oubliés par l’agent.', 2, 'basse', '2026-08-30', '2026-09-19', 'ferme', 29, 7, 3, 5, 2, '2026-09-19 10:36:11', '2026-11-09 03:44:25'),
(5, 'TCK-2026-005', 'Demande d\'installation logiciel', 'Demande d\'installation logiciel', 'Signalé par un agent du service. Merci d\'intervenir rapidement.', 'Poste opérationnel ; logiciel métier absent de la configuration.', 2, 'moyenne', '2026-09-03', NULL, 'ouvert', 5, 8, 1, 1, 1, '2026-09-19 10:36:12', '2026-11-09 03:43:02'),
(6, 'TCK-2026-006', 'repar', 'repar', 'test', 'Problème constaté avant l’intervention du technicien.', 2, 'moyenne', '2026-09-19', NULL, 'ouvert', 17, 9, 3, 5, 2, '2026-09-19 12:36:51', '2026-11-09 03:46:53'),
(7, 'TCK-2026-007', 'Imprimante ne repond plus', 'Imprimante ne repond plus', 'Panne service RH', 'Problème constaté avant l’intervention du technicien.', 2, 'haute', '2026-10-19', NULL, 'en_cours', 10, 4, 1, 2, 2, '2026-10-19 06:08:56', '2026-11-09 03:43:02');

-- --------------------------------------------------------

--
-- Structure de la table `ticket_commentaires`
--

DROP TABLE IF EXISTS `ticket_commentaires`;
CREATE TABLE IF NOT EXISTS `ticket_commentaires` (
  `id_commentaire` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `contenu` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_commentaire` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_ticket` bigint UNSIGNED NOT NULL,
  `id_utilisateur` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_commentaire`),
  KEY `ticket_commentaires_id_ticket_foreign` (`id_ticket`),
  KEY `ticket_commentaires_id_utilisateur_foreign` (`id_utilisateur`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `ticket_commentaires`
--

INSERT INTO `ticket_commentaires` (`id_commentaire`, `contenu`, `date_commentaire`, `id_ticket`, `id_utilisateur`, `created_at`, `updated_at`) VALUES
(1, 'Demande prise en compte par le SIT.', '2026-09-15 10:36:11', 1, 3, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(2, 'Demande prise en compte par le SIT.', '2026-09-18 10:36:11', 2, 3, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(3, 'Demande prise en compte par le SIT.', '2026-09-16 10:36:11', 3, 3, '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(4, 'Demande prise en compte par le SIT.', '2026-09-16 10:36:12', 4, 3, '2026-09-19 10:36:12', '2026-09-19 10:36:12'),
(5, 'Demande prise en compte par le SIT.', '2026-09-14 10:36:12', 5, 3, '2026-09-19 10:36:12', '2026-09-19 10:36:12');

-- --------------------------------------------------------

--
-- Structure de la table `type_maintenances`
--

DROP TABLE IF EXISTS `type_maintenances`;
CREATE TABLE IF NOT EXISTS `type_maintenances` (
  `id_type_maintenance` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `nom_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_type_maintenance`),
  UNIQUE KEY `type_maintenances_nom_type_unique` (`nom_type`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `type_maintenances`
--

INSERT INTO `type_maintenances` (`id_type_maintenance`, `nom_type`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Préventive', 'Maintenance planifiée régulière', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(2, 'Curative', 'Intervention suite à une panne', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(3, 'Mise à jour', 'Mises à jour logicielles et firmware', '2026-09-19 10:36:11', '2026-09-19 10:36:11'),
(4, 'Nettoyage', 'Nettoyage physique des équipements', '2026-09-19 10:36:11', '2026-09-19 10:36:11');

-- --------------------------------------------------------

--
-- Structure de la table `utilisateurs`
--

DROP TABLE IF EXISTS `utilisateurs`;
CREATE TABLE IF NOT EXISTS `utilisateurs` (
  `id_utilisateur` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `actif` tinyint(1) NOT NULL DEFAULT '1',
  `dernier_connexion` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_agent` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_utilisateur`),
  UNIQUE KEY `utilisateurs_username_unique` (`username`),
  UNIQUE KEY `utilisateurs_email_unique` (`email`),
  KEY `utilisateurs_id_agent_foreign` (`id_agent`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `utilisateurs`
--

INSERT INTO `utilisateurs` (`id_utilisateur`, `username`, `email`, `password`, `actif`, `dernier_connexion`, `remember_token`, `id_agent`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@dgsr.mg', '$2y$12$4GLZUbB6TrOWGpGgMbcLF.ghH9nPDMywZsk7V2MRjVL5lwOTUhQS2', 1, '2026-12-07 03:36:57', NULL, 1, '2026-09-19 10:36:09', '2026-12-07 03:37:32'),
(2, 'jean Rakoto', 'jean.rakoto@dgsr.mg', '$2y$12$V3MOCbAbPmmo4J3M6kO0AOLwe167a.bMc/LN0Uy6W91rN2ndI1DZW', 1, '2026-11-25 05:10:08', NULL, 2, '2026-09-19 10:36:09', '2026-11-25 05:12:14'),
(3, 't.raso', 't.raso@dgsr.mg', '$2y$12$XuKqN8YjQzTFHYTZf87Ifu2Xf8jAi.CUqaMbEy1mnCaVGW8MBk2DS', 1, '2026-12-02 03:25:33', NULL, 3, '2026-09-19 10:36:10', '2026-12-02 03:25:33'),
(4, 'h.ran', 'hery.randria@dgsr.mg', '$2y$12$id7b.l7s9AADs7BqP1kWjejACE66FDl8im1ekAvUEyji.iq6injLG', 1, '2026-10-21 03:09:34', NULL, 4, '2026-09-19 10:36:10', '2026-10-21 03:09:34'),
(5, 'n.rav', 'noro.ravelo@dgsr.mg', '$2y$12$cEimmM/jHYIvcvzLN3WPGeeZft2o84TS7G2BkjEyJxVjGZbTEE.su', 1, '2026-12-02 03:25:32', NULL, 7, '2026-09-19 10:36:11', '2026-12-02 03:25:32');

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `achats`
--
ALTER TABLE `achats`
  ADD CONSTRAINT `achats_id_fournisseur_foreign` FOREIGN KEY (`id_fournisseur`) REFERENCES `fournisseurs` (`id_fournisseur`) ON DELETE SET NULL;

--
-- Contraintes pour la table `affectations`
--
ALTER TABLE `affectations`
  ADD CONSTRAINT `affectations_id_agent_foreign` FOREIGN KEY (`id_agent`) REFERENCES `agents` (`id_agent`) ON DELETE CASCADE,
  ADD CONSTRAINT `affectations_id_direction_foreign` FOREIGN KEY (`id_direction`) REFERENCES `directions` (`id_direction`) ON DELETE RESTRICT,
  ADD CONSTRAINT `affectations_id_equipement_foreign` FOREIGN KEY (`id_equipement`) REFERENCES `equipements` (`id_equipement`) ON DELETE CASCADE,
  ADD CONSTRAINT `affectations_id_service_foreign` FOREIGN KEY (`id_service`) REFERENCES `services` (`id_service`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `agents`
--
ALTER TABLE `agents`
  ADD CONSTRAINT `agents_id_direction_foreign` FOREIGN KEY (`id_direction`) REFERENCES `directions` (`id_direction`) ON DELETE RESTRICT,
  ADD CONSTRAINT `agents_id_service_foreign` FOREIGN KEY (`id_service`) REFERENCES `services` (`id_service`) ON DELETE SET NULL;

--
-- Contraintes pour la table `batiments`
--
ALTER TABLE `batiments`
  ADD CONSTRAINT `batiments_id_site_foreign` FOREIGN KEY (`id_site`) REFERENCES `sites` (`id_site`) ON DELETE CASCADE;

--
-- Contraintes pour la table `detail_achats`
--
ALTER TABLE `detail_achats`
  ADD CONSTRAINT `detail_achats_id_achat_foreign` FOREIGN KEY (`id_achat`) REFERENCES `achats` (`id_achat`) ON DELETE CASCADE,
  ADD CONSTRAINT `detail_achats_id_equipement_foreign` FOREIGN KEY (`id_equipement`) REFERENCES `equipements` (`id_equipement`) ON DELETE SET NULL;

--
-- Contraintes pour la table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `documents_id_equipement_foreign` FOREIGN KEY (`id_equipement`) REFERENCES `equipements` (`id_equipement`) ON DELETE CASCADE,
  ADD CONSTRAINT `documents_id_utilisateur_foreign` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id_utilisateur`) ON DELETE SET NULL;

--
-- Contraintes pour la table `equipements`
--
ALTER TABLE `equipements`
  ADD CONSTRAINT `equipements_id_categorie_foreign` FOREIGN KEY (`id_categorie`) REFERENCES `categories` (`id_categorie`) ON DELETE SET NULL,
  ADD CONSTRAINT `equipements_id_detail_achat_foreign` FOREIGN KEY (`id_detail_achat`) REFERENCES `detail_achats` (`id_detail_achat`) ON DELETE SET NULL,
  ADD CONSTRAINT `equipements_id_direction_foreign` FOREIGN KEY (`id_direction`) REFERENCES `directions` (`id_direction`) ON DELETE SET NULL,
  ADD CONSTRAINT `equipements_id_etat_foreign` FOREIGN KEY (`id_etat`) REFERENCES `etat_equipements` (`id_etat`) ON DELETE SET NULL,
  ADD CONSTRAINT `equipements_id_fournisseur_foreign` FOREIGN KEY (`id_fournisseur`) REFERENCES `fournisseurs` (`id_fournisseur`) ON DELETE SET NULL,
  ADD CONSTRAINT `equipements_id_localisation_foreign` FOREIGN KEY (`id_localisation`) REFERENCES `localisations` (`id_localisation`) ON DELETE SET NULL,
  ADD CONSTRAINT `equipements_id_marque_foreign` FOREIGN KEY (`id_marque`) REFERENCES `marques` (`id_marque`) ON DELETE SET NULL,
  ADD CONSTRAINT `equipements_id_modele_foreign` FOREIGN KEY (`id_modele`) REFERENCES `modeles` (`id_modele`) ON DELETE SET NULL,
  ADD CONSTRAINT `equipements_id_service_foreign` FOREIGN KEY (`id_service`) REFERENCES `services` (`id_service`) ON DELETE SET NULL;

--
-- Contraintes pour la table `installation_logiciels`
--
ALTER TABLE `installation_logiciels`
  ADD CONSTRAINT `installation_logiciels_id_equipement_foreign` FOREIGN KEY (`id_equipement`) REFERENCES `equipements` (`id_equipement`) ON DELETE CASCADE,
  ADD CONSTRAINT `installation_logiciels_id_logiciel_foreign` FOREIGN KEY (`id_logiciel`) REFERENCES `logiciels` (`id_logiciel`) ON DELETE CASCADE;

--
-- Contraintes pour la table `inventaires`
--
ALTER TABLE `inventaires`
  ADD CONSTRAINT `inventaires_id_utilisateur_foreign` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id_utilisateur`) ON DELETE SET NULL;

--
-- Contraintes pour la table `inventaire_details`
--
ALTER TABLE `inventaire_details`
  ADD CONSTRAINT `inventaire_details_id_equipement_foreign` FOREIGN KEY (`id_equipement`) REFERENCES `equipements` (`id_equipement`) ON DELETE CASCADE,
  ADD CONSTRAINT `inventaire_details_id_inventaire_foreign` FOREIGN KEY (`id_inventaire`) REFERENCES `inventaires` (`id_inventaire`) ON DELETE CASCADE;

--
-- Contraintes pour la table `journal_activites`
--
ALTER TABLE `journal_activites`
  ADD CONSTRAINT `journal_activites_id_utilisateur_foreign` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id_utilisateur`) ON DELETE SET NULL;

--
-- Contraintes pour la table `licences`
--
ALTER TABLE `licences`
  ADD CONSTRAINT `licences_id_logiciel_foreign` FOREIGN KEY (`id_logiciel`) REFERENCES `logiciels` (`id_logiciel`) ON DELETE CASCADE;

--
-- Contraintes pour la table `localisations`
--
ALTER TABLE `localisations`
  ADD CONSTRAINT `localisations_id_batiment_foreign` FOREIGN KEY (`id_batiment`) REFERENCES `batiments` (`id_batiment`) ON DELETE CASCADE;

--
-- Contraintes pour la table `logiciels`
--
ALTER TABLE `logiciels`
  ADD CONSTRAINT `logiciels_id_fournisseur_foreign` FOREIGN KEY (`id_fournisseur`) REFERENCES `fournisseurs` (`id_fournisseur`) ON DELETE SET NULL;

--
-- Contraintes pour la table `maintenances`
--
ALTER TABLE `maintenances`
  ADD CONSTRAINT `maintenances_id_agent_foreign` FOREIGN KEY (`id_agent`) REFERENCES `agents` (`id_agent`) ON DELETE SET NULL,
  ADD CONSTRAINT `maintenances_id_equipement_foreign` FOREIGN KEY (`id_equipement`) REFERENCES `equipements` (`id_equipement`) ON DELETE CASCADE,
  ADD CONSTRAINT `maintenances_id_type_maintenance_foreign` FOREIGN KEY (`id_type_maintenance`) REFERENCES `type_maintenances` (`id_type_maintenance`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `modeles`
--
ALTER TABLE `modeles`
  ADD CONSTRAINT `modeles_id_categorie_foreign` FOREIGN KEY (`id_categorie`) REFERENCES `categories` (`id_categorie`) ON DELETE RESTRICT,
  ADD CONSTRAINT `modeles_id_marque_foreign` FOREIGN KEY (`id_marque`) REFERENCES `marques` (`id_marque`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `mouvements`
--
ALTER TABLE `mouvements`
  ADD CONSTRAINT `mouvements_ancienne_localisation_foreign` FOREIGN KEY (`ancienne_localisation`) REFERENCES `localisations` (`id_localisation`) ON DELETE SET NULL,
  ADD CONSTRAINT `mouvements_id_equipement_foreign` FOREIGN KEY (`id_equipement`) REFERENCES `equipements` (`id_equipement`) ON DELETE CASCADE,
  ADD CONSTRAINT `mouvements_id_utilisateur_foreign` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id_utilisateur`) ON DELETE SET NULL,
  ADD CONSTRAINT `mouvements_nouvelle_localisation_foreign` FOREIGN KEY (`nouvelle_localisation`) REFERENCES `localisations` (`id_localisation`) ON DELETE SET NULL;

--
-- Contraintes pour la table `mouvement_historiques`
--
ALTER TABLE `mouvement_historiques`
  ADD CONSTRAINT `mouvement_historiques_id_mouvement_foreign` FOREIGN KEY (`id_mouvement`) REFERENCES `mouvements` (`id_mouvement`) ON DELETE CASCADE,
  ADD CONSTRAINT `mouvement_historiques_id_utilisateur_foreign` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id_utilisateur`) ON DELETE SET NULL;

--
-- Contraintes pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_id_utilisateur_foreign` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id_utilisateur`) ON DELETE CASCADE;

--
-- Contraintes pour la table `qr_codes`
--
ALTER TABLE `qr_codes`
  ADD CONSTRAINT `qr_codes_id_equipement_foreign` FOREIGN KEY (`id_equipement`) REFERENCES `equipements` (`id_equipement`) ON DELETE CASCADE;

--
-- Contraintes pour la table `role_utilisateur`
--
ALTER TABLE `role_utilisateur`
  ADD CONSTRAINT `role_utilisateur_id_role_foreign` FOREIGN KEY (`id_role`) REFERENCES `roles` (`id_role`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_utilisateur_id_utilisateur_foreign` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id_utilisateur`) ON DELETE CASCADE;

--
-- Contraintes pour la table `services`
--
ALTER TABLE `services`
  ADD CONSTRAINT `services_id_direction_foreign` FOREIGN KEY (`id_direction`) REFERENCES `directions` (`id_direction`) ON DELETE CASCADE;

--
-- Contraintes pour la table `sites`
--
ALTER TABLE `sites`
  ADD CONSTRAINT `sites_id_direction_foreign` FOREIGN KEY (`id_direction`) REFERENCES `directions` (`id_direction`) ON DELETE SET NULL;

--
-- Contraintes pour la table `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `tickets_id_agent_foreign` FOREIGN KEY (`id_agent`) REFERENCES `agents` (`id_agent`) ON DELETE SET NULL,
  ADD CONSTRAINT `tickets_id_direction_foreign` FOREIGN KEY (`id_direction`) REFERENCES `directions` (`id_direction`) ON DELETE SET NULL,
  ADD CONSTRAINT `tickets_id_equipement_foreign` FOREIGN KEY (`id_equipement`) REFERENCES `equipements` (`id_equipement`) ON DELETE SET NULL,
  ADD CONSTRAINT `tickets_id_etat_appareil_avant_foreign` FOREIGN KEY (`id_etat_appareil_avant`) REFERENCES `etat_equipements` (`id_etat`) ON DELETE SET NULL,
  ADD CONSTRAINT `tickets_id_service_foreign` FOREIGN KEY (`id_service`) REFERENCES `services` (`id_service`) ON DELETE SET NULL,
  ADD CONSTRAINT `tickets_id_site_foreign` FOREIGN KEY (`id_site`) REFERENCES `sites` (`id_site`) ON DELETE SET NULL;

--
-- Contraintes pour la table `ticket_commentaires`
--
ALTER TABLE `ticket_commentaires`
  ADD CONSTRAINT `ticket_commentaires_id_ticket_foreign` FOREIGN KEY (`id_ticket`) REFERENCES `tickets` (`id_ticket`) ON DELETE CASCADE,
  ADD CONSTRAINT `ticket_commentaires_id_utilisateur_foreign` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id_utilisateur`) ON DELETE SET NULL;

--
-- Contraintes pour la table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  ADD CONSTRAINT `utilisateurs_id_agent_foreign` FOREIGN KEY (`id_agent`) REFERENCES `agents` (`id_agent`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
