
{% set configs = [
    {
        "table": "AIRBNB.GOLD.OBT",
        "COLUMNS" : "gold_obt.BOOKING_ID,gold_obt.LISTING_ID,gold_obt.HOST_ID,gold_obt.TOTAL_AMOUNT, gold_obt.SERVICE_FEE, gold_obt.CLEANING_FEE, gold_obt.ACCOMMODATES, gold_obt.BEDROOMS, gold_obt.BATHROOMS, gold_obt.PRICE_PER_NIGHT, gold_obt.RESPONSE_RATE",
        "alias": "gold_obt"
    },
    {
        "table": "AIRBNB.GOLD.DIM_LISTINGS",
        "COLUMNS" : "",
        "alias": "gold_listings",
        "join_condition": "gold_obt.LISTING_ID = gold_listings.LISTING_ID"
    }  , 
    {
        "table": "AIRBNB.GOLD.DIM_HOSTS",
        "COLUMNS" : "",
        "alias": "gold_hosts",
        "join_condition": "gold_obt.HOST_ID = gold_hosts.HOST_ID"
    }
    
]%}

select 
    
   {{ configs[0]['COLUMNS'] }}
   
from
    {% for item in configs %}
    {% if loop.first%}
        {{ item['table'] }} as {{ item['alias'] }}
    {% else %}
        left join {{ item['table'] }} as {{ item['alias'] }} on {{ item['join_condition'] }}
    {% endif %}
    {% endfor%}