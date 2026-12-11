SELECT
  COUNT(*) AS item_rows,
  COUNT(DISTINCT o.order_id) AS completed_orders
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status = 'completed'
  AND o.order_ts >= '2025-01-01'
  AND o.order_ts < '2026-01-01';
