-- Practice: store_sales database
-- Create a table named sales with these columns:
-- - sale_id: integer, primary key, auto-increment
-- - product_name: varchar, required
-- - category: varchar, required
-- - quantity_sold: integer, required
-- - unit_price: integer, required
-- Insert at least eight sales rows, with several products in the same category and some products appearing more than once.

-- Then write queries to:
-- 1. Count the total number of sales rows.
-- 2. Find the lowest and highest unit_price.
-- 3. Calculate the total quantity_sold.
-- 4. Calculate the average unit_price.
-- 5. For each category, show the number of sales rows.
-- 6. For each category, show the total quantity sold.
-- 7. For each category, show the average unit price.

CREATE TABLE sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    quantity_sold INT NOT NULL,
    unit_price INT NOT NULL
);
INSERT INTO sales (product_name, category, quantity_sold, unit_price)
VALUES ('Wireless Mouse', 'Electronics', 5, 25),
    ('Mechanical Keyboard', 'Electronics', 2, 85),
    ('USB-C Hub', 'Electronics', 4, 40),
    ('Office Chair', 'Furniture', 1, 220),
    ('Standing Desk', 'Furniture', 2, 450),
    ('Desk Lamp', 'Furniture', 6, 35),
    ('Office Chair', 'Furniture', 2, 220),
    ('Notebook Pack', 'Stationery', 10, 12),
    ('Gel Pens', 'Stationery', 15, 8);

-- 1. Count the total number of sales rows.
SELECT COUNT(*) FROM sales;

-- 2. Find the lowest and highest unit_price.
SELECT MIN(unit_price) AS 'Minimum Price', MAX(unit_price) AS 'Maximum Price' FROM sales;

-- 3. Calculate the total quantity_sold.
SELECT SUM(quantity_sold) AS Total FROM sales;

-- 4. Calculate the average unit_price.
SELECT AVG(unit_price) AS Average FROM sales;

-- 5. For each category, show the number of sales rows.
SELECT category, COUNT(*) AS sale_count
FROM sales
GROUP BY category;

-- 6. For each category, show the total quantity sold.
SELECT category, SUM(quantity_sold) AS total_quantity
FROM sales
GROUP BY category;

-- 7. For each category, show the average unit price.
SELECT category, AVG(unit_price) AS average_unit_price
FROM sales
GROUP BY category;

