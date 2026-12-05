CREATE SCHEMA IF NOT EXISTS bronze;

DROP TABLE IF EXISTS bronze.occupations;
CREATE TABLE bronze.occupations (
    occupationid TEXT,
    name TEXT
);

DROP TABLE IF EXISTS bronze.education_levels;
CREATE TABLE bronze.education_levels (
    educationid TEXT,
    name TEXT
);

DROP TABLE IF EXISTS bronze.users;
CREATE TABLE bronze.users (
    userid TEXT,
    fname TEXT,
    lname TEXT,
    age TEXT,
    gender TEXT,
    occupationid TEXT,
    educationid TEXT
);

DROP TABLE IF EXISTS bronze.books;
CREATE TABLE bronze.books (
    isbn TEXT,
    title TEXT,
    author TEXT,
    year TEXT,
    publisher TEXT
);

DROP TABLE IF EXISTS bronze.ratings;
CREATE TABLE bronze.ratings (
    isbn TEXT,
    userid TEXT,
    rating TEXT,
    datetime TEXT
);

\COPY bronze.occupations FROM 'C:\Users\Administrator\Documents\GitHub\Databazove_technologie\week_11\1b\amazonbooks_dbt\ingestion\data\occupations.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',', ENCODING 'LATIN1');
\COPY bronze.education_levels FROM 'C:\Users\Administrator\Documents\GitHub\Databazove_technologie\week_11\1b\amazonbooks_dbt\ingestion\data\education_levels.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',', ENCODING 'LATIN1');
\COPY bronze.users FROM 'C:\Users\Administrator\Documents\GitHub\Databazove_technologie\week_11\1b\amazonbooks_dbt\ingestion\data\users.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',', ENCODING 'LATIN1');
\COPY bronze.books FROM 'C:\Users\Administrator\Documents\GitHub\Databazove_technologie\week_11\1b\amazonbooks_dbt\ingestion\data\books.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',', ENCODING 'LATIN1');
\COPY bronze.ratings FROM 'C:\Users\Administrator\Documents\GitHub\Databazove_technologie\week_11\1b\amazonbooks_dbt\ingestion\data\ratings.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',', ENCODING 'LATIN1');