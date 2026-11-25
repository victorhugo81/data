-- Sample data for "SQL Aggregate Functions: COUNT, SUM, AVG, MIN, MAX Explained"
-- https://victorhugosolis.com/posts/sql-aggregate-functions-guide/
-- Works in PostgreSQL, MySQL, SQL Server, and SQLite.
-- Creates its own `orders` table: load it into a separate database from shop.sql.

CREATE TABLE orders (
    id         INT PRIMARY KEY,
    customer   VARCHAR(30),
    region     VARCHAR(10),
    product    VARCHAR(20),
    quantity   INT,
    unit_price DECIMAL(8,2),
    discount   DECIMAL(4,2),
    order_date DATE
);

INSERT INTO orders VALUES
    (1,  'Maria Lopez',   'North', 'Laptop',   1, 900.00, 0.10, '2026-01-05'),
    (2,  'James Carter',  'South', 'Monitor',  2, 250.00, NULL, '2026-01-09'),
    (3,  'Maria Lopez',   'North', 'Mouse',    3,  25.00, NULL, '2026-01-15'),
    (4,  'Sofia Nguyen',  'East',  'Desk',     1, 320.00, 0.05, '2026-01-22'),
    (5,  'James Carter',  'South', 'Laptop',   1, 900.00, 0.15, '2026-02-03'),
    (6,  'Daniel Brooks', 'West',  'Keyboard', 4,  45.00, NULL, '2026-02-11'),
    (7,  'Sofia Nguyen',  'East',  'Monitor',  1, 250.00, NULL, '2026-02-18'),
    (8,  'Maria Lopez',   'North', 'Desk',     2, 320.00, 0.10, '2026-02-25'),
    (9,  'Daniel Brooks', 'West',  'Laptop',   2, 900.00, 0.05, '2026-03-04'),
    (10, 'James Carter',  'South', 'Mouse',    5,  25.00, NULL, '2026-03-12');
