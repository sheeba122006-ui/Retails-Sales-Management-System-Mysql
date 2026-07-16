CREATE DATABASE retail_sales;

USE retail_sales;

-- Customers Table
CREATE TABLE customers(
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(30)
);

-- Products Table
CREATE TABLE products(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(30),
    price DECIMAL(10,2)
);

-- Orders Table
CREATE TABLE orders(
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert Customers
INSERT INTO customers VALUES
(1,'Aman','Delhi'),
(2,'Priya','Mumbai'),
(3,'Rahul','Kolkata'),
(4,'Sneha','Bengaluru'),
(5,'Ali','Patna');

-- Insert Products
INSERT INTO products VALUES
(101,'Laptop','Electronics',55000),
(102,'Mouse','Electronics',700),
(103,'Keyboard','Electronics',1200),
(104,'Chair','Furniture',3500),
(105,'Desk','Furniture',6000);

-- Insert Orders
INSERT INTO orders VALUES
(1,1,101,1,'2026-01-10'),
(2,1,102,2,'2026-01-10'),
(3,2,104,1,'2026-02-02'),
(4,3,105,1,'2026-02-15'),
(5,4,103,2,'2026-03-01'),
(6,5,102,5,'2026-03-11'),
(7,2,101,1,'2026-04-04'),
(8,3,103,1,'2026-04-22'),
(9,4,104,3,'2026-05-10'),
(10,5,105,1,'2026-05-20');

-- Analysis Queries

-- Show all customers
SELECT * FROM customers;

-- Show all products
SELECT * FROM products;

-- Show all orders
SELECT * FROM orders;

-- Category-wise product count
SELECT category, COUNT(*) AS products
FROM products
GROUP BY category;

-- Total items sold
SELECT SUM(quantity) AS total_items
FROM orders;

-- Top-selling products
SELECT p.product_name, SUM(o.quantity) AS quantity_sold
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY quantity_sold DESC;

-- Highest spending customer
SELECT c.customer_name,
SUM(o.quantity * p.price) AS total_spent
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN products p
ON o.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;

-- Average product price
SELECT category,
AVG(price) AS average_price
FROM products
GROUP BY category;

-- Orders with quantity greater than 1
SELECT *
FROM orders
WHERE quantity > 1;

-- Number of orders by city
SELECT c.city,
COUNT(*) AS total_orders
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
GROUP BY c.city;
