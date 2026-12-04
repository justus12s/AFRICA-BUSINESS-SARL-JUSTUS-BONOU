CREATE VIEW v_alertes_stock AS
		SELECT id_produit, designation, quantite_stock, seuil_alerte
		FROM produit
		WHERE quantite_stock <= seuil_alerte;
		
		CREATE VIEW v_factures_impayees AS
		SELECT f.id_facture, f.numero_facture, f.montant_total, f.statut,
		IFNULL(SUM(p.montant),0) AS total_paye,
		f.montant_total - IFNULL(SUM(p.montant),0) AS reste_a_payer
		FROM facture f
		LEFT JOIN paiement p ON f.id_facture = p.id_facture
		GROUP BY f.id_facture, f.numero_facture, f.montant_total, f.statut
		HAVING reste_a_payer > 0;
		
		CREATE VIEW v_chiffre_affaires_mensuel AS
		SELECT DATE_FORMAT(v.date_vente,'%Y-%m') AS periode,
		SUM(lv.quantite * lv.prix_unitaire) AS chiffre_affaires
		FROM vente v
		JOIN ligne_vente lv ON v.id_vente = lv.id_vente
		GROUP BY periode
		ORDER BY periode;
