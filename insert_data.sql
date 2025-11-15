USE store_db;

-- Insert customers
INSERT INTO customers (full_name, email, phone) VALUES
("Ali Rezaei", "ali@example.com", "09121234567"),
("Sara Mohammadi", "sara@example.com", "09123334455"),
("John Carter", "john@example.com", "09351239876");

-- Insert products
INSERT INTO products (name, price, stock) VALUES
("Laptop Lenovo", 850.00, 12),
("iPhone 13", 1200.00, 7),
("AirPods Pro", 249.99, 20),
("Gaming Mouse", 59.99, 50),
("Mechanical Keyboard", 129.50, 30);

-- Insert orders
INSERT INTO orders (customer_id, order_date) VALUES
(1, "2025-01-15"),
(2, "2025-01-20"),
(1, "2025-01-23");

-- Insert order items
INSERT INTO order_items (order_id, product_id, quantity, total_price) VALUES
(1, 1, 1, 850.00),
(1, 3, 2, 499.98),
(2, 2, 1, 1200.00),
(3, 4, 1, 59.99),
(3, 5, 1, 129.50);
