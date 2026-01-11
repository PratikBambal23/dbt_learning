{# {%- set names = ["Pratik", "Bambal", "John", "Doe"] -%}

{% for name in names %}
Hello, {{name}}!
{% endfor %}
 #}


{%- set names = ["Pratik", "Bambal", "John", "Doe"] -%}

{% for name in names %}
{% if name != "Pratik" %}
Hello, {{name}}!
{% else %}
Welcome back, {{name}}!
{% endif %}
{% endfor %}