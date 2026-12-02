#Rank regions based on total profit
SELECT
    region,
    SUM(profit) AS total_profit,
    RANK() OVER (
        ORDER BY SUM(profit) DESC
    ) AS profit_rank
FROM ecommerce_sales
GROUP BY region;

#Calculate monthly revenue using CTE

WITH monthly_sales AS (
    SELECT
        MONTH(order_date) AS month_number,
        MONTHNAME(order_date) AS month_name,
        SUM(revenue) AS total_revenue
    FROM ecommerce_sales
    GROUP BY MONTH(order_date), MONTHNAME(order_date)
)
SELECT *
FROM monthly_sales
ORDER BY month_number;

#Find customers spending more than ₹50,000

SELECT
    customer_id,
    customer_name,
    SUM(revenue) AS total_spending
FROM ecommerce_sales
GROUP BY customer_id, customer_name
HAVING SUM(revenue) > 50000
ORDER BY total_spending DESC;

#Find the highest-revenue product in each category
WITH product_sales AS (
    SELECT
        category,
        product_name,
        SUM(revenue) AS total_revenue,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY SUM(revenue) DESC
        ) AS product_rank
    FROM ecommerce_sales
    GROUP BY category, product_name
)
SELECT
    category,
    product_name,
    total_revenue
FROM product_sales
WHERE product_rank = 1;

#Calculate previous month's revenue using LAG()
WITH monthly_sales AS (
    SELECT
        MONTH(order_date) AS month_number,
        SUM(revenue) AS total_revenue
    FROM ecommerce_sales
    GROUP BY MONTH(order_date)
)
SELECT
    month_number,
    total_revenue,
    LAG(total_revenue) OVER (
        ORDER BY month_number
    ) AS previous_month_revenue
FROM monthly_sales;