SELECT
    u.user_id,
    u.first_name,
    u.last_name,
    u.age,
    CASE
        WHEN u.age < 25 THEN '18-24'
        WHEN u.age BETWEEN 25 AND 34 THEN '25-34'
        WHEN u.age BETWEEN 35 AND 44 THEN '35-44'
        WHEN u.age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
    END AS age_group,
    u.gender,
    o.occupation_name AS occupation,
    e.education_level
FROM {{ ref('stg_users') }} u
LEFT JOIN {{ ref('stg_occupations') }} o ON o.occupation_id = u.occupation_id
LEFT JOIN {{ ref('stg_education_levels') }} e ON e.education_id = u.education_id