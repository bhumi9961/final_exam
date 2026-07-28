# 🛒 Order Management System (MySQL)

## 📖 Project Overview

The **Order Management System** is a relational database project built using **MySQL**. It demonstrates how an e-commerce business can manage products, customers, orders, payments, shipping, and categories using SQL.

This project covers the fundamentals of SQL, including:

- Database creation
- Table creation with relationships
- Primary Keys and Foreign Keys
- CRUD operations
- SQL clauses
- SQL operators
- Aggregate functions
- Joins
- Grouping and sorting data

---

# 🗂 Database Schema

The database consists of the following tables:

| Table | Description |
|--------|-------------|
| Categories | Stores product categories |
| Products | Stores product details |
| Customers | Stores customer information |
| Orders | Stores customer orders |
| Order_Items | Stores products included in each order |
| Payments | Stores payment details |
| Shipping | Stores shipping information |

---

# Entity Relationship

```
Categories
     │
     │
Products
     │
     │
Order_Items
     │
     │
Orders
   │      │
   │      │
Payments Shipping
     │
Customers
```

---

# Features

## Database Design

- Primary Keys
- Foreign Keys
- Referential Integrity
- ON DELETE CASCADE

---

## CRUD Operations

### Create

- Insert Categories
- Insert Products
- Insert Customers
- Insert Orders
- Insert Payments
- Insert Shipping Details

### Read

Retrieve data using:

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- LIMIT

### Update

Example:

- Update product stock after placing an order

### Delete

Example:

- Delete cancelled orders

---

# SQL Concepts Demonstrated

## 1. Database Creation

```sql
CREATE DATABASE ORDER_MANAGEMENT;
```

---

## 2. Table Creation

Tables created:

- Categories
- Products
- Customers
- Orders
- Order_Items
- Payments
- Shipping

---

## 3. Relationships

```
Categories
    │
    └── Products
             │
             └── Order_Items
                        │
                        └── Orders
                             │
          ┌──────────────────┴───────────────┐
          │                                  │
     Payments                          Shipping

Customers
      │
      └──────────── Orders
```

---

# CRUD Examples

## Insert

```sql
INSERT INTO products (...)
```

## Update

```sql
UPDATE products
SET stock_quantity = 0
WHERE product_id = 1;
```

## Delete

```sql
DELETE FROM orders
WHERE order_id = 2014;
```

## Read

```sql
SELECT * FROM products;
```

---

# SQL Queries Included

## WHERE Clause

- Find orders placed in the last six months

```sql
SELECT *
FROM orders
WHERE order_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);
```

---

## LIMIT

Top 5 most expensive products

```sql
SELECT *
FROM products
ORDER BY price DESC
LIMIT 5;
```

---

## HAVING

Customers with more than three orders

```sql
SELECT customer_id,
COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 3;
```

---

## SQL Operators

### AND

Pending orders with paid payments

```sql
SELECT orders.status,
payments.payment_status
FROM orders
JOIN payments
ON orders.order_id = payments.order_id
WHERE orders.status='Pending'
AND payments.payment_status='Paid';
```

### OR

Customers registered after 2022 OR purchases above ₹10,000

### NOT

Products that are not out of stock

---

## ORDER BY

Sort products by price

```sql
ORDER BY price DESC;
```

---

## GROUP BY

Count orders placed by each customer

```sql
SELECT customer_id,
COUNT(*)
FROM orders
GROUP BY customer_id;
```

---

# Aggregate Functions

## SUM()

Calculate total revenue

```sql
SELECT SUM(total_amount)
FROM orders;
```

---

## AVG()

Calculate average order value

```sql
SELECT AVG(total_amount)
FROM orders;
```

---

## COUNT()

Count orders for each customer

```sql
SELECT customer_id,
COUNT(*)
FROM orders
GROUP BY customer_id;
```

---

## Most Purchased Product

Uses:

- JOIN
- GROUP BY
- SUM()
- ORDER BY

---

# Technologies Used

- MySQL
- SQL
- MySQL Workbench

---

# Learning Outcomes

This project demonstrates practical knowledge of:

- Database normalization
- Relational database design
- Primary and Foreign Keys
- CRUD operations
- SQL joins
- Aggregate functions
- SQL operators
- Data filtering
- Data grouping
- Sorting
- Referential integrity

---

# Author

**Bhumi Shah**

Data Analyst Learner

GitHub Project: **Order Management System (MySQL)**

---

# License

This project is created for educational and learning purposes.
