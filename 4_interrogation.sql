SELECT nom_ressource, type_ressource, stock_ressource, seuil_stock_min
FROM Ressource
ORDER BY stock_ressource ASC;

SELECT nom_ressource, stock_ressource, seuil_stock_min
FROM Ressource
WHERE stock_ressource < seuil_stock_min
ORDER BY stock_ressource ASC;

SELECT id_machine, nom_machine, type_machine, cadence_nominale, taux_rendement_
FROM Machine_
WHERE etat_operationnel = 'active'
ORDER BY cadence_nominale DESC;

SELECT DISTINCT type_machine
FROM Machine_
ORDER BY type_machine;

SELECT nom_recette, duree_cycle, est_alternative
FROM Recette
WHERE nom_recette LIKE '%Fer%'
ORDER BY duree_cycle ASC;

SELECT id_machine, nom_machine, taux_rendement_, etat_operationnel
FROM Machine_
WHERE taux_rendement_ BETWEEN 80 AND 100
ORDER BY taux_rendement_ DESC;

SELECT date_heure_mouvement, Origine_mouvement_, motif_mouvement, quantite_mouvement
FROM Mouvement_Stock
WHERE type_mouvement_ = 'entree'
AND date_heure_mouvement BETWEEN '2025-01-01' AND '2025-01-31'
ORDER BY date_heure_mouvement ASC;

SELECT nom_ressource, unite_ressource, stock_ressource
FROM Ressource
WHERE type_ressource = 'composant'
AND stock_ressource > 50
ORDER BY stock_ressource DESC;

-- ================================================================================================================== --

SELECT type_ressource, SUM(stock_ressource) AS stock_total
FROM Ressource
GROUP BY type_ressource;

SELECT type_machine, COUNT(*) AS nb_machines
FROM Machine_
GROUP BY type_machine
HAVING COUNT(*) > 2;

SELECT lp.nom_ligne, ROUND(AVG(m.taux_rendement_), 2) AS rendement_moyen
FROM Machine_ m
JOIN Ligne_Production lp ON m.id_ligne = lp.id_ligne
GROUP BY lp.nom_ligne
ORDER BY rendement_moyen DESC;

SELECT r.nom_ressource,
       SUM(CASE WHEN ms.type_mouvement_ = 'entree' THEN ms.quantite_mouvement ELSE 0 END) AS total_entree,
       SUM(CASE WHEN ms.type_mouvement_ = 'sortie' THEN ms.quantite_mouvement ELSE 0 END) AS total_sortie
FROM Mouvement_Stock ms
JOIN Ressource r ON ms.id_ressource = r.id_ressource
GROUP BY r.nom_ressource
ORDER BY total_entree DESC;

SELECT AVG(duree_cycle) AS duree_moyenne, MIN(duree_cycle) AS duree_min, MAX(duree_cycle) AS duree_max
FROM Recette
HAVING AVG(duree_cycle) > 5;

SELECT lp.nom_ligne, COUNT(DISTINCT a.id_recette) AS nb_recettes
FROM Affecte a
JOIN Ligne_Production lp ON a.id_ligne = lp.id_ligne
GROUP BY lp.nom_ligne
ORDER BY nb_recettes DESC;

-- ================================================================================================================== --

SELECT m.id_machine, m.nom_machine, m.type_machine, m.etat_operationnel, lp.nom_ligne
FROM Machine_ m
JOIN Ligne_Production lp ON m.id_ligne = lp.id_ligne
ORDER BY lp.nom_ligne, m.id_machine;

SELECT r.nom_recette, res.nom_ressource, n.quantite_entree, res.unite_ressource
FROM Necessite n
JOIN Recette r ON n.id_recette = r.id_recette
JOIN Ressource res ON n.id_ressource = res.id_ressource
ORDER BY r.nom_recette, res.nom_ressource;

SELECT rec.nom_recette, res.nom_ressource, p.quantite_sortie, m.nom_machine
FROM Produit p
JOIN Recette rec ON p.id_recette = rec.id_recette
JOIN Ressource res ON p.id_ressource = res.id_ressource
JOIN Machine_ m ON p.id_machine = m.id_machine
ORDER BY rec.nom_recette;

SELECT lp.nom_ligne, lp.statut_ligne, lp.priorite_ligne, r.nom_ressource AS composant_cible
FROM Ligne_Production lp
LEFT JOIN Ressource r ON lp.id_ressource = r.id_ressource
ORDER BY lp.priorite_ligne;

SELECT lp.nom_ligne, m.nom_machine, m.type_machine, rec.nom_recette, rec.duree_cycle
FROM Affecte a
JOIN Ligne_Production lp ON a.id_ligne = lp.id_ligne
JOIN Machine_ m ON a.id_machine = m.id_machine
JOIN Recette rec ON a.id_recette = rec.id_recette
ORDER BY lp.nom_ligne, m.nom_machine;

SELECT ms.date_heure_mouvement, r.nom_ressource, ms.type_mouvement_,
       ms.quantite_mouvement, ms.Origine_mouvement_, ms.motif_mouvement
FROM Mouvement_Stock ms
JOIN Ressource r ON ms.id_ressource = r.id_ressource
ORDER BY ms.date_heure_mouvement DESC;

-- ================================================================================================================== --

SELECT nom_ressource, type_ressource, stock_ressource
FROM Ressource
WHERE id_ressource IN (
    SELECT DISTINCT id_ressource FROM Necessite
)
ORDER BY nom_ressource;

SELECT nom_ressource, type_ressource
FROM Ressource
WHERE id_ressource NOT IN (
    SELECT DISTINCT id_ressource FROM Produit
)
ORDER BY nom_ressource;

SELECT id_machine, nom_machine, taux_rendement_
FROM Machine_
WHERE taux_rendement_ > ALL (
    SELECT AVG(taux_rendement_)
    FROM Machine_
    GROUP BY id_ligne
)
ORDER BY taux_rendement_ DESC;

SELECT lp.nom_ligne, lp.statut_ligne
FROM Ligne_Production lp
WHERE EXISTS (
    SELECT 1 FROM Machine_ m
    WHERE m.id_ligne = lp.id_ligne
    AND m.etat_operationnel = 'active'
)
ORDER BY lp.nom_ligne;

SELECT DISTINCT r.nom_recette
FROM Recette r
WHERE NOT EXISTS (
    SELECT 1 FROM Necessite n
    JOIN Ressource res ON n.id_ressource = res.id_ressource
    WHERE n.id_recette = r.id_recette
    AND res.stock_ressource >= res.seuil_stock_min
)
ORDER BY r.nom_recette;

SELECT nom_ressource, type_ressource, stock_ressource
FROM Ressource
WHERE stock_ressource < ANY (
    SELECT stock_ressource FROM Ressource
    WHERE type_ressource = 'matiere_premiere'
)
AND type_ressource = 'composant'
ORDER BY stock_ressource ASC;
