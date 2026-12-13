-- Apex Planet Internship - Task 2
-- SQL and Data Extraction

-- 1. Create Products Table
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT,
    category TEXT,
    quantity INTEGER,
    price REAL,
    sales REAL
);

-- 2. Insert Sample Data
INSERT INTO products VALUES
(1, 'Laptop', 'Electronics', 2, 50000, 100000),
(2, 'Mobile', 'Electronics', 3, 20000, 60000),
(3, 'Headphones', 'Accessories', 4, 2000, 8000),
(4, 'Tablet', 'Electronics', 2, 15000, 30000),
(5, 'Keyboard', 'Accessories', 3, 2000, 6000),
(6, 'Monitor', 'Electronics', 2, 12000, 24000),
(7, 'Mouse', 'Accessories', 3, 1500, 4500);

-- 3. Display All Records
SELECT * FROM products;

-- 4. WHERE Condition
SELECT * FROM products
WHERE category = 'Electronics';

-- 5. ORDER BY
SELECT * FROM products
ORDER BY sales DESC;

-- 6. LIMIT
SELECT * FROM products
LIMIT 5;

-- 7. Aggregate Functions
SELECT
COUNT(*) AS total_products,
SUM(sales) AS total_sales,
AVG(price) AS average_price,
MAX(price) AS highest_price,
MIN(price) AS lowest_price
FROM products;

-- 8. GROUP BY
SELECT category, SUM(sales) AS category_sales
FROM products
GROUP BY category;

-- 9. HAVING
SELECT category, SUM(sales) AS category_sales
FROM products
GROUP BY category
HAVING SUM(sales) > 10000;
