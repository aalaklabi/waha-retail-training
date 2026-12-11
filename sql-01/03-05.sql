SELECT
  product_name,
  list_price
FROM products
WHERE category_id = 6
  AND (list_price < 30 OR list_price >= 40)
ORDER BY list_price DESC, product_id;
