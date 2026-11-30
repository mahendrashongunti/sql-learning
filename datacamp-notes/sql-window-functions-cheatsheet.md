# SQL Window Functions Cheat Sheet (DataCamp)

A window function performs a calculation across multiple rows that are related to the current row without collapsing rows into a single output row (unlike `GROUP BY`).

## Table of Contents

1. [Example Dataset](#1-example-dataset)
2. [Syntax & Window Frame](#2-syntax--window-frame)
3. [ORDER BY & PARTITION BY](#3-order-by--partition-by)
4. [Ranking Window Functions](#4-ranking-window-functions)
5. [Value Window Functions](#5-value-window-functions)
6. [Aggregate Window Functions](#6-aggregate-window-functions)
7. [LEAD & LAG](#7-lead--lag)

---

## 1. Example Dataset

- **`products`**: `product_id`, `product_name`, `model_year`, `list_price`
- **`orders`**: `order_id`, `order_date`
- **`order_items`**: `order_id`, `product_id`, `discount`

---

## 2. Syntax & Window Frame

Window functions are defined in the `SELECT` list using `OVER (...)`:

```sql
SELECT
    window_function() OVER (
        PARTITION BY partition_expression
        ORDER BY order_expression
        window_frame_extent
    ) AS window_column_alias
FROM table_name;
```

### Reusing a Window Definition (`WINDOW` clause)

```sql
SELECT
    window_function() OVER (window_name)
FROM table_name
WINDOW window_name AS (
    PARTITION BY partition_expression
    ORDER BY order_expression
    window_frame_extent
)
ORDER BY ...;
```

### Window Frame Extent

A window frame is defined by a lower bound and an upper bound relative to the current row:
- `UNBOUNDED PRECEDING`: First row of the partition.
- `n PRECEDING`: `n` rows before the current row.
- `CURRENT ROW`: The current row.
- `n FOLLOWING`: `n` rows after the current row.
- `UNBOUNDED FOLLOWING`: Last row of the partition.

---

## 3. ORDER BY & PARTITION BY

### **ORDER BY** inside `OVER()`

Determines the ordering basis for functions that depend on sequence (e.g., `ROW_NUMBER`, `RANK`, `LEAD`, `LAG`).

```sql
-- Rank products from most expensive to least expensive
SELECT
    product_name,
    list_price,
    ROW_NUMBER() OVER (ORDER BY list_price DESC) AS rank
FROM products;
```

### **PARTITION BY** inside `OVER()`

Splits rows into independent partitions (like `GROUP BY`), but keeps every individual row in the result.

```sql
-- Compare each product's price with the average price of its model_year
SELECT
    product_name,
    model_year,
    list_price,
    AVG(list_price) OVER (PARTITION BY model_year) AS avg_price
FROM products;
```

---

## 4. Ranking Window Functions

| Function | Description |
| :--- | :--- |
| `ROW_NUMBER()` | Assigns a sequential integer (`1, 2, 3...`) to each row within a partition; no duplicates. |
| `RANK()` | Assigns a rank to each row; tied values get the same rank and leave gaps (`1, 1, 3`). |
| `DENSE_RANK()` | Assigns a rank to each row; tied values get the same rank with no gaps (`1, 1, 2`). |
| `PERCENT_RANK()` | Relative rank of each row as a percentage (`(rank - 1) / (total_rows - 1)`). |
| `NTILE(n_buckets)` | Distributes rows in a partition into `n` roughly equal-sized buckets. |
| `CUME_DIST()` | Cumulative distribution: percentage of rows less than or equal to the current row. |

```sql
SELECT
    product_name,
    list_price,
    ROW_NUMBER() OVER (ORDER BY list_price) AS row_num,
    DENSE_RANK() OVER (ORDER BY list_price) AS dense_rank,
    RANK() OVER (ORDER BY list_price) AS rank,
    PERCENT_RANK() OVER (ORDER BY list_price) AS pct_rank,
    NTILE(4) OVER (ORDER BY list_price) AS ntile,
    CUME_DIST() OVER (ORDER BY list_price) AS cume_dist
FROM products;
```

---

## 5. Value Window Functions

| Function | Description |
| :--- | :--- |
| `FIRST_VALUE(expr)` | Returns the first value in an ordered set of values. |
| `LAST_VALUE(expr)` | Returns the last value in an ordered set of values. |
| `NTH_VALUE(expr, n)` | Returns the `n`th value in an ordered set of values. |

> **Note on `LAST_VALUE()`:** By default, the window frame ends at `CURRENT ROW`, so specify `ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING` to get the true last value in the partition.

```sql
SELECT
    product_name,
    list_price,
    list_price - FIRST_VALUE(list_price) OVER (
        ORDER BY list_price
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS diff_from_cheapest,
    LAST_VALUE(list_price) OVER (
        ORDER BY list_price
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) - list_price AS diff_from_priciest
FROM products;
```

---

## 6. Aggregate Window Functions

Standard aggregates (`COUNT`, `MIN`, `MAX`, `SUM`, `AVG`) can be used with `OVER (PARTITION BY ...)`:

```sql
SELECT
    order_id,
    product_id,
    discount,
    AVG(discount) OVER (PARTITION BY product_id) AS avg_discount,
    MIN(discount) OVER (PARTITION BY product_id) AS min_discount,
    MAX(discount) OVER (PARTITION BY product_id) AS max_discount
FROM order_items;
```

---

## 7. LEAD & LAG

- **`LEAD(expr [, offset [, default]]) OVER (ORDER BY ...)`**: Accesses a value from a subsequent row (`offset` defaults to `1`).
- **`LAG(expr [, offset [, default]]) OVER (ORDER BY ...)`**: Accesses a value from a preceding row (`offset` defaults to `1`).

```sql
-- Year-over-year comparison using LAG and LEAD
WITH yearly_orders AS (
    SELECT
        EXTRACT(YEAR FROM order_date) AS year,
        COUNT(order_id) AS num_orders
    FROM orders
    GROUP BY EXTRACT(YEAR FROM order_date)
)
SELECT
    year,
    num_orders,
    LAG(num_orders) OVER (ORDER BY year) AS last_year_orders,
    num_orders - LAG(num_orders) OVER (ORDER BY year) AS diff_from_last_year,
    LEAD(num_orders) OVER (ORDER BY year) AS next_year_orders,
    num_orders - LEAD(num_orders) OVER (ORDER BY year) AS diff_from_next_year
FROM yearly_orders;
```
