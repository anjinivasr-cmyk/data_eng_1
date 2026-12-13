{% set configs = [
    {
        "table":"AIRBNB.gold.one_big_table",
        "columns":"gold_one_big_table.booking_id,gold_one_big_table.listing_id,gold_one_big_table.host_id,gold_one_big_table.total_amount,gold_one_big_table.accommodates,gold_one_big_table.bedrooms,gold_one_big_table.bathrooms,gold_one_big_table.price_per_night_tag,gold_one_big_table.response_rate",
        "alias":"gold_one_big_table",
    },
    {
        "table":"AIRBNB.gold.dim_listings",
        "columns":"",
        "alias":"dim_listings",
        "join_condition":"gold_one_big_table.listing_id = dim_listings.listing_id"
    },
    {
        "table":"AIRBNB.gold.dim_hosts",
        "columns":"",
        "alias":"dim_hosts",
        "join_condition":"gold_one_big_table.host_id = dim_hosts.host_id"
    }
]%}

select 
    {{ configs[0]['columns'] }}
from
{% for config in configs %}
{% if loop.first %}
{{ config['table'] }} as {{ config['alias'] }}
{% else %}
    left join {{ config['table'] }} as {{ config['alias'] }}
    on {{ config['join_condition'] }}
{% endif %}
{% endfor %}