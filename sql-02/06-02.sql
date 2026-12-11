SELECT
  customer_id,
  city,
  COALESCE(city, 'غير مسجلة') AS city_for_report
FROM customers
WHERE customer_id >= 14 AND customer_id <= 16
ORDER BY customer_id;
