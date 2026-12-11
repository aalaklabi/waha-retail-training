SELECT
  product_name,
  list_price
FROM products
WHERE category_id = 6
ORDER BY list_price DESC, product_id
LIMIT 5;
