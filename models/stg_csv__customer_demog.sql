SELECT DISTINCT
customer_id,
age,
gender,
"location" as customer_location, 
subscription_status as subscription_status,
preferred_payment_method as pref_payment,
CURRENT_DATE as update_date
FROM
{{ref('stg_csv__purchases_normalized')}}