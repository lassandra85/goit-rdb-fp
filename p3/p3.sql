SELECT
  e.id AS entity_id,
  e.entity_name,
  e.code,
  ROUND(AVG(icn.Number_rabies), 2) AS avg_rabies,
  MIN(icn.Number_rabies) AS min_rabies,
  MAX(icn.Number_rabies) AS max_rabies,
  SUM(icn.Number_rabies) AS sum_rabies
FROM infectious_cases_normalized icn
JOIN entities e ON icn.entity_id = e.id
WHERE icn.Number_rabies IS NOT NULL
GROUP BY e.id, e.entity_name, e.code
ORDER BY avg_rabies DESC
LIMIT 10;