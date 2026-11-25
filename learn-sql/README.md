# Learn SQL Practice Database ("shop")

A small online-store database used throughout the free **Learn SQL** course:
[victorhugosolis.com/learn-sql/](https://victorhugosolis.com/learn-sql/) (Spanish: [Aprende SQL](https://victorhugosolis.com/es/aprende-sql/)).

It's deliberately tiny, so you can check every result by hand, and it includes a few NULL values and mixed order statuses so the lessons have something realistic to work with.

## Tables

| Table | Rows | Description |
|---|---|---|
| `customers` | 8 | Customers with their email, city, state, and signup date (one missing email, one missing city) |
| `products` | 6 | Products with a category (`Electronics`, `Accessories`, `Furniture`) and price |
| `orders` | 12 | One product per order, with a quantity, date, and status (`shipped`, `pending`, `returned`, `cancelled`) |

Relationships:

- `orders.customer_id` → `customers.customer_id`
- `orders.product_id` → `products.product_id`

Revenue for an order is `orders.quantity * products.price`.

## Files

- `shop.sql` — creates the three tables and inserts all the data. Runs unchanged on **PostgreSQL, MySQL 8+, SQL Server, and SQLite**.
- `customers.csv`, `products.csv`, `orders.csv` — the same data as CSV files (empty cells are NULL)
- `shop.db` — a ready-to-use SQLite database
- [`lessons/`](./lessons) — setup scripts for the lessons that use their own sample tables instead of `shop`

## Quick start

SQLite (no server needed):

```bash
sqlite3 shop.db
```

Or build the database from scratch:

```bash
sqlite3 shop.db < shop.sql                        # SQLite
psql -d shop -f shop.sql                          # PostgreSQL
mysql shop < shop.sql                             # MySQL 8+
sqlcmd -S localhost -d shop -i shop.sql           # SQL Server
```

Create an empty database named `shop` first for PostgreSQL, MySQL, and SQL Server.

Then try a first query:

```sql
SELECT c.first_name, p.name AS product, o.quantity * p.price AS order_value
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN products p  ON p.product_id = o.product_id
WHERE o.status = 'shipped'
ORDER BY order_value DESC;
```

## Resetting the data

Some lessons create extra tables and views (`employees`, `reviews`, `refunds`, `price_history`, `orders_archive`, `customer_summary`, and others). Running `shop.sql` again drops them and restores the original data. In PostgreSQL, if you created the `monthly_sales` materialized view, drop it first:

```sql
DROP MATERIALIZED VIEW IF EXISTS monthly_sales;
```

## Lessons that use this database

**Level 1: Foundations**
- [What Is SQL? A Beginner's Guide to Databases and Queries](https://victorhugosolis.com/posts/what-is-sql-beginners-guide/)
- [SQL SELECT Basics: WHERE, ORDER BY, LIMIT, and DISTINCT](https://victorhugosolis.com/posts/sql-select-basics-where-order-by-limit/)
- [Creating Tables in SQL: Data Types and Constraints](https://victorhugosolis.com/posts/sql-create-table-data-types-constraints/)
- [SQL INSERT, UPDATE, and DELETE: How to Change Data Safely](https://victorhugosolis.com/posts/sql-insert-update-delete-guide/)
- [NULL in SQL: IS NULL, COALESCE, NULLIF, and Common Traps](https://victorhugosolis.com/posts/sql-null-values-guide/)

**Level 2: Intermediate Queries**
- [SQL Self Joins and Cross Joins Explained with Examples](https://victorhugosolis.com/posts/sql-self-join-cross-join-guide/)
- [SQL CASE Expressions: If-Then Logic in Your Queries](https://victorhugosolis.com/posts/sql-case-expressions-guide/)
- [SQL CTEs Explained: Cleaner Queries with WITH (and Recursion)](https://victorhugosolis.com/posts/sql-cte-with-clause-guide/)
- [SQL UNION, INTERSECT, and EXCEPT: Combining Query Results](https://victorhugosolis.com/posts/sql-union-intersect-except-guide/)
- [SQL Pivot: Turn Rows into Columns (and Back Again)](https://victorhugosolis.com/posts/sql-pivot-rows-to-columns-guide/)
- [SQL Window Functions Part 2: LAG, LEAD, NTILE, and More](https://victorhugosolis.com/posts/sql-window-functions-lag-lead-ntile-guide/)

**Level 3: Working with Databases**
- [SQL Transactions and ACID: COMMIT, ROLLBACK, and Locks](https://victorhugosolis.com/posts/sql-transactions-acid-guide/)
- [SQL Views: How to Create and Use Virtual Tables](https://victorhugosolis.com/posts/sql-views-guide/)
- [SQL Stored Procedures, Functions, and Triggers Explained](https://victorhugosolis.com/posts/sql-stored-procedures-functions-triggers/)

**Level 4: Practice**
- [SQL Practice Problems with Solutions: 24 Exercises by Level](https://victorhugosolis.com/posts/sql-practice-problems-with-solutions/)
- [SQL Practice Project: Analyze an Online Store's Sales Data](https://victorhugosolis.com/posts/sql-practice-project-analyze-sales-data/)

For a larger dataset with interview-style questions, see [../sql-interview-questions](../sql-interview-questions).
