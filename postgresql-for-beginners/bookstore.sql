-- Sample data for "PostgreSQL for Beginners: A Step-by-Step Guide to Database Management"
-- https://victorhugosolis.com/posts/postgresql-for-beginners-step-by-step-guide-database-management/
-- PostgreSQL. Run it in an empty database, for example: createdb bookstore && psql -d bookstore -f bookstore.sql

DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS authors;

CREATE TABLE authors (
    author_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name      TEXT NOT NULL,
    country   TEXT
);

CREATE TABLE books (
    book_id        INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title          TEXT NOT NULL,
    author_id      INTEGER NOT NULL REFERENCES authors (author_id),
    price          NUMERIC(8, 2) NOT NULL CHECK (price >= 0),
    published_year SMALLINT,
    in_stock       BOOLEAN NOT NULL DEFAULT TRUE,
    added_at       TIMESTAMPTZ NOT NULL DEFAULT now()
);

INSERT INTO authors (name, country) VALUES
    ('Octavia Butler', 'United States'),
    ('Gabriel García Márquez', 'Colombia'),
    ('Chinua Achebe', 'Nigeria');

INSERT INTO books (title, author_id, price, published_year, in_stock) VALUES
    ('Kindred', 1, 14.99, 1979, TRUE),
    ('Parable of the Sower', 1, 16.50, 1993, TRUE),
    ('One Hundred Years of Solitude', 2, 18.00, 1967, TRUE),
    ('Things Fall Apart', 3, 12.95, 1958, FALSE);
