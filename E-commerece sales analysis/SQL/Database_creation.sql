CREATE DATABASE ecommerce_analysis;

USE ecommerce_analysis;

CREATE TABLE ecommerce_sales (
    order_id BIGINT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    customer_name VARCHAR(100),
    product_name VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(12,2),
    discount DECIMAL(12,2),
    cost_price DECIMAL(12,2),
    payment_method VARCHAR(50),
    city VARCHAR(80),
    region VARCHAR(30),
    category VARCHAR(50),
    revenue DECIMAL(14,2),
    total_cost DECIMAL(14,2),
    profit DECIMAL(14,2),
    profit_margin DECIMAL(8,2)
);

USE ecommerce_analysis;

SELECT * 
FROM ecommerce_sales
LIMIT 10;