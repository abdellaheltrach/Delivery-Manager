# Delivery Service – Base de données SQL

## Présentation

Ce projet consiste à concevoir la base de données **`delivery_service`** d'une entreprise locale de livraison.
Elle permet d'enregistrer les livreurs et les livraisons, de retrouver facilement certaines opérations et d'obtenir des statistiques sur l'activité du service.

## Structure du projet

```
├── database.sql                 # Toutes les requêtes SQL du projet
├── Delivery Managerv ERD.png    # Schéma ERD de la base de données
└── README.md                    # Documentation
```

## Schéma ERD

![ERD du projet Delivery Service](<Delivery Managerv ERD.png>)

**Relation :** un livreur (`couriers`) peut effectuer **plusieurs** livraisons (`deliveries`), et chaque livraison est effectuée par **un seul** livreur (relation `1 → N`).

## Description des tables

### Table `couriers`

| Colonne | Type | Contraintes |
|---|---|---|
| id | INT | Clé primaire, auto-incrémentée |
| name | VARCHAR(50) | Obligatoire, unique |
| phone | VARCHAR(15) | Obligatoire |
| vehicle_type | ENUM('motorcycle','car') | Obligatoire |
| description | TEXT | Facultatif |

### Table `deliveries`

| Colonne | Type | Contraintes |
|---|---|---|
| id | INT | Clé primaire, auto-incrémentée |
| order_reference | VARCHAR(50) | Obligatoire |
| description | TEXT | Obligatoire |
| amount | DECIMAL(8,2) | Obligatoire, strictement positif (`CHECK`) |
| status | ENUM('pending','delivered') | Obligatoire, valeur par défaut `pending` |
| delivery_date | DATE | Obligatoire |
| courier_id | INT | Obligatoire, clé étrangère vers `couriers(id)` |

---

## 1. Création de la base de données

### Créer la base de données

```sql
CREATE DATABASE IF NOT EXISTS delivery_service;
```

Crée la base `delivery_service` seulement si elle n'existe pas déjà.

### Sélectionner la base de données

```sql
use delivery_service;
```

Indique que toutes les commandes suivantes s'appliquent à la base `delivery_service`.

### Créer la table `couriers`

```sql
create table couriers (
    id int auto_increment primary key,
    name varchar(50) not null unique,
    phone varchar(15) not null,
    vehicle_type enum('motorcycle','car') not null,
    description text
);
```

Crée la table des livreurs :
- `id` : identifiant unique généré automatiquement (clé primaire).
- `name` : nom du livreur, obligatoire et unique (deux livreurs ne peuvent pas avoir le même nom).
- `phone` : numéro de téléphone, obligatoire.
- `vehicle_type` : type de véhicule, obligatoire, uniquement `motorcycle` ou `car`.
- `description` : informations complémentaires, facultatif.

### Créer la table `deliveries`

```sql
CREATE TABLE deliveries(
    id int auto_increment PRIMARY KEY,
    order_reference VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    amount DECIMAL(8,2) NOT NULL CHECK(amount>0),
    status enum('pending','delivered') DEFAULT 'pending' NOT NULL,
    delivery_date DATE NOT NULL,
    courier_id int NOT NULL,
    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);
```

Crée la table des livraisons :
- `id` : identifiant unique généré automatiquement (clé primaire).
- `order_reference` : référence de la commande, obligatoire.
- `description` : contenu de la commande, obligatoire.
- `amount` : montant en DH, obligatoire, `CHECK(amount>0)` impose une valeur strictement positive.
- `status` : état de la livraison (`pending` ou `delivered`), `pending` par défaut.
- `delivery_date` : date de la livraison, obligatoire.
- `courier_id` : livreur responsable, obligatoire.
- `FOREIGN KEY` : relie `courier_id` à `couriers(id)`, on ne peut donc pas affecter une livraison à un livreur qui n'existe pas.

---

## 2. Insertion et manipulation des données

### Insérer les livreurs

```sql
INSERT INTO couriers VALUES
    (1,'abdellah eltrach','0623423490','car','new here!'),
    (2,'hamza elfssioui','0623423430','motorcycle','new here!'),
    (3,'kahlid bouanani','0623423690','car','new here!'),
    (4,'ayman laoudi','0623423480','motorcycle','new here!'),
    (5,'achraf ghani','0623679490','car','new here!'),
    (6,'housni ouchad','0623445490','motorcycle','new here!');
```

Ajoute 6 livreurs dans la table `couriers`. Comme aucune colonne n'est précisée, les valeurs sont données dans l'ordre des colonnes de la table (`id`, `name`, `phone`, `vehicle_type`, `description`).

### Insérer les livraisons

```sql
INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id) VALUES
    ('CMD-2026-0001', 'produit 01', 420.00, 'delivered', '2026-01-02', 1),
    ('CMD-2026-0002', 'produit 02', 230.00, 'delivered', '2026-01-15', 2),
    ('CMD-2026-0003', 'produit 03', 234.00, 'delivered', '2026-02-02', 3),
    ('CMD-2026-0004', 'produit 04', 563.00, 'pending', '2026-02-09', 4),
    ('CMD-2026-0005', 'produit 05', 432.00, 'pending', '2026-02-17', 5),
    ('CMD-2026-0006', 'produit 06', 44.00, 'delivered', '2026-02-25', 6),
    ('CMD-2026-0007', 'produit 07', 430.00, 'delivered', '2026-03-02', 2),
    ('CMD-2026-0008', 'produit 08', 420.00, 'delivered', '2026-04-02', 3),
    ('CMD-2026-0009', 'produit 09', 380.00, 'delivered', '2026-04-08', 6),
    ('CMD-2026-0010', 'produit 10', 454.00, 'pending', '2026-04-14', 5),
    ('CMD-2026-0011', 'produit 11', 442.00, 'delivered', '2026-04-23', 5),
    ('CMD-2026-0012', 'produit 12', 567.00, 'delivered', '2026-05-02', 4),
    ('CMD-2026-0013', 'produit 13', 34.00, 'delivered', '2026-05-12', 1),
    ('CMD-2026-0014', 'produit 14', 320.00, 'pending', '2026-05-21', 3),
    ('CMD-2026-0015', 'produit 15', 620.00, 'delivered', '2026-06-02', 2),
    ('CMD-2026-0016', 'produit 16', 460.00, 'delivered', '2026-06-11', 2),
    ('CMD-2026-0017', 'produit 17', 840.00, 'delivered', '2026-06-24', 5),
    ('CMD-2026-0018', 'produit 18', 940.00, 'delivered', '2026-07-03', 6),
    ('CMD-2026-0019', 'produit 19', 120.00, 'delivered', '2026-07-19', 6),
    ('CMD-2026-0020', 'produit 20', 210.00, 'delivered', '2026-08-03', 1),
    ('CMD-2026-0021', 'produit 21', 320.00, 'pending', '2026-08-20', 1),
    ('CMD-2026-0022', 'produit 22', 440.00, 'delivered', '2026-09-03', 1),
    ('CMD-2026-0023', 'produit 23', 570.00, 'delivered', '2026-10-03', 6),
    ('CMD-2026-0024', 'produit 24', 1000.00, 'pending', '2026-10-17', 6),
    ('CMD-2026-0025', 'produit 25', 880.00, 'delivered', '2026-11-03', 1),
    ('CMD-2026-0026', 'produit 26', 345.00, 'delivered', '2026-11-10', 6),
    ('CMD-2026-0027', 'produit 27', 200.00, 'pending', '2026-11-24', 2),
    ('CMD-2026-0028', 'produit 28', 110.00, 'delivered', '2026-12-03', 2),
    ('CMD-2026-0029', 'produit 29', 980.00, 'pending', '2026-12-08', 6),
    ('CMD-2026-0030', 'produit 30', 345.00, 'delivered', '2026-12-10', 3),
    ('CMD-2026-0031', 'produit 31', 275.00, 'delivered', '2026-12-12', 4);
```

Ajoute 31 livraisons réparties sur plusieurs mois (de janvier à décembre 2026), avec des montants, des statuts et des dates variés. La colonne `id` n'est pas précisée : elle est générée automatiquement.

### Modifier une livraison

```sql
update deliveries set status = 'delivered' where id = 4;
```

Passe la livraison d'`id` 4 du statut `pending` au statut `delivered`. Le `WHERE` garantit que seule cette ligne est modifiée.

### Supprimer une livraison

```sql
delete from deliveries where id = 9;
```

Supprime uniquement la livraison d'`id` 9. Sans `WHERE`, toutes les livraisons seraient supprimées.

---

## 3. Recherche et filtrage des livraisons

### Afficher les livreurs et toutes les livraisons

```sql
select * from couriers;
select * from deliveries;
```

Affiche toutes les lignes et toutes les colonnes de chaque table (`*` signifie « toutes les colonnes »).

### Afficher les livraisons en attente ou effectuées

```sql
select * from deliveries where status = 'pending';
select * from deliveries where status = 'delivered';
```

La première requête affiche uniquement les livraisons en attente, la seconde uniquement les livraisons effectuées.

### Livraisons dont le montant dépasse 500 DH

```sql
select * from deliveries where amount > 500;
```

Affiche les livraisons dont le montant est strictement supérieur à 500 DH.

### Livraisons effectuées entre deux dates

```sql
select * from deliveries where delivery_date BETWEEN '2026-05-01' and '2026-05-31';
```

Affiche les livraisons dont la date est comprise entre le 1er et le 31 mai 2026 (bornes incluses).

### Livraisons d'un livreur précis

```sql
SELECT * FROM deliveries WHERE courier_id = 2;
```

Affiche toutes les livraisons du livreur dont l'`id` est 2.

### Livraisons dont la description contient un motif

```sql
SELECT * FROM deliveries WHERE description LIKE '%1_';
```

`LIKE` recherche un motif dans le texte :
- `%` remplace n'importe quelle suite de caractères (même vide).
- `_` remplace exactement un caractère.

Ici, `'%1_'` trouve les descriptions où l'avant-dernier caractère est `1` (par exemple `produit 10`, `produit 11`, …, `produit 19`).

### Livraisons triées par date ou par montant

```sql
SELECT * FROM deliveries ORDER BY delivery_date DESC;
SELECT * FROM deliveries ORDER BY amount DESC;
```

`ORDER BY` trie les résultats. `DESC` donne l'ordre décroissant : de la plus récente à la plus ancienne pour la date, du plus grand au plus petit pour le montant. (`ASC` donnerait l'ordre croissant.)

### Les 5 livraisons avec les montants les plus élevés

```sql
SELECT * FROM deliveries ORDER BY amount DESC LIMIT 5;
```

Trie par montant décroissant et ne garde que les 5 premières lignes grâce à `LIMIT 5`.

### Les 10 dernières livraisons enregistrées

```sql
SELECT * FROM deliveries ORDER BY id DESC LIMIT 10;
```

Trie par `id` décroissant (les plus récemment ajoutées en premier) et garde les 10 premières lignes.

---

## 4. Calculs et statistiques

### Montant total des livraisons

```sql
select SUM(amount) as totalAmount FROM deliveries;
```

`SUM` additionne tous les montants. `as totalAmount` donne un nom à la colonne du résultat.

### Montant total des livraisons effectuées

```sql
select SUM(amount) as totalDeliveredAmount FROM deliveries where status = 'delivered';
```

Additionne uniquement les montants des livraisons au statut `delivered`.

### Montant total des livraisons en attente

```sql
select SUM(amount) as totalPendingAmount FROM deliveries where status = 'pending';
```

Additionne uniquement les montants des livraisons au statut `pending`.

### Nombre total de livraisons

```sql
select COUNT(*) as totalDeliveries FROM deliveries;
```

`COUNT(*)` compte le nombre de lignes de la table.

### Montant moyen des livraisons

```sql
select AVG(amount) as avrAmount FROM deliveries;
```

`AVG` calcule la moyenne des montants.

### Livraison ayant le montant le plus élevé

```sql
select * from deliveries order BY amount DESC LIMIT 1;
```

Trie par montant décroissant et garde seulement la première ligne : la livraison la plus chère.

### Livraison ayant le montant le moins élevé

```sql
select * from deliveries order BY amount ASC LIMIT 1;
```

Trie par montant croissant et garde seulement la première ligne : la livraison la moins chère.

### Montant total des livraisons effectuées pendant un mois précis

```sql
SELECT SUM(amount) AS monthly_delivered_amount
FROM deliveries
WHERE status = 'delivered'
  AND delivery_date BETWEEN '2026-05-01' AND '2026-05-31';
```

Additionne les montants des livraisons `delivered` dont la date est en mai 2026.

### Nombre de livraisons effectuées pendant un mois précis

```sql
SELECT COUNT(*) AS monthly_delivered_count
FROM deliveries
WHERE status = 'delivered'
  AND delivery_date BETWEEN '2026-05-01' AND '2026-05-31';
```

Compte les livraisons `delivered` dont la date est en mai 2026.

---

## Exécution

1. Ouvrir un client MySQL (MySQL Workbench, terminal, phpMyAdmin…).
2. Exécuter le fichier `database.sql`.
3. Vérifier les données avec `select * from couriers;` et `select * from deliveries;`.

> Les contraintes `CHECK` sont appliquées à partir de MySQL 8.0.16.