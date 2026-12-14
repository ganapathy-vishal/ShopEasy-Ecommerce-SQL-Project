-- Task 27: Create a View – order_summary--
USE shopeasy;

CREATE VIEW order_summary AS
SELECT
    o.order_id,
    c.customer_name,
    COUNT(oi.order_item_id) AS items_count,
    o.total_amount,
    o.status
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    c.customer_name,
    o.total_amount,
    o.status;
select * from order_summary;
SELECT * FROM order_summary
WHERE status = 'Delivered';
-- Task 28: Create Indexes and use EXPLAIN--
EXPLAIN
SELECT * FROM products
WHERE name = 'Samsung Mobile';

CREATE INDEX idx_product_name
ON products(name);
CREATE INDEX idx_order_customer
ON orders(customer_id);
EXPLAIN
SELECT *
FROM products
WHERE name = 'Samsung Mobile';
SHOW INDEX FROM products;
SHOW INDEX FROM orders;
-- Task 29: Create a Stored Procedure – place_order--
DELIMITER //

CREATE PROCEDURE place_order(
    IN p_customer_id INT,
    IN p_product_id INT,
    IN p_qty INT
)
BEGIN
    DECLARE v_stock INT;
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_order_id INT;

    SELECT stock_qty, price
    INTO v_stock, v_price
    FROM products
    WHERE product_id = p_product_id;

    IF v_stock IS NULL OR v_stock < p_qty OR p_qty <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid product or insufficient stock';
    ELSE
        INSERT INTO orders
        (customer_id, status, total_amount)
        VALUES
        (p_customer_id, 'Pending', v_price * p_qty);

        SET v_order_id = LAST_INSERT_ID();

        INSERT INTO order_items
        (order_id, product_id, quantity, unit_price)
        VALUES
        (v_order_id, p_product_id, p_qty, v_price);

        UPDATE products
        SET stock_qty = stock_qty - p_qty
        WHERE product_id = p_product_id;

    END IF;
END //

DELIMITER ;
call place_order(6,5,2);
SELECT *
FROM orders
ORDER BY order_id DESC
LIMIT 1;

SELECT *
FROM order_items
ORDER BY order_item_id DESC
LIMIT 1;

SELECT product_id, name, stock_qty
FROM products
WHERE product_id = 5;
-- Task 30: Create a Trigger to reduce stock automatically--
DELIMITER //

CREATE TRIGGER reduce_stock
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
    UPDATE products
    SET stock_qty = stock_qty - NEW.quantity
    WHERE product_id = NEW.product_id;
END //

DELIMITER ;
-- Task 31: Create a Trigger to record price changes--
CREATE TABLE price_history (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DELIMITER //

CREATE TRIGGER track_price_change
AFTER UPDATE ON products
FOR EACH ROW
BEGIN
    IF OLD.price <> NEW.price THEN

        INSERT INTO price_history
        (product_id, old_price, new_price)
        VALUES
        (OLD.product_id, OLD.price, NEW.price);

    END IF;
END //

DELIMITER ;
UPDATE products
SET price = 54999
WHERE product_id = 1;
select * from price_history;
-- Task 32: Create a Function – get_customer_total--
DELIMITER //

CREATE FUNCTION get_customer_total(
    p_customer_id INT
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(10,2);

    SELECT COALESCE(SUM(total_amount), 0)
    INTO v_total
    FROM orders
    WHERE customer_id = p_customer_id;

    RETURN v_total;
END //

DELIMITER ;
SELECT get_customer_total(1) AS total_spending;

SELECT
    customer_id,
    customer_name,
    get_customer_total(customer_id) AS total_spending
FROM customers;
-- Task 33: Transactions – COMMIT and ROLLBACK--
START TRANSACTION;

INSERT INTO orders
(customer_id, status, total_amount)
VALUES (6, 'Pending', 1400);

SET @new_order_id = LAST_INSERT_ID();

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES (@new_order_id, 5, 2, 700);

INSERT INTO payments
(order_id, payment_method, payment_status)
VALUES (@new_order_id, 'UPI', 'Success');

COMMIT;

START TRANSACTION;

INSERT INTO orders
(customer_id, status, total_amount)
VALUES (6, 'Pending', 1400);

SET @failed_order_id = LAST_INSERT_ID();

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES (@failed_order_id, 5, 2, 700);

UPDATE products
SET stock_qty = stock_qty - 2
WHERE product_id = 5;

-- Simulating payment failure
ROLLBACK;
-- Task 34 – Create two users--
CREATE USER 'shop_admin'@'localhost'
IDENTIFIED BY 'YourStrongAdminPassword!';

GRANT ALL PRIVILEGES ON shopeasy.*
TO 'shop_admin'@'localhost';
-- user_2 --
CREATE USER 'shop_app'@'localhost'
IDENTIFIED BY 'YourStrongAppPassword!';

GRANT SELECT, INSERT, UPDATE
ON shopeasy.customers TO 'shop_app'@'localhost';

GRANT SELECT, INSERT, UPDATE
ON shopeasy.categories TO 'shop_app'@'localhost';

GRANT SELECT, INSERT, UPDATE
ON shopeasy.products TO 'shop_app'@'localhost';

GRANT SELECT, INSERT, UPDATE
ON shopeasy.orders TO 'shop_app'@'localhost';

GRANT SELECT, INSERT, UPDATE
ON shopeasy.order_items TO 'shop_app'@'localhost';

GRANT SELECT, INSERT, UPDATE
ON shopeasy.payments TO 'shop_app'@'localhost';

GRANT SELECT, INSERT, UPDATE
ON shopeasy.reviews TO 'shop_app'@'localhost';

SHOW GRANTS FOR 'shop_admin'@'localhost';

SHOW GRANTS FOR 'shop_app'@'localhost';
-- Task 37 – Login Check: Fetch Customer by Email--
USE shopeasy;

SELECT
    customer_id,
    customer_name,
    email,
    password_hash
FROM customers
WHERE email = 'sureka@gmail.com';
-- Task 38 – Product Listing with Category Filter and Pagination--
USE shopeasy;

SELECT
    p.product_id,
    p.name,
    p.price,
    p.stock_qty,
    c.category_name
FROM products p
INNER JOIN categories c
    ON p.category_id = c.category_id
WHERE c.category_name = 'Electronics'
LIMIT 5 OFFSET 0;
select p.product_id,
p.name,
p.price,
p.stock_qty,c.category_name
 from products p
inner join categories c
on p.category_id=c.category_id
where c.category_name='fashion'
limit 5 offset 0;
-- 
SELECT product_id, name, price, stock_qty
FROM products
WHERE product_id = 5;

SHOW PROCEDURE STATUS
WHERE Db = 'shopeasy';

CALL place_order(6, 5, 2);

SELECT *
FROM order_items
ORDER BY order_item_id DESC
LIMIT 5;
-- Task 40 – Order History for a Logged-in Customer--
SELECT
    o.order_id,
    c.customer_name,
    o.order_date,
    o.status,
    o.total_amount
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.customer_id = 3
ORDER BY o.order_date DESC;
-- Task 41 – Admin Report: Low-Stock Products and Daily Sales--
SELECT
    product_id,
    name,
    stock_qty,
    price
FROM products
WHERE stock_qty < 10
ORDER BY stock_qty ASC;

SELECT
    DATE(o.order_date) AS sales_date,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS daily_sales
FROM orders o
INNER JOIN payments p
    ON o.order_id = p.order_id
WHERE p.payment_status = 'Success'
GROUP BY DATE(o.order_date)
ORDER BY sales_date DESC;
