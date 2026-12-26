-- LEAD() & LAG() — Practical Session
-- Our practice dataset
-- Imagine we're analysing a company's monthly revenue.
-- Table: monthly_sales
-- sale_id	month_number	month	revenue
-- 1	1	January	10000
-- 2	2	February	15000
-- 3	3	March	12000
-- 4	4	April	20000
-- 5	5	May	18000
-- 6	6	June	25000
-- 7	7	July	22000
-- 8	8	August	30000


CREATE TABLE monthly_sales(
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    month_number INT,
    month VARCHAR(100),
    revenue INT
);

INSERT INTO monthly_sales (sale_id, month_number, month, revenue)
VALUES
    (1, 1, 'January', 10000),
    (2, 2, 'February', 15000),
    (3, 3, 'March', 12000),
    (4, 4, 'April', 20000),
    (5, 5, 'May', 18000),
    (6, 6, 'June', 25000),
    (7, 7, 'July', 22000),
    (8, 8, 'August', 30000);

-- Exercise 1 — Retrieve previous month's revenue
-- The company's management wants to compare monthly revenue with the previous month.
-- Your task is to write a query that:
-- 1. Displays month.
-- 2. Displays revenue.
-- 3. Uses LAG() to retrieve the previous month's revenue.
-- 4. Names the generated column previous_revenue.
-- 5. Orders the window using month_number.

SELECT
    month,
    revenue,
    LAG(revenue) OVER(ORDER BY month_number) AS previous_revenue
FROM monthly_sales;

-- Exercise 2 
-- Task: Retrieve the revenue of the following month for every row in monthly_sales. Display the month, current revenue, and the following month's revenue.

SELECT
    month,
    revenue,
    LEAD(revenue) OVER(ORDER BY month_number) AS following_revenue
FROM monthly_sales;

-- Exercise 3 
-- A business wants to compare each month's revenue with the revenue from two months earlier.

SELECT
    month,
    revenue,
    revenue - LAG(revenue, 2) OVER(ORDER BY month_number) AS revenue_difference
FROM monthly_sales;

-- Exercise 4
-- Some reports should display 0 instead of NULL when there is no previous month's revenue.
-- Write a query that retrieves the previous month's revenue and uses 0 when no previous month exists.
SELECT
    month,
    revenue,
    LAG(revenue, 1, 0) OVER(ORDER BY month_number) AS previous_revenue
FROM monthly_sales;


-- Exercise 5
-- A company wants to analyse its monthly revenue performance.
-- Calculate the difference between each month's revenue and the previous month's revenue. Also display whether revenue increased or decreased.

SELECT
    month,
    revenue,
    revenue - LAG(revenue) OVER(ORDER BY month_number) AS revenue_difference,
    LAG(revenue) OVER(ORDER BY month_number) AS previous_revenue,
    CASE 
        WHEN LAG(revenue) OVER(ORDER BY month_number) IS NULL
            THEN 'NO PREVIOUS DATA'
        WHEN revenue - LAG(revenue) OVER(ORDER BY month_number) > 0
            THEN 'INCREASED'
        WHEN revenue - LAG(revenue) OVER(ORDER BY month_number) < 0
            THEN 'DECREASED'
        ELSE 'UNCHANGED'
    END AS revenue_status
FROM monthly_sales;
