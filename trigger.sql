DELIMITER //

CREATE TRIGGER trg_check_stock_before_insert
BEFORE INSERT ON ligne_vente
FOR EACH ROW
BEGIN
DECLARE v_stock INT;
SELECT quantite_stock INTO v_stock
FROM produit WHERE id_produit = NEW.id_produit;
IF v_stock < NEW.quantite THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT = 'Stock insuffisant pour ce produit';
END IF;
END//

CREATE TRIGGER trg_update_stock_after_insert
AFTER INSERT ON ligne_vente
FOR EACH ROW
BEGIN
UPDATE produit
SET quantite_stock = quantite_stock - NEW.quantite
WHERE id_produit = NEW.id_produit;
END//

CREATE TRIGGER trg_update_facture_statut
AFTER INSERT ON paiement
FOR EACH ROW
BEGIN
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
END//

CREATE TRIGGER trg_reception_commande
AFTER UPDATE ON commande_fournisseur
FOR EACH ROW
BEGIN
IF NEW.statut = 'RECUE' AND OLD.statut <> 'RECUE' THEN
UPDATE produit p
JOIN ligne_commande lc ON lc.id_produit = p.id_produit
SET p.quantite_stock = p.quantite_stock + lc.quantite
WHERE lc.id_commande = NEW.id_commande;
END IF;
END//

DELIMITER ;
