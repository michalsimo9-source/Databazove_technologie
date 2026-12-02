SELECT
    TO_CHAR(MAKE_INTERVAL(secs => sec), 'HH24MISS')::INT AS id,
    sec % 60 AS second,
    (sec / 60) % 60 AS minute,
    TO_CHAR(MAKE_INTERVAL(secs => sec), 'HH24:MI:SS') AS dim_timecol,
    CASE
        WHEN sec / 3600 BETWEEN 5 AND 11 THEN 2
        WHEN sec / 3600 BETWEEN 12 AND 17 THEN 3
        WHEN sec / 3600 BETWEEN 18 AND 21 THEN 4
        ELSE 1
    END AS sdim_daypart_id,
    sec / 3600 AS dim_hour_id
FROM GENERATE_SERIES(0, 86399) AS gs(sec)