SELECT 
"Customer ID" as customer_id,
"Frequency of Purchases" as customer_purchase_frequency,
"Previous Purchases" + 1 as customer_purchases, -- need to include current transaction, this is a bit hacky but the dataset doesn't have a transaction date
CURRENT_DATE as update_date
FROM
{{ref('csv__purchases')}}