-- Practice: tech_store products
-- Create a database named tech_store and a table named products with:
-- - product_id: integer, primary key, auto-increment
-- - product_name: varchar, required
-- - category: varchar, required
-- - price: decimal, required
-- - stock: integer, nullable
-- Insert at least 10 products. Include products in several categories, a range of prices and stock amounts, at least one product with NULL stock, and some names containing the word Pro.

-- Write queries to:
-- 1. Find products whose price is greater than 100.
-- 2. Find products priced at 50 or less.
-- 3. Find products whose price is not equal to 100.
-- 4. Find products priced between 50 and 200.
-- 5. Find products in the Electronics, Kitchen, or Outdoors.
-- 6. Find products not in the Electronics or Furniture categories.
-- 7. Find products whose name does not contain Pro.
-- 8. Find products with stock IS NULL.
-- 9. Find products that cost at least 100 and have stock greater than 0.
-- 10. Find products in the Outdoors category or priced below 50.
-- 11. Use CASE to label each product’s price as Budget (below 50), Mid-range (50 through 200), or Premium (above 200).
-- 12. Display each product name, price, and the label from your CASE expression.

CREATE DATABASE tech_store;
USE tech_store;
CREATE TABLE products(
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(7,2) NOT NULL,
    STOCK INT
);


INSERT INTO products (product_name, category, price, stock) VALUES
('UltraBook Pro 15', 'Electronics', 1299.99, 25),
('Wireless Ergonomic Mouse', 'Electronics', 49.50, 140),
('Studio Monitor Pro Headphones', 'Audio', 199.00, 12),
('Stainless Steel Coffee Maker', 'Kitchen', 89.95, 60),
('Chef Knife Pro Series', 'Kitchen', 115.00, NULL),
('Adjustable Standing Desk', 'Furniture', 349.99, 8),
('Mesh Office Chair', 'Furniture', 220.00, 15),
('Trail Running Shoes Pro', 'Footwear', 135.50, 42),
('Insulated Water Bottle 32oz', 'Outdoors', 29.99, 210),
('Compact Camping Tent', 'Outdoors', 175.00, NULL),
('Mechanical Gaming Keyboard', 'Electronics', 129.99, 33),
('Yoga Mat Non-Slip', 'Fitness', 39.00, 85);

-- 1. Find products whose price is greater than 100.
SELECT * FROM products WHERE price > 100;

-- 2. Find products priced at 50 or less.
SELECT * FROM products WHERE price <= 50;

-- 3. Find products whose price is not equal to 100.
SELECT * FROM products WHERE price != 100;

-- 4. Find products priced between 50 and 200.
SELECT * FROM products WHERE price BETWEEN 50 AND 200;

-- 5. Find products in the Electronics, Kitchen, or Outdoors.
SELECT * FROM   products WHERE category IN ('Electronics', 'Kitchen', 'Outdoors');

-- 6. Find products not in the Electronics or Furniture categories.
SELECT * FROM products WHERE category NOT IN ('Electronics', 'Furniture');

-- 7. Find products whose name does not contain Pro.
SELECT * FROM products WHERE product_name NOT LIKE '%Pro%';

-- 8. Find products with stock IS NULL.
SELECT * FROM products WHERE STOCK IS NULL;

-- 9. Find products that cost at least 100 and have stock greater than 0.
SELECT * FROM products WHERE price >= 100
AND STOCK > 0;

-- 10. Find products in the Outdoors category or priced below 50.
SELECT * FROM products WHERE category = 'Outdoors' OR price < 50;

-- 12. Use CASE to label each product’s price as Budget (below 50), Mid-range (50 through 200), or Premium (above 200).
SELECT *,
CASE
    WHEN price < 50 THEN 'Budget'
    WHEN price BETWEEN 50 AND 200 THEN 'Mid-Range'
    ELSE 'Premium'
END AS price_rating
FROM products;



