SELECT
    DENSE_RANK() OVER (ORDER BY country)::INT AS id,
    country AS country_name
FROM (
    SELECT DISTINCT country
    FROM {{ ref('stg_customers') }}
    WHERE country IS NOT NULL
) c