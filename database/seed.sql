-- insertion dans table restaurants : 

INSERT INTO restaurants(nom, pseudo_gerant, typecuisine, ouvert, date_inscription) 
VALUES('Le Riad', 'wiam_food', 'marocaine', 'TRUE', '2026-12-10');


INSERT INTO restaurants(nom, pseudo_gerant, typecuisine, ouvert, date_inscription) 
VALUES('Bella Pasta', 'yassine_chef', 'italienne', 'TRUE', '2026-12-11');


INSERT INTO restaurants(nom, pseudo_gerant, typecuisine, ouvert, date_inscription) 
VALUES('Street Burger', 'adam_burger', 'streetfood', 'FALSE', '2026-12-12');


INSERT INTO restaurants(nom, pseudo_gerant, typecuisine, ouvert, date_inscription) 
VALUES('Green Life', 'ayoub_healthy', 'healthy', 'TRUE', '2026-12-13');


INSERT INTO restaurants(nom, pseudo_gerant, typecuisine, ouvert, date_inscription) 
VALUES('Sweet House', 'nessy_sweets', 'dessert', 'TRUE', '2026-12-14');

-- afficher les restaurants :

SELECT * FROM restaurants;

-- insertion dans table plats : 

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Tajine poulet', 'Tajine', 65, 35, 550, 45, '2026-01-10', 1 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Tajine viande', 'Tajine', 85, 50, 750, 30, '2026-01-15', 1 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Tajine légumes', 'Tajine', 50, 30, 400, 20, '2026-02-05', 1 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Couscous royal', 'Couscous', 90, 60, 800, 60, '2026-02-12', 1 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Couscous légumes', 'Couscous', 55, 45, 500, 25, '2026-03-03', 1 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Pastilla poulet', 'Pastilla', 70, 40, 650, 35, '2026-03-15', 1 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Pastilla fruits de mer', 'Pastilla', 95, 45, 700, 18, '2026-04-02', 1 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Pizza Margherita', 'Pizza', 55, 20, 600, 80, '2026-04-10', 2 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Pizza 4 fromages', 'Pizza', 75, 25, 750, 55, '2026-05-05', 2 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Pizza thon', 'Pizza', 65, 25, 620, 40, '2026-05-18', 2 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Burger classique', 'Burger', 45, 15, 550, 100, '2026-06-01', 3 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Cheeseburger', 'Burger', 60, 20, 650, 75, '2026-06-12', 3 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Burger chicken', 'Burger', 55, 18, 590, 50, '2026-07-03', 3 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Salade César', 'Salade', 50, 15, 350, 30, '2026-07-15', 3 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Salade quinoa', 'Salade', 60, 20, 300, 22, '2026-08-20', 5 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Salade grecque', 'Salade', 45, 15, 280, 15, '2026-08-02', 2 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Tiramisu', 'Dessert', 35, 10, 400, 65, '2026-09-05', 5 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Cheesecake', 'Dessert', 40, 15, 450, 42, '2026-10-10', 5 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Jus orange', 'Boisson', 20, 5, 120, 90, '2026-11-01', 3 );

INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) 
VALUES('Smoothie fraise', 'Boisson', 30, 8, 180, 38, '2026-12-01', 5 );

-- afficher les plats :

SELECT * FROM plats;