SELECT
  branch_id,
  COUNT(*) AS completed_orders
FROM orders
WHERE status = 'completed'
  AND order_ts >= '2025-01-01'
  AND order_ts < '2026-01-01'
GROUP BY branch_id
HAVING COUNT(*) >= 2000
ORDER BY completed_orders DESC, branch_id;
