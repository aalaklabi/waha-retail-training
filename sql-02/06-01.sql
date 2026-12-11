SELECT
  order_number,
  CASE
    WHEN channel = 'online' THEN 'إلكتروني'
    ELSE 'داخل المتجر'
  END AS sales_channel
FROM orders
WHERE status = 'completed'
  AND order_ts >= '2025-01-01'
  AND order_ts < '2026-01-01'
ORDER BY order_id
LIMIT 5;
