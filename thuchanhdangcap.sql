CREATE DATABASE shop_db;
USE shop_db;

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyễn Văn A', '0900000001', 'Hà Nội', 'VIP'),
('Trần Thị B', '0900000002', 'HCM', 'Normal'),
('Nguyễn Văn C', '0900000003', 'Hà Nội', 'VIP'),
('Phạm Thị D', '0900000004', 'Đà Nẵng', 'Normal'),
('Hoàng Văn E', '0900000005', 'Cần Thơ', 'Normal'),
('Võ Thị F', '0900000006', 'HCM', 'Normal'), 
('Đặng Văn G', '0900000007', 'Hà Nội', 'Normal'); 

INSERT INTO products (product_name, category, price, stock) VALUES
('Coca Cola', 'Nước giải khát', 10000, 50),
('Pepsi', 'Nước giải khát', 12000, 30),
('Trà xanh 0 độ', 'Nước giải khát', 9000, 100),   
('Red Bull', 'Nước giải khát', 15000, 0),        
('Number One', 'Nước giải khát', 11000, 20),
('Laptop A', 'Electronics', 15000000, 10),
('Áo thun', 'Fashion', 200000, 40),
('Quần jean', 'Fashion', 300000, 25),
('Sữa tươi', 'Food', 30000, 60),
('Bánh mì', 'Food', 15000, 100);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-01', 'completed'),
(2, '2026-04-02', 'completed'),
(3, '2026-04-03', 'cancelled'),
(1, '2026-04-04', 'completed'),
(4, '2026-04-05', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 20000),
(1, 2, 1, 12000),

(2, 5, 1, 11000),
(2, 9, 2, 60000),

(3, 1, 1, 10000),
(3, 7, 1, 200000),

(4, 2, 2, 24000),
(4, 10, 3, 45000),
(4, 9, 1, 30000),

(5, 8, 1, 300000),
(5, 1, 1, 10000),
(5, 2, 1, 12000);

SELECT * 
FROM products
WHERE category = 'Nước giải khát'
  AND price BETWEEN 10000 AND 50000
  AND stock > 0;

SELECT * 
FROM customers
WHERE address = 'Hà Nội'
OR full_name LIKE 'Nguyễn%';

SELECT o.id, o.order_date, c.full_name, o.status
FROM orders o
JOIN Customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

SELECT 
    c.full_name,
    o.order_date,
    p.product_name,
    od.quantity,
    p.price AS unit_price
FROM order_details od
JOIN orders o ON od.order_id = o.id
JOIN customers c ON o.customer_id = c.id
JOIN products p ON od.product_id = p.id;

SELECT * 
FROM Customers c
WHERE NOT EXISTS (
	SELECT 1 
    FROM orders o
    WHERE c.id = o.customer_id
);