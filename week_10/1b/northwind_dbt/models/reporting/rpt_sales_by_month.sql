SELECT
    MAKE_DATE(d.year, m.month, 1) AS sales_month,
    ROUND(SUM(f.sales_amount), 2) AS total_sales,
    SUM(f.quantity) AS total_quantity
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dim_date') }} d ON d.id = f.date_id
JOIN {{ ref('sdim_month') }} m ON m.id = d.sdim_month_id
GROUP BY MAKE_DATE(d.year, m.month, 1)
ORDER BY sales_month