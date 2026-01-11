WITH net_sales AS (
    SELECT
      P.product_sk,
      P.product_name,
      ROUND(SUM(S.net_amount), 2) AS total_revenue 
    FROM {{ref('bronze_product')}} P JOIN {{ref('bronze_sales')}} S ON S.product_sk = P.product_sk 
    GROUP BY P.product_sk, P.product_name),

joined_dept AS (
    SELECT 
      NS.product_name, 
      total_revenue,
      department 
    FROM net_sales NS 
    JOIN {{ref('bronze_product')}} P 
      ON NS.product_sk = P.product_sk),

ranking AS (
    SELECT 
      product_name, 
      total_revenue,
      department, 
      DENSE_RANK() OVER(PARTITION BY department ORDER BY total_revenue DESC) AS Ranking 
    FROM joined_dept)

SELECT 
  product_name, 
  total_revenue,
  department 
FROM ranking 
WHERE Ranking = 1
