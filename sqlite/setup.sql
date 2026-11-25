-- Sample data for "What Is SQLite? A Beginner's Guide with Python Examples"
-- https://victorhugosolis.com/posts/what-is-sqlite-beginners-guide/
-- SQLite. Load it with: sqlite3 library.db < setup.sql

PRAGMA foreign_keys = ON;

CREATE TABLE authors (
    id      INTEGER PRIMARY KEY,
    name    TEXT NOT NULL,
    country TEXT
);

CREATE TABLE books (
    id        INTEGER PRIMARY KEY,
    title     TEXT NOT NULL,
    author_id INTEGER NOT NULL REFERENCES authors(id),
    year      INTEGER,
    price     REAL CHECK (price >= 0)
);

INSERT INTO authors (name, country) VALUES
    ('Isabel Allende', 'Chile'),
    ('Gabriel García Márquez', 'Colombia'),
    ('Octavia E. Butler', 'United States');

INSERT INTO books (title, author_id, year, price) VALUES
    ('The House of the Spirits', 1, 1982, 16.99),
    ('One Hundred Years of Solitude', 2, 1967, 18.50),
    ('Love in the Time of Cholera', 2, 1985, 17.25),
    ('Kindred', 3, 1979, 15.00),
    ('Parable of the Sower', 3, 1993, 14.25);
