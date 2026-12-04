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

--Query 1 – Total number of sales transactions
SELECT COUNT(*) AS total_sales
FROM sales;

--Query 2 – Total revenue generated
SELECT SUM(quantity * unit_price) AS total_revenue
FROM sales;

--Query 3 – Average sales value
SELECT AVG(quantity * unit_price) AS average_sales_value
FROM sales;

--Query 4 – Highest sales value
SELECT MAX(quantity * unit_price) AS highest_sales
FROM sales;

--Query 5 – Lowest sales value
SELECT MIN(quantity * unit_price) AS lowest_sales
FROM sales;

--Query 6 – Region-wise sales
SELECT 
    c.region,
    SUM(s.quantity * s.unit_price) AS total_sales
FROM sales s
JOIN customers c
    ON s.customer_id = c.customer_id
GROUP BY c.region
ORDER BY total_sales DESC;

--Query 7 – Category-wise sales
SELECT 
    category,
    SUM(quantity * unit_price) AS category_revenue
FROM sales
GROUP BY category
ORDER BY category_revenue DESC;

--Query 8 – Monthly sales with HAVING
SELECT 
    DATE_TRUNC('month', sale_date)::DATE AS sales_month,
    SUM(quantity * unit_price) AS monthly_revenue
FROM sales
GROUP BY DATE_TRUNC('month', sale_date)
HAVING SUM(quantity * unit_price) > 50000
ORDER BY sales_month;

--Window Function – Running total of sales
SELECT 
    sale_id,
    sale_date,
    quantity * unit_price AS sales_amount,
    SUM(quantity * unit_price) OVER (
        ORDER BY sale_date, sale_id
    ) AS running_total
FROM sales
ORDER BY sale_date, sale_id;