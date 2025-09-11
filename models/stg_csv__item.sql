WITH distinct_items AS (SELECT DISTINCT
item_purchased as item_name,
category as item_category,
season as item_season,
size as item_size, 
color as item_color,
CURRENT_DATE as update_date
FROM
{{ref('stg_csv__purchases_normalized')}})

SELECT
    ROW_NUMBER() OVER (ORDER BY item_name, item_category, item_season, item_size, item_color) AS item_id,
    *
FROM distinct_items