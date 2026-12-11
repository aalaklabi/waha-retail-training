SELECT
    o.order_id,
    oi.line_no,
    CAST(o.order_ts AS date) AS order_date,
    o.branch_id,
    oi.product_id,
    oi.quantity,
    oi.unit_price,
    oi.discount_amount,
    oi.quantity * oi.unit_price - oi.discount_amount AS sales_before_returns
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
WHERE o.order_ts >= TIMESTAMP '2025-01-01'
  AND o.order_ts < TIMESTAMP '2026-01-01'
  AND o.status = 'completed';
