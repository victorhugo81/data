-- Sample data for "SQL String Functions: How to Clean and Transform Text"
-- https://victorhugosolis.com/posts/sql-string-functions-guide/
-- Works in PostgreSQL, MySQL, and SQLite. In SQL Server, use NVARCHAR and N'...' strings for the accented names.
-- Creates its own `customers` table: load it into a separate database from shop.sql.

CREATE TABLE customers (
    id         INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name  VARCHAR(50),
    email      VARCHAR(100),
    phone      VARCHAR(20),
    city       VARCHAR(50),
    sku        VARCHAR(20)
);

INSERT INTO customers VALUES
    (1, '  maria ', 'LOPEZ',   'Maria.Lopez@Example.com',  '(760) 555-0142', 'el centro', 'LAP-2026-0042'),
    (2, 'James',    'carter',  'james.carter@example.com', '760.555.0199',   'Brawley',   'MON-2025-0007'),
    (3, 'Sofia',    'Nguyen',  'sofia@nguyen.dev',         '760-555-0110',   'CALEXICO ', 'KEY-2026-0310'),
    (4, 'daniel',   'Brooks',  NULL,                       '7605550123',     'Imperial',  'MOU-2024-0001'),
    (5, 'José',     'Ramírez', 'jose.ramirez@example.com', '760 555 0177',   'El Centro', 'DES-2026-0015');
