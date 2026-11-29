CREATE SCHEMA IF NOT EXISTS bronze;

DROP TABLE IF EXISTS bronze.categories;
CREATE TABLE bronze.categories (
    categoryid INT,
    categoryname VARCHAR(25),
    description VARCHAR(255),
    _source_file TEXT DEFAULT 'categories.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

DROP TABLE IF EXISTS bronze.customers;
CREATE TABLE bronze.customers (
    customerid INT,
    customername VARCHAR(50),
    contactname VARCHAR(50),
    address VARCHAR(50),
    city VARCHAR(20),
    postalcode VARCHAR(10),
    country VARCHAR(15),
    _source_file TEXT DEFAULT 'customers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

DROP TABLE IF EXISTS bronze.employees;
CREATE TABLE bronze.employees (
    employeeid INT,
    lastname VARCHAR(15),
    firstname VARCHAR(15),
    birthdate TIMESTAMP,
    photo VARCHAR(25),
    notes VARCHAR(1024),
    _source_file TEXT DEFAULT 'employees.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

DROP TABLE IF EXISTS bronze.shippers;
CREATE TABLE bronze.shippers (
    shipperid INT,
    shippername VARCHAR(25),
    phone VARCHAR(15),
    _source_file TEXT DEFAULT 'shippers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

DROP TABLE IF EXISTS bronze.suppliers;
CREATE TABLE bronze.suppliers (
    supplierid INT,
    suppliername VARCHAR(50),
    contactname VARCHAR(50),
    address VARCHAR(50),
    city VARCHAR(20),
    postalcode VARCHAR(10),
    country VARCHAR(15),
    phone VARCHAR(15),
    _source_file TEXT DEFAULT 'suppliers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

DROP TABLE IF EXISTS bronze.products;
CREATE TABLE bronze.products (
    productid INT,
    productname VARCHAR(50),
    supplierid INT,
    categoryid INT,
    unit VARCHAR(25),
    price NUMERIC(10,2),
    _source_file TEXT DEFAULT 'products.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

DROP TABLE IF EXISTS bronze.orders;
CREATE TABLE bronze.orders (
    orderid INT,
    customerid INT,
    employeeid INT,
    orderdate TIMESTAMP,
    shipperid INT,
    _source_file TEXT DEFAULT 'orders.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

DROP TABLE IF EXISTS bronze.orderdetails;
CREATE TABLE bronze.orderdetails (
    orderdetailid INT,
    orderid INT,
    productid INT,
    quantity INT,
    _source_file TEXT DEFAULT 'orderdetails.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

\COPY bronze.categories (categoryid, categoryname, description) FROM 'C:/Users/Administrator/Documents/GitHub/Databazove_technologie/week_9/Data/Northwind/categories.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.customers (customerid, customername, contactname, address, city, postalcode, country) FROM 'C:/Users/Administrator/Documents/GitHub/Databazove_technologie/week_9/Data/Northwind/customers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.employees (employeeid, lastname, firstname, birthdate, photo, notes) FROM 'C:/Users/Administrator/Documents/GitHub/Databazove_technologie/week_9/Data/Northwind/employees.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.shippers (shipperid, shippername, phone) FROM 'C:/Users/Administrator/Documents/GitHub/Databazove_technologie/week_9/Data/Northwind/shippers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.suppliers (supplierid, suppliername, contactname, address, city, postalcode, country, phone) FROM 'C:/Users/Administrator/Documents/GitHub/Databazove_technologie/week_9/Data/Northwind/suppliers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.products (productid, productname, supplierid, categoryid, unit, price) FROM 'C:/Users/Administrator/Documents/GitHub/Databazove_technologie/week_9/Data/Northwind/products.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.orders (orderid, customerid, employeeid, orderdate, shipperid) FROM 'C:/Users/Administrator/Documents/GitHub/Databazove_technologie/week_9/Data/Northwind/orders.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.orderdetails (orderdetailid, orderid, productid, quantity) FROM 'C:/Users/Administrator/Documents/GitHub/Databazove_technologie/week_9/Data/Northwind/orderdetails.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');