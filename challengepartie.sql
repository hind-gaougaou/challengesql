USE challengeSQL ;


-- 01. Afficher tous les produits.

SELECT * 
FROM products ;

-- 02. Afficher uniquement le nom et le prix des produits.

  SELECT name , price
  FROM products;

--   03. Afficher uniquement le nom et la quantité des produits.

   SELECT name , quantity 
  FROM products;


--   04. Afficher les différentes catégories de produits sans doublons.


  SELECT DISTINCT  category 
  FROM products;

