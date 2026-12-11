SELECT
  COUNT(*) AS completed_orders_2025
FROM orders
WHERE status = 'completed'
  AND order_ts >= '2025-01-01'
  AND order_ts < '2026-01-01';
