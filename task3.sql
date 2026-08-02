-- ==========================================
-- Elevate Lab - Task 3
-- SQL for Data Analysis
-- ==========================================

-- ==========================================
-- CREATE TABLE
-- ==========================================

CREATE TABLE ecommerce (
    order_id NUMBER PRIMARY KEY,
    customer_name VARCHAR2(50),
    product VARCHAR2(50),
    category VARCHAR2(30),
    quantity NUMBER,
    price NUMBER,
    city VARCHAR2(30)
);

-- ==========================================
-- INSERT DATA
-- ==========================================

INSERT INTO ecommerce VALUES (1,'Amit','Laptop','Electronics',1,50000,'Delhi');
INSERT INTO ecommerce VALUES (2,'Sara','Mobile','Electronics',2,20000,'Mumbai');
INSERT INTO ecommerce VALUES (3,'Rahul','Shoes','Fashion',3,2500,'Bangalore');
INSERT INTO ecommerce VALUES (4,'Priya','Watch','Accessories',2,3000,'Chennai');
INSERT INTO ecommerce VALUES (5,'John','Headphones','Electronics',4,1500,'Hyderabad');
INSERT INTO ecommerce VALUES (6,'Aisha','Bag','Fashion',1,1800,'Pune');
INSERT INTO ecommerce VALUES (7,'Ravi','Keyboard','Electronics',2,1200,'Delhi');
INSERT INTO ecommerce VALUES (8,'Neha','Book','Education',5,500,'Mysore');

COMMIT;

-- ==========================================
-- SELECT
-- ==========================================

SELECT * FROM ecommerce;

-- ==========================================
-- WHERE
-- ==========================================

SELECT *
FROM ecommerce
WHERE category='Electronics';

-- ==========================================
-- ORDER BY
-- ==========================================

SELECT *
FROM ecommerce
ORDER BY price DESC;

-- ==========================================
-- GROUP BY
-- ==========================================

SELECT category,
COUNT(*) AS total_products
FROM ecommerce
GROUP BY category;

-- ==========================================
-- SUM
-- ==========================================

SELECT SUM(price*quantity) AS total_sales
FROM ecommerce;

-- ==========================================
-- AVG
-- ==========================================

SELECT AVG(price) AS average_price
FROM ecommerce;

-- ==========================================
-- COUNT
-- ==========================================

SELECT COUNT(*) AS total_orders
FROM ecommerce;

-- ==========================================
-- MAX
-- ==========================================

SELECT MAX(price) AS highest_price
FROM ecommerce;

-- ==========================================
-- MIN
-- ==========================================

SELECT MIN(price) AS lowest_price
FROM ecommerce;

-- ==========================================
-- SUBQUERY
-- ==========================================

SELECT *
FROM ecommerce
WHERE price >
(
SELECT AVG(price)
FROM ecommerce
);

-- ==========================================
-- CREATE VIEW
-- ==========================================

CREATE VIEW electronics_products AS
SELECT *
FROM ecommerce
WHERE category='Electronics';

-- ==========================================
-- VIEW OUTPUT
-- ==========================================

SELECT * FROM electronics_products;

-- ==========================================
-- CREATE INDEX
-- ==========================================

CREATE INDEX idx_category
ON ecommerce(category);

-- ==========================================
-- CREATE SECOND TABLE FOR JOINS
-- ==========================================

CREATE TABLE customers (
customer_name VARCHAR2(50),
city VARCHAR2(30)
);

INSERT INTO customers VALUES ('Amit','Delhi');
INSERT INTO customers VALUES ('Sara','Mumbai');
INSERT INTO customers VALUES ('Rahul','Bangalore');
INSERT INTO customers VALUES ('Priya','Chennai');
INSERT INTO customers VALUES ('John','Hyderabad');
INSERT INTO customers VALUES ('Aisha','Pune');
INSERT INTO customers VALUES ('Ravi','Delhi');
INSERT INTO customers VALUES ('Neha','Mysore');

COMMIT;

-- ==========================================
-- INNER JOIN
-- ==========================================

SELECT e.customer_name,
e.product,
c.city
FROM ecommerce e
INNER JOIN customers c
ON e.customer_name=c.customer_name;

-- ==========================================
-- LEFT JOIN
-- ==========================================

SELECT e.customer_name,
e.product,
c.city
FROM ecommerce e
LEFT JOIN customers c
ON e.customer_name=c.customer_name;

-- ==========================================
-- RIGHT JOIN
-- ==========================================

SELECT e.customer_name,
e.product,
c.city
FROM ecommerce e
RIGHT JOIN customers c
ON e.customer_name=c.customer_name;

-- ==========================================
-- END OF TASK 3
-- ==========================================