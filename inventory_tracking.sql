-- Step 1: Drop database if exists and create a new one
DROP DATABASE IF EXISTS inventory_tracking;
CREATE DATABASE inventory_tracking;
USE inventory_tracking;

-- Create Categories table
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Create Suppliers table
CREATE TABLE Suppliers (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20)
);

-- Create Products table
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    category_id INT,
    supplier_id INT,
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id),
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
);

-- Create Stock_Transactions table
CREATE TABLE Stock_Transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    transaction_type ENUM('IN','OUT') NOT NULL,
    quantity INT NOT NULL,
    transaction_date DATETIME NOT NULL,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

SHOW TABLES;

INSERT INTO Categories (name) VALUES
('Electronics'),
('Stationery'),
('Furniture');

SELECT * FROM Categories;

INSERT INTO Suppliers (name, email, phone) VALUES
('Tech Supplies Co.', 'tech@supplies.com', '08012345678'),
('Office Goods Ltd.', 'office@goods.com', '08087654321');

SELECT * FROM Suppliers;

INSERT INTO Products (name, category_id, supplier_id, price, stock) VALUES
('Laptop', 1, 1, 1200.00, 10),
('Notebook', 2, 2, 5.50, 100),
('Office Chair', 3, 2, 150.00, 20);

SELECT * FROM Products;

INSERT INTO Stock_Transactions (product_id, transaction_type, quantity, transaction_date) VALUES
(1, 'IN', 10, '2025-09-10 09:00:00'),
(2, 'IN', 100, '2025-09-10 09:30:00'),
(3, 'IN', 20, '2025-09-10 10:00:00'),
(2, 'OUT', 5, '2025-09-11 14:00:00');

SELECT * FROM Stock_Transactions;

