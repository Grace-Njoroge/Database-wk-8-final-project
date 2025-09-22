CREATE DATABASE electronics_store_db;
-- create table for customers- to information about the customer
CREATE TABLE customers (
customer_id  INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
phone_number VARCHAR(40)
);
-- Create a new table  for products
CREATE TABLE products (
product_id INT AUTO_INCREMENT PRIMARY KEY,
product_name VARCHAR(300) NOT NULL,
description  TEXT,
unit_price DECIMAL(10,2) NOT NULL,
stock_quantity INT NOT NULL 
);
-- Create table for orders- it tracks each orders made by customers
CREATE TABLE orders (
order_id INT AUTO_INCREMENT PRIMARY KEY,
customer_id INT,
order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
total_amount DECIMAL(10,2) NOT NULL,
shipping_address VARCHAR(200) NOT NULL, 
FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
-- create a table order_items
-- This is a junction table to handle the Many-to-Many relationship between Orders and Products.
CREATE TABLE order_items (
order_item_id INT AUTO_INCREMENT PRIMARY KEY,
order_id INT,
product_id INT,
quantity INT NOT NULL,
price_per_unit DECIMAL(10,2) NOT NULL,
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id) 
);
-- create table payments
CREATE TABLE payments (
payment_id INT AUTO_INCREMENT PRIMARY KEY,
order_id INT NOT NULL,
payment_method VARCHAR(200),
amount DECIMAL(10,2) NOT NULL,
transcation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
transcation_id VARCHAR(100) UNIQUE,
FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
-- Create a new table for suppliers
CREATE TABLE suppliers (
supplier_id INT AUTO_INCREMENT PRIMARY KEY,
supplier_name VARCHAR(100)NOT NULL,
contact_email VARCHAR(40) UNIQUE,
phone_number VARCHAR(50)
);
-- Create table product_suppliers
-- This is a junction table for a Many-to-Many relationship between Products and Suppliers.
CREATE TABLE product_suppliers (
product_id INT,
supplier_id INT,
PRIMARY KEY (product_id, supplier_id),
FOREIGN KEY (product_id) REFERENCES products(product_id),
FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);