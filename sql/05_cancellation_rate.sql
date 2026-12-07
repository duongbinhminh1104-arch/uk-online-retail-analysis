SELECT ROUND(100.0 * COUNT(
DISTINCT CASE WHEN is_cancelled = 1 THEN invoice END)/ COUNT(DISTINCT invoice), 2) AS cancelled_invoice_pct
FROM all_lines;
