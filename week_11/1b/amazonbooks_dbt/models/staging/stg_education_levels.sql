SELECT
    TRIM(educationid)::INT AS education_id,
    TRIM(name) AS education_level
FROM {{ source('bronze', 'education_levels') }}