-- Négatif impossible
ALTER TABLE Ressource
    ADD CONSTRAINT chk_stock_positif
    CHECK (stock_ressource >= 0);

-- Le seuil négatif impossible
ALTER TABLE Ressource
    ADD CONSTRAINT chk_seuil_positif
    CHECK (seuil_stock_min >= 0);

ALTER TABLE Ressource
    ADD CONSTRAINT chk_type_ressource
    CHECK (type_ressource IN ('matiere_premiere', 'composant'));

-- Durée d'un cycle >0
ALTER TABLE Recette
    ADD CONSTRAINT chk_duree_cycle
    CHECK (duree_cycle > 0);

ALTER TABLE Machine_
    ADD CONSTRAINT chk_etat_machine
    CHECK (etat_operationnel IN ('active', 'en_panne', 'en_maintenance', 'arretee'));

-- Cadence nominale >0
ALTER TABLE Machine_
    ADD CONSTRAINT chk_cadence
    CHECK (cadence_nominale > 0);

ALTER TABLE Machine_
    ADD CONSTRAINT chk_taux_rendement
    CHECK (taux_rendement_ BETWEEN 0 AND 100);

-- Consommation électrique >0
ALTER TABLE Machine_
    ADD CONSTRAINT chk_consommation
    CHECK (consommation_elec > 0);

ALTER TABLE Machine_
    ADD CONSTRAINT chk_dates_machine
    CHECK (date_derniere_maintenance IS NULL OR date_derniere_maintenance >= date_mise_en_service);

ALTER TABLE Ligne_Production
    ADD CONSTRAINT chk_statut_ligne
    CHECK (statut_ligne IN ('en_marche', 'arretee', 'degradee'));

ALTER TABLE Ligne_Production
    ADD CONSTRAINT chk_priorite
    CHECK (priorite_ligne BETWEEN 1 AND 99);

-- Quantité en entrée >0
ALTER TABLE Necessite
    ADD CONSTRAINT chk_quantite_entree
    CHECK (quantite_entree > 0);

-- Quantité en sortie >0
ALTER TABLE Produit
    ADD CONSTRAINT chk_quantite_sortie
    CHECK (quantite_sortie > 0);

ALTER TABLE Mouvement_Stock
    ADD CONSTRAINT chk_type_mouvement
    CHECK (type_mouvement_ IN ('entree', 'sortie'));

-- Quantité de mouvement >0
ALTER TABLE Mouvement_Stock
    ADD CONSTRAINT chk_quantite_mouvement
    CHECK (quantite_mouvement > 0);
