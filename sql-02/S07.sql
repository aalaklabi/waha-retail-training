SELECT
  COUNT(*) AS all_orders_2024,
  SUM(
    CASE WHEN status = 'completed' THEN 1 ELSE 0 END
  ) AS completed_orders_2024
FROM orders
WHERE order_ts >= '2024-01-01'
  AND order_ts < '2025-01-01';
