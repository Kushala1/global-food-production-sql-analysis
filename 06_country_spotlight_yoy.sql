-- ============================================================
-- Query 6: Spotlight — A Country's Journey Over the Years
-- Year-over-year production change for USA, Brazil, Argentina
-- and Germany — key context for German food security strategy
-- ============================================================

WITH production_data AS (
    SELECT
        c.Country,
        fp.Year,
        SUM(fp.Value) AS total_production
    FROM fact_production AS fp
    JOIN dim_item AS i ON fp.Item_ID = i.Item_ID
    JOIN dim_element AS e ON fp.Element_ID = e.Element_ID
    JOIN dim_country AS c ON fp.Country_ID = c.Country_ID
    WHERE i.Item = 'Soya beans'
      AND e.Element = 'Production'
      AND c.Country IN ('United States of America', 'Brazil', 'Argentina', 'Germany')
    GROUP BY c.Country, fp.Year
)
SELECT
    Country,
    Year,
    total_production,
    LAG(total_production) OVER (PARTITION BY Country ORDER BY Year) AS prev_year_prod,
    ROUND(
        (total_production - LAG(total_production) OVER (PARTITION BY Country ORDER BY Year))
        / NULLIF(LAG(total_production) OVER (PARTITION BY Country ORDER BY Year), 0) * 100,
        2
    ) AS yoy_percent_change
FROM production_data
ORDER BY Country, Year;
