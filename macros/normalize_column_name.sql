{% macro normalize_column_name(col_name) -%}
    {{ col_name
        | replace("(", "")
        | replace(")", "")
        | replace(" ", "_")
        | lower 
    }}
{%- endmacro %}