
USE challengeSQL;


-- 18. Afficher le nombre de produits par catégorie. (Reproduire puis vérifier l’exemple.)
SELECT category , count (*) AS nb_produits FROM products
GROUP BY category;



-- 19. Calculer la quantité totale en stock par catégorie.
SELECT category, SUM(quantity) AS total_stock
FROM products
GROUP BY category
HAVING SUM(quantity)> 0;


-- 20. Calculer le prix moyen des produits par catégorie.

     
SELECT category, AVG(price) FROM products
GROUP BY category;

