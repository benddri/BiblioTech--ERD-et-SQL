CREATE DATABASE IF NOT EXISTS getion_adherents ;
use getion_adherents;
DROP TABLE IF EXISTS ouvrage_categorie;
DROP TABLE IF EXISTS prets;
DROP TABLE IF EXISTS Adherents;
DROP TABLE IF EXISTS ouvrage;
DROP TABLE IF EXISTS categorie;
 CREATE TABLE Adherents(
    id_adherents INT PRIMARY KEY NOT NULL AUTO_INCREMENT ,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    telephone VARCHAR(150),
    statut ENUM(
    'actif',
   'suspendu'
 ) DEFAULT 'actif' NOT NULL,
    Date_inscription DATE NOT NULL


 );

 
 CREATE TABLE IF NOT EXISTS ouvrage(
   id_ouvrage INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
   titre VARCHAR(100) NOT NULL,
   auteur VARCHAR(50) NOT NULL ,
   annee_publication INT NOT NULL CHECK(annee_publication > 0) ,
   isbn VARCHAR(50) UNIQUE NOT NULL,
   nombre_exemplaire INT NOT NULL CHECK(nombre_exemplaire >= 1)
   
 );


 CREATE TABLE IF NOT EXISTS prets(
    id_prets INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    id_adherents INT NOT NULL,
    id_ouvrage INT NOT NULL,
    FOREIGN KEY ( id_adherents ) REFERENCES Adherents(id_adherents) ON DELETE RESTRICT,
    FOREIGN KEY(id_ouvrage) REFERENCES ouvrage(id_ouvrage) ON DELETE RESTRICT,
    date_sortie DATE NOT NULL,
    date_retour_prevue DATE NOT NULL,
    date_retour_reelle DATE NULL

 );


 CREATE TABLE IF NOT EXISTS categorie(
    id_categorie INT PRIMARY KEY NOT NULL AUTO_INCREMENT ,
    libelle VARCHAR(50) NOT NULL,
    description TEXT 

 );
 

 CREATE TABLE IF NOT EXISTS ouvrage_categorie(
 id_ouvrage INT NOT NULL,
 id_categorie INT NOT NULL,
  PRIMARY KEY(id_ouvrage,id_categorie),
  FOREIGN KEY (id_ouvrage) REFERENCES ouvrage(id_ouvrage) ON DELETE CASCADE,
  FOREIGN KEY (id_categorie) REFERENCES categorie(id_categorie) ON DELETE CASCADE
  
 );
 

DESCRIBE Adherents;
DESCRIBE ouvrage;
DESCRIBE prets;
DESCRIBE categorie;
DESCRIBE ouvrage_categorie;

