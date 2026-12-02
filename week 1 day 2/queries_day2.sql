
-- Creating customers table

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT,
    city TEXT
);
--inserting values into customers table

INSERT INTO customers VALUES
(1, 'Arun', 'Chennai'),
(2, 'Priya', 'Coimbatore'),
(3, 'Karthik', 'Madurai'),
(4, 'Divya', 'Salem');

-- Creating orders table
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date TEXT
);

--inserting values into orders table
INSERT INTO orders VALUES
(101, 1, '2026-12-01'),
(102, 2, '2026-12-02'),
(103, 1, '2026-12-03'),
(104, 5, '2026-12-03');

-- Creating products table
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT,
    price REAL
);

--inserting values into products table
INSERT INTO products VALUES
(201, 'Laptop', 50000),
(202, 'Mouse', 800),
(203, 'Keyboard', 1500);

--creating order items table
CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER
);
--inserting values into order items table
INSERT INTO order_items VALUES
(1, 101, 201, 1),
(2, 101, 202, 2),
(3, 102, 203, 1),
(4, 103, 202, 1);


---Q1. Write a query to display customer names along with their order IDs and order dates. Show only customers who have placed orders.

select c.customer_name, o.order_id, o.order_date 
from customers c
inner join orders o
on c.customer_id = o.customer_id; 

-- Inner join is used here because it should return only the common values in the both tables 

--Q2. Display all customers and their order IDs. Include customers who have never placed an order.


select * 
from customers c 
left join orders o
on c.customer_id = o.customer_id;

-- Left join is used here because we need to show the entire data from left table as per the question.

--Q3. Display all orders along with customer names. Include orders even if the corresponding customer record doesn't exist

select * 
from customers c 
right join orders o 
on c.customer_id = o.customer_id;

-- Right join is used because in question it is mentioned that Include orders even if the corresponding customer record doesn't exist, so we need to display all the records from right table.

--Q4. Display all customers and all orders, including unmatched records from both tables.
select * 
from customers c 
full outer join orders o 
on c.customer_id = o.customer_id;

--Q5. Display customer names, order IDs, product names, and quantities.

select c.customer_name, o.order_id, p.product_name, oi.quantity 
from customers c 
inner join orders o
on c.customer_id = o.customer_id
inner join order_items oi 
on o.order_id = oi.order_id
inner join products p 
on oi.product_id = p.product_id;

--this is the output 
--customer_nameorder_idproduct_namequantity
--Arun101Laptop1
--Arun101Mouse2
--Priya102Keyboard1
--Arun103Mouse1

-- Question 6 is araised from the output of Q5 Q6. Why does a customer appear more than once when they have multiple orders or order items?

--My answer :
-- Arun appears three times because he placed two orders.
-- Order 101 contains two different products: Laptop and Mouse.
-- Order 103 contains Mouse.
-- These are valid rows representing a one-to-many relationship,
-- not duplicate records.

--Q7. Your manager wants one row per customer. How would you modify your query to show each customer only once while preserving useful order information?


SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name;

--Q8. Find pairs of customers who belong to the same city. Do not display a customer paired with themselves or duplicate reversed pairs.


SELECT
    a.customer_name AS customer1,
    b.customer_name AS customer2,
    a.city
FROM customers a
INNER JOIN customers b
    ON a.city = b.city
    AND a.customer_id < b.customer_id;

--Use table aliases for readable queries
-- All the queries were written with aliases