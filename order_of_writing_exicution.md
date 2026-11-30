# SQL Order of Writing vs. Order of Execution

While you **write** a SQL query starting with `SELECT`, the database engine **executes** it in a different sequence known as the **logical order of execution** (starting with `FROM`).

---

## 1. Written Order vs. Logical Execution Order

| Step | Written (Syntactical) Order | Logical Execution Order | What Happens |
| :---: | :--- | :--- | :--- |
| **1** | `SELECT` | `FROM` / `JOIN` | Identifies source tables, evaluates `FROM` subqueries, and joins tables into a working dataset. |
| **2** | `FROM` | `WHERE` | Filters individual rows from the working dataset before any grouping. |
| **3** | `WHERE` | `GROUP BY` | Groups remaining rows that share common column values for aggregation. |
| **4** | `GROUP BY` | `HAVING` | Filters the aggregated groups based on group-level conditions. |
| **5** | `HAVING` | `SELECT` | Evaluates expressions, aggregate functions, calculations, and column aliases. |
| **6** | `ORDER BY` | `DISTINCT` | Removes duplicate rows from the projected result set. |
| **7** | `LIMIT` / `OFFSET` | `ORDER BY` | Sorts the result set (`ASC` or `DESC`). |
| **8** | — | `LIMIT` / `OFFSET` | Restricts the number of rows returned or skips an initial offset. |

---

## 2. Step-by-Step Walkthrough with Example

Consider this query on the practice schema ([create_and_seed_practice_tables.sql](code/sql-code/create_and_seed_practice_tables.sql)):

```sql
SELECT DISTINCT
    d.department_name,
    AVG(e.salary) AS avg_salary
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
WHERE e.hire_date >= '2020-01-01'
GROUP BY d.department_name
HAVING AVG(e.salary) > 55000
ORDER BY avg_salary DESC
LIMIT 5;
```

How the database logically processes it:
1. **`FROM` / `JOIN`**: Combines `employees` (`e`) and `departments` (`d`) where `e.department_id = d.department_id`.
2. **`WHERE`**: Discards employees hired before `2020-01-01`.
3. **`GROUP BY`**: Groups the surviving rows by `d.department_name`.
4. **`HAVING`**: Keeps only department groups whose `AVG(e.salary) > 55000`.
5. **`SELECT`**: Computes `d.department_name` and `AVG(e.salary)`, assigning the alias `avg_salary`.
6. **`DISTINCT`**: Deduplicates the result rows (if any).
7. **`ORDER BY`**: Sorts the remaining rows by `avg_salary DESC` (the alias works here because `SELECT` already ran).
8. **`LIMIT`**: Returns only the top 5 rows.

---

## 3. Why This Matters (Common Pitfalls)

- **Column Aliases in `WHERE` or `HAVING` fail:** Because `SELECT` runs *after* `WHERE`, `GROUP BY`, and `HAVING`, a column alias defined in `SELECT` (like `avg_salary`) cannot be referenced in `WHERE` or `HAVING` in standard SQL.
- **Column Aliases in `ORDER BY` work:** `ORDER BY` executes *after* `SELECT`, so aliases defined in `SELECT` are in scope and can be used for sorting.
- **`WHERE` vs. `HAVING`:** Always filter raw rows in `WHERE` before grouping whenever possible—it reduces the number of rows `GROUP BY` has to process. Use `HAVING` only for conditions on aggregated values.
- **Logical vs. Physical Execution:** The sequence above is the *logical* contract. Real-world query optimizers may reorder physical operations (e.g., using indexes or pushing filters down) as long as the final result matches the logical output.

---

## References

- [DataCamp — SQL Order of Execution](https://www.datacamp.com/tutorial/sql-order-of-execution)
- [GeeksforGeeks — Order of Execution of SQL Queries](https://www.geeksforgeeks.org/sql/order-of-execution-of-sql-queries/)
