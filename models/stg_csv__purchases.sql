SELECT  
ROW_NUMBER() OVER (ORDER BY CONCAT(transactions.customer_id, items.item_id, transactions.purchase_amount_usd, transactions.payment_method)) as transaction_id,
customer_id,
items.item_id,
purchase_amount_usd as transaction_amt,
payment_method as payment_method,
discount_applied as discount_used,
promo_code_used as promo_used,
shipping_type as shipping,
review_rating as customer_rating,
CURRENT_DATE as update_date
FROM
{{ref('stg_csv__purchases_normalized')}} transactions
JOIN 
{{ref('stg_csv__item')}} items
ON
transactions.item_purchased = items.item_name
AND transactions.size = items.item_size
AND transactions.color = items.item_color
AND transactions.season = items.item_season
AND transactions.category = items.item_category