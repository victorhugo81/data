# Learn SQL: Lesson Sample Data

Most Learn SQL lessons use the shared [`shop.sql`](../shop.sql) database. These lessons use their own small tables instead; each script contains exactly the statements shown in the post.

| Script | Lesson | Databases |
|---|---|---|
| `aggregate-functions.sql` | [SQL Aggregate Functions](https://victorhugosolis.com/posts/sql-aggregate-functions-guide/) | PostgreSQL, MySQL, SQL Server, SQLite |
| `string-functions.sql` | [SQL String Functions](https://victorhugosolis.com/posts/sql-string-functions-guide/) | PostgreSQL, MySQL, SQLite (see the note for SQL Server) |
| `date-and-time-functions.sql` | [SQL Date Functions](https://victorhugosolis.com/posts/sql-date-and-time-functions-guide/) | PostgreSQL (small type changes for the others) |
| `cte-categories.sql` | [SQL CTEs Explained](https://victorhugosolis.com/posts/sql-cte-with-clause-guide/) | PostgreSQL, MySQL, SQL Server, SQLite |
| `self-join-employees.sql` | [SQL Self Joins and Cross Joins](https://victorhugosolis.com/posts/sql-self-join-cross-join-guide/) | PostgreSQL, MySQL, SQL Server, SQLite |
| `indexes-order-history.sql` | [SQL Indexes Explained](https://victorhugosolis.com/posts/sql-indexes-explained-guide/) | PostgreSQL (500,000 generated rows) |

**Use a separate database** for `aggregate-functions.sql`, `string-functions.sql`, and `date-and-time-functions.sql`: they create their own `orders` or `customers` table, which would clash with the `shop.sql` tables of the same name. The other scripts can be loaded next to `shop.sql`.
