DELIMITER //

DROP FUNCTION IF EXISTS years_diff_from_year;
//
CREATE FUNCTION years_diff_from_year(given_year INT)
RETURNS INT
DETERMINISTIC
BEGIN
  DECLARE start_date DATE;
  DECLARE diff INT;
  SET start_date = STR_TO_DATE(CONCAT(given_year, '-01-01'), '%Y-%m-%d');
  SET diff = TIMESTAMPDIFF(YEAR, start_date, CURDATE());
  RETURN diff;
END;
//

SELECT year, years_diff_from_year(year) AS years_diff
FROM infectious_cases_normalized
LIMIT 10;