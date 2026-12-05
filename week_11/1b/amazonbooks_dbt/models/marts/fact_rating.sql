SELECT
    r.rating_id,
    r.user_id,
    r.isbn,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::INT AS date_id,
    (EXTRACT(HOUR FROM r.rated_at)::INT * 100 + EXTRACT(MINUTE FROM r.rated_at)::INT) AS time_id,
    r.rating
FROM {{ ref('stg_ratings') }} r