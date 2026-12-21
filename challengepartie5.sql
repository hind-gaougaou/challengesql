USE challengeSQL;


-- 21. Afficher les catégories contenant plus de deux produits.
     SELECT category FROM products
     GROUP BY category
     HAVING COUNT(*) > 2;
    
-- 22. Afficher les catégories dont la quantité totale en stock dépasse 10.
     SELECT  category FROM products
      GROUP BY category
     HAVING SUM(quantity)>10;



-- 23. Afficher les catégories dont le prix moyen est supérieur à 500 DH.
 SELECT  category FROM products
      GROUP BY category
     HAVING AVG(price)>500;

 
