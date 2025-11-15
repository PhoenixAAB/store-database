USE store_db;

-- 1. Get all products
SELECT * FROM products;

-- 2. Get all customers
SELECT * FROM customers;

-- 3. Show all orders with customer names
SELECT 
    o.id AS order_id,
    c.full_name AS customer,
    o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.id;

-- 4. Show each order with its items
SELECT
    oi.order_id,
    p.name AS product,
    oi.quantity,
    oi.total_price
FROM order_items oi
JOIN products p ON oi.product_id = p.id;

-- 5. Total sales per product
SELECT 
    p.name,
    SUM(oi.quantity) AS total_sold,
    SUM(oi.total_price) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.id
GROUP BY p.name;

-- 6. Customer purchase history
SELECT
    c.full_name,
    o.id AS order_id,
    o.order_date,
    SUM(oi.total_price) AS order_total
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id;

-- 7. Top 3 most expensive products
SELECT * FROM products ORDER BY price DESC LIMIT 3;

-- 8. Products low in stock (<10 items)
SELECT * FROM products WHERE stock < 10;

-- 9. Orders in January 2025
SELECT * FROM orders WHERE order_date BETWEEN '2025-01-01' AND '2025-01-31';
