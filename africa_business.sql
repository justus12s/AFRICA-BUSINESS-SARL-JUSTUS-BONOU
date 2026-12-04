-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost
-- Généré le : ven. 04 déc. 2026 à 17:52
-- Version du serveur : 10.11.19-MariaDB
-- Version de PHP : 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `africa_business`
--

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

CREATE TABLE `client` (
  `id_client` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(100) DEFAULT NULL,
  `adresse` varchar(150) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `client`
--

INSERT INTO `client` (`id_client`, `nom`, `prenom`, `adresse`, `telephone`, `email`) VALUES
(1, 'SARL TECH+', '-', 'Bamako', '70000001', 'tech@mail.com'),
(2, 'MARTIN', 'Paul', 'Bamako', '70000002', 'paul@mail.com'),
(3, 'SANGARE', 'Aminata', 'Bamako', '70000003', 'amina@mail.com'),
(4, 'BAMBA', 'Seydou', 'Bamako', '70000004', 'seydou@mail.com'),
(5, 'TRAORE', 'Aicha', 'Bamako', '70000005', 'aicha@mail.com');

-- --------------------------------------------------------

--
-- Structure de la table `commande_fournisseur`
--

CREATE TABLE `commande_fournisseur` (
  `id_commande` int(11) NOT NULL,
  `date_commande` datetime NOT NULL DEFAULT current_timestamp(),
  `statut` enum('EN_COURS','RECUE','ANNULEE') NOT NULL DEFAULT 'EN_COURS',
  `id_fournisseur` int(11) NOT NULL,
  `id_employe` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déclencheurs `commande_fournisseur`
--
DELIMITER $$
CREATE TRIGGER `trg_reception_commande` AFTER UPDATE ON `commande_fournisseur` FOR EACH ROW BEGIN
		IF NEW.statut = 'RECUE' AND OLD.statut <> 'RECUE' THEN
		UPDATE produit p
		JOIN ligne_commande lc ON lc.id_produit = p.id_produit
		SET p.quantite_stock = p.quantite_stock + lc.quantite
		WHERE lc.id_commande = NEW.id_commande;
		END IF;
		END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Structure de la table `employe`
--

CREATE TABLE `employe` (
  `id_employe` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `adresse` varchar(150) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `fonction` varchar(50) DEFAULT NULL,
  `id_service` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `employe`
--

INSERT INTO `employe` (`id_employe`, `nom`, `prenom`, `adresse`, `telephone`, `fonction`, `id_service`) VALUES
(1, 'KONE', 'Ali', 'Bamako', '76000001', 'Directeur', 1),
(2, 'DIALLO', 'Fatou', 'Bamako', '76000002', 'Commercial', 2),
(3, 'TRAORE', 'Moussa', 'Bamako', '76000003', 'Commercial', 2),
(4, 'SISSOKO', 'Awa', 'Bamako', '76000004', 'Magasinier', 4),
(5, 'COULIBALY', 'Ibrahim', 'Bamako', '76000005', 'Comptable', 5),
(6, 'KEITA', 'Mariam', 'Bamako', '76000006', 'RH', 6);

-- --------------------------------------------------------

--
-- Structure de la table `facture`
--

CREATE TABLE `facture` (
  `id_facture` int(11) NOT NULL,
  `numero_facture` varchar(30) NOT NULL,
  `date_facture` datetime NOT NULL DEFAULT current_timestamp(),
  `montant_total` decimal(12,2) NOT NULL,
  `statut` enum('IMPAYEE','PARTIELLE','PAYEE') NOT NULL DEFAULT 'IMPAYEE',
  `id_vente` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `facture`
--

INSERT INTO `facture` (`id_facture`, `numero_facture`, `date_facture`, `montant_total`, `statut`, `id_vente`) VALUES
(1, 'FAC-2024-001', '2024-01-10 00:00:00', 925500.00, 'PAYEE', 1),
(2, 'FAC-2024-002', '2024-01-15 00:00:00', 550000.00, 'PARTIELLE', 2),
(3, 'FAC-2024-003', '2024-02-05 00:00:00', 182000.00, 'IMPAYEE', 3),
(4, 'FAC-2024-004', '2024-02-20 00:00:00', 1392500.00, 'PARTIELLE', 4),
(5, 'FAC-2024-005', '2024-03-12 00:00:00', 462000.00, 'PAYEE', 5);

-- --------------------------------------------------------

--
-- Structure de la table `fournisseur`
--

CREATE TABLE `fournisseur` (
  `id_fournisseur` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `adresse` varchar(150) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `fournisseur`
--

INSERT INTO `fournisseur` (`id_fournisseur`, `nom`, `adresse`, `telephone`, `email`) VALUES
(1, 'HP Afrique', 'Dakar', '3300000001', 'hp@mail.com'),
(2, 'Logitech Import', 'Abidjan', '3300000002', 'logi@mail.com'),
(3, 'Dell Distribution', 'Casablanca', '3300000003', 'dell@mail.com');

-- --------------------------------------------------------

--
-- Structure de la table `ligne_commande`
--

CREATE TABLE `ligne_commande` (
  `id_commande` int(11) NOT NULL,
  `id_produit` int(11) NOT NULL,
  `quantite` int(11) NOT NULL,
  `prix_unitaire` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `ligne_vente`
--

CREATE TABLE `ligne_vente` (
  `id_vente` int(11) NOT NULL,
  `id_produit` int(11) NOT NULL,
  `quantite` int(11) NOT NULL,
  `prix_unitaire` decimal(12,2) NOT NULL
) ;

--
-- Déchargement des données de la table `ligne_vente`
--

INSERT INTO `ligne_vente` (`id_vente`, `id_produit`, `quantite`, `prix_unitaire`) VALUES
(1, 1, 2, 450000.00),
(1, 2, 3, 8500.00),
(2, 3, 1, 550000.00),
(3, 2, 2, 8500.00),
(3, 5, 1, 165000.00),
(4, 1, 3, 450000.00),
(4, 2, 5, 8500.00),
(5, 1, 1, 450000.00),
(5, 4, 2, 12000.00);

--
-- Déclencheurs `ligne_vente`
--
DELIMITER $$
CREATE TRIGGER `trg_check_stock_before_insert` BEFORE INSERT ON `ligne_vente` FOR EACH ROW BEGIN
		DECLARE v_stock INT;
		SELECT quantite_stock INTO v_stock
		FROM produit WHERE id_produit = NEW.id_produit;
		IF v_stock < NEW.quantite THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Stock insuffisant pour ce produit';
		END IF;
		END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_update_stock_after_insert` AFTER INSERT ON `ligne_vente` FOR EACH ROW BEGIN
		UPDATE produit
		SET quantite_stock = quantite_stock - NEW.quantite
		WHERE id_produit = NEW.id_produit;
		END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Structure de la table `paiement`
--

CREATE TABLE `paiement` (
  `id_paiement` int(11) NOT NULL,
  `date_paiement` datetime NOT NULL DEFAULT current_timestamp(),
  `montant` decimal(12,2) NOT NULL,
  `mode_paiement` enum('ESPECES','VIREMENT','CHEQUE','MOBILE') NOT NULL,
  `id_facture` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `paiement`
--

INSERT INTO `paiement` (`id_paiement`, `date_paiement`, `montant`, `mode_paiement`, `id_facture`) VALUES
(1, '2024-01-11 00:00:00', 925500.00, 'VIREMENT', 1),
(2, '2024-01-20 00:00:00', 200000.00, 'ESPECES', 2),
(3, '2024-02-21 00:00:00', 500000.00, 'VIREMENT', 4),
(4, '2024-03-13 00:00:00', 462000.00, 'MOBILE', 5);

--
-- Déclencheurs `paiement`
--
DELIMITER $$
CREATE TRIGGER `trg_update_facture_statut` AFTER INSERT ON `paiement` FOR EACH ROW BEGIN
		DECLARE v_paye DECIMAL(12,2);
		DECLARE v_total DECIMAL(12,2);
		SELECT IFNULL(SUM(montant),0) INTO v_paye
		FROM paiement WHERE id_facture = NEW.id_facture;
		SELECT montant_total INTO v_total
		FROM facture WHERE id_facture = NEW.id_facture;
		IF v_paye >= v_total THEN
		UPDATE facture SET statut='PAYEE'
		WHERE id_facture = NEW.id_facture;
		ELSEIF v_paye > 0 THEN
		UPDATE facture SET statut='PARTIELLE'
		WHERE id_facture = NEW.id_facture;
		END IF;
		END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Structure de la table `produit`
--

CREATE TABLE `produit` (
  `id_produit` int(11) NOT NULL,
  `designation` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `prix_achat` decimal(12,2) DEFAULT NULL,
  `prix_vente` decimal(12,2) NOT NULL,
  `quantite_stock` int(11) NOT NULL DEFAULT 0,
  `seuil_alerte` int(11) NOT NULL DEFAULT 5,
  `id_fournisseur` int(11) DEFAULT NULL
) ;

--
-- Déchargement des données de la table `produit`
--

INSERT INTO `produit` (`id_produit`, `designation`, `description`, `prix_achat`, `prix_vente`, `quantite_stock`, `seuil_alerte`, `id_fournisseur`) VALUES
(1, 'Ordinateur HP 15', 'PC portable i5', 350000.00, 450000.00, 20, 5, 1),
(2, 'Souris Logitech M90', 'Souris filaire', 5000.00, 8500.00, 100, 10, 2),
(3, 'Ordinateur Dell 14', 'PC portable i7', 420000.00, 550000.00, 15, 5, 3),
(4, 'Clavier Logitech K120', 'Clavier AZERTY', 7000.00, 12000.00, 80, 10, 2),
(5, 'Imprimante HP Laser', 'Imprimante laser', 120000.00, 165000.00, 10, 3, 1),
(6, 'Onduleur APC', 'Onduleur 650VA', 40000.00, 60000.00, 12, 4, 1);

-- --------------------------------------------------------

--
-- Structure de la table `service`
--

CREATE TABLE `service` (
  `id_service` int(11) NOT NULL,
  `nom_service` varchar(50) NOT NULL,
  `responsabilite` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `service`
--

INSERT INTO `service` (`id_service`, `nom_service`, `responsabilite`) VALUES
(1, 'Direction Generale', 'Superviser l\'entreprise'),
(2, 'Commercial', 'Gestion des clients et des ventes'),
(3, 'Achats', 'Approvisionnement en marchandises'),
(4, 'Magasin', 'Gestion des produits et des stocks'),
(5, 'Comptabilite', 'Gestion des paiements et des recettes'),
(6, 'RH', 'Gestion des employes');

-- --------------------------------------------------------

--
-- Structure de la table `utilisateur`
--

CREATE TABLE `utilisateur` (
  `id_utilisateur` int(11) NOT NULL,
  `login` varchar(50) NOT NULL,
  `mot_de_passe` varchar(255) NOT NULL,
  `role` enum('ADMIN','DG','COMMERCIAL','MAGASINIER','COMPTABLE','RH') NOT NULL,
  `actif` tinyint(1) DEFAULT 1,
  `id_employe` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `utilisateur`
--

INSERT INTO `utilisateur` (`id_utilisateur`, `login`, `mot_de_passe`, `role`, `actif`, `id_employe`) VALUES
(1, 'admin', '$2y$10$hash_admin', 'ADMIN', 1, NULL),
(2, 'dg', '$2y$10$hash_dg', 'DG', 1, 1),
(3, 'com1', '$2y$10$hash_com1', 'COMMERCIAL', 1, 2),
(4, 'com2', '$2y$10$hash_com2', 'COMMERCIAL', 1, 3),
(5, 'magasin', '$2y$10$hash_mag', 'MAGASINIER', 1, 4),
(6, 'compta', '$2y$10$hash_cpt', 'COMPTABLE', 1, 5),
(7, 'rh', '$2y$10$hash_rh', 'RH', 1, 6);

-- --------------------------------------------------------

--
-- Structure de la table `vente`
--

CREATE TABLE `vente` (
  `id_vente` int(11) NOT NULL,
  `date_vente` datetime NOT NULL DEFAULT current_timestamp(),
  `id_client` int(11) NOT NULL,
  `id_employe` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `vente`
--

INSERT INTO `vente` (`id_vente`, `date_vente`, `id_client`, `id_employe`) VALUES
(1, '2024-01-10 10:00:00', 1, 2),
(2, '2024-01-15 11:30:00', 2, 3),
(3, '2024-02-05 09:15:00', 3, 2),
(4, '2024-02-20 14:00:00', 1, 3),
(5, '2024-03-12 16:20:00', 4, 2);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `v_alertes_stock`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `v_alertes_stock` (
`id_produit` int(11)
,`designation` varchar(100)
,`quantite_stock` int(11)
,`seuil_alerte` int(11)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `v_chiffre_affaires_mensuel`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `v_chiffre_affaires_mensuel` (
`periode` varchar(7)
,`chiffre_affaires` decimal(44,2)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `v_factures_impayees`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `v_factures_impayees` (
`id_facture` int(11)
,`numero_facture` varchar(30)
,`montant_total` decimal(12,2)
,`statut` enum('IMPAYEE','PARTIELLE','PAYEE')
,`total_paye` decimal(34,2)
,`reste_a_payer` decimal(35,2)
);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`id_client`),
  ADD KEY `idx_client_nom` (`nom`);

--
-- Index pour la table `commande_fournisseur`
--
ALTER TABLE `commande_fournisseur`
  ADD PRIMARY KEY (`id_commande`),
  ADD KEY `fk_cmd_fourn` (`id_fournisseur`),
  ADD KEY `fk_cmd_employe` (`id_employe`);

--
-- Index pour la table `employe`
--
ALTER TABLE `employe`
  ADD PRIMARY KEY (`id_employe`),
  ADD KEY `fk_employe_service` (`id_service`);

--
-- Index pour la table `facture`
--
ALTER TABLE `facture`
  ADD PRIMARY KEY (`id_facture`),
  ADD UNIQUE KEY `numero_facture` (`numero_facture`),
  ADD UNIQUE KEY `id_vente` (`id_vente`);

--
-- Index pour la table `fournisseur`
--
ALTER TABLE `fournisseur`
  ADD PRIMARY KEY (`id_fournisseur`);

--
-- Index pour la table `ligne_commande`
--
ALTER TABLE `ligne_commande`
  ADD PRIMARY KEY (`id_commande`,`id_produit`),
  ADD KEY `fk_lc_produit` (`id_produit`);

--
-- Index pour la table `ligne_vente`
--
ALTER TABLE `ligne_vente`
  ADD PRIMARY KEY (`id_vente`,`id_produit`),
  ADD KEY `fk_lv_produit` (`id_produit`);

--
-- Index pour la table `paiement`
--
ALTER TABLE `paiement`
  ADD PRIMARY KEY (`id_paiement`),
  ADD KEY `fk_paiement_facture` (`id_facture`);

--
-- Index pour la table `produit`
--
ALTER TABLE `produit`
  ADD PRIMARY KEY (`id_produit`),
  ADD KEY `fk_produit_fournisseur` (`id_fournisseur`);

--
-- Index pour la table `service`
--
ALTER TABLE `service`
  ADD PRIMARY KEY (`id_service`),
  ADD UNIQUE KEY `nom_service` (`nom_service`);

--
-- Index pour la table `utilisateur`
--
ALTER TABLE `utilisateur`
  ADD PRIMARY KEY (`id_utilisateur`),
  ADD UNIQUE KEY `login` (`login`),
  ADD UNIQUE KEY `id_employe` (`id_employe`);

--
-- Index pour la table `vente`
--
ALTER TABLE `vente`
  ADD PRIMARY KEY (`id_vente`),
  ADD KEY `fk_vente_client` (`id_client`),
  ADD KEY `fk_vente_employe` (`id_employe`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `client`
--
ALTER TABLE `client`
  MODIFY `id_client` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `commande_fournisseur`
--
ALTER TABLE `commande_fournisseur`
  MODIFY `id_commande` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `employe`
--
ALTER TABLE `employe`
  MODIFY `id_employe` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `facture`
--
ALTER TABLE `facture`
  MODIFY `id_facture` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `fournisseur`
--
ALTER TABLE `fournisseur`
  MODIFY `id_fournisseur` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `paiement`
--
ALTER TABLE `paiement`
  MODIFY `id_paiement` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `produit`
--
ALTER TABLE `produit`
  MODIFY `id_produit` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `service`
--
ALTER TABLE `service`
  MODIFY `id_service` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `utilisateur`
--
ALTER TABLE `utilisateur`
  MODIFY `id_utilisateur` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `vente`
--
ALTER TABLE `vente`
  MODIFY `id_vente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

-- --------------------------------------------------------

--
-- Structure de la vue `v_alertes_stock`
--
DROP TABLE IF EXISTS `v_alertes_stock`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_alertes_stock`  AS SELECT `produit`.`id_produit` AS `id_produit`, `produit`.`designation` AS `designation`, `produit`.`quantite_stock` AS `quantite_stock`, `produit`.`seuil_alerte` AS `seuil_alerte` FROM `produit` WHERE `produit`.`quantite_stock` <= `produit`.`seuil_alerte` ;

-- --------------------------------------------------------

--
-- Structure de la vue `v_chiffre_affaires_mensuel`
--
DROP TABLE IF EXISTS `v_chiffre_affaires_mensuel`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_chiffre_affaires_mensuel`  AS SELECT date_format(`v`.`date_vente`,'%Y-%m') AS `periode`, sum(`lv`.`quantite` * `lv`.`prix_unitaire`) AS `chiffre_affaires` FROM (`vente` `v` join `ligne_vente` `lv` on(`v`.`id_vente` = `lv`.`id_vente`)) GROUP BY date_format(`v`.`date_vente`,'%Y-%m') ORDER BY date_format(`v`.`date_vente`,'%Y-%m') ASC ;

-- --------------------------------------------------------

--
-- Structure de la vue `v_factures_impayees`
--
DROP TABLE IF EXISTS `v_factures_impayees`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_factures_impayees`  AS SELECT `f`.`id_facture` AS `id_facture`, `f`.`numero_facture` AS `numero_facture`, `f`.`montant_total` AS `montant_total`, `f`.`statut` AS `statut`, ifnull(sum(`p`.`montant`),0) AS `total_paye`, `f`.`montant_total`- ifnull(sum(`p`.`montant`),0) AS `reste_a_payer` FROM (`facture` `f` left join `paiement` `p` on(`f`.`id_facture` = `p`.`id_facture`)) GROUP BY `f`.`id_facture`, `f`.`numero_facture`, `f`.`montant_total`, `f`.`statut` HAVING `reste_a_payer` > 0 ;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `commande_fournisseur`
--
ALTER TABLE `commande_fournisseur`
  ADD CONSTRAINT `fk_cmd_employe` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`),
  ADD CONSTRAINT `fk_cmd_fourn` FOREIGN KEY (`id_fournisseur`) REFERENCES `fournisseur` (`id_fournisseur`);

--
-- Contraintes pour la table `employe`
--
ALTER TABLE `employe`
  ADD CONSTRAINT `fk_employe_service` FOREIGN KEY (`id_service`) REFERENCES `service` (`id_service`);

--
-- Contraintes pour la table `facture`
--
ALTER TABLE `facture`
  ADD CONSTRAINT `fk_facture_vente` FOREIGN KEY (`id_vente`) REFERENCES `vente` (`id_vente`);

--
-- Contraintes pour la table `ligne_commande`
--
ALTER TABLE `ligne_commande`
  ADD CONSTRAINT `fk_lc_cmd` FOREIGN KEY (`id_commande`) REFERENCES `commande_fournisseur` (`id_commande`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_lc_produit` FOREIGN KEY (`id_produit`) REFERENCES `produit` (`id_produit`);

--
-- Contraintes pour la table `ligne_vente`
--
ALTER TABLE `ligne_vente`
  ADD CONSTRAINT `fk_lv_produit` FOREIGN KEY (`id_produit`) REFERENCES `produit` (`id_produit`),
  ADD CONSTRAINT `fk_lv_vente` FOREIGN KEY (`id_vente`) REFERENCES `vente` (`id_vente`) ON DELETE CASCADE;

--
-- Contraintes pour la table `paiement`
--
ALTER TABLE `paiement`
  ADD CONSTRAINT `fk_paiement_facture` FOREIGN KEY (`id_facture`) REFERENCES `facture` (`id_facture`);

--
-- Contraintes pour la table `produit`
--
ALTER TABLE `produit`
  ADD CONSTRAINT `fk_produit_fournisseur` FOREIGN KEY (`id_fournisseur`) REFERENCES `fournisseur` (`id_fournisseur`);

--
-- Contraintes pour la table `utilisateur`
--
ALTER TABLE `utilisateur`
  ADD CONSTRAINT `fk_user_employe` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`);

--
-- Contraintes pour la table `vente`
--
ALTER TABLE `vente`
  ADD CONSTRAINT `fk_vente_client` FOREIGN KEY (`id_client`) REFERENCES `client` (`id_client`),
  ADD CONSTRAINT `fk_vente_employe` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
