CREATE SCHEMA IF NOT EXISTS bronze;

DROP TABLE IF EXISTS bronze.age_group;
CREATE TABLE bronze.age_group (
    id TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'age_group.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

DROP TABLE IF EXISTS bronze.genres_movies;
CREATE TABLE bronze.genres_movies (
    id TEXT,
    movie_id TEXT,
    genre_id TEXT,
    _source_file TEXT DEFAULT 'genres_movies.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

DROP TABLE IF EXISTS bronze.genres;
CREATE TABLE bronze.genres (
    id TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'genres.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

DROP TABLE IF EXISTS bronze.movies;
CREATE TABLE bronze.movies (
    id TEXT,
    title TEXT,
    release_year TEXT,
    _source_file TEXT DEFAULT 'movies.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

DROP TABLE IF EXISTS bronze.occupations;
CREATE TABLE bronze.occupations (
    id TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'occupations.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

DROP TABLE IF EXISTS bronze.ratings;
CREATE TABLE bronze.ratings (
    id TEXT,
    user_id TEXT,
    movie_id TEXT,
    rating TEXT,
    rated_at TEXT,
    _source_file TEXT DEFAULT 'ratings.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

DROP TABLE IF EXISTS bronze.users;
CREATE TABLE bronze.users (
    id TEXT,
    age TEXT,
    gender TEXT,
    occupation_id TEXT,
    zip_code TEXT,
    _source_file TEXT DEFAULT 'users.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

\COPY bronze.age_group (id, name) FROM '' WITH (FORMAT CSV, HEADER TRUE, ENCODING 'UTF8');
\COPY bronze.genres_movies (id, movie_id, genre_id) FROM '"C:\Users\Administrator\Documents\GitHub\Databazove_technologie\week_9\Data\Movielens\genres_movies.csv"' WITH (FORMAT CSV, HEADER TRUE, ENCODING 'UTF8');
\COPY bronze.genres (id, name) FROM '"C:\Users\Administrator\Documents\GitHub\Databazove_technologie\week_9\Data\Movielens\genres.csv"' WITH (FORMAT CSV, HEADER TRUE, ENCODING 'UTF8');
\COPY bronze.movies (id, title, release_year) FROM '"C:\Users\Administrator\Documents\GitHub\Databazove_technologie\week_9\Data\Movielens\movies.csv"' WITH (FORMAT CSV, HEADER TRUE, ENCODING 'UTF8');
\COPY bronze.occupations (id, name) FROM '"C:\Users\Administrator\Documents\GitHub\Databazove_technologie\week_9\Data\Movielens\occupations.csv"' WITH (FORMAT CSV, HEADER TRUE, ENCODING 'UTF8');
\COPY bronze.ratings (id, user_id, movie_id, rating, rated_at) FROM '"C:\Users\Administrator\Documents\GitHub\Databazove_technologie\week_9\Data\Movielens\ratings.csv"' WITH (FORMAT CSV, HEADER TRUE, ENCODING 'UTF8');
\COPY bronze.users (id, age, gender, occupation_id, zip_code) FROM '"C:\Users\Administrator\Documents\GitHub\Databazove_technologie\week_9\Data\Movielens\users.csv"' WITH (FORMAT CSV, HEADER TRUE, ENCODING 'UTF8');