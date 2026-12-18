# 🍽️ Yalla Eats – Gestion des restaurants et des plats

## 1. Présentation du projet

**Yalla Eats** est une jeune start-up spécialisée dans la livraison de repas.

Ce projet consiste à concevoir et à gérer une base de données relationnelle permettant de stocker les informations des restaurants ainsi que les plats proposés par chacun d'eux.

Le principe est simple : le client choisit d'abord un restaurant, puis consulte sa carte pour sélectionner les plats souhaités.

Ce projet a été réalisé dans le cadre de ma formation à **YouCode**, en utilisant PostgreSQL et Docker.

## 2. Objectifs du projet

- Concevoir une base de données relationnelle.
- Créer et structurer les tables.
- Définir les clés primaires et étrangères.
- Appliquer les contraintes d'intégrité.
- Insérer et manipuler les données.
- Effectuer des requêtes SQL pour explorer et analyser les données.
- Utiliser les jointures pour exploiter les relations entre les tables.

## 3. Technologies utilisées

| Technologie | Utilisation |
|---|---|
| PostgreSQL 16 | Gestion de la base de données |
| Docker | Exécution de PostgreSQL dans un conteneur |
| Docker Compose | Gestion du conteneur |
| psql | Exécution des requêtes SQL depuis le terminal |
| SQL | Création et manipulation des données |
| Git & GitHub | Gestion du projet |

## 4. Structure du projet

```text
YallaEats/
│
├── database/
│   ├── bonus_jointures.sql
│   ├── crud.sql
│   ├── queries.sql
│   ├── schema.sql
│   └── seed.sql
│
├── ERD/
│   ├── erd2.PNG
│   └── mcd.PNG
│
├── docker-compose.yml
└── README.md
```

## 5. Modélisation de la base de données

La base de données utilisée est **appdb**. Elle contient deux tables principales : `restaurants` et `plats`.

### Table `restaurants`

Cette table contient les informations des restaurants.

| Attribut | Type | Description |
|---|---|---|
| id | SERIAL | Identifiant unique (PK) |
| nom | VARCHAR(50) | Nom du restaurant |
| pseudo_gerant | VARCHAR(50) | Pseudo du gérant |
| typecuisine | cuisine | Type de cuisine |
| ouvert | BOOLEAN | État du restaurant |
| date_inscription | DATE | Date d'inscription |

### Table `plats`

Cette table contient les plats proposés par les restaurants.

| Attribut | Type | Description |
|---|---|---|
| id | SERIAL | Identifiant unique (PK) |
| nom | VARCHAR(50) | Nom du plat |
| categorie | category | Catégorie du plat |
| prix | INT | Prix en DH |
| temps_preparation | INT | Temps de préparation en minutes |
| calories | INT | Nombre de calories |
| nombre_commandes | INT | Nombre de commandes |
| date_ajout | DATE | Date d'ajout |
| restaurant_id | INT | Identifiant du restaurant (FK) |

### Relation entre les tables

La relation entre `restaurants` et `plats` est de type **One-to-Many (1:N)** :

- Un restaurant peut proposer plusieurs plats.
- Chaque plat appartient à un seul restaurant.
- La colonne `restaurant_id` est une clé étrangère qui référence `restaurants(id)`.
- La suppression d'un restaurant entraîne automatiquement la suppression de ses plats grâce à `ON DELETE CASCADE`.

### Diagrammes de modélisation

**MCD (Modèle Conceptuel de Données)**

![MCD](ERD/mcd.PNG)

**ERD (Entity Relationship Diagram)**

![ERD](ERD/erd2.PNG)

## 6. Contraintes et types de données

Les contraintes suivantes ont été utilisées pour garantir la cohérence des données :

- `PRIMARY KEY` : identifie chaque enregistrement de manière unique.
- `FOREIGN KEY` : établit la relation entre les deux tables.
- `NOT NULL` : empêche les valeurs nulles pour les champs obligatoires.
- `DEFAULT` : définit une valeur par défaut.
- `CHECK` : vérifie les conditions sur les valeurs.
- `ON DELETE CASCADE` : supprime automatiquement les plats associés à un restaurant supprimé.
- `ENUM` : limite les valeurs possibles pour les types de cuisine et les catégories.

Deux types ENUM ont été créés :

- `cuisine` : marocaine, italienne, streetfood, healthy, dessert.
- `category` : Tajine, Couscous, Pastilla, Pizza, Burger, Salade, Dessert, Boisson.

## 7. Installation et configuration

### Prérequis

- Docker Desktop installé.
- Docker Compose.
- PostgreSQL 16.
- Terminal avec accès à Docker.

### Étape 1 : Démarrer le conteneur Docker

Depuis le dossier racine du projet :

```bash
docker compose up -d
```

Vérifier que le conteneur est démarré :

```bash
docker ps
```

### Étape 2 : Se connecter à PostgreSQL

La connexion à la base de données s'effectue avec la commande :

```bash
docker exec -it postgres psql -U postgres -d appdb
```

La commande `\c appdb` permet également de se connecter à cette base depuis le terminal psql.

## 8. Exécution des scripts SQL

Les fichiers SQL sont organisés dans le dossier `database/`.

Les scripts doivent être exécutés dans l'ordre suivant.

**Remarque :** Les commandes ci-dessous sont exécutées depuis le dossier racine du projet, dans le terminal CMD de VS Code ou dans l'invite de commandes Windows.

### 1. Création des tables – `schema.sql`

Ce script permet de créer les types ENUM et les tables restaurants et plats. Il définit également les clés primaires, les clés étrangères ainsi que les contraintes d'intégrité.

**Exécution :**

```cmd
type database\schema.sql | docker exec -i postgres psql -U postgres -d appdb
```

**Vérification de la structure :**

Se connecter à PostgreSQL :

```cmd
docker exec -it postgres psql -U postgres -d appdb
```

Puis exécuter :

```sql
\d restaurants
\d plats
```

### 2. Insertion des données – `seed.sql`

Ce script permet d'alimenter la base de données avec :

- 5 restaurants.
- 21 plats.
- Plusieurs types de cuisine.
- Plusieurs catégories de plats.
- Des prix et des temps de préparation variés.
- Des dates réparties sur plusieurs mois.

**Exécution :**

```cmd
type database\seed.sql | docker exec -i postgres psql -U postgres -d appdb
```

### 3. Manipulation des données – `crud.sql`

Ce script regroupe les principales opérations CRUD :

- **INSERT** : ajouter un plat à un restaurant.
- **UPDATE** : augmenter le nombre de commandes d'un plat.
- **DELETE** : retirer un plat de la carte.

Chaque opération UPDATE et DELETE est précédée d'une requête SELECT pour vérifier les données concernées.

**Exécution :**

```cmd
type database\crud.sql | docker exec -i postgres psql -U postgres -d appdb
```

### 4. Exploration des données – `queries.sql`

Ce fichier regroupe les requêtes SQL organisées en cinq niveaux :

**Niveau 1 – Lecture**

- Afficher les plats.
- Afficher les noms et les prix.
- Afficher les restaurants et leurs types de cuisine.
- Afficher les catégories sans doublons.

**Niveau 2 – Filtrage**

- Utiliser WHERE.
- Rechercher avec LIKE.
- Filtrer avec BETWEEN et IN.
- Combiner plusieurs conditions.

**Niveau 3 – Tri et limitation**

- Utiliser ORDER BY.
- Trier avec ASC et DESC.
- Limiter les résultats avec LIMIT.

**Niveau 4 – Calculs**

- COUNT()
- AVG()
- MIN()
- MAX()
- SUM()

**Niveau 5 – Regroupement**

- GROUP BY.
- HAVING.
- Regrouper les plats par catégorie et par restaurant.

**Exécution :**

```cmd
type database\queries.sql | docker exec -i postgres psql -U postgres -d appdb
```

### 5. Jointures – `bonus_jointures.sql`

Ce script permet d'exploiter les relations entre les tables `restaurants` et `plats`.

Les requêtes réalisées permettent de :

- Afficher les plats avec le nom et le type de cuisine de leur restaurant.
- Calculer le prix moyen des plats par restaurant.
- Afficher les restaurants sans aucun plat.
- Compter les plats par type de cuisine.

**Exécution :**

```cmd
type database\bonus_jointures.sql | docker exec -i postgres psql -U postgres -d appdb
```

## 9. Modélisation alternative : Relation plusieurs-à-plusieurs (N:N)

Dans le modèle initial, la relation entre `restaurants` et `plats` est de type **1:N** : un restaurant peut proposer plusieurs plats, mais chaque plat appartient à un seul restaurant.

Pour le bonus, une deuxième modélisation a été proposée afin de permettre à un même plat d'être proposé par plusieurs restaurants.

Cette nouvelle modélisation utilise une relation **N:N (plusieurs-à-plusieurs)**, représentée par une table intermédiaire appelée `restaurant_plats`.

**Rôle de la table `restaurant_plats` :**

- `restaurant_id` : clé étrangère qui référence la table `restaurants`.
- `plat_id` : clé étrangère qui référence la table `plats`.
- Les deux colonnes forment ensemble une **clé primaire composée**, ce qui évite d'enregistrer deux fois la même association entre un restaurant et un plat.

**Avantages de cette modélisation :**

- Plusieurs restaurants peuvent proposer le même plat.
- Un restaurant peut proposer plusieurs plats.

Cette modélisation constitue une alternative au modèle initial et permet de mieux représenter une situation où plusieurs restaurants proposent des plats similaires. Elle est présentée comme une amélioration possible du système, sans remplacer le modèle initial implémenté dans le projet.

## 10. Conclusion

Ce projet m'a permis de mettre en pratique les concepts fondamentaux des bases de données relationnelles avec PostgreSQL.

J'ai renforcé mes compétences en modélisation, création de tables, définition des contraintes, manipulation des données, requêtes SQL et jointures.

J'ai également appris à travailler avec PostgreSQL dans un environnement Docker en utilisant le terminal et `psql` pour exécuter les requêtes.

---

**Projet réalisé dans le cadre de la formation YouCode.**