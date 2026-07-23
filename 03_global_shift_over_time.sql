-- ============================================================
-- Query 3: How Has Global Production Shifted Through Time?
-- Total global soybean yield per year
-- ============================================================

SELECT
    ROUND(SUM(fp.Value), 2) AS Tot_Global_PR,
    fp.Year AS year
FROM fact_production AS fp
JOIN dim_item AS i ON i.Item_ID = fp.Item_ID
JOIN dim_element AS e ON e.Element_ID = fp.Element_ID
WHERE i.Item = 'Soya beans'
  AND e.Element = 'Yield'
GROUP BY year;
