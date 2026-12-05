SELECT
    b.publisher,
    COUNT(f.rating_id) AS total_ratings,
    ROUND(AVG(f.rating)::NUMERIC, 2) AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_book') }} b ON b.isbn = f.isbn
GROUP BY b.publisher
ORDER BY total_ratings DESC
LIMIT 10