{% macro generate_schema_name(custom_schema_name, node) -%}

    {%- set default_schema = target.schema -%}

    {# 1. If there is no custom schema config, use the target schema #}
    {%- if custom_schema_name is none -%}

        {{ default_schema }}

    {# 2. If we are in 'prod', use the custom schema (e.g., 'silver') #}
    {%- elif target.name == 'prod' -%}

        {{ custom_schema_name | trim }}

    {# 3. If we are in 'dev', keep it in the default schema but maybe add a suffix for clarity #}
    {# Example result: 'dbt_jdoe_silver' #}
    {%- else -%}

        {{ custom_schema_name | trim }}

    {%- endif -%}

{%- endmacro %}