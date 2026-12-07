-- Week 2 Assignment: Query a sample database to find top customers and average order values
-- Dataset: SQL_Sales_Dataset_200_Rows (table: sales)

-- 1. Top 5 customers by total spend
SELECT customer_name,
       COUNT(order_id)   AS orders_placed,
       SUM(total_price)  AS total_spent
FROM sales
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 5;

-- 2. Average order value (overall)
SELECT ROUND(AVG(total_price), 2) AS avg_order_value,
       SUM(total_price)           AS total_revenue,
       COUNT(*)                   AS total_orders
FROM sales;

-- 3. Average order value by category
SELECT category,
       COUNT(*)                   AS orders,
       SUM(total_price)           AS revenue,
       ROUND(AVG(total_price), 2) AS avg_order_value
FROM sales
GROUP BY category
ORDER BY avg_order_value DESC;
