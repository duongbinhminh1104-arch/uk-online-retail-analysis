SELECT description,
       SUM(quantity)          AS units,
       ROUND(SUM(revenue), 2) AS revenue
FROM sales
WHERE description IS NOT NULL
GROUP BY description
ORDER BY revenue DESC
LIMIT 10;
