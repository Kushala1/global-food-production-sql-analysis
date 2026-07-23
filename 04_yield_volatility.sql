-- ============================================================
-- Query 4: Yield Volatility — Who Plays the Risky Game?
-- Coefficient of variation (STDDEV / AVG) per country
-- Higher value = more volatile = higher supply risk
-- ============================================================

SELECT
    c.Country,
    AVG(fp.Value) AS avg_yield,
    STDDEV(fp.Value) AS yield_stddev,
    CASE
        WHEN AVG(fp.Value) = 0 THEN NULL
        ELSE STDDEV(fp.Value) / AVG(fp.Value)
    END AS coeff_variation
FROM fact_production AS fp
JOIN dim_item AS i ON i.Item_ID = fp.Item_ID
JOIN dim_element AS e ON e.Element_ID = fp.Element_ID
JOIN dim_country AS c ON c.Country_ID = fp.Country_ID
WHERE i.Item = 'Soya beans'
  AND e.Element = 'Yield'
GROUP BY c.Country
ORDER BY coeff_variation DESC;
