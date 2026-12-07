SELECT country,
       ROUND(SUM(revenue), 2) AS revenue,
       ROUND(100.0 * SUM(revenue) / (SELECT SUM(revenue) FROM sales), 1) AS pct_of_total
FROM sales
GROUP BY country
ORDER BY revenue DESC;
