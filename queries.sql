-- SELECT * FROM Adherents;
-- SELECT COUNT(*) FROM Adherents;

-- SELECT * FROM ouvrage;
-- SELECT COUNT(*) FROM ouvrage;

-- SELECT * FROM prets;
-- SELECT COUNT(*) FROM prets;

--  SELECT * FROM categorie;
-- SELECT COUNT(*) FROM categorie;

-- SELECT * FROM ouvrage_categorie;
-- SELECT COUNT(*) FROM ouvrage_categorie;

-- les adherent ayont statu actif
SELECT nom,statut FROM Adherents
WHERE statut= 'actif';

-- les ouvrage croissantt par aport a la date de puplication
SELECT titre FROM ouvrage 
ORDER BY annee_publication ASC;

-- les 5 dernier prets
SELECT id_prets,date_sortie  FROM prets 
ORDER BY date_sortie DESC
LIMIT 5;
-- Les prêts en retard (ouvrages non encore retournés)
SELECT id_prets, id_ouvrage, id_adherents, date_retour_prevue, date_retour_reelle
FROM prets
WHERE date_retour_reelle IS NULL
AND date_retour_prevue < CURDATE();

-- Afficher les prêts avec le nom de l'adhérent et le titre de l'ouvrage

SELECT Adherents.nom, ouvrage.titre, prets.date_sortie
FROM Adherents
INNER JOIN prets 
 ON  Adherents.id_adherents = prets.id_adherents
INNER JOIN ouvrage
 ON ouvrage.id_ouvrage = prets.id_ouvrage;

-- Afficher tous les ouvrages, même ceux qui n'ont jamais été empruntés

SELECT ouvrage.titre, prets.date_sortie
FROM ouvrage
LEFT JOIN prets
ON ouvrage.id_ouvrage = prets.id_ouvrage;

-- Afficher les adhérents ayant effectué plus d'un prêt
 SELECT adherents.id_adherents, adherents.nom,adherents.prenom, COUNT(*) AS nombre_prets
 FROM adherents 
 INNER JOIN prets
 ON adherents. id_adherents = prets.id_adherents
 GROUP by adherents. id_adherents, adherents.nom , adherents.prenom
HAVING COUNT(*)> 1;
-- Nombre de livres par catégorie
SELECT categorie.libelle,
  COUNT(*) AS nombre_ouvrage
FROM categorie
INNER JOIN ouvrage_categorie
  ON categorie.id_categorie=ouvrage_categorie.id_categorie
INNER JOIN ouvrage
  ON ouvrage.id_ouvrage= ouvrage_categorie.id_ouvrage
GROUP BY categorie.id_categorie, categorie.libelle
HAVING COUNT(*)> 1;
-- test de status
-- SELECT nom, statut
-- FROM Adherents
-- WHERE email = 'test.status@example.com';



 






