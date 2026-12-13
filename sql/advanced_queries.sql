-- Apex Planet Internship - Task 2
-- Advanced SQL Queries

-- 1. Subquery: Products with sales above average
SELECT *
FROM products
WHERE sales > (
    SELECT AVG(sales)
    FROM products
);

-- 2. CTE: Category-wise sales
WITH category_summary AS (
    SELECT category, SUM(sales) AS total_sales
    FROM products
    GROUP BY category
)
SELECT *
FROM category_summary;

-- 3. ROW_NUMBER
SELECT
    product_name,
    sales,
    ROW_NUMBER() OVER (ORDER BY sales DESC) AS row_num
FROM products;

-- 4. RANK
SELECT
    product_name,
    sales,
    RANK() OVER (ORDER BY sales DESC) AS sales_rank
FROM products;

-- 5. LAG
SELECT
    product_name,
    sales,
    LAG(sales) OVER (ORDER BY product_id) AS previous_sales
FROM products;

-- 6. LEAD
SELECT
    product_name,
    sales,
    LEAD(sales) OVER (ORDER BY product_id) AS next_sales
FROM products;

-- 7. Create View
CREATE VIEW IF NOT EXISTS product_sales_view AS
SELECT product_name, category, sales
FROM products;

-- 8. Display View
SELECT * FROM product_sales_view;

-- 9. Cumulative Sales
SELECT
    product_name,
    sales,
    SUM(sales) OVER (
        ORDER BY product_id
    ) AS cumulative_sales
FROM products;

-- 10. Category Performance
SELECT
    category,
    COUNT(*) AS total_products,
    SUM(sales) AS total_sales,
    AVG(price) AS average_price
FROM products
GROUP BY category
ORDER BY total_sales DESC;
