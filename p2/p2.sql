SELECT COUNT(*) AS original_row_count FROM infectious_cases;

DROP TABLE IF EXISTS entities;
CREATE TABLE entities (
  id INT AUTO_INCREMENT PRIMARY KEY,
  entity_name VARCHAR(255) NOT NULL,
  code VARCHAR(20)
);


INSERT INTO entities (entity_name, code)
SELECT DISTINCT Entity, Code
FROM infectious_cases
WHERE Entity IS NOT NULL AND Entity <> '';

DROP TABLE IF EXISTS infectious_cases_normalized;
CREATE TABLE infectious_cases_normalized (
  id INT AUTO_INCREMENT PRIMARY KEY,
  entity_id INT NOT NULL,
  year INT NOT NULL,
  Number_yaws DECIMAL(15,2) NULL,
  polio_cases DECIMAL(15,2) NULL,
  cases_guinea_worm DECIMAL(15,2) NULL,
  Number_rabies DECIMAL(15,2) NULL,
  Number_malaria DECIMAL(15,2) NULL,
  Number_hiv DECIMAL(15,2) NULL,
  Number_tuberculosis DECIMAL(15,2) NULL,
  Number_smallpox DECIMAL(15,2) NULL,
  Number_cholera_cases DECIMAL(15,2) NULL,
  FOREIGN KEY (entity_id) REFERENCES entities(id)
);

INSERT INTO infectious_cases_normalized (
  entity_id, year,
  Number_yaws, polio_cases, cases_guinea_worm,
  Number_rabies, Number_malaria, Number_hiv,
  Number_tuberculosis, Number_smallpox, Number_cholera_cases
)
SELECT
  e.id AS entity_id,
  ic.Year AS year,
  CAST(NULLIF(ic.Number_yaws, '') AS UNSIGNED) AS Number_yaws,
  ic.polio_cases,
  ic.cases_guinea_worm,
  CAST(NULLIF(ic.Number_rabies, '') AS UNSIGNED) AS Number_rabies,
  CAST(NULLIF(ic.Number_malaria, '') AS UNSIGNED) AS Number_malaria,
  CAST(NULLIF(ic.Number_hiv, '') AS UNSIGNED) AS Number_hiv,
  ic.Number_tuberculosis,
  CAST(NULLIF(ic.Number_smallpox, '') AS UNSIGNED) AS Number_smallpox,
  CAST(NULLIF(ic.Number_cholera_cases, '') AS UNSIGNED) AS Number_cholera_cases
FROM infectious_cases ic
JOIN entities e
  ON ic.Entity = e.entity_name
  AND ic.Code = e.code
;

SELECT COUNT(*) AS normalized_count FROM infectious_cases_normalized;