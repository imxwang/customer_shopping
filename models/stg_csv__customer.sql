SELECT 
customer_id,
frequency_of_purchases as customer_purchase_frequency,
previous_purchases + 1 as customer_purchases, -- need to include current transaction, this is a bit hacky but the dataset doesn't have a transaction date
CURRENT_DATE as update_date
FROM
{{ref('stg_csv__purchases_normalized')}}