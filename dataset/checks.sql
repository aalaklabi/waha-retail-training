-- فحوص سلامة البيانات بعد التحميل.
-- تُقارن النتائج بالقيم المرجعية في DATA_DICTIONARY.md (قسم «بصمة البيانات»).
-- أي اختلاف يعني أن البيانات المحمّلة ليست النسخة الموثّقة.

-- 1) عدد الصفوف في كل جدول
SELECT 'branches' AS table_name, COUNT(*) AS row_count FROM branches
UNION ALL SELECT 'categories', COUNT(*) FROM categories
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'returns', COUNT(*) FROM returns
UNION ALL SELECT 'inventory_snapshots', COUNT(*) FROM inventory_snapshots
UNION ALL SELECT 'monthly_targets', COUNT(*) FROM monthly_targets;

-- 2) بصمة مالية: مجاميع لا تتطابق إلا مع النسخة الموثّقة نفسها
SELECT
    SUM(oi.quantity * oi.unit_price)   AS gross_amount,
    SUM(oi.discount_amount)            AS discount_amount,
    (SELECT SUM(refund_amount) FROM returns) AS refund_amount
FROM order_items AS oi;

-- 3) قواعد عمل يجب ألا يُخرق أي منها (كل عمود يجب أن يساوي صفرًا)
SELECT
    (SELECT COUNT(*) FROM returns r
       JOIN order_items oi USING (order_id, line_no)
      WHERE r.quantity > oi.quantity)                          AS returned_more_than_sold,
    (SELECT COUNT(*) FROM returns r
       JOIN orders o USING (order_id)
      WHERE r.return_date < o.order_ts::date)                  AS returned_before_sale,
    (SELECT COUNT(*) FROM returns r
       JOIN orders o USING (order_id)
      WHERE o.status <> 'completed')                           AS returns_on_cancelled,
    (SELECT COUNT(*) FROM orders o
       JOIN branches b USING (branch_id)
      WHERE o.order_ts::date < b.opened_on)                    AS orders_before_opening,
    (SELECT COUNT(*) FROM order_items
      WHERE discount_amount > quantity * unit_price)           AS discount_above_gross;
