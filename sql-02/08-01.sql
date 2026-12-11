SELECT
  branch_code,
  city,
  opened_on
FROM branches
WHERE opened_on < '2026-01-01'
ORDER BY branch_code;
