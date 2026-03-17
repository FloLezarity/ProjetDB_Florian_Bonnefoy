Mini-Projet TI404

# Membres du groupe
Bonnefoy Florian

# Gestion d'une usine automatisée (inspiré de Satisfactory)

## Présentation

Ce projet applique la méthode MERISE pour concevoir et développer une base de données de gestion industrielle d'une usine automatisée, inspirée du jeu Satisfactory. Il couvre la gestion des ressources, des recettes de fabrication, des machines, des lignes de production et des mouvements de stock.


## Partie 1 : Analyse des besoins et MCD

### I. Prompt utilisé

Tu travailles dans le domaine de la gestion industrielle d'une usine automatisée. Ton organisation a comme activité de gérer la production de composants industriels à partir de matières premières, en automatisant les lignes de fabrication et en suivant les stocks de ressources. C'est une organisation comme une usine de production automatisée, inspirée du jeu Satisfactory (Coffee Stain Studios), ou d'une usine de fabrication en flux tendu. Les données concernent les ressources (matières premières et composants fabriqués), les recettes de fabrication, les machines de production, les lignes de production et les mouvements de stock. Inspire-toi du wiki officiel de Satisfactory : https://satisfactory.wiki.gg/wiki/Satisfactory_Wiki

Ton organisation veut appliquer MERISE pour concevoir un système d'information. Tu es chargé de la partie analyse, c'est-à-dire de collecter les besoins auprès de l'entreprise. Elle a fait appel à un étudiant en ingénierie informatique pour réaliser ce projet, tu dois lui fournir les informations nécessaires pour qu'il applique ensuite lui-même les étapes suivantes de conception et développement de la base de données.

D'abord, établis les règles de gestions des données de ton organisation, sous la forme d'une liste à puce. Elle doit correspondre aux informations que fournit quelqu'un qui connaît le fonctionnement de l'entreprise, mais pas comment se construit un système d'information.

Ensuite, à partir de ces règles, fournis un dictionnaire de données brutes avec les colonnes suivantes, regroupées dans un tableau : signification de la donnée, type, taille en nombre de caractères ou de chiffres. Il doit y avoir entre 25 et 35 données. Il sert à fournir des informations supplémentaires sur chaque donnée (taille et type) mais sans a priori sur comment les données vont être modélisées ensuite.

Fournis donc les règles de gestion et le dictionnaire de données.

### II. Règles métier

#### Ressources
- Une ressource est soit une matière première, soit un composant fabriqué.
- Chaque ressource possède un nom unique, une unité de mesure et un stock courant.
- Le stock d'une ressource ne peut pas être négatif.

#### Recettes
- Une recette décrit comment fabriquer un composant : elle liste les ressources nécessaires en entrée avec leurs quantités, et les ressources produites en sortie avec leurs quantités.
- Une recette est associée à un type de machine précis, elle ne peut être exécutée que sur ce type.
- Un composant peut avoir plusieurs recettes alternatives, mais une seule est active sur une machine à la fois.
- Une recette produit au moins un composant en sortie.

#### Machines
- Chaque machine a un identifiant unique, un type (Constructeur, Assembleur, Fonderie, Raffinerie…), et un état opérationnel (active, en panne, en maintenance, arrêtée).
- Une machine ne peut exécuter qu'une seule recette à la fois.
- Chaque machine a un taux de rendement.

#### Lignes de production
- Une ligne de production regroupe un ensemble de machines travaillant en séquence pour produire un composant.
- Une ligne est identifiée par un nom unique et est associée à un composant.
- Une ligne a un statut global (en marche, arrêtée).
- Une machine appartient à une seule ligne de production.

#### Mouvements de stock
- Tout mouvement de stock est enregistré : entrée (production ou approvisionnement externe) ou sortie (consommation par une machine).
- Chaque mouvement est lié à une ressource, une quantité, et une origine (machine ou approvisionnement externe).
- Le stock courant d'une ressource est recalculé à chaque mouvement.

### III. Dictionnaire de données

| Signification de la donnée | Type | Taille |
|---|---|---|
| Nom de la ressource | Texte | 50 car. |
| Type de ressource (matière première / composant) | Texte | 20 car. |
| Unité de mesure de la ressource | Texte | 10 car. |
| Quantité en stock actuelle de la ressource | Numérique décimal | 10 chiffres (2 déc.) |
| Seuil de stock minimum de la ressource | Numérique décimal | 10 chiffres (2 déc.) |
| Nom de la recette | Texte | 80 car. |
| Durée d'un cycle de fabrication (en secondes) | Numérique entier | 6 chiffres |
| Quantité d'une ressource en entrée d'une recette | Numérique décimal | 8 chiffres (2 déc.) |
| Quantité d'une ressource en sortie d'une recette | Numérique décimal | 8 chiffres (2 déc.) |
| Indicateur si la recette est une recette alternative | Booléen | 1 car. |
| Identifiant unique de la machine | Texte | 20 car. |
| Nom de la machine | Texte | 50 car. |
| Type de machine | Texte | 30 car. |
| État opérationnel de la machine | Texte | 20 car. |
| Cadence nominale de production (cycles/min) | Numérique décimal | 6 chiffres (2 déc.) |
| Taux de rendement actuel de la machine (%) | Numérique décimal | 5 chiffres (2 déc.) |
| Consommation électrique nominale de la machine (MW) | Numérique décimal | 8 chiffres (2 déc.) |
| Recette actuellement active sur la machine | Texte | 80 car. |
| Nom de la ligne de production | Texte | 50 car. |
| Description de la ligne de production | Texte | 255 car. |
| Statut global de la ligne de production | Texte | 20 car. |
| Composant cible produit par la ligne | Texte | 50 car. |
| Niveau de priorité de la ligne de production | Numérique entier | 2 chiffres |
| Date et heure d'un mouvement de stock | Date/Heure | 19 car. |
| Type de mouvement de stock (entrée / sortie) | Texte | 10 car. |
| Quantité concernée par le mouvement de stock | Numérique décimal | 10 chiffres (2 déc.) |
| Origine du mouvement (machine ou approvisionnement) | Texte | 30 car. |
| Motif du mouvement de stock | Texte | 100 car. |
| Date de mise en service d'une machine | Date | 10 car. |
| Date de dernière maintenance d'une machine | Date | 10 car. |


### IV. MCD

![MCD](./mcd.PNG)

#### Entités

- **RESSOURCE** : représente toute matière première ou composant fabriqué géré en stock.
- **RECETTE** : décrit le processus de fabrication d'un composant (entrées, sorties, durée).
- **MACHINE** : équipement industriel exécutant une recette au sein d'une ligne.
- **LIGNE_PRODUCTION** : ensemble de machines produisant un composant cible.
- **MOUVEMENT_STOCK** : enregistrement de toute entrée ou sortie de stock d'une ressource.

#### Associations

| Association | Entités reliées | Description |
|---|---|---|
| COMPOSEE_DE | RESSOURCE — RESSOURCE | Association récursive : un composant est fabriqué à partir d'autres ressources |
| AFFECTE | LIGNE_PRODUCTION + MACHINE + RECETTE | Association ternaire : une ligne affecte une machine à une recette |
| NECESSITE | RESSOURCE — RECETTE | Ressources consommées en entrée d'une recette (quantite_entrée) |
| PRODUIT | RESSOURCE — RECETTE | Ressources produites en sortie d'une recette (quantite_sortie) |
| APPARTIENT | MACHINE — LIGNE_PRODUCTION | Une machine appartient à exactement une ligne |
| CIBLE | LIGNE_PRODUCTION — RESSOURCE | Une ligne produit un composant cible |
| ENREGISTRE | MOUVEMENT_STOCK — RESSOURCE | Chaque mouvement concerne une ressource |

#### Éléments de modélisation avancée

- **Association récursive** : COMPOSEE_DE sur RESSOURCE — un composant peut être fabriqué à partir d'autres ressources (ex: Lingot de Fer → Minerai de Fer).
- **Association ternaire** : AFFECTE relie LIGNE_PRODUCTION, MACHINE et RECETTE — une ligne de production affecte une machine spécifique à l'exécution d'une recette donnée.


## Partie 2 : MLD, MPD, Insertion et Interrogation

### V. MLD

![MLD](./mld.png)

Le MLD a été généré automatiquement depuis Looping à partir du MCD. Il contient les tables suivantes :

| Table | Clé primaire | Clés étrangères |
|---|---|---|
| Ressource | id_ressource | — |
| Recette | id_recette | — |
| Ligne_Production | id_ligne | id_ressource → Ressource |
| Machine_ | id_machine | id_ligne → Ligne_Production |
| Necessite | (id_ressource, id_recette) | id_ressource, id_recette |
| Produit | (id_ressource, id_recette, id_machine) | id_ressource, id_recette, id_machine |
| Composee_de | (id_ressource, id_ressource_1) | id_ressource, id_ressource_1 → Ressource |
| Affecte | (id_recette, id_machine, id_ligne) | id_recette, id_machine, id_ligne |
| Mouvement_Stock | id_mouvement | id_ressource → Ressource |


### VI. MPD — Création des tables

Fichier : `1_creation.sql`

Contient la création de toutes les tables avec :
- Les clés primaires et étrangères nommées
- `ON UPDATE CASCADE` sur toutes les clés étrangères
- `ON DELETE CASCADE` pour les tables de liaison (Necessite, Produit, Composee_de, Affecte)
- `ON DELETE RESTRICT` pour les données critiques (Ressource, Ligne_Production)

Fichier : `2_contraintes.sql`

Contient les contraintes de validation basées sur les règles métier :

| Contrainte | Table | Règle |
|---|---|---|
| chk_stock_positif | Ressource | stock_ressource >= 0 |
| chk_seuil_positif | Ressource | seuil_stock_min >= 0 |
| chk_type_ressource | Ressource | type IN ('matiere_premiere', 'composant') |
| chk_duree_cycle | Recette | duree_cycle > 0 |
| chk_etat_machine | Machine_ | etat IN ('active', 'en_panne', 'en_maintenance', 'arretee') |
| chk_cadence | Machine_ | cadence_nominale > 0 |
| chk_taux_rendement | Machine_ | taux_rendement_ BETWEEN 0 AND 100 |
| chk_consommation | Machine_ | consommation_elec > 0 |
| chk_dates_machine | Machine_ | date_derniere_maintenance >= date_mise_en_service |
| chk_statut_ligne | Ligne_Production | statut IN ('en_marche', 'arretee', 'degradee') |
| chk_priorite | Ligne_Production | priorite_ligne BETWEEN 1 AND 99 |
| chk_quantite_entree | Necessite | quantite_entree > 0 |
| chk_quantite_sortie | Produit | quantite_sortie > 0 |
| chk_type_mouvement | Mouvement_Stock | type IN ('entree', 'sortie') |
| chk_quantite_mouvement | Mouvement_Stock | quantite_mouvement > 0 |


### VII. Insertion des données

Fichier : `3_insertion.sql` — généré avec l'aide d'une IA générative.

Le prompt utilisé pour la génération est disponible dans le fichier `prompt_insertion.txt`.

Données insérées :
- 15 ressources (5 matières premières + 10 composants inspirés de Satisfactory)
- 10 recettes de fabrication cohérentes
- 4 lignes de production
- 12 machines (Fonderie, Constructeur, Assembleur)
- 13 associations Necessite (entrées de recettes)
- 10 associations Produit (sorties de recettes)
- 12 compositions Composee_de
- 11 affectations Affecte
- 20 mouvements de stock (entrées et sorties)


### VIII. Scénario d'utilisation et interrogation de la BD

Fichier : `4_interrogation.sql`

#### Scénario

**Rôle** : Responsable de production de l'usine automatisée.

**Objectif** : Le responsable veut analyser l'état global de l'usine pour optimiser la production. Il consulte les stocks critiques, les performances des machines par ligne, les recettes actives et les mouvements de stock récents pour identifier les goulots d'étranglement et anticiper les ruptures de stock.

#### Requêtes implémentées

**Projections et sélections (8 requêtes)**
- Liste des ressources triées par stock croissant
- Ressources en alerte (stock < seuil minimum)
- Machines actives triées par cadence
- Types de machines distincts
- Recettes contenant 'Fer' dans leur nom (LIKE)
- Machines avec rendement entre 80 et 100% (BETWEEN)
- Mouvements d'entrée en janvier 2025
- Composants avec stock > 50

**Agrégations GROUP BY / HAVING (6 requêtes)**
- Stock total par type de ressource (SUM)
- Nombre de machines par type avec HAVING > 2 (COUNT)
- Taux de rendement moyen par ligne (AVG)
- Total entrées/sorties par ressource (SUM + CASE)
- Durée de cycle moyenne des recettes (AVG, MIN, MAX)
- Nombre de recettes par ligne (COUNT)

**Jointures (6 requêtes)**
- Machines avec leur ligne de production (JOIN simple)
- Ressources nécessaires par recette (JOIN multiple)
- Ressources produites par recette sur chaque machine (JOIN multiple)
- Lignes avec composant cible (LEFT JOIN externe)
- Affectations complètes ligne + machine + recette (JOIN multiple)
- Mouvements de stock avec nom de ressource (JOIN simple)

**Requêtes imbriquées (6 requêtes)**
- Ressources utilisées dans au moins une recette (IN)
- Ressources non produites par aucune recette (NOT IN)
- Machines au-dessus de la moyenne par ligne (ALL)
- Lignes avec au moins une machine active (EXISTS)
- Recettes avec ressources sous le seuil (NOT EXISTS)
- Composants avec stock inférieur à toute matière première (ANY)
