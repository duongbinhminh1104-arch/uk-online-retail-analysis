SELECT ROUND(SUM(revenue), 2)                           AS total_revenue,
       COUNT(DISTINCT invoice)                          AS orders,
       COUNT(DISTINCT customer_id)                      AS customers,
       ROUND(SUM(revenue) / COUNT(DISTINCT invoice), 2) AS avg_order_value
FROM sales;
