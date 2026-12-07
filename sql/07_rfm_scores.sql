WITH snapshot AS (
    SELECT DATE(MAX(invoice_date), '+1 day') AS snap_date FROM sales
),
base AS (
    SELECT customer_id,
           JULIANDAY((SELECT snap_date FROM snapshot))
             - JULIANDAY(MAX(DATE(invoice_date))) AS recency_days,
           COUNT(DISTINCT invoice)                AS frequency,
           ROUND(SUM(revenue), 2)                 AS monetary
    FROM sales
    GROUP BY customer_id
),
scored AS (
    SELECT *,
           NTILE(5) OVER (ORDER BY recency_days DESC) AS r_score,
           NTILE(5) OVER (ORDER BY frequency ASC)     AS f_score,
           NTILE(5) OVER (ORDER BY monetary ASC)      AS m_score
    FROM base
)
SELECT * FROM scored;
