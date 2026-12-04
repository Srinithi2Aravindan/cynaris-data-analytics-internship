--Creating customer table

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    region VARCHAR(50)
);

--Creating Sales table 
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    product VARCHAR(100),
    category VARCHAR(50),
    sale_date DATE,
    quantity INT,
    unit_price NUMERIC(10,2)
);

--Inserting value into customer table 
INSERT INTO customers VALUES
(1, 'Arun', 'Chennai'),
(2, 'Priya', 'Coimbatore'),
(3, 'Karthik', 'Madurai'),
(4, 'Divya', 'Chennai'),
(5, 'Meena', 'Salem');

--Inserting values into Sales table 
INSERT INTO sales VALUES
(101, 1, 'Laptop', 'Electronics', '2026-11-01', 1, 55000),
(102, 2, 'Phone', 'Electronics', '2026-11-02', 2, 18000),
(103, 3, 'Chair', 'Furniture', '2026-11-03', 3, 4500),
(104, 4, 'Table', 'Furniture', '2026-11-05', 1, 8000),
(105, 5, 'Headphones', 'Electronics', '2026-12-01', 2, 2500),
(106, 1, 'Desk', 'Furniture', '2026-12-02', 1, 12000),
(107, 2, 'Keyboard', 'Electronics', '2026-12-03', 3, 1500),
(108, 3, 'Laptop', 'Electronics', '2026-12-04', 1, 60000),
(109, 4, 'Chair', 'Furniture', '2026-12-05', 2, 5000),
(110, 5, 'Phone', 'Electronics', '2026-12-06', 1, 20000);

-- 1. Find sales transactions above average sales value

SELECT
    sale_id,
    product,
    quantity * unit_price AS sales_amount
FROM sales
WHERE quantity * unit_price > (
    SELECT AVG(quantity * unit_price)
    FROM sales
)
ORDER BY sales_amount DESC;

-- 2. Find the top-performing customer in each region

SELECT
    c.region,
    c.customer_id,
    c.customer_name,
    SUM(s.quantity * s.unit_price) AS total_sales
FROM customers c
JOIN sales s
    ON c.customer_id = s.customer_id
GROUP BY
    c.region,
    c.customer_id,
    c.customer_name
HAVING SUM(s.quantity * s.unit_price) = (
    SELECT MAX(customer_total)
    FROM (
        SELECT
            SUM(s2.quantity * s2.unit_price) AS customer_total
        FROM customers c2
        JOIN sales s2
            ON c2.customer_id = s2.customer_id
        WHERE c2.region = c.region
        GROUP BY c2.customer_id
    ) regional_sales
)
ORDER BY c.region;

-- 3A. Using nested subqueries

SELECT *
FROM (
    SELECT
        category,
        SUM(quantity * unit_price) AS category_revenue
    FROM sales
    GROUP BY category
) category_sales
WHERE category_revenue > (
    SELECT AVG(category_revenue)
    FROM (
        SELECT
            SUM(quantity * unit_price) AS category_revenue
        FROM sales
        GROUP BY category
    ) avg_sales
);

-- 3B. Rewriting using a CTE

WITH category_sales AS (
    SELECT
        category,
        SUM(quantity * unit_price) AS category_revenue
    FROM sales
    GROUP BY category
)
SELECT *
FROM category_sales
WHERE category_revenue > (
    SELECT AVG(category_revenue)
    FROM category_sales
);

-- 4. Using two chained CTEs

WITH customer_sales AS (
    SELECT
        c.customer_id,
        c.customer_name,
        c.region,
        SUM(s.quantity * s.unit_price) AS total_sales
    FROM customers c
    JOIN sales s
        ON c.customer_id = s.customer_id
    GROUP BY
        c.customer_id,
        c.customer_name,
        c.region
),
regional_average AS (
    SELECT
        region,
        AVG(total_sales) AS average_sales
    FROM customer_sales
    GROUP BY region
)
SELECT
    cs.customer_name,
    cs.region,
    cs.total_sales,
    ra.average_sales
FROM customer_sales cs
JOIN regional_average ra
    ON cs.region = ra.region
WHERE cs.total_sales > ra.average_sales
ORDER BY cs.region, cs.total_sales DESC;