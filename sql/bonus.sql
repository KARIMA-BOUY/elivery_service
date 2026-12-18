-- En tant que développeur Back-End, je vais calculer le montant total des livraisons.
SELECT d.description , c.name FROM deliveries d INNER JOIN couriers c 
ON d.courier_id =c.id ;


-- En tant que développeur Back-End, je vais afficher tous les livreurs avec le nombre de
-- livraisons associées, y compris ceux qui n'ont effectué aucune livraison

SELECT c.name, COUNT(d.id) AS total FROM  deliveries d LEFT JOIN couriers c 
ON c.id =d.courier_id 
GROUP BY c.id ,c.name ;


-- En tant que développeur Back-End, je vais identifier les livreurs qui n'ont encore effectué
-- aucune livraison.
SELECT c.name  FROM couriers c 
LEFT JOIN deliveries d 
ON c.id = d.courier_id
WHERE d.id IS NULL ;



-- En tant que développeur Back-End, je vais calculer le montant total des livraisons pour
-- chaque livreur.
SELECT c.name,SUM(d.amount) AS montant_total FROM couriers c
INNER JOIN deliveries d 
ON d.courier_id = c.id
GROUP BY  c.name , c.id;


-- En tant que développeur Back-End, je vais calculer le nombre de livraisons effectuées
-- par chaque livreur.

SELECT c.name, COUNT(d.amount) AS nombre_livraisons 
FROM couriers c 
LEFT JOIN deliveries d 
ON c.id =d.courier_id 
GROUP BY c.name ,c.id ;


-- En tant que développeur Back-End, je vais identifier les livreurs dont le montant total des
-- livraisons dépasse 5 000 DH.

SELECT c.name, SUM(d.amount) AS montant_total
FROM couriers c INNER JOIN deliveries d
ON d.courier_id = c.id
GROUP BY c.id, c.name
HAVING SUM(d.amount) > 5000;


-- En tant que développeur Back-End, je vais identifier le mois pendant lequel le montant
-- total des livraisons était le plus élevé.

SELECT MONTH(delivery_date) AS MOUNTH,SUM(amount) AS total 
FROM deliveries 
GROUP BY MONTH(delivery_date )
ORDER BY total DESC 
LIMIT 1;



-- En tant que développeur Back-End, je vais afficher les livraisons dont le montant est
-- supérieur à la moyenne des livraisons.

SELECT * FROM deliveries WHERE amount > (SELECT AVG(amount)FROM deliveries);


--  En tant que développeur Back-End, je vais comparer le montant total des livraisons
-- entre deux mois différents.

SELECT MONTH(delivery_date) AS mois,
    SUM(amount) AS montant_total
FROM deliveries
WHERE MONTH(delivery_date) IN (1, 2)
GROUP BY MONTH(delivery_date);