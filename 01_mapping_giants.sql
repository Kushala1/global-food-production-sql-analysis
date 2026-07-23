-- ============================================================
-- Query 1: Mapping the Giants of Production
-- Top 10 countries by total soybean production (all years)
-- ============================================================

SELECT
    c.Country,
    SUM(fp.Value) AS total_production,
    e.Unit
FROM dim_country AS c
JOIN fact_production AS fp ON c.Country_ID = fp.Country_ID
JOIN dim_item AS i ON i.Item_ID = fp.Item_ID
JOIN dim_element AS e ON e.Element_ID = fp.Element_ID
WHERE i.Item = 'Soya beans'
  AND e.Element = 'Production'
GROUP BY c.Country, e.Unit
ORDER BY total_production DESC
LIMIT 10;
