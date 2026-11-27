# SQL Data Validation & Application Support Notes

A practical reference of **SQL queries** commonly used in **L1/L2 Application Support** and **Enterprise Operations** to validate data integrity before/after imports, investigate missing records, and build operational reports.

## Covered Scenarios
- Detecting duplicate records (`GROUP BY` + `HAVING COUNT(*) > 1`)
- Finding missing or incomplete required fields (`IS NULL` / empty string checks)
- Identifying orphaned records across tables (`LEFT JOIN ... WHERE right.id IS NULL`)
- Summarizing ticket/incident volumes by status and priority
- Basic email & whitespace format validation before CSV/Data Loader imports

See [`data_validation_queries.sql`](./data_validation_queries.sql) for ready-to-use examples.
