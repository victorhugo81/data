# PostgreSQL for Beginners

The `bookstore` database built step by step in [PostgreSQL for Beginners: A Step-by-Step Guide to Database Management](https://victorhugosolis.com/posts/postgresql-for-beginners-step-by-step-guide-database-management/).

## Files

- `bookstore.sql` — creates the `authors` and `books` tables (Step 4) and adds the sample rows (Step 5)

The guide teaches you to type these statements yourself. Use the script if you want to skip ahead or reset the database:

```bash
createdb bookstore
psql -d bookstore -f bookstore.sql
```
