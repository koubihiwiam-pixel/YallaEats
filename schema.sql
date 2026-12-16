-- docker exec -it postgres psql -U postgres
CREATE DATABASE yalla_eats;

-- docker exec -it postgres psql -U postgres -d yalla_eats

CREATE TYPE cuisine AS ENUM ('marocaine', 'italienne', 'streetfood', 'healthy', 'dessert');
CREATE TYPE category AS ENUM ('Tajine', 'Couscous', 'Pastilla', 'Pizza', 'Burger', 'Salade', 'Dessert', 'Boisson');
CREATE TABLE restaurants(
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    pseudo_gerant VARCHAR(50) NOT NULL,
    typecuisine cuisine,
    ouvert BOOLEAN DEFAULT true,
    date_inscription DATE DEFAULT CURRENT_DATE
);
CREATE TABLE plats(
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    categorie category NOT NULL,
    prix INT NOT NULL CHECK(prix >0),
    temps_preparation INT NOT NULL CHECK(temps_preparation >0),
    calories INT,
    nombre_commandes INT CHECK(nombre_commandes >= 0) DEFAULT 0,
    date_ajout DATE DEFAULT CURRENT_DATE,
    restaurant_id INT NOT NULL,
    CONSTRAINT fk_restaurants_plats FOREIGN KEY (restaurant_id) REFERENCES restaurants (id) ON DELETE CASCADE
);