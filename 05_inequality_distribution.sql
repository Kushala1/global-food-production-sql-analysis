-- ============================================================
-- Query 5a: A Tale of Inequality — Share % per Country
-- Each country's percentage share of global soybean production
-- ============================================================

SELECT
    c.Country,
    SUM(fp.Value) AS total_production,
    SUM(fp.Value) * 100.0 / (
        SELECT SUM(Value)
        FROM fact_production fp2
        JOIN dim_item i2 ON fp2.Item_ID = i2.Item_ID
        JOIN dim_element e2 ON fp2.Element_ID = e2.Element_ID
        WHERE i2.Item = 'Soya beans'
          AND e2.Element = 'Production'
    ) AS share_percent
FROM fact_production AS fp
JOIN dim_item AS i ON fp.Item_ID = i.Item_ID
JOIN dim_element AS e ON fp.Element_ID = e.Element_ID
JOIN dim_country AS c ON fp.Country_ID = c.Country_ID
WHERE i.Item = 'Soya beans'
  AND e.Element = 'Production'
GROUP BY c.Country
ORDER BY share_percent DESC;


-- ============================================================
-- Query 5b: Herfindahl-Hirschman Index (HHI)
-- Measures market concentration (0 = perfect competition,
-- 10000 = monopoly). Result ~0.23 indicates moderate-high concentration.
-- ============================================================

WITH Country_share AS (
    SELECT
        c.Country,
        SUM(fp.Value) AS total_production,
        SUM(fp.Value) * 1.0 / (
            SELECT SUM(Value)
            FROM fact_production AS fp2
            JOIN dim_item AS i2 ON fp2.Item_ID = i2.Item_ID
            JOIN dim_element AS e2 ON fp2.Element_ID = e2.Element_ID
            WHERE i2.Item = 'Soya beans'
              AND e2.Element = 'Production'
        ) AS share_fraction
    FROM fact_production AS fp
    JOIN dim_item AS i ON fp.Item_ID = i.Item_ID
    JOIN dim_element AS e ON fp.Element_ID = e.Element_ID
    JOIN dim_country AS c ON fp.Country_ID = c.Country_ID
    WHERE i.Item = 'Soya beans'
      AND e.Element = 'Production'
    GROUP BY c.Country
)
SELECT
    SUM(POWER(share_fraction, 2)) AS HHI,
    SUM(POWER(share_fraction, 2)) * 10000 AS HHI_scaled
FROM Country_share;


-- ============================================================
-- Query 5c: Gini Coefficient
-- Measures inequality of production distribution across countries
-- Result ~0.94 = very high inequality
-- ============================================================

WITH country_production AS (
    SELECT
        c.Country,
        SUM(fp.Value) AS total_production
    FROM fact_production AS fp
    JOIN dim_item AS i ON fp.Item_ID = i.Item_ID
    JOIN dim_element AS e ON fp.Element_ID = e.Element_ID
    JOIN dim_country AS c ON fp.Country_ID = c.Country_ID
    WHERE i.Item = 'Soya beans'
      AND e.Element = 'Production'
    GROUP BY c.Country
),
ranked AS (
    SELECT
        Country,
        total_production,
        ROW_NUMBER() OVER (ORDER BY total_production ASC) AS rn,
        COUNT(*) OVER () AS n,
        SUM(total_production) OVER () AS total_sum
    FROM country_production
),
calc AS (
    SELECT
        SUM((2 * rn - n - 1) * total_production) AS numerator,
        MAX(n) AS n,
        MAX(total_sum) AS total_sum
    FROM ranked
)
SELECT
    CAST(numerator AS FLOAT) / (n * total_sum) AS gini_coefficient
FROM calc;
