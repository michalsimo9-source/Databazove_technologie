CREATE SCHEMA IF NOT EXISTS bronze;

DROP TABLE IF EXISTS bronze.categories;
CREATE TABLE bronze.categories (
    categoryid TEXT,
    categoryname TEXT,
    description TEXT
);

DROP TABLE IF EXISTS bronze.customers;
CREATE TABLE bronze.customers (
    customerid TEXT,
    customername TEXT,
    contactname TEXT,
    address TEXT,
    city TEXT,
    postalcode TEXT,
    country TEXT
);

DROP TABLE IF EXISTS bronze.employees;
CREATE TABLE bronze.employees (
    employeeid TEXT,
    lastname TEXT,
    firstname TEXT,
    birthdate TEXT,
    photo TEXT,
    notes TEXT
);

DROP TABLE IF EXISTS bronze.shippers;
CREATE TABLE bronze.shippers (
    shipperid TEXT,
    shippername TEXT,
    phone TEXT
);

DROP TABLE IF EXISTS bronze.suppliers;
CREATE TABLE bronze.suppliers (
    supplierid TEXT,
    suppliername TEXT,
    contactname TEXT,
    address TEXT,
    city TEXT,
    postalcode TEXT,
    country TEXT,
    phone TEXT
);

DROP TABLE IF EXISTS bronze.products;
CREATE TABLE bronze.products (
    productid TEXT,
    productname TEXT,
    supplierid TEXT,
    categoryid TEXT,
    unit TEXT,
    price TEXT
);

DROP TABLE IF EXISTS bronze.orders;
CREATE TABLE bronze.orders (
    orderid TEXT,
    customerid TEXT,
    employeeid TEXT,
    orderdate TEXT,
    shipperid TEXT
);

DROP TABLE IF EXISTS bronze.orderdetails;
CREATE TABLE bronze.orderdetails (
    orderdetailid TEXT,
    orderid TEXT,
    productid TEXT,
    quantity TEXT
);

\COPY bronze.categories FROM 'data/categories.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.customers FROM 'data/customers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.employees FROM 'data/employees.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.orderdetails FROM 'data/orderdetails.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.orders FROM 'data/orders.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.products FROM 'data/products.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.shippers FROM 'data/shippers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.suppliers FROM 'data/suppliers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');