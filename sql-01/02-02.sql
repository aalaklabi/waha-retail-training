SELECT
  product_name,
  list_price
FROM products
ORDER BY list_price DESC, product_id
LIMIT 2;
