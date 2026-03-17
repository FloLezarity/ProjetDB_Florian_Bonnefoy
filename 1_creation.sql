DROP TABLE IF EXISTS Mouvement_Stock;
DROP TABLE IF EXISTS Composee_de;
DROP TABLE IF EXISTS Necessite;
DROP TABLE IF EXISTS Produit;
DROP TABLE IF EXISTS Affecte;
DROP TABLE IF EXISTS Machine_;
DROP TABLE IF EXISTS Ligne_Production;
DROP TABLE IF EXISTS Recette;
DROP TABLE IF EXISTS Ressource;

CREATE TABLE Ressource (
    id_ressource    INT             NOT NULL AUTO_INCREMENT,
    nom_ressource   VARCHAR(50)     NOT NULL,
    type_ressource  VARCHAR(20)     NOT NULL,
    unite_ressource VARCHAR(10)     NOT NULL,
    stock_ressource DECIMAL(10,2)   NOT NULL DEFAULT 0,
    seuil_stock_min DECIMAL(10,2)   NOT NULL DEFAULT 0,
    CONSTRAINT pk_ressource PRIMARY KEY (id_ressource),
    CONSTRAINT uq_nom_ressource UNIQUE (nom_ressource)
);

CREATE TABLE Recette (
    id_recette      INT             NOT NULL AUTO_INCREMENT,
    nom_recette     VARCHAR(80)     NOT NULL,
    duree_cycle     INT             NOT NULL,
    est_alternative BOOLEAN         NOT NULL DEFAULT FALSE,
    CONSTRAINT pk_recette PRIMARY KEY (id_recette),
    CONSTRAINT uq_nom_recette UNIQUE (nom_recette)
);

CREATE TABLE Ligne_Production (
    id_ligne            INT             NOT NULL AUTO_INCREMENT,
    nom_ligne           VARCHAR(50)     NOT NULL,
    description_ligne   VARCHAR(255),
    statut_ligne        VARCHAR(20)     NOT NULL,
    priorite_ligne      INT             NOT NULL DEFAULT 1,
    id_ressource        INT             NOT NULL,
    CONSTRAINT pk_ligne PRIMARY KEY (id_ligne),
    CONSTRAINT uq_nom_ligne UNIQUE (nom_ligne),
    CONSTRAINT fk_ligne_ressource FOREIGN KEY (id_ressource)
        REFERENCES Ressource(id_ressource)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Machine_ (
    id_machine                  VARCHAR(20)     NOT NULL,
    nom_machine                 VARCHAR(50)     NOT NULL,
    type_machine                VARCHAR(30)     NOT NULL,
    etat_operationnel           VARCHAR(20)     NOT NULL,
    cadence_nominale            DECIMAL(6,2)    NOT NULL,
    taux_rendement_             DECIMAL(5,2)    NOT NULL DEFAULT 100,
    consommation_elec           DECIMAL(8,2)    NOT NULL,
    date_mise_en_service        DATE,
    date_derniere_maintenance   DATE,
    id_ligne                    INT             NOT NULL,
    CONSTRAINT pk_machine PRIMARY KEY (id_machine),
    CONSTRAINT fk_machine_ligne FOREIGN KEY (id_ligne)
        REFERENCES Ligne_Production(id_ligne)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Necessite (
    id_ressource    INT             NOT NULL,
    id_recette      INT             NOT NULL,
    quantite_entree DECIMAL(8,2)    NOT NULL,
    CONSTRAINT pk_necessite PRIMARY KEY (id_ressource, id_recette),
    CONSTRAINT fk_necessite_ressource FOREIGN KEY (id_ressource)
        REFERENCES Ressource(id_ressource)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_necessite_recette FOREIGN KEY (id_recette)
        REFERENCES Recette(id_recette)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE Produit (
    id_ressource    INT             NOT NULL,
    id_recette      INT             NOT NULL,
    id_machine      VARCHAR(20)     NOT NULL,
    quantite_sortie DECIMAL(8,2)    NOT NULL,
    CONSTRAINT pk_produit PRIMARY KEY (id_ressource, id_recette, id_machine),
    CONSTRAINT fk_produit_ressource FOREIGN KEY (id_ressource)
        REFERENCES Ressource(id_ressource)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_produit_recette FOREIGN KEY (id_recette)
        REFERENCES Recette(id_recette)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_produit_machine FOREIGN KEY (id_machine)
        REFERENCES Machine_(id_machine)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE Composee_de (
    id_ressource    INT     NOT NULL,
    id_ressource_1  INT     NOT NULL,
    CONSTRAINT pk_composee_de PRIMARY KEY (id_ressource, id_ressource_1),
    CONSTRAINT fk_composee_ressource FOREIGN KEY (id_ressource)
        REFERENCES Ressource(id_ressource)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_composee_ressource_1 FOREIGN KEY (id_ressource_1)
        REFERENCES Ressource(id_ressource)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE Affecte (
    id_recette  INT             NOT NULL,
    id_machine  VARCHAR(20)     NOT NULL,
    id_ligne    INT             NOT NULL,
    CONSTRAINT pk_affecte PRIMARY KEY (id_recette, id_machine, id_ligne),
    CONSTRAINT fk_affecte_recette FOREIGN KEY (id_recette)
        REFERENCES Recette(id_recette)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_affecte_machine FOREIGN KEY (id_machine)
        REFERENCES Machine_(id_machine)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_affecte_ligne FOREIGN KEY (id_ligne)
        REFERENCES Ligne_Production(id_ligne)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE Mouvement_Stock (
    id_mouvement        INT             NOT NULL AUTO_INCREMENT,
    date_heure_mouvement DATETIME       NOT NULL,
    type_mouvement_     VARCHAR(10)     NOT NULL,
    Origine_mouvement_  VARCHAR(30)     NOT NULL,
    motif_mouvement     VARCHAR(100),
    quantite_mouvement  DECIMAL(10,2)   NOT NULL,
    id_ressource        INT             NOT NULL,
    CONSTRAINT pk_mouvement PRIMARY KEY (id_mouvement),
    CONSTRAINT fk_mouvement_ressource FOREIGN KEY (id_ressource)
        REFERENCES Ressource(id_ressource)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);
