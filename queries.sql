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