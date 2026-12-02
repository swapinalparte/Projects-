USE ecommerce_analysis;

#To find the total number of records available in the ecommerce_sales table
SELECT COUNT(*) AS total_records
FROM ecommerce_sales;

#Calculate total revenue, profit, orders, customers and average order value
SELECT
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(AVG(revenue), 2) AS average_order_value
FROM ecommerce_sales;

#Identify which product category generates the highest revenue and profit
SELECT
    category,
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit
FROM ecommerce_sales
GROUP BY category
ORDER BY total_revenue DESC;

#Top 10 Products by Revenue
SELECT
    product_name,
    SUM(quantity) AS total_quantity,
    SUM(revenue) AS total_revenue
FROM ecommerce_sales
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 10;

#Monthly Revenue Analysis
SELECT
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,
    SUM(revenue) AS monthly_revenue
FROM ecommerce_sales
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY month_number;

# Region-wise Sales Analysis
SELECT
    region,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit
FROM ecommerce_sales
GROUP BY region
ORDER BY total_revenue DESC;

#Payment Method Analysis
SELECT
    payment_method,
    COUNT(*) AS total_orders,
    SUM(revenue) AS total_revenue
FROM ecommerce_sales
GROUP BY payment_method
ORDER BY total_revenue DESC;

#Repeat Customer Analysis
SELECT
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(revenue) AS total_spending
FROM ecommerce_sales
GROUP BY customer_id, customer_name
HAVING COUNT(DISTINCT order_id) > 1
ORDER BY total_orders DESC;

#Customer-wise Revenue Analysis
SELECT
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(revenue) AS total_revenue,
    ROUND(AVG(revenue), 2) AS average_order_value
FROM ecommerce_sales
GROUP BY customer_id, customer_name
ORDER BY total_revenue DESC;

#High-Spending Customer Analysis
SELECT
    customer_id,
    customer_name,
    SUM(revenue) AS total_spending
FROM ecommerce_sales
GROUP BY customer_id, customer_name
HAVING SUM(revenue) > 50000
ORDER BY total_spending DESC;

