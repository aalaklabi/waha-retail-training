-- Deliberate source error for the guide. Expected delta: 38729.53 SAR.
WITH sales AS (
    SELECT o.status, oi.quantity * oi.unit_price - oi.discount_amount AS amount
    FROM orders AS o
    JOIN order_items AS oi ON oi.order_id = o.order_id
    WHERE o.order_ts >= TIMESTAMP '2025-01-01'
      AND o.order_ts < TIMESTAMP '2026-01-01'
)
SELECT
    SUM(amount) AS without_status_filter,
    SUM(amount) FILTER (WHERE status = 'completed') AS corrected_k3,
    SUM(amount) FILTER (WHERE status = 'cancelled') AS difference
FROM sales;
