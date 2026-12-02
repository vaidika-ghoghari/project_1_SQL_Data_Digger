# 📊 Data Digger – SQL Database Management Project

## 📌 Project Overview

**Data Digger** is a MySQL-based database management project developed to practice and demonstrate fundamental SQL concepts and database operations.

The project focuses on managing customer information, orders, products, and order details using relational database tables. It demonstrates how SQL queries can be used to store, retrieve, update, delete, and analyze structured data.

## 🎯 Project Objectives

- Understand relational database management using MySQL.
- Create and manage multiple database tables.
- Perform CRUD operations.
- Establish relationships using Primary Keys and Foreign Keys.
- Retrieve and filter records using SQL queries.
- Analyze sales and order information using aggregate functions.
- Practice joins, subqueries, and grouping operations.

## 🗄️ Database Structure

The project contains four tables:

| Table Name | Description |
|---|---|
| `custmers` | Stores customer information |
| `orders` | Stores customer order information |
| `products` | Stores product details and stock |
| `orderdetails` | Stores individual product details for each order |

### Table Relationships

- `orders.cust_id` references `custmers.cust_id`.
- `orderdetails.order_id` references `orders.order_id`.
- `orderdetails.product_id` references `products.product_id`.

## 🛠️ Technologies Used

- **Database:** MySQL
- **Language:** SQL
- **Tool:** MySQL Command Line / MySQL Workbench

## 📚 SQL Concepts Covered

### 1. Database and Table Management
- CREATE DATABASE
- USE DATABASE
- CREATE TABLE
- DESC
- SHOW TABLES

### 2. Data Manipulation (CRUD)
- INSERT INTO
- SELECT
- UPDATE
- DELETE

### 3. Filtering and Sorting
- WHERE
- LIKE
- BETWEEN
- ORDER BY
- LIMIT

### 4. Aggregate Functions
- MAX()
- MIN()
- AVG()
- SUM()
- COUNT()

### 5. Advanced SQL Concepts
- GROUP BY
- JOIN
- Subqueries
- Primary Keys
- Foreign Keys

## 📊 Project Analysis

The project includes practical SQL queries to:

- Retrieve customer information.
- Find orders belonging to a particular customer.
- Update customer addresses and order amounts.
- Find orders placed within the last 30 days.
- Calculate maximum, minimum, and average order amounts.
- Display products according to their prices.
- Identify the most expensive and cheapest products.
- Calculate total revenue from order details.
- Find the most frequently ordered products.
- Count the number of times each product appears in order details.

## 📁 Project Files

```text
├── data_digger.sql
└── README.md
```

## ▶️ How to Run the Project

1. Install MySQL on your computer.
2. Open MySQL Command Line or MySQL Workbench.
3. Create a database:

```sql
CREATE DATABASE project1;
```

4. Select the database:

```sql
USE project1;
```

5. Open the `data_digger.sql` file.
6. Execute the SQL statements in the correct order.
7. Use the following command to view the created tables:

```sql
SHOW TABLES;
```

## 🚀 Learning Outcomes

Through this project, I gained practical experience in:

- Writing SQL queries.
- Designing relational database tables.
- Understanding primary and foreign key relationships.
- Performing CRUD operations.
- Using aggregate functions for data analysis.
- Retrieving meaningful information using joins and subqueries.

## 👩‍💻 Author

**Vaidika Ghoghari**

- GitHub: [vaidika-ghoghari](https://github.com/vaidika-ghoghari)
- LinkedIn: [Add Your LinkedIn Profile](http://www.linkedin.com/in/vaidika-ghoghari-2196a534a)
- Email: [Add Your Email](ghogharivaidika@gmail.com)

---

⭐ If you find this project useful, feel free to explore the repository!
