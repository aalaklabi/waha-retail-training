WITH completed_by_branch AS (
  SELECT
    branch_id,
    COUNT(*) AS completed_orders
  FROM orders
  WHERE status = 'completed'
    AND order_ts >= '2025-01-01'
    AND order_ts < '2025-03-01'
  GROUP BY branch_id
)
SELECT
  b.branch_code,
  COALESCE(c.completed_orders, 0) AS completed_orders
FROM branches b
LEFT JOIN completed_by_branch c
  ON c.branch_id = b.branch_id
ORDER BY b.branch_code;
