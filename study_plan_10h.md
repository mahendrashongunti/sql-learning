# 10-Hour SQL & PostgreSQL Backend Dev Study Plan

A time-boxed roadmap for backend developers covering **Basic Revision (2.5h)**, **Intermediate Revision (4.0h)**, and an **Advanced PostgreSQL Walkthrough (3.5h)**, building on [topics_list.md](topics_list.md).

## Time Allocation Overview

| Phase | Focus | Duration |
| :--- | :--- | :---: |
| **Phase 1: Basic Revision** | Execution order, `NULL`s, joins, set ops, DDL/DML & constraints | **2.5h** |
| **Phase 2: Intermediate Revision** | CTEs, window functions, normalization, B-Tree indexes, `EXPLAIN`, ACID & SQLi | **4.0h** |
| **Phase 3: Advanced Walkthrough** | PostgreSQL MVCC, vacuum, locks, advanced indexes, query tuning & backend patterns | **3.5h** |
| **Total** | | **10.0h** |

---

## Phase 1: Basic Revision (2.5 Hours)

### 1.1 Query Execution, Filtering & `NULL` Semantics (0.75h)
- [ ] **Logical order of execution:** Trace queries through `FROM` -> `WHERE` -> `GROUP BY` -> `HAVING` -> `SELECT` -> `ORDER BY` -> `LIMIT`.
- [ ] **`WHERE` vs. `HAVING`:** Filter raw rows before grouping (`WHERE`) vs. filtering aggregated groups (`HAVING`).
- [ ] **`NULL` behavior:**
  - Three-valued logic (`TRUE`, `FALSE`, `UNKNOWN`) in `WHERE` and `CHECK` constraints.
  - Why `= NULL` fails and when to use `IS NULL` / `IS NOT NULL` / `IS DISTINCT FROM`.
  - How aggregates (`COUNT(*)`, `COUNT(col)`, `SUM`, `AVG`) treat `NULL`s.
  - Handling defaults with `COALESCE()` and `NULLIF()`.

### 1.2 Joins & Set Operations (1.00h)
- [ ] **Core joins:** `INNER JOIN`, `LEFT JOIN`, `FULL OUTER JOIN`, and `SELF JOIN`.
- [ ] **Anti-joins:** Compare `LEFT JOIN ... WHERE right.id IS NULL` vs. `NOT EXISTS` (and why `NOT IN` is dangerous when `NULL`s are present).
- [ ] **Set operations:** `UNION` (deduplicates + sorts/hashes) vs. `UNION ALL` (appends directly, faster when duplicates are acceptable or impossible).

### 1.3 DDL, DML & Core Constraints (0.75h)
- [ ] **Command categories:**
  - DDL: `CREATE`, `ALTER`, `DROP`
  - DML: `SELECT`, `INSERT`, `UPDATE`, `DELETE`
  - `TRUNCATE` vs. `DELETE` (transaction logging, `RESTART IDENTITY`, `CASCADE`, table-level locks).
- [ ] **Relational constraints:** `PRIMARY KEY`, `FOREIGN KEY` (`ON DELETE CASCADE` / `RESTRICT` / `SET NULL`), `UNIQUE`, `NOT NULL`, `CHECK`.

---

## Phase 2: Intermediate Revision (4.0 Hours)

### 2.1 Subqueries, CTEs & Window Functions (1.25h)
- [ ] **Subqueries:** Scalar, row, and table subqueries; correlated vs. non-correlated subqueries.
- [ ] **CTEs (`WITH` clauses):** Structure multi-step transformations cleanly; understand PostgreSQL's `MATERIALIZED` vs. `NOT MATERIALIZED` CTE behavior.
- [ ] **Window functions:**
  - Ranking: `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()` (with `PARTITION BY` and `ORDER BY`).
  - Value/offset: `LAG()`, `LEAD()`, `FIRST_VALUE()`.
  - Practice: *"Nth highest salary"* and *"Top N items per group"*.

### 2.2 Schema Design, Normalization & PostgreSQL Types (0.75h)
- [ ] **Normalization:** Apply `1NF`, `2NF`, and `3NF` to eliminate update/insert/delete anomalies.
- [ ] **Denormalization:** Identify when read-heavy workloads justify precomputed columns, summary tables, or materialized views.
- [ ] **PostgreSQL backend types:** Choose `BIGINT`/`UUID` for IDs, `TIMESTAMPTZ` (never bare `TIMESTAMP`) for timestamps, `NUMERIC` for money, `TEXT` over `VARCHAR(n)` (with `CHECK` if length-bounded), and `JSONB` for semi-structured data.

### 2.3 B-Tree Indexes & Basic `EXPLAIN` (1.00h)
- [ ] **B-Tree mechanics:** How balanced trees speed up equality (`=`) and range (`<`, `>`, `BETWEEN`, prefix `LIKE 'abc%'`) lookups while adding overhead to `INSERT`/`UPDATE`/`DELETE`.
- [ ] **Clustered vs. non-clustered indexes:** Understand heap storage in PostgreSQL (all secondary indexes point to heap tuple `ctid`s; `CLUSTER` is a one-time reorder, unlike InnoDB's clustered PK).
- [ ] **Reading `EXPLAIN`:** Identify `Seq Scan`, `Index Scan`, `Index Only Scan`, `Nested Loop`, `Hash Join`, and `Merge Join`; compare estimated vs. actual rows.

### 2.4 Transactions, ACID & Backend Security (1.00h)
- [ ] **ACID properties:** Atomicity, Consistency, Isolation, Durability.
- [ ] **Transaction control:** `BEGIN`, `COMMIT`, `ROLLBACK`, `SAVEPOINT`.
- [ ] **Isolation levels & anomalies:** Dirty reads, non-repeatable reads, phantom reads, serialization anomalies; PostgreSQL's default `READ COMMITTED` vs. `REPEATABLE READ` (snapshot isolation) vs. `SERIALIZABLE` (SSI).
- [ ] **SQL injection prevention:** Always use parameterized queries / prepared statements (never string interpolation); understand how drivers bind parameters separately from SQL syntax.

---

## Phase 3: Advanced Walkthrough (3.5 Hours)

### 3.1 PostgreSQL Internals: MVCC, Vacuum & Locking (1.00h)
- [ ] **MVCC (Multi-Version Concurrency Control):** How `xmin`/`xmax` tuple headers allow readers not to block writers and writers not to block readers.
- [ ] **Dead tuples & Vacuuming:** Why `UPDATE`/`DELETE` leave dead tuples, how table/index bloat happens, and the role of `VACUUM`, `AUTOVACUUM`, and `VACUUM FULL`.
- [ ] **Locks & Deadlocks:** Row-level locks vs. table-level locks (`ACCESS SHARE`, `ACCESS EXCLUSIVE` during DDL), lock queues (why a slow query + `ALTER TABLE` can stall an app), and deadlock prevention via consistent lock ordering.

### 3.2 Advanced Indexing & Query Plan Tuning (1.25h)
- [ ] **Composite indexes:** Leftmost prefix rule; equality columns before range columns.
- [ ] **Specialized PostgreSQL indexes:**
  - **Partial indexes:** `CREATE INDEX ... WHERE deleted_at IS NULL`
  - **Covering indexes:** `INCLUDE (col)` to enable `Index Only Scan`
  - **Expression indexes:** `CREATE INDEX ... ON users (LOWER(email))`
  - **`GIN` indexes:** Indexing `JSONB`, arrays, and full-text search (`tsvector`).
- [ ] **Deep plan analysis:** Run `EXPLAIN (ANALYZE, BUFFERS)` to inspect shared buffer hits/reads, `Sort Method: external merge` (spilling to disk), and `Bitmap Heap Scan` (lossy vs. exact blocks).

### 3.3 Production Backend Patterns (1.25h)
- [ ] **Pagination at scale:** Keyset (cursor) pagination (`WHERE (created_at, id) < ($1, $2)`) vs. `OFFSET` degradation on deep pages.
- [ ] **N+1 query elimination:** Batching with `WHERE id = ANY($1)` or `JOIN`s instead of per-row queries in application loops.
- [ ] **Idempotent writes (`UPSERT`):** `INSERT ... ON CONFLICT (key) DO UPDATE SET ...` and `DO NOTHING`.
- [ ] **Job queues in PostgreSQL:** `SELECT ... FOR UPDATE SKIP LOCKED` for safe concurrent worker claiming.
- [ ] **Connection management:** Why PostgreSQL processes per connection are expensive; transaction-mode connection pooling with **PgBouncer** (and prepared statement considerations).
