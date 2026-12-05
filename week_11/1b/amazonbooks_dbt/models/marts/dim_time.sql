SELECT DISTINCT
    (EXTRACT(HOUR FROM rated_at)::INT * 100 + EXTRACT(MINUTE FROM rated_at)::INT) AS time_id,
    EXTRACT(HOUR FROM rated_at)::INT AS hour,
    EXTRACT(MINUTE FROM rated_at)::INT AS minute,
    CASE
        WHEN EXTRACT(HOUR FROM rated_at) BETWEEN 6 AND 11 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM rated_at) BETWEEN 12 AND 17 THEN 'Afternoon'
        WHEN EXTRACT(HOUR FROM rated_at) BETWEEN 18 AND 22 THEN 'Evening'
        ELSE 'Night'
    END AS part_of_day
FROM {{ ref('stg_ratings') }}