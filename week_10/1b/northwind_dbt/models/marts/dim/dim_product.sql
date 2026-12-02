SELECT
    product_id AS id,
    product_name,
    product_unit,
    category_id AS sdim_category_id,
    supplier_id AS sdim_supplier_id
FROM {{ ref('stg_products') }}