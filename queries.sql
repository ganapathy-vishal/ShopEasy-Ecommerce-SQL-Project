-- Task 9: Find products priced between ₹500 and ₹5,000 --
SELECT * FROM products
WHERE price BETWEEN 500 AND 5000
ORDER BY price DESC;
-- Task 10: Find customers from Chennai--
SELECT * FROM customers
WHERE city = 'Chennai';
-- Task 11: Show the top 5 most expensive products --
SELECT name, price FROM products
ORDER BY price DESC
LIMIT 5;
-- Task 12: Find products with stock below 10--
SELECT name, stock_qty
FROM products
WHERE stock_qty < 10;
-- Task 13: Search products containing the word "phone"--
SELECT * FROM products
WHERE name LIKE '%phone%';
-- Task 14: Count total customers and products--
SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_products
FROM products;
-- Task 15: Show orders with customer names--
SELECT
    o.order_id,
    c.customer_name AS customer_name,
    o.order_date,
    o.total_amount
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id;
-- Task 16: Show all customers, including those without orders--
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.total_amount
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;
-- Task 17: Show product names with category names--
SELECT
    p.product_id,
    p.name AS product_name,
    c.category_name,
    p.price
FROM products p
INNER JOIN categories c
ON p.category_id = c.category_id;
-- Task 18: Find total sales amount per category--
SELECT
    c.category_name,
    SUM(oi.quantity * oi.unit_price) AS total_sales
FROM order_items oi
INNER JOIN products p
    ON oi.product_id = p.product_id
INNER JOIN categories c
    ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY total_sales DESC;
-- Task 19: Find customers who placed more than 2 orders--
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;
-- Task 20: Find monthly revenue for the current year--
SELECT 
    MONTH(o.order_date) AS month_number,
    MONTHNAME(o.order_date) AS month_name,
    SUM(o.total_amount) AS monthly_revenue
FROM
    orders o
        INNER JOIN
    payments p ON o.order_id = p.order_id
WHERE
    YEAR(o.order_date) = 2026
        AND p.payment_status = 'Success'
GROUP BY MONTH(o.order_date) , MONTHNAME(o.order_date)
ORDER BY month_number;
-- Task 21: Find average rating for each product--
SELECT
    p.product_id,
    p.name,
    AVG(r.rating) AS average_rating
FROM products p
INNER JOIN reviews r
    ON p.product_id = r.product_id
GROUP BY p.product_id, p.name
ORDER BY average_rating DESC;
-- Task 22: Find the top 3 best-selling products--
SELECT
    p.product_id,
    p.name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name
ORDER BY total_quantity_sold DESC
LIMIT 3;
-- Task 23: Find products that have never been ordered--
SELECT * FROM products
WHERE product_id NOT IN (
    SELECT product_id
    FROM order_items);
-- Task 24: Find customers who spent more than the average order value
SELECT c.customer_id,c.customer_name,
SUM(o.total_amount) AS total_spent
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.total_amount) > (
SELECT AVG(total_amount)FROM orders);
-- Task 25: Find the second-highest priced product--
SELECT product_id,name,price
FROM products
WHERE price = (
    SELECT MAX(price)
    FROM products
    WHERE price < (
        SELECT MAX(price)
        FROM products));
-- Task 26: Find customers who ordered products from every category
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT p.category_id) AS categories_ordered
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT p.category_id) = (
    SELECT COUNT(*)
    FROM categories
);
