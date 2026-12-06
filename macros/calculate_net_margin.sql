{% macro calculate_net_margin(net_revenue_col, total_cost_col) %}
    round({{ net_revenue_col }} - {{ total_cost_col }}, 2)
{% endmacro %}
