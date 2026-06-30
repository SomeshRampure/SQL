-- Create database
CREATE DATABASE ecommerce_db;
USE ecommerce_db;

-- Create users table
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Create products table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0
);

-- Create orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(20) DEFAULT 'PENDING',
    total_amount DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Insert users
INSERT INTO users (username, email, status)
VALUES 
    ('somesh', 'somesh@test.com', 'ACTIVE'),
    ('alex', 'alex@test.com', 'ACTIVE'),
    ('sarah', 'sarah@test.com', 'INACTIVE');

-- Insert products
INSERT INTO products (product_name, category, price, stock)
VALUES 
    ('Laptop', 'Electronics', 75000.00, 15),
    ('Headphones', 'Electronics', 2500.00, 50),
    ('T-Shirt', 'Clothing', 500.00, 100);

-- Insert orders
INSERT INTO orders (user_id, order_date, order_status, total_amount)
VALUES 
    (1, '2026-06-10 14:30', 'COMPLETED', 8000.00),
    (2, '2026-06-12 10:15', 'CANCELLED', 2500.00),
    (1, '2026-06-15 16:45', 'COMPLETED', 500.00);

-- Test queries
SELECT * FROM users;
SELECT * FROM products;
SELECT * FROM orders;
SELECT user_id, username, status FROM users WHERE status = 'ACTIVE';
SELECT order_id, total_amount FROM orders ORDER BY order_date DESC;
SELECT COUNT(*) AS total_users FROM users;

select user_id, username, status
from users ;

select user_id, username, status
from users 
where status = 'Active';

select product_id, product_name, category, price, stock
from products
-- where price > 5000 
order by price desc ;

select count(*) as total_users
from users 
where status = 'Active';

select status, count(*) as count
from users 
group by status;

-- 1. Sturctured Query Langauge, to interact with relational databaases, to read, insert, update, delete data. For QA, verify that what they see in UI/API is actually stored correctly in the database
-- 2. select user
--    from table
--    where age < 18
--    order by age desc
-- 3. SELECT COUNT(*) AS failed_orders
-- FROM orders
-- WHERE status = 'FAILED';
-- SELECT COUNT(DISTINCT user_id) AS unique_users
-- FROM users;
-- 4. SELECT *
-- FROM customers
-- WHERE city = 'Pune';
-- 5. COUNT(*) → counts all rows, including those with NULL values.
-- COUNT(column_name) → counts only rows where that column is NOT NULL.
-- 6.SELECT *
-- FROM customers
-- WHERE phone IS NULL;
-- 7. SELECT *
-- FROM orders
-- ORDER BY order_date DESC;
