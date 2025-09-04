SELECT  
ROW_NUMBER() OVER (ORDER BY CONCAT(transactions."Customer ID", items.item_id, transactions."Purchase Amount (USD)", transactions."Payment Method")) as transaction_id,
"Customer ID" as customer_id,
items.item_id,
"Purchase Amount (USD)" as transaction_amt,
"Payment Method" as payment_method,
"Discount Applied" as discount_used,
"Promo Code Used" as promo_used,
"Shipping Type" as shipping,
"Review Rating" as customer_rating,
CURRENT_DATE as update_date
FROM
{{ref('csv__purchases')}} transactions
JOIN 
{{ref('stg_csv__item')}} items
ON
transactions."Item Purchased" = items.item_name
AND transactions.Size = items.item_size
AND transactions.Color = items.item_color
AND transactions.Season = items.item_season
AND transactions.Category = items.item_category