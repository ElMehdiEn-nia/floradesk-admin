
DROP TABLE IF EXISTS plantesCommandes;
DROP TABLE IF EXISTS planteFournisseur;
DROP TABLE IF EXISTS commandes;
DROP TABLE IF EXISTS plante;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS fournisseur;
DROP TABLE IF EXISTS categorie;

CREATE TABLE categorie (
    id_categorie INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255) NOT NULL
);

CREATE TABLE client (
    id_client INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255),
    ville VARCHAR(255),
    telephone VARCHAR(20),
    email VARCHAR(255) UNIQUE
);

CREATE TABLE fournisseur (
    id_fournisseur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255),
    ville VARCHAR(255),
    telephone VARCHAR(20)
);

CREATE TABLE plante (
    id_plante INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    prix INT,
    stock INT,
    seuil INT,
    id_categorie INT,
    FOREIGN KEY (id_categorie)
    REFERENCES categorie(id_categorie)
);

CREATE TABLE commandes (
    id_commandes INT AUTO_INCREMENT PRIMARY KEY,
    date_commande DATE,
    status ENUM('en attente', 'livrée', 'annulée'),
    prix INT,
    quantite INT,
    id_client INT,
    FOREIGN KEY (id_client)
    REFERENCES client(id_client)
);

CREATE TABLE plantesCommandes (
    id_plante INT PRIMARY KEY,
    id_commandes INT PRIMARY KEY,
    FOREIGN KEY (id_plante)
    REFERENCES plante(id_plante),
    FOREIGN KEY (id_commandes)
    REFERENCES commandes(id_commandes)
);

CREATE TABLE planteFournisseur (
    id_plante INT PRIMARY KEY,
    id_fournisseur INT PRIMARY KEY,
    FOREIGN KEY (id_plante)
    REFERENCES plante(id_plante),
    FOREIGN KEY (id_fournisseur)
    REFERENCES fournisseur(id_fournisseur)
);
