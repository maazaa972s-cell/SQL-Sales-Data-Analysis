-- ============================================
-- SQL SALES DATA ANALYSIS PROJECT
-- Database: sales_analysis
-- Tool: MySQL Workbench
-- ============================================


-- Q1: Total Revenue

SELECT
    SUM(sales_amount) AS total_revenue
FROM orders;


-- Q2: Top 5 Customers by Revenue

SELECT
    c.customer_id,
    c.customer_name,
    SUM(o.sales_amount) AS total_revenue
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC
LIMIT 5;


-- Q3: Average Order Value

SELECT
    AVG(sales_amount) AS average_order_value
FROM orders;


-- Q4: Product with Highest Revenue

SELECT
    p.product_id,
    p.product_name,
    SUM(o.sales_amount) AS total_revenue
FROM products p
INNER JOIN orders o
    ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 1;


-- Q5: Revenue by Product Category

SELECT
    p.category,
    SUM(o.sales_amount) AS total_revenue
FROM products p
INNER JOIN orders o
    ON p.product_id = o.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;


-- Q6: Revenue by City

SELECT
    c.city,
    SUM(o.sales_amount) AS total_revenue
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY total_revenue DESC;


-- Q7: Monthly Revenue Trend

SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    SUM(sales_amount) AS total_revenue
FROM orders
GROUP BY sales_month
ORDER BY sales_month;


-- Q8: Customers Who Never Placed an Order

SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- Q9: Customers Spending Above Average

SELECT
    c.customer_name,
    SUM(o.sales_amount) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.sales_amount) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT
            customer_id,
            SUM(sales_amount) AS customer_total
        FROM orders
        GROUP BY customer_id
    ) AS customer_spending
)
ORDER BY total_spending DESC;


-- Q10: Top 5 Best-Selling Products by Quantity

SELECT
    p.product_name,
    SUM(o.quantity) AS total_quantity_sold
FROM products p
INNER JOIN orders o
    ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;


-- Q11: Month with Highest Revenue

SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    SUM(sales_amount) AS total_revenue
FROM orders
GROUP BY sales_month
ORDER BY total_revenue DESC
LIMIT 1;