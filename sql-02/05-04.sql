SELECT
  b.branch_code,
  ROUND(
    SUM(oi.quantity * oi.unit_price - oi.discount_amount),
    2
  ) AS sales_before_returns
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
JOIN branches b ON b.branch_id = o.branch_id
WHERE o.status = 'completed'
  AND o.order_ts >= '2025-01-01'
  AND o.order_ts < '2026-01-01'
GROUP BY b.branch_code
ORDER BY sales_before_returns DESC, b.branch_code;
