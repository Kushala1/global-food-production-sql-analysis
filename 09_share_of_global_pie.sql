-- ============================================================
-- Query 9: Share of the Global Pie
-- Each key country's % of world soybean production per year
-- Focus: Argentina, USA, Brazil, Germany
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
        fp.year,
        fp.country_id,
        SUM(fp.value) AS production
    FROM fact_production AS fp
    JOIN soya_beans AS sb ON fp.item_id = sb.item_id
    JOIN e_prod AS ep ON fp.element_id = ep.element_id
    GROUP BY fp.year, fp.country_id
),
world_total AS (
    SELECT
        year,
        SUM(production) AS world_production
    FROM by_ctry
    GROUP BY year
)
SELECT
    c.country,
    b.year,
    b.production,
    w.world_production,
    ROUND(100.0 * b.production / w.world_production, 4) AS pct_of_world
FROM by_ctry AS b
JOIN world_total AS w ON b.year = w.year
JOIN dim_country AS c ON b.country_id = c.country_id
WHERE c.country IN ('Argentina', 'United States of America', 'Brazil', 'Germany')
ORDER BY b.year DESC, pct_of_world DESC;
