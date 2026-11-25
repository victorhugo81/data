-- Sample data for "SQL Self Joins and Cross Joins Explained with Examples"
-- https://victorhugosolis.com/posts/sql-self-join-cross-join-guide/
-- Works in PostgreSQL, MySQL, SQL Server, and SQLite. Can be loaded alongside shop.sql.

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name        VARCHAR(50) NOT NULL,
    title       VARCHAR(50) NOT NULL,
    manager_id  INT,
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id)
);

INSERT INTO employees VALUES
    (1, 'Elena Ruiz',   'Store Owner',         NULL),
    (2, 'Marcus Lee',   'Operations Manager',  1),
    (3, 'Priya Shah',   'Marketing Manager',   1),
    (4, 'Tom Baker',    'Warehouse Lead',      2),
    (5, 'Grace Kim',    'Support Agent',       2),
    (6, 'Luis Ortega',  'Content Writer',      3);
