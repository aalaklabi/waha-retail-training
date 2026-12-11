SELECT
  o.order_number,
  oi.line_no,
  p.product_name
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
JOIN products p ON p.product_id = oi.product_id
WHERE o.order_id = 14516
ORDER BY oi.line_no;
