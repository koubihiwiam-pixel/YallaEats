-- Afficher les plats avec le nom et le type de cuisine de leur restaurant.
SELECT plats.id AS id_plats, plats.nom AS nom_plat, restaurants.nom AS nom_restaurant, restaurants.typecuisine 
FROM plats 
INNER JOIN restaurants 
ON plats.restaurant_id =  restaurants.id;

-- Calculer le prix moyen des plats par restaurant avec son nom.
SELECT ROUND(AVG(prix),2), restaurants.nom AS nom_restaurant
FROM plats INNER JOIN restaurants 
ON plats.restaurant_id =  restaurants.id
GROUP BY nom_restaurant, restaurant_id;

-- Afficher les restaurants sans aucun plat.
SELECT restaurants.nom ,plats.id
FROM restaurants 
FULL JOIN plats 
ON plats.restaurant_id =  restaurants.id
WHERE plats.id IS NULL;

-- Compter les plats par type de cuisine.
SELECT COUNT(*), restaurants.typecuisine AS type_cuisine
FROM plats 
INNER JOIN restaurants 
ON plats.restaurant_id = restaurants.id
GROUP BY type_cuisine; 
