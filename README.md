# BiblioTech--ERD-et-SQL

## 1. Présentation du projet

BiblioTech est un projet de conception et d'implémentation d'une base de données relationnelle pour la gestion d'une médiathèque.

La base de données permet de gérer :
- Les adhérents et leurs informations.
- Les ouvrages et leurs exemplaires.
- Les catégories des ouvrages.
- Les prêts et les retours des ouvrages.

## 2. Technologies utilisées

- **SGBD :** MySQL
- **Langage :** SQL
- **Outil de gestion :** MySQL Workbench
- **Versionnement :** Git et GitHub

## 3. Structure de la base de données

La base de données contient cinq tables :

| Table | Description |
|---|---|
| `Adherents` | Informations des adhérents |
| `ouvrage` | Informations des ouvrages |
| `prets` | Gestion des prêts et des retours |
| `categorie` | Catégories des ouvrages |
| `ouvrage_categorie` | Table de liaison entre les ouvrages et les catégories |

La base de données utilise des clés primaires, des clés étrangères et plusieurs contraintes d'intégrité pour garantir la cohérence des données.

## 4. Installation et exécution

### Prérequis

- MySQL Server installé.
- MySQL Workbench ou un client MySQL.

### Étape 1 : Création de la base de données

Exécuter le fichier `schema.sql` dans MySQL Workbench.

Ce script crée la base de données et les cinq tables avec leurs relations et contraintes.

### Étape 2 : Insertion des données

Exécuter le fichier `seed.sql` pour insérer les données de test :
- 10 adhérents.
- 20 ouvrages.
- 18 prêts.
- 8 catégories.
- Les associations entre ouvrages et catégories.

### Étape 3 : Exécution des requêtes

Exécuter le fichier `queries.sql` pour consulter et analyser les données à l'aide de requêtes SQL.

## 5. Modélisation de la base de données (ERD)

Le schéma relationnel présente les entités, leurs attributs, les clés primaires, les clés étrangères et les cardinalités.

**Capture du schéma ERD :**

<!-- Ajouter ici le chemin de l'image ERD -->

## 6. Tests d'intégrité

Des tests manuels ont été réalisés pour vérifier les contraintes de la base de données :

- **UNIQUE :** vérification de l'unicité de l'ISBN et de l'email.
- **ON DELETE RESTRICT :** vérification du refus de suppression d'un adhérent ayant des prêts.
- **DEFAULT :** vérification de la valeur par défaut `actif` du statut.
- **CHECK :** vérification de l'année de publication et du nombre d'exemplaires.

Les insertions invalides ont été volontairement testées afin de vérifier les messages d'erreur retournés par MySQL.

Les résultats sont documentés dans le journal des tests manuels.

## 7. Captures d'écran

Les captures d'écran des tests sont disponibles dans le dossier `capturs/`.

## 8. Structure du dépôt

- `schema.sql` : création de la base de données et des tables.
- `seed.sql` : insertion des données de test.
- `queries.sql` : requêtes SQL.
- `capturs/` : captures d'écran des tests.
- `README.md` : documentation du projet.

## 9. Auteur

Projet réalisé dans le cadre d'un exercice de conception et d'implémentation d'une base de données relationnelle SQL.