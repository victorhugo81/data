-- Sample data for "SQL Date Functions: How to Work With Dates and Times"
-- https://victorhugosolis.com/posts/sql-date-and-time-functions-guide/
-- Written for PostgreSQL. In MySQL and SQL Server use DATETIME instead of TIMESTAMP; SQLite stores the dates as text.
-- Creates its own `orders` table: load it into a separate database from shop.sql.

CREATE TABLE orders (
    order_id    INT,
    customer_id INT,
    order_date  DATE,
    shipped_at  TIMESTAMP,
    total       DECIMAL(10,2)
);

INSERT INTO orders VALUES
(1, 10, '2026-01-05', '2026-01-07 10:00:00', 120.00),
(2, 11, '2026-01-20', '2026-01-23 16:30:00',  80.50),
(3, 10, '2026-02-02', '2026-02-03 09:15:00', 200.00),
(4, 12, '2026-02-28', '2026-03-02 11:00:00',  45.25),
(5, 11, '2026-03-01', '2026-03-04 14:45:00', 310.00),
(6, 10, '2026-03-15', NULL,                   99.99);
