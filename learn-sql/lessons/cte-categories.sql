-- Sample data for "SQL CTEs Explained: Cleaner Queries with WITH (and Recursion)"
-- https://victorhugosolis.com/posts/sql-cte-with-clause-guide/
-- Works in PostgreSQL, MySQL, SQL Server, and SQLite. Can be loaded alongside shop.sql.

DROP TABLE IF EXISTS categories;

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    name        VARCHAR(50) NOT NULL,
    parent_id   INT,
    FOREIGN KEY (parent_id) REFERENCES categories (category_id)
);

INSERT INTO categories VALUES
    (1, 'All Products',  NULL),
    (2, 'Electronics',   1),
    (3, 'Computers',     2),
    (4, 'Laptops',       3),
    (5, 'Monitors',      2),
    (6, 'Furniture',     1),
    (7, 'Office Chairs', 6);
