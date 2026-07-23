-- ============================================================
-- Query 11: Yearly Champions — Who Led Each Year?
-- The #1 soybean producer for every year in the dataset
-- ============================================================

SELECT
    c.country,
    ranked.year,
    ranked.production
FROM (
    SELECT
        fp.year,
        fp.country_id,
        SUM(fp.value) AS production,
        RANK() OVER (PARTITION BY fp.year ORDER BY SUM(fp.value) DESC) AS rnk
    FROM fact_production AS fp
    JOIN dim_item AS i ON fp.item_id = i.item_id
    JOIN dim_element AS e ON fp.element_id = e.element_id
    WHERE i.item = 'Soya beans'
      AND e.element = 'Production'
    GROUP BY fp.year, fp.country_id
) AS ranked
JOIN dim_country AS c ON ranked.country_id = c.country_id
WHERE ranked.rnk = 1
ORDER BY ranked.year;
