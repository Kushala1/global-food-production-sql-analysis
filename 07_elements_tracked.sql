-- ============================================================
-- Query 7: What Do We Actually Track About This Crop?
-- Explores what FAO measures for soya beans (elements + units)
-- ============================================================

WITH my_item AS (
    SELECT item_id
    FROM dim_item AS i
    WHERE i.item = 'Soya beans'
)
SELECT DISTINCT
    e.Element,
    e.Unit
FROM fact_production AS fp
JOIN my_item ON my_item.item_id = fp.item_id
JOIN dim_element AS e ON e.element_id = fp.element_id
ORDER BY e.Element, e.Unit;
