WITH fact AS (
SELECT
    o.order_id,
    oi.line_no,
    CAST(o.order_ts AS date) AS order_date,
    o.branch_id,
    oi.product_id,
    oi.quantity,
    oi.unit_price,
    oi.discount_amount,
    oi.quantity * oi.unit_price - oi.discount_amount AS sales_before_returns
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
WHERE o.order_ts >= TIMESTAMP '2025-01-01'
  AND o.order_ts < TIMESTAMP '2026-01-01'
  AND o.status = 'completed'
)
SELECT
    CASE WHEN GROUPING(b.branch_code) = 1 THEN 'TOTAL' ELSE b.branch_code END AS branch_code,
    COUNT(*) AS fact_rows,
    COUNT(DISTINCT f.order_id) AS completed_orders_k5,
    SUM(f.sales_before_returns) AS sales_k3_sar,
    ROUND(SUM(f.sales_before_returns) / NULLIF(COUNT(DISTINCT f.order_id), 0), 2) AS aov_k7_sar
FROM fact AS f
JOIN branches AS b ON b.branch_id = f.branch_id
GROUP BY GROUPING SETS ((), (b.branch_code))
ORDER BY GROUPING(b.branch_code) DESC, b.branch_code;
