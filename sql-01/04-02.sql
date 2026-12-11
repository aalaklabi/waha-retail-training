SELECT
  COUNT(*) AS completed_orders,
  COUNT(customer_id) AS member_orders,
  COUNT(DISTINCT customer_id) AS distinct_customer_ids
FROM orders
WHERE status = 'completed'
  AND order_ts >= '2025-01-01'
  AND order_ts < '2026-01-01';
