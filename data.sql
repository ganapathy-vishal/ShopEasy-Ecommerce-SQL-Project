INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Fashion'),
('Home Appliances'),
('Books'),
('Sports');
select * from categories;
INSERT INTO customers
(customer_name, email, phone, password_hash, city)
VALUES
('Vikash', 'vikash@gmail.com', '9876543210', 'v001', 'Chennai'),
('Subash', 'subash@gmail.com', '9876543211', 'v002', 'Coimbatore'),
('Priya', 'priya@gmail.com', '9876543212', 'v003', 'Madurai'),
('Sureka', 'sureka@gmail.com', '9876543213', 'v004', 'Avinashi'),
('Divya', 'divya@gmail.com', '9876543214', 'v005', 'Erode'),
('Dhaya', 'dhaya@gmail.com', '9876543215', 'v006', 'Salem'),
('Harini', 'harini@gmail.com', '9876543216', 'v007', 'Trichy'),
('Rahman', 'rahman@gmail.com', '9876543217', 'v008', 'Chennai'),
('Thiru', 'thiru@gmail.com', '9876543218', 'v009', 'Erode'),
('Vishal', 'vishal@gmail.com', '9876543219', 'v010', 'Coimbatore');
select * from customers;
INSERT INTO products
(name, description, price, stock_qty, category_id)
VALUES
('Samsung S24', 'Android smartphone', 49000, 15, 1),
('iPhone 15', 'Apple smartphone', 65000, 10, 1),
('Oneplus TWS', 'Wireless headphones', 1500, 25, 1),
('Samsung TV', 'Smart LED television', 45000, 8, 1),
('Wireless Mouse', 'Computer mouse', 700, 30, 1),
('Mens T-Shirt', 'Cotton T-shirt', 599, 40, 2),
('Mens Jeans', 'Denim jeans', 1499, 20, 2),
('Womens Kurti', 'Cotton kurti', 899, 15, 2),
('Sports Shoes', 'Running shoes', 2499, 12, 2),
('Mixer Grinder', 'Kitchen appliance', 3500, 10, 3),
('Washing Machine', 'Top load washing machine', 18000, 7, 3),
('Refrigerator', 'Double door refrigerator', 32000, 5, 3),
('Electric Kettle', 'Water boiling kettle', 1200, 18, 3),
('Air Conditioner', 'Split AC', 42000, 6, 3),
('Python Programming', 'Python learning book', 550, 25, 4),
('SQL for Beginners', 'SQL database book', 450, 20, 4),
('Data Analytics', 'Data analysis guide', 750, 15, 4),
('Cricket Bat', 'English willow bat', 2500, 10, 5),
('Football', 'Standard football', 900, 22, 5),
('Skipping Rope', 'Fitness skipping rope', 250, 35, 5);
select * from products;
SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_categories
FROM categories;

SELECT COUNT(*) AS total_products
FROM products;
SELECT
    p.product_id,
    p.name AS product_name,
    c.category_name,
    p.price
FROM products p
INNER JOIN categories c
ON p.category_id = c.category_id;
INSERT INTO orders
(customer_id, order_date, status, total_amount)
VALUES
(1, '2026-01-05', 'Delivered', 26500),
(2, '2026-02-10', 'Delivered', 65000),
(3, '2026-03-15', 'Shipped', 2996),
(4, '2026-04-20', 'Delivered', 3500),
(5, '2026-05-02', 'Delivered', 18000),
(6, '2026-06-11', 'Shipped', 1200),
(7, '2026-07-09', 'Delivered', 1000),
(8, '2026-08-18', 'Pending', 2500),
(9, '2026-09-22', 'Delivered', 900),
(10, '2026-10-01', 'Delivered', 750),
(1, '2026-10-15', 'Shipped', 2499),
(2, '2026-11-04', 'Delivered', 45000),
(3, '2026-11-20', 'Pending', 250),
(4, '2026-12-01', 'Delivered', 32000),
(5, '2026-12-10', 'Pending', 42000);
INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 25000),
(1, 3, 1, 1500),
(2, 2, 1, 65000),
(3, 6, 2, 599),
(3, 8, 2, 899),
(4, 10, 1, 3500),
(5, 11, 1, 18000),
(6, 13, 1, 1200),
(7, 15, 1, 550),
(7, 16, 1, 450),
(8, 18, 1, 2500),
(9, 19, 1, 900),
(10, 17, 1, 750),
(11, 9, 1, 2499),
(12, 4, 1, 45000),
(13, 20, 1, 250),
(14, 12, 1, 32000),
(15, 14, 1, 42000);
INSERT INTO payments
(order_id, payment_method, payment_status, paid_at)
VALUES
(1, 'UPI', 'Success', '2026-01-05 10:30:00'),
(2, 'Card', 'Success', '2026-02-10 11:00:00'),
(3, 'UPI', 'Success', '2026-03-15 12:00:00'),
(4, 'Net Banking', 'Success', '2026-04-20 13:00:00'),
(5, 'UPI', 'Success', '2026-05-02 14:00:00'),
(6, 'Card', 'Success', '2026-06-11 15:00:00'),
(7, 'UPI', 'Success', '2026-07-09 16:00:00'),
(8, 'UPI', 'Pending', NULL),
(9, 'Card', 'Success', '2026-09-22 10:00:00'),
(10, 'UPI', 'Success', '2026-10-01 11:00:00'),
(11, 'Card', 'Success', '2026-10-15 12:00:00'),
(12, 'Net Banking', 'Success', '2026-11-04 13:00:00'),
(13, 'UPI', 'Pending', NULL),
(14, 'Card', 'Success', '2026-12-01 14:00:00'),
(15, 'UPI', 'Pending', NULL);