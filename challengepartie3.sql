USE challengeSQL;


-- 10. Afficher les produits du moins cher au plus cher.

 SELECT * FROM products
ORDER BY price ;

-- 11. Afficher les produits du plus cher au moins cher.
SELECT * FROM products
ORDER BY price DESC;


-- 12. Afficher les trois produits les plus chers.

  SELECT * FROM products
ORDER BY price DESC
LIMIT 3;


-- 13. Afficher le nombre total de produits (références).
  SELECT COUNT(*) AS total FROM products;
  
-- 14. Afficher le nombre de produits en rupture de stock.
 select COUNT(* ) FROM products
 WHERE quantity = 0;
-- 15. Calculer la quantité totale en stock.
  select SUM(quantity) AS some FROM  products;
-- 16. Calculer le prix moyen des produits.
    SELECT AVG(price) AS moyen FROM products;
-- 17. Afficher le prix le plus élevé et le prix le plus bas.
  select  MAX(price), MIN(price) FROM products;

