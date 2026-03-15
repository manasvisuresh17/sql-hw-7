-- Step 1: Create customers table
CREATE TABLE customers (
    cust_id INT PRIMARY KEY,
    cust_name VARCHAR(100),
    country VARCHAR(50)
);

-- Step 2: Create products table
CREATE TABLE products (
    prod_id INT PRIMARY KEY,
    prod_name VARCHAR(100),
    cust_id INT,
    FOREIGN KEY (cust_id) REFERENCES customers(cust_id)
);

-- Step 3: Insert sample customers
INSERT INTO customers (cust_id, cust_name, country) VALUES
(1, 'Aarav Kumar', 'India'),
(2, 'Ananya Roy', 'USA'),
(3, 'George Morgan', 'UK'),
(4, 'Amol Verma', 'Canada'),
(5, 'Victoria Jordan', 'Australia'),
(6, 'Arjun Kapoor', 'Germany');

-- Step 4: Insert sample products
INSERT INTO products (prod_id, prod_name, cust_id) VALUES
(101, 'Smartphone', 1),
(102, 'Laptop', 2),
(103, 'Tablet', 3),
(104, 'Headphones', 4),
(105, 'Smartwatch', 5),
(106, 'Camera', 6);

-- Step 5: Queries

-- 1. Customers whose names start with 'A'
SELECT c.cust_name, c.country, p.prod_name
FROM customers c
JOIN products p ON c.cust_id = p.cust_id
WHERE c.cust_name LIKE 'A%';

-- 2. Customers whose names contain 'or'
SELECT c.cust_name, c.country, p.prod_name
FROM customers c
JOIN products p ON c.cust_id = p.cust_id
WHERE c.cust_name LIKE '%or%';

-- 3. All customer details with products
SELECT c.cust_name, c.country, p.prod_name
FROM customers c
JOIN products p ON c.cust_id = p.cust_id
ORDER BY c.cust_name;

-- 4. Distinct countries where products are expected
SELECT DISTINCT country
FROM customers
ORDER BY country;