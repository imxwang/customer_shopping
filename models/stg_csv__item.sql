WITH distinct_items AS (SELECT DISTINCT
"Item Purchased" as item_name,
"Category" as item_category,
"Season" as item_season,
"Size" as item_size, 
"Color" as item_color,
CURRENT_DATE as update_date
FROM
{{ref('csv__purchases')}})

SELECT
    ROW_NUMBER() OVER (ORDER BY item_name, item_category, item_season, item_size, item_color) AS item_id,
    *
FROM distinct_items