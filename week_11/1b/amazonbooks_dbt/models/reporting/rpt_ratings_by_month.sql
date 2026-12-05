SELECT
    MAKE_DATE(d.year, d.month, 1) AS rating_month,
    COUNT(f.rating_id) AS total_ratings,
    ROUND(AVG(f.rating)::NUMERIC, 2) AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_date') }} d ON d.date_id = f.date_id
GROUP BY MAKE_DATE(d.year, d.month, 1)
ORDER BY rating_month