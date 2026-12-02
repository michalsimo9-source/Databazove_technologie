SELECT
    TRIM(productid)::INT AS product_id,
    TRIM(productname) AS product_name,
    TRIM(supplierid)::INT AS supplier_id,
    TRIM(categoryid)::INT AS category_id,
    TRIM(unit) AS product_unit,
    NULLIF(TRIM(price), '')::DECIMAL(10, 2) AS price
FROM {{ source('bronze', 'products') }}