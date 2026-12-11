SELECT
  product_name,
  list_price,
  CASE
    WHEN list_price >= 40 THEN '40 ريالًا فأكثر'
    ELSE 'أقل من 40 ريالًا'
  END AS price_band
FROM products
WHERE category_id = 6
ORDER BY list_price DESC, product_id;
