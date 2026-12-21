USE  challengeSQL;

-- 24. Afficher le nom et le prix des produits ainsi que la quantité de chaque vente.
   SELECT  products.name, products.price,sales.quantity from products
   LEFT JOIN  sales
   ON products.id=sales.product_id
  
-- 25. Afficher tous les produits avec l’identifiant de leurs ventes, y compris les produits jamais vendus.
  SELECT  products.name, products.price,sales.quantity,sales.id from products
   LEFT JOIN  sales
   ON products.id=sales.product_id
-- 26. Afficher uniquement les produits jamais vendus (indice : LEFT JOIN et IS NULL).
  
SELECT products.*
FROM products
LEFT JOIN sales
  ON products.id=sales.product_id
WHERE sales.id IS NULL ;
-- 27. Afficher le nombre de ventes par produit, y compris ceux sans vente (indice : LEFT JOIN, GROUP BY p.id, p.name et COUNT(s.id)).

SELECT products.id,products.name, count(sales.id) from products
   LEFT JOIN sales
   ON products.id=sales.product_id
   GROUP BY  products.id ,products.name;
    
-- 28. Afficher les produits ayant au moins deux ventes (indice : GROUP BY et HAVING).
       

SELECT products.id, products.name, COUNT(sales.id) AS nb_ventes

 from products
   INNER JOIN sales
   ON products.id=sales.product_id
    GROUP BY  products.id ,products.name
   HAVING  COUNT( sales.id )>=2;



-- Attention : COUNT(s.id) compte uniquement les ventes qui existent. Avec LEFT JOIN, COUNT(*) compterait aussi la ligne du produit sans vente.
