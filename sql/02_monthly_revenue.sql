SELECT strftime('%Y-%m', invoice_date) AS month,
       ROUND(SUM(revenue), 2)          AS revenue,
       COUNT(DISTINCT invoice)         AS orders
FROM sales
GROUP BY month
ORDER BY month;
