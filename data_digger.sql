mysql> use project1
Database changed

Customers table

-------------------------------------------------------
CREATE TABLE custmers (
         cust_id INT PRIMARY KEY,
        Name VARCHAR(50) NOT NULL,
        Email VARCHAR(150) NOT NULL,
        Address VARCHAR(150) NOT NULL
        );
---------------------------------------------------------
INSERT INTO custmers
     VALUES
 (1, 'Alice', 'alice@gmail.com', 'Surat, Gujarat'),
 (2, 'Rahul', 'rahul@gmail.com', 'Ahmedabad, Gujarat'),
 (3, 'Priya', 'priya@gmail.com', 'Vadodara, Gujarat'),
 (4, 'Amit', 'amit@gmail.com', 'Mumbai, Maharashtra'),
 (5, 'Neha', 'neha@gmail.com', 'Rajkot, Gujarat');
Query OK, 5 rows affected (0.164 sec)
Records: 5  Duplicates: 0  Warnings: 0


SELECT * FROM custmers;
+---------+-------+-----------------+---------------------+
| cust_id | Name  | Email           | Address             |
+---------+-------+-----------------+---------------------+
|       1 | Alice | alice@gmail.com | Surat, Gujarat      |
|       2 | Rahul | rahul@gmail.com | Ahmedabad, Gujarat  |
|       3 | Priya | priya@gmail.com | Vadodara, Gujarat   |
|       4 | Amit  | amit@gmail.com  | Mumbai, Maharashtra |
|       5 | Neha  | neha@gmail.com  | Rajkot, Gujarat     |
+---------+-------+-----------------+---------------------+

---------------------------------------------------------
 UPDATE custmers SET
 address = "Surat ,Gujarat"
 WHERE cust_id = 4;
Query OK, 1 row affected (0.178 sec)

 select * from custmers;
+---------+-------+-----------------+--------------------+
| cust_id | Name  | Email           | Address            |
+---------+-------+-----------------+--------------------+
|       1 | Alice | alice@gmail.com | Surat, Gujarat     |
|       2 | Rahul | rahul@gmail.com | Ahmedabad, Gujarat |
|       3 | Priya | priya@gmail.com | Vadodara, Gujarat  |
|       4 | Amit  | amit@gmail.com  | Surat ,Gujarat     |
|       5 | Neha  | neha@gmail.com  | Rajkot, Gujarat    |
+---------+-------+-----------------+--------------------+
5 rows in set (0.009 sec)
-------------------------------------------------------

DELETE FROM custmers WHERE
 cust_id = 5;
Query OK, 1 row affected (0.178 sec)

 SELECT * FROM custmers;
+---------+-------+-----------------+--------------------+
| cust_id | Name  | Email           | Address            |
+---------+-------+-----------------+--------------------+
|       1 | Alice | alice@gmail.com | Surat, Gujarat     |
|       2 | Rahul | rahul@gmail.com | Ahmedabad, Gujarat |
|       3 | Priya | priya@gmail.com | Vadodara, Gujarat  |
|       4 | Amit  | amit@gmail.com  | Surat ,Gujarat     |
+---------+-------+-----------------+--------------------+

---------------------------------------------------------
 SELECT * FROM custmers
 WHERE Name like 'Alice';

+---------+-------+-----------------+----------------+
| cust_id | Name  | Email           | Address        |
+---------+-------+-----------------+----------------+
|       1 | Alice | alice@gmail.com | Surat, Gujarat |
+---------+-------+-----------------+----------------+
----------------------------------------------------------


===========================================================================

orders table

 CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  cust_id INT NOT NULL,
  orderdate DATE NOT NULL,
  total_amount DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (cust_id) REFERENCES custmers(cust_id)
 );

-------------------------------------------------------------

INSERT INTO orders VALUES
  (101, 1, '2026-11-05', 2500.00),
  (102, 2, '2026-11-10', 1500.00),
  (103, 3, '2026-11-15', 3200.00),
  (104, 1, '2026-11-20', 4500.00),
  (105, 4, '2026-11-25', 800.00);
Query OK, 5 rows affected (0.164 sec)
Records: 5  Duplicates: 0  Warnings: 0

SELECT * FROM orders;
+----------+---------+------------+--------------+
| order_id | cust_id | orderdate  | total_amount |
+----------+---------+------------+--------------+
|      101 |       1 | 2026-11-05 |      2500.00 |
|      102 |       2 | 2026-11-10 |      1500.00 |
|      103 |       3 | 2026-11-15 |      3200.00 |
|      104 |       1 | 2026-11-20 |      4500.00 |
|      105 |       4 | 2026-11-25 |       800.00 |
+----------+---------+------------+--------------+

-----------------------------------------------------------------

SELECT * from orders WHERE
cust_id = 1;
+----------+---------+------------+--------------+
| order_id | cust_id | orderdate  | total_amount |
+----------+---------+------------+--------------+
|      101 |       1 | 2026-11-05 |      2500.00 |
|      104 |       1 | 2026-11-20 |      4500.00 |
+----------+---------+------------+--------------+

------------------------------------------------------------------
 UPDATE orders SET
 total_amount = 1000
 WHERE order_id = 105;
Query OK, 1 row affected (0.199 sec)
Rows matched: 1  Changed: 1  Warnings: 0

 SELECT * FROM orders;
+----------+---------+------------+--------------+
| order_id | cust_id | orderdate  | total_amount |
+----------+---------+------------+--------------+
|      101 |       1 | 2026-11-05 |      2500.00 |
|      102 |       2 | 2026-11-10 |      1500.00 |
|      103 |       3 | 2026-11-15 |      3200.00 |
|      104 |       1 | 2026-11-20 |      4500.00 |
|      105 |       4 | 2026-11-25 |      1000.00 |
+----------+---------+------------+--------------+
5 rows in set (0.007 sec)

-------------------------------------------------------------------

DELETE FROM orders
WHERE order_id = 105;
Query OK, 1 row affected (0.048 sec)

SELECT * FROM orders;
+----------+---------+------------+--------------+
| order_id | cust_id | orderdate  | total_amount |
+----------+---------+------------+--------------+
|      101 |       1 | 2026-11-05 |      2500.00 |
|      102 |       2 | 2026-11-10 |      1500.00 |
|      103 |       3 | 2026-11-15 |      3200.00 |
|      104 |       1 | 2026-11-20 |      4500.00 |
+----------+---------+------------+--------------+
4 rows in set (0.008 sec)


--------------------------------------------------------------------------
SELECT order_id, orderdate
FROM orders
WHERE orderdate BETWEEN DATE_SUB(CURDATE(), INTERVAL 30 DAY)
AND CURDATE();
+----------+------------+
| order_id | orderdate  |
+----------+------------+
|      101 | 2026-11-05 |
|      102 | 2026-11-10 |
|      103 | 2026-11-15 |
|      104 | 2026-11-20 |
+----------+------------+
4 rows in set (0.010 sec)


-------------------------------------------------------------------------
 SELECT MAX(total_amount),
 MIN(total_amount),
 AVG(total_amount) FROM orders;
+-------------------+-------------------+-------------------+
| MAX(total_amount) | MIN(total_amount) | AVG(total_amount) |
+-------------------+-------------------+-------------------+
|           4500.00 |           1500.00 |       2925.000000 |
+-------------------+-------------------+-------------------+
1 row in set (0.140 sec)


--------------------------------------------------------------------------


=====================================================================================

Product table


CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
 );
---------------------------------------------
 INSERT INTO products
 VALUES
    (101, 'Laptop', 55000, 10),
    (102, 'Mouse', 500, 25),
    (103, 'Keyboard', 1200, 15),
    (104, 'Monitor', 15000, 0),
    (105, 'Headphones', 1800, 20);
Query OK, 5 rows affected (0.169 sec)
Records: 5  Duplicates: 0  Warnings: 0

SELECT * FROM products;
+------------+--------------+----------+-------+
| product_id | product_name | price    | stock |
+------------+--------------+----------+-------+
|        101 | Laptop       | 55000.00 |    10 |
|        102 | Mouse        |   500.00 |    25 |
|        103 | Keyboard     |  1200.00 |    15 |
|        104 | Monitor      | 15000.00 |     0 |
|        105 | Headphones   |  1800.00 |    20 |
+------------+--------------+----------+-------+
5 rows in set (0.006 sec)


----------------------------------------------------------------------
 SELECT product_name,price FROM products
 ORDER BY price DESC;
+--------------+----------+
| product_name | price    |
+--------------+----------+
| Laptop       | 55000.00 |
| Monitor      | 15000.00 |
| Headphones   |  1800.00 |
| Keyboard     |  1200.00 |
| Mouse        |   500.00 |
+--------------+----------+
5 rows in set (0.012 sec)

----------------------------------------------------------------------
 UPDATE products SET
 price = 1000
 WHERE product_name = 'Keyboard';
Query OK, 1 row affected (0.170 sec)
Rows matched: 1  Changed: 1  Warnings: 0

 SELECT * FROM products;
+------------+--------------+----------+-------+
| product_id | product_name | price    | stock |
+------------+--------------+----------+-------+
|        101 | Laptop       | 55000.00 |    10 |
|        102 | Mouse        |   500.00 |    25 |
|        103 | Keyboard     |  1000.00 |    15 |
|        104 | Monitor      | 15000.00 |     0 |
|        105 | Headphones   |  1800.00 |    20 |
+------------+--------------+----------+-------+
5 rows in set (0.007 sec)


----------------------------------------------------------------------------
DELETE FROM products
 WHERE stock = 0 ;
Query OK, 1 row affected (0.039 sec)

 SELECT * FROM products;
+------------+--------------+----------+-------+
| product_id | product_name | price    | stock |
+------------+--------------+----------+-------+
|        101 | Laptop       | 55000.00 |    10 |
|        102 | Mouse        |   500.00 |    25 |
|        103 | Keyboard     |  1000.00 |    15 |
|        105 | Headphones   |  1800.00 |    20 |
+------------+--------------+----------+-------+
4 rows in set (0.006 sec)


----------------------------------------------------------------------
 SELECT product_name,price FROM products
 WHERE  price BETWEEN 500 and 2000;
+--------------+---------+
| product_name | price   |
+--------------+---------+
| Mouse        |  500.00 |
| Keyboard     | 1000.00 |
| Headphones   | 1800.00 |
+--------------+---------+
3 rows in set (0.013 sec)


----------------------------------------------------------------
 SELECT product_name , price FROM products
 WHERE price =(SELECT MAX(price) FROM products)
 OR price =(SELECT Min(price) FROM products);
+--------------+----------+
| product_name | price    |
+--------------+----------+
| Laptop       | 55000.00 |
| Mouse        |   500.00 |
+--------------+----------+
2 rows in set (0.020 sec)


-------------------------------------------------------------------


==============================================================================

Orderdetails table


 CREATE TABLE orderdetails (
      orderdetail_id INT PRIMARY KEY,
      order_id INT NOT NULL,
      product_id INT NOT NULL,
      quantity INT NOT NULL,
      sub_amount DECIMAL(10,2) NOT NULL,
      FOREIGN KEY (order_id) REFERENCES orders(order_id),
      FOREIGN KEY (product_id) REFERENCES products(product_id)
  );
Query OK, 0 rows affected (0.358 sec)
----------------------------------------------------------------------------

 INSERT INTO orderdetails VALUES
 (1, 101, 102, 5, 2500.00),
 (2, 102, 102, 3, 1500.00),
 (3, 103, 103, 2, 2000.00),
 (4, 104, 103, 1, 1000.00),
 (5, 104, 102, 7, 3500.00);Query OK, 5 rows affected (0.164 sec)
Records: 5  Duplicates: 0  Warnings: 0

 select * from orderdetails;
+----------------+----------+------------+----------+------------+
| orderdetail_id | order_id | product_id | quantity | sub_amount |
+----------------+----------+------------+----------+------------+
|              1 |      101 |        102 |        5 |    2500.00 |
|              2 |      102 |        102 |        3 |    1500.00 |
|              3 |      103 |        103 |        2 |    2000.00 |
|              4 |      104 |        103 |        1 |    1000.00 |
|              5 |      104 |        102 |        7 |    3500.00 |
+----------------+----------+------------+----------+------------+
5 rows in set (0.010 sec)


----------------------------------------------------------------------------------
SELECT od.orderdetail_id ,od.order_id , od.product_id , od.quantity,od.sub_amount
 FROM orderdetails od
 JOIN products p
 ON od.product_id = p.product_id
 WHERE orderdetail_id = 3;
+----------------+----------+------------+----------+------------+
| orderdetail_id | order_id | product_id | quantity | sub_amount |
+----------------+----------+------------+----------+------------+
|              3 |      103 |        103 |        2 |    2000.00 |
+----------------+----------+------------+----------+------------+
1 row in set (0.144 sec)


-------------------------------------------------------------------------
SELECT SUM(sub_amount) as Total_Revenue
 FROM orderdetails;
+---------------+
| Total_Revenue |
+---------------+
|      10500.00 |
+---------------+
1 row in set (0.149 sec)


-----------------------------------------------------------------
SELECT product_id , sum(quantity) as total_order
 FROM orderdetails
 Group by product_id
 ORDER BY total_order DESC
 LIMIT 3;
+------------+-------------+
| product_id | total_order |
+------------+-------------+
|        102 |          15 |
|        103 |           3 |
+------------+-------------+
2 rows in set (0.164 sec)

-----------------------------------------------------------
 select product_id, COUNT(*) as sold_product from orderdetails
 GROUP BY product_id
 ORDER BY sold_product;
+------------+--------------+
| product_id | sold_product |
+------------+--------------+
|        103 |            2 |
|        102 |            3 |
+------------+--------------+
2 rows in set (0.013 sec)

--------------------------------------------

==============================================================================

show tables;
+--------------------+
| Tables_in_project1 |
+--------------------+
| custmers           |
| orderdetails       |
| orders             |
| products           |
+--------------------+
4 rows in set (0.060 sec)

DESC custmers;
+---------+--------------+------+-----+---------+-------+
| Field   | Type         | Null | Key | Default | Extra |
+---------+--------------+------+-----+---------+-------+
| cust_id | int          | NO   | PRI | NULL    |       |
| Name    | varchar(50)  | NO   |     | NULL    |       |
| Email   | varchar(150) | NO   |     | NULL    |       |
| Address | varchar(150) | NO   |     | NULL    |       |
+---------+--------------+------+-----+---------+-------+
4 rows in set (0.234 sec)

DESC orders;
+--------------+---------------+------+-----+---------+-------+
| Field        | Type          | Null | Key | Default | Extra |
+--------------+---------------+------+-----+---------+-------+
| order_id     | int           | NO   | PRI | NULL    |       |
| cust_id      | int           | NO   | MUL | NULL    |       |
| orderdate    | date          | NO   |     | NULL    |       |
| total_amount | decimal(10,2) | NO   |     | NULL    |       |
+--------------+---------------+------+-----+---------+-------+
4 rows in set (0.040 sec)


DESC orderdetails;
+----------------+---------------+------+-----+---------+-------+
| Field          | Type          | Null | Key | Default | Extra |
+----------------+---------------+------+-----+---------+-------+
| orderdetail_id | int           | NO   | PRI | NULL    |       |
| order_id       | int           | NO   | MUL | NULL    |       |
| product_id     | int           | NO   | MUL | NULL    |       |
| quantity       | int           | NO   |     | NULL    |       |
| sub_amount     | decimal(10,2) | NO   |     | NULL    |       |
+----------------+---------------+------+-----+---------+-------+
5 rows in set (0.021 sec)



DESC products;
+--------------+---------------+------+-----+---------+-------+
| Field        | Type          | Null | Key | Default | Extra |
+--------------+---------------+------+-----+---------+-------+
| product_id   | int           | NO   | PRI | NULL    |       |
| product_name | varchar(100)  | NO   |     | NULL    |       |
| price        | decimal(10,2) | NO   |     | NULL    |       |
| stock        | int           | NO   |     | NULL    |       |
+--------------+---------------+------+-----+---------+-------+
4 rows in set (0.021 sec)


