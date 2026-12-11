SELECT
  b.branch_name,
  COUNT(DISTINCT o.order_id) AS completed_orders,
  ROUND(
    SUM(oi.quantity * oi.unit_price - oi.discount_amount),
    2
  ) AS sales_before_returns,
  ROUND(
    SUM(oi.quantity * oi.unit_price - oi.discount_amount)
      / COUNT(DISTINCT o.order_id),
    2
  ) AS avg_before_returns_per_order
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
JOIN branches b ON b.branch_id = o.branch_id
WHERE o.status = 'completed'
  AND o.order_ts >= '2025-01-01'
  AND o.order_ts < '2026-01-01'
GROUP BY b.branch_id, b.branch_name
ORDER BY sales_before_returns DESC, b.branch_name;
