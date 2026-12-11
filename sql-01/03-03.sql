SELECT
  order_number,
  customer_id
FROM orders
WHERE status = 'completed'
  AND customer_id IS NULL
ORDER BY order_id
LIMIT 4;
