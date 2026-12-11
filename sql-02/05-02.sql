SELECT
  p.product_name,
  c.category_name,
  p.list_price
FROM products p
JOIN categories c ON c.category_id = p.category_id
WHERE p.category_id = 6
ORDER BY p.list_price DESC, p.product_id;
