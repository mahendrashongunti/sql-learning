# SQL Learning

A personal collection of SQL and PostgreSQL study notes, cheatsheets, backend Java/Spring Boot mapping guides, and runnable practice schemas.

## Markdown Notes & Cheatsheets

| File | Description |
| :--- | :--- |
| [basic-sql-cheatsheet.md](basic-sql-cheatsheet.md) | Core SQL reference covering data retrieval (`SELECT`, `DISTINCT`, `WHERE`, `ORDER BY`, `LIMIT`, `LIKE`, `IN`, `BETWEEN`, `IS NULL`, `UNION`, `EXISTS`, `GROUP BY`, `HAVING`, `WITH`), DML (`INSERT`, `UPDATE`, `DELETE`), aggregates (`COUNT`, `MIN`, `MAX`, `AVG`, `SUM`), joins (`INNER`, `LEFT`, `RIGHT`, `FULL`, `SELF`), views, `ALTER TABLE`, and `CREATE TABLE`. |
| [advanced-sql-cheatsheet.md](advanced-sql-cheatsheet.md) | Advanced SQL reference covering `CASE`, `COALESCE`, `EXISTS`, `ANY`, scalar subqueries, `MERGE`, `INSERT INTO SELECT`, `UPSERT`, `TRUNCATE`, `ROLLUP`, `CUBE`, `PIVOT`, `CROSS JOIN`, self-joins, correlated subqueries, window functions (`ROW_NUMBER`, `RANK`, `NTILE`), simple & recursive CTEs, transactions (`BEGIN`/`COMMIT`/`ROLLBACK`, `TRY`/`CATCH`), and indexing. |
| [topics_list.md](topics_list.md) | Structured checklist of core SQL topics to master: query execution order, joins & anti-joins, subqueries/CTEs/window functions, schema design & normalization, and DDL/DML/SQL injection prevention. |
| [study_plan_10h.md](study_plan_10h.md) | Time-boxed 10-hour SQL & PostgreSQL backend developer study plan split into Basic Revision (2.5h), Intermediate Revision (4.0h), and Advanced PostgreSQL Walkthrough (3.5h). |
| [order_of_writing_exicution.md](order_of_writing_exicution.md) | Reference links on SQL query logical order of execution. |
| [maping_datatypes_postgress_java.md](maping_datatypes_postgress_java.md) | Production guide for mapping PostgreSQL types (`BIGINT`, `TEXT`, `TIMESTAMPTZ`, `NUMERIC(p, s)`) to Java/Hibernate 6+ Spring Boot types (`Long`, `String`, `Instant`, `BigDecimal`) with an entity example. |
| [timeZoneProblem_how_fix_it_java_Exp.md](timeZoneProblem_how_fix_it_java_Exp.md) | Guide on handling time zones in a logistics backend using `Instant` (UTC), `OffsetDateTime`, `ZonedDateTime`, `LocalDateTime`, and ISO-8601 payloads in Spring Boot + PostgreSQL `TIMESTAMPTZ`. |

## Practice SQL Scripts

| File | Description |
| :--- | :--- |
| [code/sql-code/create_and_seed_practice_tables.sql](code/sql-code/create_and_seed_practice_tables.sql) | Creates 9 practice tables (`departments`, `employees`, `projects`, `customers`, `orders`, `products`, `competitors_products`, `sales`, `accounts`) aligned with both cheatsheets and seeds at least 20 rows per table (22 in `employees`, 20 in each of the others). |
