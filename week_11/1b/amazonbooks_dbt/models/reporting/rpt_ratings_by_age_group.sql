SELECT
    u.age_group,
    COUNT(f.rating_id) AS total_ratings,
    ROUND(AVG(f.rating)::NUMERIC, 2) AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_user') }} u ON u.user_id = f.user_id
GROUP BY u.age_group
ORDER BY u.age_group