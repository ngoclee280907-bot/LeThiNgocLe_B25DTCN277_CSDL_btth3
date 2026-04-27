CREATE DATABASE minimart;
USE minimart;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    address VARCHAR(255) NOT NULL,
    customer_type VARCHAR(20) DEFAULT 'Normal'
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'completed',

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_details (
    detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0901111111', 'Ha Noi', 'VIP'),
('Tran Thi B', '0902222222', 'Hai Phong', 'Normal'),
('Le Van C', '0903333333', 'Da Nang', 'VIP'),
('Pham Thi D', '0904444444', 'Hue', 'Normal'),
('Hoang Van E', '0905555555', 'Can Tho', 'Normal'),
('Vo Thi F', '0906666666', 'Nghe An', 'Normal'),
('Dang Van G', '0907777777', 'Quang Ninh', 'Normal');

INSERT INTO products (product_name, category, price, stock) VALUES
('Sua Vinamilk', 'Drink', 30000, 50),
('Pepsi', 'Drink', 10000, 100),
('Coca Cola', 'Drink', 12000, 80),
('Mi Hao Hao', 'Food', 5000, 200),
('Banh Oreo', 'Food', 15000, 60),
('Xuc Xich', 'Food', 25000, 40),
('Nuoc Rua Chen', 'Cleaning', 35000, 30),
('Bot Giat Omo', 'Cleaning', 120000, 20),
('Khan Giay', 'Cleaning', 10000, 0),
('Tra Xanh', 'Drink', 15000, 70);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-20', 'completed'),
(2, '2026-04-21', 'completed'),
(3, '2026-04-21', 'cancelled'),
(4, '2026-04-22', 'completed'),
(5, '2026-04-23', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 60000),
(1, 4, 5, 25000),
(1, 7, 1, 35000),

(2, 2, 3, 30000),
(2, 5, 2, 30000),

(3, 3, 1, 12000),
(3, 6, 2, 50000),

(4, 8, 1, 120000),
(4, 10, 4, 60000),

(5, 1, 1, 30000),
(5, 4, 10, 50000),
(5, 9, 2, 20000);

UPDATE products
SET stock = stock - 5
WHERE product_id = 1;

SELECT *
FROM products
WHERE category = 'Drink'
AND price BETWEEN 10000 AND 50000
AND stock > 0;

SELECT *
FROM customers
WHERE full_name LIKE 'Nguyen%'
OR address = 'Ha Noi';

SELECT
    o.order_id AS 'Mã Đơn',
    o.order_date AS 'Ngày Mua',
    o.status AS 'Trạng Thái',
    c.full_name AS 'Tên Khách Hàng'
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;

SELECT
    c.full_name AS 'Tên Khách Hàng',
    o.order_date AS 'Ngày Mua',
    p.product_name AS 'Tên Sản Phẩm',
    od.quantity AS 'Số Lượng Mua',
    p.price AS 'Đơn Giá'
FROM order_details od
JOIN orders o
    ON od.order_id = o.order_id
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN products p
    ON od.product_id = p.product_id;
    
    SELECT *
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM orders
);

SELECT SUM(od.total_price) AS total_revenue
FROM order_details od
JOIN orders o
    ON od.order_id = o.order_id
WHERE o.status = 'completed';

SELECT
    category AS 'Tên Danh Mục',
    COUNT(*) AS 'Số Lượng SP',
    AVG(price) AS 'Giá Trung Bình'
FROM products
GROUP BY category;

SELECT
    c.full_name AS 'Tên Khách Hàng',
    SUM(od.total_price) AS 'Tổng Tiền Đã Chi'
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_details od
    ON o.order_id = od.order_id
WHERE o.status = 'completed'
GROUP BY c.customer_id, c.full_name
HAVING SUM(od.total_price) > 500000;

SELECT *
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);