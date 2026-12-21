USE challengeSQL;


-- 05. Afficher les produits dont le prix est supérieur à 500 DH.
  SELECT * FROM products 
  WHERE price > 500;

-- 06. Afficher les produits de la catégorie Accessoires.
 SELECT  * FROM products
 WHERE category = 'Accessoires';
 

-- 07. Afficher les produits en rupture de stock (quantité égale à 0).

SELECT * FROM products
WHERE quantity = 0;

-- 08. Afficher les produits à moins de 500 DH et dont la quantité est supérieure à 0.
SELECT * FROM products
WHERE price < 500 AND quantity >0;

-- 09. Afficher les produits de la catégorie Audio ou Informatique.

SELECT * FROM products 
WHERE category ='Informatique' OR  category ='Audio';
