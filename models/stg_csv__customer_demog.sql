SELECT DISTINCT
"Customer ID" as customer_id,
"Age" as age,
"Gender" as gender,
"Location" as customer_location, 
"Subscription Status" as subscription_status,
"Preferred Payment Method" as pref_payment,
CURRENT_DATE as update_date
FROM
{{ref('csv__purchases')}}