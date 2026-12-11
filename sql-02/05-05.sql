SELECT
  b.branch_code,
  COUNT(o.order_id) AS completed_orders
FROM branches b
LEFT JOIN orders o ON o.branch_id = b.branch_id
  AND o.status = 'completed'
  AND o.order_ts >= '2025-01-01'
  AND o.order_ts < '2025-03-01'
GROUP BY b.branch_code
ORDER BY b.branch_code;
