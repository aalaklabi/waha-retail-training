SELECT
  product_name,
  list_price,
  CASE
    WHEN list_price >= 35 THEN '35 ريالًا فأكثر'
    ELSE 'أقل من 35 ريالًا'
  END AS price_band
FROM products
WHERE category_id = 6
ORDER BY list_price DESC, product_id;
