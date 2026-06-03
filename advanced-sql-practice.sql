-- SQL Lesson 2: Advanced SQL Queries – Joins, Subqueries, Grouping

USE online_store;

-- Verify Data
SELECT * FROM customers;
SELECT * FROM orders;

-- Task 1: INNER JOIN
SELECT customers.name, orders.order_id, orders.total_amount
FROM customers
         INNER JOIN orders
                    ON customers.customer_id = orders.customer_id;

-- Task 2: LEFT JOIN
SELECT customers.name, orders.order_id, orders.total_amount
FROM customers
         LEFT JOIN orders
                   ON customers.customer_id = orders.customer_id;

-- Task 3: GROUP BY with COUNT
SELECT customers.name, COUNT(orders.order_id) AS total_orders
FROM customers
         LEFT JOIN orders
                   ON customers.customer_id = orders.customer_id
GROUP BY customers.name;

-- Task 4: GROUP BY with SUM
SELECT customers.name, SUM(orders.total_amount) AS total_spent
FROM customers
         LEFT JOIN orders
                   ON customers.customer_id = orders.customer_id
GROUP BY customers.name;

-- Task 5: WHERE clause
SELECT *
FROM orders
WHERE total_amount > 100;

-- Task 6: HAVING clause
SELECT customers.name, SUM(orders.total_amount) AS total_spent
FROM customers
         JOIN orders
              ON customers.customer_id = orders.customer_id
GROUP BY customers.name
HAVING SUM(orders.total_amount) > 100;

-- Task 7: Subquery
SELECT *
FROM orders
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM orders
);

-- Task 8: Orders with NULL customer IDs
SELECT *
FROM orders
WHERE customer_id IS NULL;
