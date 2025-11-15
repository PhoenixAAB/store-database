# 🛒 Store Database (MySQL Project)

This project is a **mini store database** built with **MySQL** to demonstrate SQL skills, including:

- Designing relational database schemas  
- Using primary keys & foreign keys  
- Inserting and managing data  
- Writing SELECT queries, JOINs, GROUP BY, aggregates, and filtering  
- Analyzing sales and customer data  

It includes all SQL files needed to **create the database**, **insert sample data**, and **run queries** for reporting and analytics.

---

## 📁 Project Structure

store-database/
│
├── create_tables.sql # Creates all tables (customers, products, orders, order_items)
├── insert_data.sql # Inserts sample data into tables
├── queries.sql # Collection of useful queries for analysis
└── README.md # Project documentation


---

## 🗄️ Database Schema

The project contains **four tables**:

### **1. customers**
| Column     | Type          | Description            |
|------------|---------------|------------------------|
| id         | INT (PK)      | Unique ID              |
| full_name  | VARCHAR(100)  | Customer name          |
| email      | VARCHAR(100)  | Unique email           |
| phone      | VARCHAR(20)   | Phone number           |

---

### **2. products**
| Column | Type           | Description             |
|--------|----------------|-------------------------|
| id     | INT (PK)       | Unique ID               |
| name   | VARCHAR(100)   | Product name            |
| price  | DECIMAL(10,2)  | Price                   |
| stock  | INT            | Items in stock          |

---

### **3. orders**
| Column      | Type    | Description                    |
|-------------|---------|--------------------------------|
| id          | INT (PK) | Order ID                       |
| customer_id | INT (FK) | References customers(id)       |
| order_date  | DATE     | Date of purchase               |

---

### **4. order_items**
| Column      | Type           | Description                       |
|-------------|----------------|-----------------------------------|
| id          | INT (PK)       | Unique ID                          |
| order_id    | INT (FK)       | References orders(id)              |
| product_id  | INT (FK)       | References products(id)            |
| quantity    | INT            | Number of items purchased          |
| total_price | DECIMAL(10,2)  | Quantity × product price           |

---

## 🚀 Getting Started

### **1. Create the database**
Run:

```sql
SOURCE create_tables.sql;
SOURCE insert_data.sql;
SOURCE queries.sql;
```
### 📊 Example Queries:
### 🔹 Get all orders with customer names:
```
SELECT 
    o.id AS order_id,
    c.full_name AS customer,
    o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.id;
```
### 🎯 Skills Demonstrated

Database design

SQL querying

Joins (INNER, LEFT)

Aggregations & analytics

Data modeling

Working with MySQL Workbench


