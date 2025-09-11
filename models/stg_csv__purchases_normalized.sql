SELECT
{% for col in adapter.get_columns_in_relation(ref('csv__purchases')) %}
    {{ adapter.quote(col.name) }} AS {{ adapter.quote(normalize_column_name(col.name)) }}{% if not loop.last %},{% endif %}
{% endfor %}
FROM {{ ref('csv__purchases') }}