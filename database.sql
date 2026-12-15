-- =====================================
-- 1. CREATION DE LA BASE DE DONNEES
-- =====================================

CREATE DATABASE IF NOT EXISTS delivery_service;
USE delivery_service;


-- =====================================
-- 2. CREATION DE LA TABLE COURIERS
-- =====================================

CREATE TABLE IF NOT EXISTS couriers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    vehicle_type ENUM('motorcycle', 'car') NOT NULL,
    description TEXT
);


-- =====================================
-- 3. CREATION DE LA TABLE DELIVERIES
-- =====================================

CREATE TABLE IF NOT EXISTS deliveries (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_reference VARCHAR(50) UNIQUE NOT NULL,
    description TEXT NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    status ENUM('pending', 'delivered') NOT NULL DEFAULT 'pending',
    delivery_date DATE NOT NULL,
    courier_id INT NOT NULL,
    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);


-- =====================================
-- 4. INSERTION DES LIVREURS
-- =====================================

INSERT INTO couriers (name, phone, vehicle_type, description)
VALUES
('Ahmed Benali', '0612345678', 'motorcycle', 'Livreur rapide'),
('Youssef Amrani', '0623456789', 'car', 'Livreur expérimenté'),
('Omar Idrissi', '0634567890', 'motorcycle', 'Disponible le matin'),
('Hamza Alaoui', '0645678901', 'car', 'Livreur professionnel'),
('Mehdi Tazi', '0656789012', 'motorcycle', 'Disponible tous les jours'),
('Anas Fassi', '0667890123', 'car', 'Livreur à temps plein');


-- =====================================
-- 5. INSERTION DES LIVRAISONS
-- =====================================

INSERT INTO deliveries
(order_reference, description, amount, status, delivery_date, courier_id)
VALUES
('CMD001', 'Livraison de vêtements', 250.00, 'delivered', '2026-01-05', 1),
('CMD002', 'Livraison de chaussures', 650.00, 'delivered', '2026-01-10', 2),
('CMD003', 'Livraison de nourriture', 120.00, 'pending', '2026-01-15', 3),
('CMD004', 'Livraison de meubles', 1200.00, 'delivered', '2026-01-20', 4),
('CMD005', 'Livraison de livres', 180.00, 'pending', '2026-02-02', 5),
('CMD006', 'Livraison de matériel informatique', 950.00, 'delivered', '2026-02-05', 6),
('CMD007', 'Livraison de téléphone', 1500.00, 'delivered', '2026-02-12', 1),
('CMD008', 'Livraison de produits alimentaires', 300.00, 'pending', '2026-02-18', 2),
('CMD009', 'Livraison de vêtements', 450.00, 'delivered', '2026-02-22', 3),
('CMD010', 'Livraison de télévision', 2500.00, 'delivered', '2026-03-01', 4),
('CMD011', 'Livraison de chaussures', 550.00, 'pending', '2026-03-05', 5),
('CMD012', 'Livraison de médicaments', 90.00, 'delivered', '2026-03-10', 6),
('CMD013', 'Livraison de meubles', 1800.00, 'delivered', '2026-03-15', 1),
('CMD014', 'Livraison de livres', 220.00, 'pending', '2026-03-20', 2),
('CMD015', 'Livraison d''ordinateur', 3200.00, 'delivered', '2026-04-02', 3),
('CMD016', 'Livraison de nourriture', 150.00, 'pending', '2026-04-07', 4),
('CMD017', 'Livraison de vêtements', 700.00, 'delivered', '2026-04-12', 5),
('CMD018', 'Livraison de téléphone', 1100.00, 'delivered', '2026-04-18', 6),
('CMD019', 'Livraison de produits cosmétiques', 350.00, 'pending', '2026-04-23', 1),
('CMD020', 'Livraison de réfrigérateur', 4000.00, 'delivered', '2026-05-01', 2),
('CMD021', 'Livraison de livres', 100.00, 'pending', '2026-05-06', 3),
('CMD022', 'Livraison de chaussures', 800.00, 'delivered', '2026-05-11', 4),
('CMD023', 'Livraison de meubles', 2100.00, 'delivered', '2026-05-16', 5),
('CMD024', 'Livraison de nourriture', 200.00, 'pending', '2026-05-21', 6),
('CMD025', 'Livraison d''ordinateur', 2800.00, 'delivered', '2026-06-02', 1),
('CMD026', 'Livraison de vêtements', 400.00, 'pending', '2026-06-07', 2),
('CMD027', 'Livraison de télévision', 1900.00, 'delivered', '2026-06-12', 3),
('CMD028', 'Livraison de matériel informatique', 1300.00, 'delivered', '2026-06-17', 4),
('CMD029', 'Livraison de produits alimentaires', 160.00, 'pending', '2026-06-22', 5),
('CMD030', 'Livraison de meubles', 3500.00, 'delivered', '2026-06-27', 6),
('CMD031', 'Livraison de téléphone', 600.00, 'pending', '2026-06-29', 1);


-- Afficher toutes les livraisons
SELECT * FROM deliveries;

-- Afficher les livraisons en attente
SELECT * FROM deliveries WHERE status = 'pending';

-- Afficher les livraisons effectuées
SELECT * FROM deliveries WHERE status = 'delivered';

-- Rechercher les livraisons dont le montant dépasse 500 DH
SELECT * FROM deliveries WHERE amount > 500;

-- Afficher les livraisons effectuées entre deux dates
SELECT * FROM deliveries WHERE status = 'delivered' AND delivery_date BETWEEN '2026-01-01' AND '2026-03-31';


-- Rechercher les livraisons d'un livreur précis
SELECT * FROM deliveries WHERE courier_id = 3;


-- Rechercher les livraisons dont la description contient un mot précis
SELECT * FROM deliveries WHERE description LIKE '%téléphone%';


-- Trier les livraisons par date (de la plus ancienne à la plus récente)
SELECT * FROM deliveries ORDER BY delivery_date ASC;

-- Trier les livraisons par montant (du plus élevé au moins élevé)
SELECT * FROM deliveries ORDER BY amount DESC;


-- Afficher les 5 livraisons ayant les montants les plus élevés
SELECT * FROM deliveries ORDER BY amount DESC LIMIT 5;


-- Afficher les 10 dernières livraisons enregistrées
SELECT * FROM deliveries ORDER BY id DESC LIMIT 10;


-- Calculer le montant total des livraisons
SELECT SUM(amount) AS montant_total FROM deliveries;


-- Calculer le montant total des livraisons effectuées
SELECT SUM(amount) AS total_delivered FROM deliveries WHERE status = 'delivered';


-- Calculer le montant total des livraisons en attente
SELECT SUM(amount) AS total_pending FROM deliveries WHERE status = 'pending';

-- Calculer le nombre total de livraisons
SELECT COUNT(*) AS nombre_total_livraisons
FROM deliveries;


-- Calculer le montant moyen des livraisons
SELECT AVG(amount) AS montant_moyen FROM deliveries;


-- Identifier la livraison ayant le montant le plus élevé
SELECT * FROM deliveries ORDER BY amount DESC LIMIT 1;


-- Identifier la livraison ayant le montant le moins élevé
SELECT * FROM deliveries ORDER BY amount ASC LIMIT 1;


-- Calculer le montant total des livraisons effectuées pendant mars 2026
SELECT SUM(amount) AS total_mars FROM deliveries WHERE status = 'delivered' AND delivery_date >= '2026-03-01' AND delivery_date < '2026-04-01';


-- Calculer le nombre de livraisons effectuées pendant mars 2026
SELECT COUNT(*) AS nombre_livraisons_mars FROM deliveries WHERE status = 'delivered' AND delivery_date >= '2026-03-01' AND delivery_date < '2026-04-01';