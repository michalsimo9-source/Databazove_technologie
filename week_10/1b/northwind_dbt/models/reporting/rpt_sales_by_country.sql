SELECT
    co.country_name,
    ROUND(SUM(f.sales_amount), 2) AS total_sales,
    COUNT(DISTINCT f.customer_id) AS customer_count
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dim_customers') }} cu ON cu.id = f.customer_id
JOIN {{ ref('sdim_country') }} co ON co.id = cu.sdim_country_id
GROUP BY co.country_name
ORDER BY total_sales DESC
LIMIT 10