SELECT
  order_number,
  order_ts
FROM orders
WHERE status = 'completed'
  AND branch_id = 3
  AND order_ts >= '2025-01-01'
  AND order_ts < '2026-01-01'
ORDER BY order_ts, order_id
LIMIT 3;
