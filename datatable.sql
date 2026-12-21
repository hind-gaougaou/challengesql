CREATE DATABASE IF NOT EXISTS challengeSQL;
USE challengeSQL;

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    quantity INT NOT NULL DEFAULT 0
);

CREATE TABLE sales (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO products (id, name, category, price, quantity) VALUES
(1, 'Laptop', 'Informatique', 6000, 5),
(2, 'Souris', 'Accessoires', 100, 20),
(3, 'Clavier', 'Accessoires', 250, 10),
(4, 'Smartphone', 'Téléphonie', 3000, 8),
(5, 'Casque', 'Audio', 400, 0),
(6, 'Écran', 'Informatique', 1500, 4),
(7, 'Chargeur', 'Accessoires', 100, 15),
(8, 'Écouteurs', 'Audio', 200, 0);

INSERT INTO sales (id, product_id, quantity) VALUES
(1, 1, 2),
(2, 2, 3),
(3, 2, 1),
(4, 3, 2),
(5, 4, 1),
(6, 6, 2);

