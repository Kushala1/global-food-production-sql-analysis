-- ============================================================
-- Query 12: Who Improved the Most Over 5 Years?
-- Compares avg production of last 5 years vs previous 5 years
-- Identifies emerging growth nations for Germany to partner with
-- ============================================================

SELECT
    c.country,
    AVG(CASE WHEN fp.year BETWEEN max_year - 4 AND max_year
        THEN fp.value END) AS avg_last5,
    AVG(CASE WHEN fp.year BETWEEN max_year - 9 AND max_year - 5
        THEN fp.value END) AS avg_prev5,
    (AVG(CASE WHEN fp.year BETWEEN max_year - 4 AND max_year
        THEN fp.value END)
    - AVG(CASE WHEN fp.year BETWEEN max_year - 9 AND max_year - 5
        THEN fp.value END)) AS improvement
FROM fact_production AS fp
JOIN dim_item AS i ON fp.item_id = i.item_id
JOIN dim_element AS e ON fp.element_id = e.element_id
JOIN dim_country AS c ON fp.country_id = c.country_id
JOIN (
    SELECT MAX(year) AS max_year
    FROM fact_production AS fp2
    JOIN dim_item AS i2 ON fp2.item_id = i2.item_id
    JOIN dim_element AS e2 ON fp2.element_id = e2.element_id
    WHERE i2.item = 'Soya beans'
      AND e2.element = 'Production'
) AS t ON 1 = 1
WHERE i.item = 'Soya beans'
  AND e.element = 'Production'
GROUP BY c.country
HAVING avg_last5 IS NOT NULL AND avg_prev5 IS NOT NULL
ORDER BY improvement DESC
LIMIT 20;
