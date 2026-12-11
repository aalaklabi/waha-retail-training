SELECT
  COUNT(*) AS completed_orders
FROM orders
WHERE status = 'completed'
  AND branch_id = 5
  AND order_ts >= '2025-01-01'
  AND order_ts < '2026-01-01';
