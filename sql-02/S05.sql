SELECT
  b.branch_name,
  b.city,
  COUNT(*) AS completed_orders
FROM orders o
JOIN branches b ON b.branch_id = o.branch_id
WHERE o.status = 'completed'
  AND o.order_ts >= '2025-01-01'
  AND o.order_ts < '2026-01-01'
GROUP BY b.branch_id, b.branch_name, b.city
ORDER BY completed_orders DESC, b.branch_id;
