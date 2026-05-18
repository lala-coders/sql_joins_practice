/* =========================
   SELF JOIN - EMPLOYEES
========================= */

CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    manager_id INT
);

INSERT INTO employees (emp_id, emp_name, manager_id)
VALUES
(1,'ABC',NULL),
(2,'BCD',1),
(3,'CDE',1),
(4,'DEF',2);

/* SELF JOIN: Employee → Manager */
SELECT
    e.emp_id AS employee_id,
    e.emp_name AS employee_name,
    m.emp_name AS manager_name
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.emp_id;


/* =========================
   CROSS JOIN EXAMPLE 1
========================= */

CREATE TABLE colors (
    color_id INT PRIMARY KEY,
    color_name VARCHAR(20)
);

INSERT INTO colors VALUES
(1, 'Red'),
(2, 'Blue');

CREATE TABLE sizes (
    size_id INT PRIMARY KEY,
    size_name VARCHAR(10)
);

INSERT INTO sizes VALUES
(101, 'M'),
(102, 'L');

SELECT *
FROM colors
CROSS JOIN sizes;


/* =========================
   CUSTOMER - PRODUCT - ORDER JOIN
========================= */

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO customers VALUES
(1, 'Rahul'),
(2, 'Priya'),
(3, 'Aman');

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price NUMERIC(10,2)
);

INSERT INTO products VALUES
(101, 'Laptop', 50000.00),
(102, 'Mouse', 1000.00),
(103, 'Keyboard', 2000.00);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE
);

INSERT INTO orders VALUES
(1, 1, 101, 1, '2024-01-10'),
(2, 2, 102, 2, '2024-02-15'),
(3, 1, 103, 1, '2024-03-20'),
(4, 3, 102, 3, '2023-12-25');


/* INNER JOIN - FULL ORDER DETAILS */
SELECT
    o.order_id,
    c.name AS customer_name,
    p.product_name,
    o.quantity,
    (o.quantity * p.price) AS order_price
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;


/* =========================
   BASIC FILTER QUERIES
========================= */

-- Show all customers
SELECT * FROM customers;

-- Filter by ID
SELECT * FROM customers
WHERE customer_id = 2;

-- BETWEEN condition
SELECT * FROM products
WHERE price BETWEEN 1000 AND 40000;

-- IN condition
SELECT * FROM customers
WHERE customer_id IN (1, 3);