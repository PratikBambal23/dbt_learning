{% set incemental_flag = 1%}
{% set last_load_id = 3%}

{% set columns_list = ["date_sk", "sales_id", "gross_amount"] %}

SELECT 

{% for col in columns_list %}

{{col}} {% if not loop.last %},{% endif %}
{% endfor %}

FROM {{ref('bronze_sales')}}

{% if incemental_flag == 1 %}
WHERE date_sk > {{last_load_id}}
{% endif %}
