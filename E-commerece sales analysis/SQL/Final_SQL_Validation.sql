USE ecommerce_analysis;

# 1. Total Record Count
SELECT
    COUNT(*) AS total_records
FROM ecommerce_sales;


# 2. Unique Order IDs
SELECT
    COUNT(DISTINCT order_id) AS unique_orders
FROM ecommerce_sales;


# 3. Unique Customers
SELECT
    COUNT(DISTINCT customer_id) AS unique_customers
FROM ecommerce_sales;


# 4. Duplicate Order Detection
SELECT
    order_id,
    COUNT(*) AS total_count
FROM ecommerce_sales
GROUP BY order_id
HAVING COUNT(*) > 1;


# 5. Missing Values Check
SELECT
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(revenue IS NULL) AS missing_revenue,
    SUM(profit IS NULL) AS missing_profit
FROM ecommerce_sales;


# 6. Revenue Calculation Consistency
# Revenue Calculation Consistency

SELECT
    COUNT(*) AS incorrect_revenue
FROM ecommerce_sales
WHERE ABS(
    revenue - ((quantity * unit_price) - discount)
) > 0.01;


# 7. Total Cost Calculation Consistency
SELECT
    COUNT(*) AS incorrect_total_cost
FROM ecommerce_sales
WHERE ABS(
    total_cost - (quantity * cost_price)
) > 0.01;


# 8. Profit Calculation Consistency
SELECT
    COUNT(*) AS incorrect_profit
FROM ecommerce_sales
WHERE ABS(
    profit - (revenue - total_cost)
) > 0.01;