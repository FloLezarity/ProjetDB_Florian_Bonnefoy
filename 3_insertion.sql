INSERT INTO Ressource(nom_ressource,type_ressource,unite_ressource,stock_ressource,seuil_stock_min)VALUES
('Minerai de Fer','matiere_premiere','unité',500.00,100.00),
('Minerai de Cuivre','matiere_premiere','unité',400.00,80.00),
('Minerai de Calcaire','matiere_premiere','unité',300.00,50.00),
('Charbon','matiere_premiere','unité',350.00,60.00),
('Eau','matiere_premiere','litre',1000.00,200.00),
('Lingot de Fer','composant','unité',200.00,50.00),
('Lingot de Cuivre','composant','unité',150.00,40.00),
('Plaque de Fer','composant','unité',100.00,20.00),
('Tige de Fer','composant','unité',120.00,25.00),
('Vis','composant','unité',300.00,60.00),
('Fil de Cuivre','composant','unité',180.00,35.00),
('Cable','composant','unité',90.00,20.00),
('Rotor','composant','unité',40.00,10.00),
('Stator','composant','unité',35.00,10.00),
('Moteur','composant','unité',20.00,5.00);

INSERT INTO Recette(nom_recette,duree_cycle,est_alternative)VALUES
('Fonte de Fer',4,FALSE),
('Fonte de Cuivre',4,FALSE),
('Fabrication Plaque Fer',6,FALSE),
('Fabrication Tige Fer',4,FALSE),
('Fabrication Vis',6,FALSE),
('Fabrication Fil Cuivre',4,FALSE),
('Fabrication Cable',4,FALSE),
('Fabrication Rotor',15,FALSE),
('Fabrication Stator',12,FALSE),
('Assemblage Moteur',20,FALSE);

INSERT INTO Ligne_Production(nom_ligne,description_ligne,statut_ligne,priorite_ligne,id_ressource)VALUES
('Ligne Fer','Production de lingots et composants en fer','en_marche',1,6),
('Ligne Cuivre','Production de lingots et composants en cuivre','en_marche',2,7),
('Ligne Rotation','Production de rotors et stators','en_marche',3,13),
('Ligne Moteur','Assemblage final des moteurs','en_marche',4,15);

INSERT INTO Machine_(id_machine,nom_machine,type_machine,etat_operationnel,cadence_nominale,taux_rendement_,consommation_elec,date_mise_en_service,date_derniere_maintenance,id_ligne)VALUES
('M001','Fonderie-F1','Fonderie','active',1.50,100.00,16.00,'2024-01-10','2025-01-10',1),
('M002','Fonderie-F2','Fonderie','active',1.50,95.00,16.00,'2024-01-10','2025-02-15',1),
('M003','Constructeur-C1','Constructeur','active',1.00,100.00,4.00,'2024-02-01','2025-01-20',1),
('M004','Constructeur-C2','Constructeur','active',1.00,90.00,4.00,'2024-02-01','2025-03-01',1),
('M005','Constructeur-C3','Constructeur','en_maintenance',1.00,75.00,4.00,'2024-03-15','2025-03-10',1),
('M006','Fonderie-C1','Fonderie','active',1.50,100.00,16.00,'2024-01-15','2025-01-15',2),
('M007','Constructeur-C4','Constructeur','active',1.00,100.00,4.00,'2024-02-10','2025-02-10',2),
('M008','Constructeur-C5','Constructeur','active',1.00,85.00,4.00,'2024-02-10','2025-03-05',2),
('M009','Assembleur-A1','Assembleur','active',0.75,100.00,15.00,'2024-03-01','2025-02-20',3),
('M010','Assembleur-A2','Assembleur','active',0.75,95.00,15.00,'2024-03-01','2025-03-01',3),
('M011','Assembleur-A3','Assembleur','en_panne',0.75,0.00,15.00,'2024-03-01','2025-03-12',3),
('M012','Assembleur-A4','Assembleur','active',0.50,100.00,55.00,'2024-04-01','2025-02-28',4);

INSERT INTO Necessite(id_ressource,id_recette,quantite_entree)VALUES
--Fonte de Fer: 30 minerai de fer → lingots
(1,1,30.00),
--Fonte de Cuivre: 30 minerai de cuivre → lingots
(2,2,30.00),
--Plaque de Fer : 3 lingots de fer
(6,3,3.00),
--Tige de Fer : 1 lingot de fer
(6,4,1.00),
--Vis : 1 tige de fer
(9,5,1.00),
--Fil de Cuivre : 1 lingot de cuivre
(7,6,1.00),
--Cable : 2 fils de cuivre
(11,7,2.00),
--Rotor : 5 tiges de fer + 25 vis
(9,8,5.00),
(10,8,25.00),
--Stator : 3 plaques de fer + 8 cables
(8,9,3.00),
(12,9,8.00),
--Moteur : 2 rotors + 2 stators
(13,10,2.00),
(14,10,2.00);

INSERT INTO Produit(id_ressource,id_recette,id_machine,quantite_sortie)VALUES
(6,1,'M001',15.00),
(7,2,'M006',15.00),
(8,3,'M003',2.00),
(9,4,'M004',4.00),
(10,5,'M003',4.00),
(11,6,'M007',2.00),
(12,7,'M008',1.00),
(13,8,'M009',1.00),
(14,9,'M010',1.00),
(15,10,'M012',1.00);

INSERT INTO Composee_de(id_ressource,id_ressource_1)VALUES
(6,1),
(7,2),
(8,6),
(9,6),
(10,9),
(11,7),
(12,11),
(13,9),
(13,10),
(14,8),
(14,12),
(15,13),
(15,14);

INSERT INTO Affecte(id_recette,id_machine,id_ligne)VALUES
(1,'M001',1),
(1,'M002',1),
(3,'M003',1),
(4,'M004',1),
(5,'M003',1),
(2,'M006',2),
(6,'M007',2),
(7,'M008',2),
(8,'M009',3),
(9,'M010',3),
(10,'M012',4);

INSERT INTO Mouvement_Stock(date_heure_mouvement,type_mouvement_,Origine_mouvement_,motif_mouvement,quantite_mouvement,id_ressource)VALUES
('2025-01-0108:00:00','entree','approvisionnement','Livraisoninitialeminerai defer',500.00,1),
('2025-01-0108:30:00','entree','approvisionnement','Livraisoninitialeminerai decuivre',400.00,2),
('2025-01-0209:00:00','entree','M001','Productionlingots defer',150.00,6),
('2025-01-0209:00:00','sortie','M001','Consommationminerai defer',300.00,1),
('2025-01-0210:00:00','entree','M006','Productionlingots decuivre',120.00,7),
('2025-01-0210:00:00','sortie','M006','Consommationminerai decuivre',240.00,2),
('2025-01-0308:00:00','entree','M003','Productionplaques defer',60.00,8),
('2025-01-0308:00:00','sortie','M003','Consommationlingots deferplaques',90.00,6),
('2025-01-0309:00:00','entree','M004','Productiontiges defer',80.00,9),
('2025-01-0309:00:00','sortie','M004','Consommationlingots defertiges',20.00,6),
('2025-01-0408:00:00','entree','M003','Productionvis',200.00,10),
('2025-01-0408:00:00','sortie','M003','Consommationtiges defervis',50.00,9),
('2025-01-0410:00:00','entree','M007','Productionfils decuivre',120.00,11),
('2025-01-0410:00:00','sortie','M007','Consommationlingots decuivre',60.00,7),
('2025-01-0508:00:00','entree','M008','Productioncables',50.00,12),
('2025-01-0508:00:00','sortie','M008','Consommationfils decuivrecables',100.00,11),
('2025-01-0608:00:00','entree','M009','Productionrotors',20.00,13),
('2025-01-0608:00:00','sortie','M009','Consommationtigesetvisrotors',50.00,9),
('2025-01-0708:00:00','entree','M010','Productionstators',15.00,14),
('2025-01-0710:00:00','entree','M012','Productionmoteurs',8.00,15);