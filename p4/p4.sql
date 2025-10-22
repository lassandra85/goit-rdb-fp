SELECT
  icn.entity_id,
  e.entity_name,
  icn.year,
  STR_TO_DATE(CONCAT(icn.year, '-01-01'), '%Y-%m-%d') AS start_of_year,
  CURDATE() AS today_date,
  TIMESTAMPDIFF(
    YEAR,
    STR_TO_DATE(CONCAT(icn.year, '-01-01'), '%Y-%m-%d'),
    CURDATE()
  ) AS years_difference
FROM infectious_cases_normalized icn
JOIN entities e ON icn.entity_id = e.id
LIMIT 20;