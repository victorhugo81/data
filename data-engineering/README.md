# Data Engineering Examples

Small `orders.csv` files used in the data engineering posts. Each folder holds the exact file one post starts from.

| Folder | Post | What's in the file |
|---|---|---|
| [`sql-and-python/`](./sql-and-python) | [Data Engineering Tools: SQL, Python, and Essential Technologies](https://victorhugosolis.com/posts/data-engineering-tools-sql-python-essential-technologies/) | 5 clean orders, loaded into SQLite and summarized with SQL |
| [`etl-vs-elt/`](./etl-vs-elt) | [ETL vs. ELT: A Beginner's Guide](https://victorhugosolis.com/posts/etl-vs-elt-beginners-guide-data-integration-processing/) | 5 messy orders (extra spaces, a duplicate, a missing amount, an invalid date) |
| [`data-pipeline/`](./data-pipeline) | [What Is a Data Pipeline?](https://victorhugosolis.com/posts/what-is-a-data-pipeline-etl-elt-data-integration/) | The same kind of messy orders, for the full extract-clean-check-load pipeline |

The problems in the messy files are intentional: the scripts in the posts clean them.
