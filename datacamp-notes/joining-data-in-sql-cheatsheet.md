# Joining Data in SQL Cheat Sheet (DataCamp)

## Table of Contents

1. [Definitions](#1-definitions)
2. [Sample Data](#2-sample-data)
3. [Join Operations](#3-join-operations)
4. [Set Theory Operators](#4-set-theory-operators)
5. [Semi & Anti Joins](#5-semi--anti-joins)

---

## 1. Definitions

- **Primary key:** A field in a table that uniquely identifies each record in the table.
- **Foreign key:** A field in a table that references the primary key of another table.
- **One-to-one relationship:** A given record in one table is uniquely related to exactly one record in the other table.
- **One-to-many relationship:** A record in one table can be related to one or more records in a second table, while a record in the second table relates to only one record in the first table.
- **Many-to-many relationship:** Records in table A can relate to many records in table B, and records in table B can relate to many records in table A.

---

## 2. Sample Data

**`artist` Table**

| artist_id | name |
| :---: | :--- |
| 1 | AC/DC |
| 2 | Aerosmith |
| 3 | Alanis Morissette |

**`album` Table**

| album_id | title | artist_id |
| :---: | :--- | :---: |
| 1 | For those who rock | 1 |
| 2 | Dream on | 2 |
| 3 | Restless and wild | 2 |
| 4 | Let there be rock | 1 |
| 5 | Rumours | 6 |

---

## 3. Join Operations

### **INNER JOIN**: Return only records where a joining field matches in both tables.

```sql
-- Using ON
SELECT *
FROM artist AS art
INNER JOIN album AS alb
ON art.artist_id = alb.artist_id;

-- Using USING (when column names match)
SELECT *
FROM artist AS art
INNER JOIN album AS alb
USING (artist_id);
```

### **SELF JOIN**: Join a table to itself to compare rows within the same table.

```sql
SELECT
    alb1.artist_id,
    alb1.title AS alb1_title,
    alb2.title AS alb2_title
FROM album AS alb1
INNER JOIN album AS alb2
ON alb1.artist_id = alb2.artist_id
WHERE alb1.album_id <> alb2.album_id;
```

### **LEFT JOIN**: Keep all records from the left table and return `NULL` for unmatched right-table columns.

```sql
SELECT *
FROM artist AS art
LEFT JOIN album AS alb
ON art.artist_id = alb.artist_id;
```

### **RIGHT JOIN**: Keep all records from the right table and return `NULL` for unmatched left-table columns.

```sql
SELECT *
FROM artist AS art
RIGHT JOIN album AS alb
ON art.artist_id = alb.artist_id;
```

### **FULL OUTER JOIN**: Combine `LEFT JOIN` and `RIGHT JOIN`, returning all records from both tables with `NULL`s where there is no match.

```sql
SELECT *
FROM artist AS art
FULL OUTER JOIN album AS alb
ON art.artist_id = alb.artist_id;
```

### **CROSS JOIN**: Return all possible combinations (Cartesian product) of two tables; requires no `ON` clause.

```sql
SELECT name, title
FROM artist
CROSS JOIN album;
```

---

## 4. Set Theory Operators

All `SELECT` statements in a set operation must have the same number of columns and compatible data types.

### **UNION**: Vertically combine results and remove duplicates.

```sql
SELECT artist_id FROM artist
UNION
SELECT artist_id FROM album;
-- Returns: 1, 2, 3, 6
```

### **UNION ALL**: Vertically combine results and keep duplicates.

```sql
SELECT artist_id FROM artist
UNION ALL
SELECT artist_id FROM album;
-- Returns: 1, 2, 3, 1, 2, 2, 1, 6
```

### **INTERSECT**: Return only identical rows present in both queries.

```sql
SELECT artist_id FROM artist
INTERSECT
SELECT artist_id FROM album;
-- Returns: 1, 2
```

### **EXCEPT**: Return rows from the first query that are not present in the second query.

```sql
SELECT artist_id FROM artist
EXCEPT
SELECT artist_id FROM album;
-- Returns: 3
```

---

## 5. Semi & Anti Joins

### **SEMI JOIN**: Filter records in the first table where a condition is met in the second table (using `WHERE ... IN`).

```sql
SELECT *
FROM album
WHERE artist_id IN (
    SELECT artist_id FROM artist
);
```

### **ANTI JOIN**: Exclude records in the first table that match values in the second table (using `WHERE ... NOT IN`).

```sql
SELECT *
FROM album
WHERE artist_id NOT IN (
    SELECT artist_id FROM artist
);
```
