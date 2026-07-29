CREATE DATABASE ORDER_MANAGEMENT; 

USE ORDER_MANAGEMENT;


CREATE TABLE categories(
	category_id INT PRIMARY KEY,
    category_name VARCHAR(20)
);

CREATE TABLE products(
	product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20),
    category_id INT,
    price INT,
    stock_quantity INT,
    added_date DATE,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE CASCADE
);

CREATE TABLE customers(
	customer_id INT PRIMARY KEY,
    name VARCHAR(20),
    email VARCHAR(50),
    phone_number DOUBLE,
    address VARCHAR(100),
    registration_date DATE
);

CREATE TABLE orders(
	order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount INT,
    status VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE order_Items(
	order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    qunatity INT,
    subtotal INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

CREATE TABLE payments(
	payment_id INT PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    payment_method VARCHAR(10),
    payment_status VARCHAR(10),
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);

CREATE TABLE shipping(
	shipping_id INT PRIMARY KEY,
    order_id INT,
    shipping_date DATE,
    delivery_date DATE,
    shipping_status VARCHAR(10),
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);

INSERT INTO products(name, category_id, price, stock_quantity, added_date) VALUES 
('Chair', 101, 1000, 3, '2026-07-26'),
('Table', 102, 5000, 5, '2024-06-26'),
('Cabinet', 103, 10000, 1, '2025-05-26');


INSERT INTO categories(category_id, category_name) VALUES 
(101, 'Chair'),
(102, 'Table'),
(103, 'Cabinet');

INSERT INTO customers(customer_id, name, email, phone_number, address, registration_date) VALUES 
(1, 'Bhumi Shah', 'bhumi.shah@gmail.com', 2267004353, 'Ahmedabad, India', '2025-2-23' ),
(2, 'Hetvi Sheth', 'hetvi.sheth@gmail.com', 6475632949,'Pune, India', '2026-06-20');

INSERT INTO orders(order_id, customer_id, order_date, total_amount, status) VALUES
(2012, 1, '2026-03-23', 1000, 'Delivered'),
(2013, 1, '2026-05-23', 3000, 'Shipped'),
(2014, 2, '2026-06-23', 2000, 'Cancelled');

INSERT INTO order_Items(order_item_id, order_id, product_id, qunatity, subtotal) VALUES 
(11, 2012, 1, 3, 1000),
(12, 2012, 2, 1, 500),
(13, 2013, 3, 2, 2000);

INSERT INTO payments(payment_id, order_id, payment_date, payment_method, payment_status) VALUES 
(23446, 2012, '2026-03-23', 'creditcard', 'Paid'),
(23447, 2013, '2026-05-23', 'Paypal', 'Pending'),
(23448, 2014, '2026-06-23', 'UPI', 'Failed');

INSERT INTO shipping(shipping_id, order_id, shipping_date, delivery_date, shipping_status) VALUES
(234, 2012, '2026-03-23', '2026-07-30', 'Dispatched'),
(235, 2013, '2026-03-23', '2026-07-20', 'Delivered');

-- Insert new products, customers, and orders into the database.
INSERT INTO categories(category_id, category_name) VALUES 
(104, 'Bed');

INSERT INTO products(name, category_id, price, stock_quantity, added_date) VALUES 
('Bed', 104, 7000, 6, '2026-04-26');

INSERT INTO customers(customer_id, name, email, phone_number, address, registration_date) VALUES 
(3, 'Margee Rathi', 'margee.rathi@gmail.com', 2284604953, 'Mumbai, India', '2026-02-23' );

INSERT INTO orders(order_id, customer_id, order_date, total_amount, status) VALUES
(2015, 3, '2026-05-23', 4000, 'Pending');

-- Update stock when an order is placed.
UPDATE products 
SET stock_quantity = 0
WHERE product_id = 1;

-- Delete orders that were cancelled more than 30 days
DELETE FROM orders WHERE order_id = 2014;

-- 2. Use SQL Clauses (WHERE, HAVING, LIMIT)
-- Find all orders placed in the last 6 months.
SELECT * FROM orders 
WHERE order_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

-- Get the top 5 highest-priced products.
SELECT * FROM products 
ORDER BY price DESC
LIMIT 5;  

-- Find customers who have placed more than 3 orders.
SELECT COUNT(*) AS total_orders FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 3;

-- 3. Apply SQL Operators (AND, OR, NOT)
-- Get all orders where status = 'Pending' AND payment_status = 'Paid'.
SELECT orders.status, payments.payment_status FROM orders 
INNER JOIN payments
ON orders.order_id = payments.order_id
WHERE orders.status = 'Pending' AND payments.payment_status = 'Paid';

-- Find all products that are NOT out of stock.
SELECT * FROM products 
WHERE NOT stock_quantity = 0; 

-- Retrieve customers who registered after 2022 OR have made purchases above 10,000
SELECT DISTINCT customers.*
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id
WHERE customers.registration_date > '2022-12-31'
   OR orders.total_amount > 10000;

-- Sorting & Grouping Data (ORDER BY, GROUP BY)
-- List all products sorted by price in descending order.
SELECT * FROM products 
ORDER BY price DESC;

-- Display the number of orders placed by each customer.
SELECT customer_id, COUNT(*) AS total_orders FROM orders
GROUP BY customer_id;


--  Show total revenue generated per category.
SELECT
    c.category_name,
    SUM(oi.subtotal) AS total_revenue
FROM categories c
INNER JOIN products p
    ON c.category_id = p.category_id
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY c.category_name;


-- 5. Use Aggregate Functions (SUM, AVG, MAX, MIN, COUNT)
-- Find the total revenue generated by the store.
SELECT SUM(total_amount) AS total_revenue
FROM orders;

-- Identify the most purchased product.
SELECT
    p.product_id,
    p.name,
    SUM(oi.qunatity) AS total_quantity_sold
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name
ORDER BY total_quantity_sold DESC
LIMIT 1;

--  Calculate the average order value.
SELECT AVG(total_amount) AS average_order_value
FROM orders;






