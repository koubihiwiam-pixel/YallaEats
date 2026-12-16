-- ajouter un plat à un restaurant.
INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, restaurant_id) 
VALUES('Harira', 'Tajine', 30, 20, 200, 38, 1 );


-- verifier le plats
SELECT * FROM plats;
SELECT * FROM plats WHERE id = 21;

-- augmenter le nombre de commandes d'un plat de 1.
UPDATE plats SET nombre_commandes = nombre_commandes + 1 WHERE id = 21;


-- retirer un plat de la carte.
DELETE FROM plats WHERE id = 20;

-- verifier qu'il n'existe pas
SELECT * FROM plats WHERE id = 21;