WITH orders_per_customer AS (    --creates a named temporary table
    SELECT customer_id, COUNT(DISTINCT invoice) AS n_orders
    FROM sales
    GROUP BY customer_id
)
SELECT COUNT(*) AS customers,
       SUM(CASE WHEN n_orders > 1 THEN 1 ELSE 0 END) AS repeat_customers,
       ROUND(100.0 * SUM(CASE WHEN n_orders > 1 THEN 1 ELSE 0 END) / COUNT(*), 1) AS repeat_rate_pct
FROM orders_per_customer;
