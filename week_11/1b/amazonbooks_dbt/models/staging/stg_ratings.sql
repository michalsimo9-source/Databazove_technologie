SELECT
    ROW_NUMBER() OVER (
        ORDER BY TRIM(datetime)::TIMESTAMP, TRIM(userid)::INT, TRIM(isbn)
    )::INT AS rating_id,
    TRIM(userid)::INT AS user_id,
    TRIM(isbn) AS isbn,
    TRIM(rating)::INT AS rating,
    TRIM(datetime)::TIMESTAMP AS rated_at
FROM {{ source('bronze', 'ratings') }}