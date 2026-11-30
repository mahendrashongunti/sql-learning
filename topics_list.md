# Core SQL Topics to Master

## 1. Query Execution & Filtering

- **Logical order of execution:** `FROM` -> `WHERE` -> `GROUP BY` -> `HAVING` -> `SELECT` -> `ORDER BY` -> `LIMIT`
- **Filtering:** Understand the difference between `WHERE` and `HAVING`.
- **`NULL` semantics:** Know how `NULL` values behave in comparisons and aggregations.

## 2. Joins & Set Operations

- **Join types:** Master `INNER`, `LEFT`, `FULL`, and `SELF` joins.
- **Anti-joins:** Write anti-joins using `LEFT JOIN ... WHERE right.id IS NULL` or `NOT EXISTS`.
- **Set operations:** Know the performance and duplicate-handling differences between `UNION` and `UNION ALL`.

## 3. Subqueries, CTEs & Window Functions

- **Common Table Expressions (CTEs):** Practice writing `WITH` clauses for readable, multi-step logic.
- **Window functions:** Focus on `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, `LAG()`, and `LEAD()`.
- **Common patterns:** Solve problems like finding the "Nth highest salary" or "top N items per group".

## 4. Schema Design & Normalization

- **Relational constraints:** Design tables using `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, and `CHECK` constraints.
- **Normalization:** Explain normal forms (`1NF`, `2NF`, `3NF`) to reduce data redundancy.
- **Denormalization:** Know when denormalization is used to speed up reads.

## 7. Backend Security & Command Categories

- **SQL command categories:** Differentiate between DDL (`CREATE`, `ALTER`, `DROP`), DML (`SELECT`, `INSERT`, `UPDATE`, `DELETE`), and `TRUNCATE`.
- **SQL injection prevention:** Understand how parameterized queries (prepared statements) prevent SQL injection.

Core PostgreSQL Interview Topics

1. SQL & Query Writing (Must-Know)

• Joins & Aggregations. Master INNER, LEFT, RIGHT, and FULL OUTER joins, along with GROUP BY, HAVING vs. WHERE, and aggregate functions. [1] (https://hyring.com/jobseeker-toolkit/interview-questions/technical/postgresql)
• PostgreSQL-Specific Clauses. Know how to use RETURNING (to get modified rows without a second SELECT), ON CONFLICT (for upserts), and DISTINCT ON. [1] (https://hyring.com/jobseeker-toolkit/interview-questions/technical/postgresql)
• CTEs & Window Functions. Be comfortable with Common Table Expressions (WITH) and basic window functions like ROW_NUMBER(), RANK(), and LAG()/LEAD() for pagination or ranking problems. [1] (https://coddy.tech/interview-questions/postgresql)
• NULL Handling. Understand COALESCE(), NULLIF(), and why = doesn't work with NULL (IS NULL vs. IS NOT NULL). [1] (https://www.linkedin.com/posts/satish-dhawale_30-postgresql-interview-questions-activity-7486774772740112384-8hLM), [2] (https://hyring.com/jobseeker-toolkit/interview-questions/technical/postgresql)

2. Schema Design & Data Types

• Keys & Constraints. Explain PRIMARY KEY, FOREIGN KEY (including ON DELETE CASCADE), UNIQUE, CHECK, and NOT NULL constraints.
• Normalization vs. Denormalization. Know 1NF, 2NF, and 3NF, and when to denormalize for read performance.
• Postgres Data Types. Know when to use TEXT vs. VARCHAR (in Postgres, there is no performance penalty for TEXT), UUID vs. SERIAL/IDENTITY, TIMESTAMPTZ for timezones, and JSONB for semi-structured data. [1] (https://medium.com/@muhammadshakir4152/10-postgresql-interview-questions-every-backend-developer-should-know-9c17a12544ab), [2] (https://www.hellointerview.com/learn/system-design/deep-dives/postgres), [3] (https://coddy.tech/interview-questions/postgresql), [4] (https://hyring.com/jobseeker-toolkit/interview-questions/technical/postgresql)

3. Indexing & Query Optimization

• How Indexes Work. Understand B-Tree indexes (the default) and when to reach for GIN (for JSONB or full-text search) or Hash indexes.
• Trade-offs. Explain why indexing every column hurts INSERT/UPDATE/DELETE performance and consumes disk space.
• Reading Execution Plans. Know the basics of EXPLAIN and EXPLAIN ANALYZE—specifically spotting a Seq Scan (full table scan) vs. an Index Scan. [1] (https://medium.com/engineering-playbook/15-postgresql-interview-questions-senior-backend-engineers-should-be-able-to-answer-993f1988b584), [2] (https://www.crackinterviewai.in/interview-questions/postgresql), [3] (https://dev.to/supabase/cracking-the-postgresql-interview-32nl), [4] (https://medium.com/@muhammadshakir4152/10-postgresql-interview-questions-every-backend-developer-should-know-9c17a12544ab)

4. Transactions & Internals (Great for Standing Out)

• ACID & Isolation Levels. Define Atomicity, Consistency, Isolation, and Durability. Know that PostgreSQL defaults to Read Committed, and understand dirty reads, non-repeatable reads, and phantom reads.
• MVCC (Multi-Version Concurrency Control). Understand the high-level concept: Postgres creates a new row version on UPDATE rather than overwriting in place, so readers don't block writers.
• VACUUM. Know that VACUUM cleans up the "dead tuples" left behind by UPDATE and DELETE operations under MVCC.
• Connection Pooling. Understand why opening a new database connection per API request is expensive and how poolers (like PgBouncer or framework-level pools) solve it. [1] (https://www.crackinterviewai.in/interview-questions/postgresql), [2] (https://coddy.tech/interview-questions/postgresql), [3] (https://medium.com/@muhammadshakir4152/10-postgresql-interview-questions-every-backend-developer-should-know-9c17a12544ab), [4] (https://gitgood.dev/blog/top-50-postgresql-interview-questions-2026), [5] (https://medium.com/engineering-playbook/15-postgresql-interview-questions-senior-backend-engineers-should-be-able-to-answer-993f1988b584)
