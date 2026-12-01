-- Creating a table named sales and inserting the data inside the table 


CREATE TABLE sales (
    order_id INTEGER PRIMARY KEY,
    customer_name TEXT,
    city TEXT,
    product TEXT,
    category TEXT,
    quantity INTEGER,
    price REAL,
    order_status TEXT,
    order_date TEXT,
    email TEXT
);


INSERT INTO sales VALUES
(101, 'Arun', 'Chennai', 'Laptop', 'Electronics', 1, 55000, 'Delivered', '2026-11-01', 'arun@gmail.com'),
(102, 'Priya', 'Coimbatore', 'Mobile', 'Electronics', 2, 20000, 'Pending', '2026-11-02', 'priya@gmail.com'),
(103, 'Karthik', 'Madurai', 'Chair', 'Furniture', 1, 5000, 'Delivered', '2026-11-03', NULL),
(104, 'Divya', 'Chennai', 'Headphones', 'Electronics', 3, 2500, 'Cancelled', '2026-11-04', 'divya@gmail.com'),
(105, 'Rahul', 'Trichy', 'Table', 'Furniture', 2, 8000, 'Pending', '2026-11-05', NULL),
(106, 'Meena', 'Salem', 'Laptop', 'Electronics', 1, 55000, 'Delivered', '2026-11-06', 'meena@gmail.com'),
(107, 'Anu', 'Chennai', 'Mobile', 'Electronics', 1, 20000, 'Delivered', '2026-11-07', 'anu@gmail.com'),
(108, 'Vijay', 'Madurai', 'Chair', 'Furniture', 4, 5000, 'Cancelled', '2026-11-08', 'vijay@gmail.com'),
(109, 'Sneha', 'Coimbatore', 'Headphones', 'Electronics', 2, 2500, 'Delivered', '2026-11-09', NULL),
(110, 'Ravi', 'Trichy', 'Table', 'Furniture', 1, 8000, 'Pending', '2026-11-10', 'ravi@gmail.com'),
(111, 'Nisha', 'Salem', 'Mobile', 'Electronics', 2, 20000, 'Delivered', '2026-11-11', 'nisha@gmail.com'),
(112, 'Suresh', 'Chennai', 'Laptop', 'Electronics', 1, 55000, 'Pending', '2026-11-12', NULL);

---1.Display all sales records
Select * from sales

--2.Display only customer name and city 
select customer_name, city 
from sales;

--3.Find orders from Chennai 
select * 
from sales
where city = 'Chennai';

--4.Find delivered orders with price above ₹10,000 
select customer_name, city 
from sales 
where price > 10000 and order_status = 'Delivered';

--5.Find orders from Chennai or Madurai 
Select customer_name, product
from sales
where city = 'Chennai' or city = 'Madurai';

--6.Exclude cancelled orders 
Select * 
from sales 
where not order_status  = 'Cancelled';

--7.Find customers whose names start with 'A' 
Select customer_name
from sales
where customer_name like 'A%';

---8.Find products priced between ₹5,000 and ₹20,000
select product, price 
from sales
where price BETWEEN 5000 and 20000;

---9.Find orders belonging to cancelled and pending categories
Select customer_name 
from sales
where order_status In ('Cancelled', 'Pending');

--10.Find records with missing email addresses 
select customer_name
from sales
where email IS NULL;