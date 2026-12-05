SELECT
    TRIM(userid)::INT AS user_id,
    TRIM(fname) AS first_name,
    TRIM(lname) AS last_name,
    TRIM(age)::INT AS age,
    TRIM(gender) AS gender,
    TRIM(occupationid)::INT AS occupation_id,
    TRIM(educationid)::INT AS education_id
FROM {{ source('bronze', 'users') }}