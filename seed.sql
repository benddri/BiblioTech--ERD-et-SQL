 INSERT INTO Adherents( id_adherents,nom,prenom,email,telephone,statut,Date_inscription)
 VALUES
(1, 'Bennani', 'Salma', 'salma.bennani@example.com', '0612345678', 'actif', '2026-01-10'),
(2, 'Alaoui', 'Youssef', 'youssef.alaoui@example.com', '0623456789', 'actif', '2026-01-15'),
(3, 'Amrani', 'Sara', 'sara.amrani@example.com', '0634567890', 'suspendu', '2026-02-01'),
(4, 'Idrissi', 'Omar', 'omar.idrissi@example.com', '0645678901', 'actif', '2026-02-12'),
(5, 'Tazi', 'Meryem', 'meryem.tazi@example.com', '0656789012', 'actif', '2026-03-05'),
(6, 'Berrada', 'Hamza', 'hamza.berrada@example.com', '0667890123', 'actif', '2026-03-18'),
(7, 'Fassi', 'Nour', 'nour.fassi@example.com',null, 'suspendu', '2026-04-02'),
(8, 'Chraibi', 'Adam', 'adam.chraibi@example.com', '0678901234', 'actif', '2026-04-20'),
(9, 'Mansouri', 'Imane', 'imane.mansouri@example.com', '0689012345', 'actif', '2026-05-11'),
(10, 'El Khatib', 'Anas', 'anas.elkhatib@example.com', '0690123456', 'actif', '2026-06-01');
 INSERT INTO ouvrage(id_ouvrage ,titre,auteur,annee_publication,isbn,nombre_exemplaire)
 VALUES
(1, 'Le Petit Prince', 'Antoine de Saint-Exupery', 1943, '9780156012195', 5),
(2, 'Les Miserables', 'Victor Hugo', 1862, '9780451419439', 3),
(3, 'L Etranger', 'Albert Camus', 1942, '9780679720201', 4),
(4, 'Candide', 'Voltaire', 1759, '9780140440041', 2),
(5, 'Madame Bovary', 'Gustave Flaubert', 1857, '9780140449129', 3),
(6, 'Le Rouge et le Noir', 'Stendhal', 1830, '9780140447648', 2),
(7, 'L Alchimiste', 'Paulo Coelho', 1988, '9780061122415', 6),
(8, 'Harry Potter a l ecole des sorciers', 'J K Rowling', 1997, '9780747532699', 5),
(9, 'Le Seigneur des anneaux', 'J R R Tolkien', 1954, '9780618640157', 4),
(10, '1984', 'George Orwell', 1949, '9780451524935', 3),
(11, 'La Boite a merveilles', 'Ahmed Sefrioui', 1954, '9789954100001', 4),
(12, 'Le Dernier Jour d un condamne', 'Victor Hugo', 1829, '9782070413112', 2),
(13, 'Antigone', 'Jean Anouilh', 1944, '9782707301350', 3),
(14, 'Le Cid', 'Pierre Corneille', 1637, '9782080700011', 2),
(15, 'Germinal', 'Emile Zola', 1885, '9782070413113', 3),
(16, 'Les Fleurs du mal', 'Charles Baudelaire', 1857, '9782253096344', 4),
(17, 'L Enfant noir', 'Camara Laye', 1953, '9782070360028', 2),
(18, 'Une si longue lettre', 'Mariama Ba', 1979, '9782708701472', 3),
(19, 'Le Pain nu', 'Mohamed Choukri', 1973, '9789973800001', 2),
(20, 'La Civilisation ma mere', 'Driss Chraibi', 1972, '9782070370004', 3);

 INSERT INTO prets(id_prets,id_adherents ,id_ouvrage,date_sortie,date_retour_prevue,date_retour_reelle)
 VALUES
(1, 1, 1, '2026-10-01', '2026-10-15', '2026-10-12'),
(2, 2, 2, '2026-10-05', '2026-10-19', '2026-10-18'),
(3, 3, 3, '2026-10-10', '2026-10-24', NULL),
(4, 4, 4, '2026-10-15', '2026-10-29', '2026-10-28'),
(5, 5, 5, '2026-10-20', '2026-11-03', NULL),
(6, 6, 6, '2026-10-25', '2026-11-08', '2026-11-05'),
(7, 7, 7, '2026-11-01', '2026-11-15', NULL),
(8, 8, 8, '2026-11-05', '2026-11-19', '2026-11-17'),
(9, 9, 9, '2026-11-10', '2026-11-24', NULL),
(10, 10, 10, '2026-11-15', '2026-11-29', '2026-11-28'),
(11, 1, 11, '2026-11-20', '2026-12-04', NULL),
(12, 2, 12, '2026-11-25', '2026-12-09', NULL),
(13, 4, 13, '2026-12-01', '2026-12-10', NULL),
(14, 5, 14, '2026-12-03', '2026-12-12', '2026-12-11'),
(15, 6, 15, '2026-12-05', '2026-12-14', NULL);

INSERT INTO categorie(id_categorie,libelle,description)
 VALUES
(1, 'Roman', 'Romans classiques et contemporains'),
(2, 'Science-fiction', 'Livres de science-fiction et mondes imaginaires'),
(3, 'Histoire', 'Livres sur les événements et les périodes historiques'),
(4, 'Philosophie', 'Ouvrages de réflexion et de philosophie'),
(5, 'Poésie', 'Recueils de poésie et textes poétiques'),
(6, 'Théâtre', 'Pièces de théâtre et œuvres dramatiques'),
(7, 'Sciences', 'Livres scientifiques et techniques'),
(8, 'Littérature marocaine', 'Œuvres littéraires marocaines');

INSERT INTO ouvrage_categorie(id_ouvrage,id_categorie)
 VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 4),
(5, 1),
(6, 1),
(7, 1),
(8, 2),
(9, 2),
(10, 2),
(11, 8),
(12, 1),
(13, 6),
(14, 6),
(15, 1),
(16, 5),
(17, 8),
(18, 8),
(19, 8),
(20, 8);