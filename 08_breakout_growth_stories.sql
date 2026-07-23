-- ============================================================
-- Query 8: Breakout Growth Stories — Year-on-Year Jumps
-- Countries with the biggest single-year production increases
-- since 2000, filtered to meaningful producers (prev >= 10,000)
-- ============================================================

WITH soya_beans AS (
    SELECT item_id
    FROM dim_item
    WHERE item = 'Soya beans'
),
e_prod AS (
    SELECT element_id
    FROM dim_element
    WHERE element = 'Production'
),
by_ctry AS (
    SELECT
        fp.country_id,
        fp.year,
        SUM(fp.value) AS value
    FROM fact_production AS fp
    JOIN soya_beans AS sb ON fp.item_id = sb.item_id
    JOIN e_prod AS ep ON fp.element_id = ep.element_id
    GROUP BY fp.country_id, fp.year
),
lagged AS (
    SELECT
        country_id,
        year,
        value,
        LAG(value) OVER (PARTITION BY country_id ORDER BY year) AS prev_value
    FROM by_ctry
),
yoy AS (
    SELECT
        country_id,
        year,
        value,
        prev_value,
        value - prev_value AS abs_yoy,
        CASE
            WHEN prev_value IS NULL OR prev_value = 0 THEN NULL
            ELSE (value - prev_value) * 1.0 / prev_value
        END AS pct_yoy
    FROM lagged
)
SELECT
    c.country,
    y.year,
    y.value AS production,
    y.abs_yoy,
    ROUND(100 * y.pct_yoy, 2) AS pct_yoy_percent
FROM yoy AS y
JOIN dim_country AS c ON y.country_id = c.country_id
WHERE y.pct_yoy IS NOT NULL
  AND y.year > 2000
  AND y.prev_value >= 10000
ORDER BY y.pct_yoy DESC
LIMIT 20;
