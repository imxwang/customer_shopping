SELECT 
STATE as state_id,
NAME as state_name,
POPESTIMATE2024 as population
FROM
{{ref('csv__state_population')}}