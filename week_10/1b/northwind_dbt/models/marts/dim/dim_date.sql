SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT AS id,
    EXTRACT(day FROM d)::INT AS day,
    EXTRACT(isodow FROM d)::INT AS weekday,
    EXTRACT(week FROM d)::INT AS week,
    EXTRACT(year FROM d)::INT AS year,
    EXTRACT(quarter FROM d)::INT AS sdim_quarter_id,
    EXTRACT(month FROM d)::INT AS sdim_month_id
FROM GENERATE_SERIES(
    (SELECT MIN(order_date)::DATE FROM {{ ref('stg_orders') }}),
    (SELECT MAX(order_date)::DATE FROM {{ ref('stg_orders') }}),
    INTERVAL '1 day'
) AS gs(d)