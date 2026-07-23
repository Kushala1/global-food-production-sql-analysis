-- ============================================================
-- Query 10: Smoothing the Signal — 3-Year Rolling Averages
-- Removes year-to-year noise in global soybean production trend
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
world_yearly AS (
    SELECT
        fp.year,
        SUM(fp.value) AS world_production
    FROM fact_production AS fp
    JOIN soya_beans AS sb ON fp.item_id = sb.item_id
    JOIN e_prod AS ep ON fp.element_id = ep.element_id
    GROUP BY fp.year
)
SELECT
    year,
    world_production,
    ROUND(
        AVG(world_production) OVER (
            ORDER BY year
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS rolling_avg_3yr
FROM world_yearly
ORDER BY year;
