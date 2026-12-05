SELECT DISTINCT ON (TRIM(isbn))
    TRIM(isbn) AS isbn,
    TRIM(title) AS title,
    COALESCE(NULLIF(TRIM(author), ''), 'Unknown') AS author,
    NULLIF(TRIM(year), '')::INT AS release_year,
    COALESCE(NULLIF(TRIM(publisher), ''), 'Unknown') AS publisher
FROM {{ source('bronze', 'books') }}
ORDER BY TRIM(isbn)