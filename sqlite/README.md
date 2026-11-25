# SQLite Beginner's Guide

The small library database from [What Is SQLite? A Beginner's Guide with Python Examples](https://victorhugosolis.com/posts/what-is-sqlite-beginners-guide/).

## Files

- `setup.sql` — creates the `authors` and `books` tables and adds the sample rows

```bash
sqlite3 library.db < setup.sql
sqlite3 library.db "SELECT title, year FROM books ORDER BY year;"
```
