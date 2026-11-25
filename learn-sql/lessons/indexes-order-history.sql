-- Sample data for "SQL Indexes Explained: How They Work and When to Use Them"
-- https://victorhugosolis.com/posts/sql-indexes-explained-guide/
-- PostgreSQL only (uses generate_series). Creates a 500,000-row practice table next to the shop.sql tables.
-- Remove it afterwards with: DROP TABLE order_history;

DROP TABLE IF EXISTS order_history;

CREATE TABLE order_history AS
SELECT g                                    AS order_id,
       (g % 5000) + 1                       AS customer_id,
       (g % 6) + 1                          AS product_id,
       (g % 5) + 1                          AS quantity,
       DATE '2023-01-01' + (g % 1000)       AS order_date,
       CASE WHEN g % 10 = 0 THEN 'returned' ELSE 'shipped' END AS status
FROM generate_series(1, 500000) AS g;

ALTER TABLE order_history ADD PRIMARY KEY (order_id);
ANALYZE order_history;
