# SQL Basics Cheat Sheet (DataCamp)

SQL stands for "structured query language". It is a language used to query, analyze, and manipulate data from databases.

## Table of Contents

1. [The Different Dialects of SQL](#1-the-different-dialects-of-sql)
2. [Sample Data](#2-sample-data)
3. [Querying Tables](#3-querying-tables)
4. [Filtering Data](#4-filtering-data)
5. [Aggregating Data](#5-aggregating-data)
6. [Order of SQL Clauses](#6-order-of-sql-clauses)

---

## 1. The Different Dialects of SQL

Although SQL languages share a basic structure, specific commands and styles can differ slightly. Popular dialects include MySQL, SQLite, SQL Server, Oracle SQL, and PostgreSQL (closest to standard SQL syntax). Analytics engines such as DuckDB, BigQuery, Snowflake, and Databricks SQL use the same core syntax.

---

## 2. Sample Data

Throughout this cheat sheet, examples use the `airbnb_listings` table:

| id | city | country | number_of_rooms | year_listed |
| :---: | :--- | :--- | :---: | :---: |
| 1 | Paris | France | 5 | 2018 |
| 2 | Tokyo | Japan | 2 | 2017 |
| 3 | New York | USA | 2 | 2022 |

---

## 3. Querying Tables

### **SELECT ***: Get all columns from a table.

```sql
SELECT *
FROM airbnb_listings;
```

### **SELECT column**: Return one or more specific columns.

```sql
SELECT city
FROM airbnb_listings;

SELECT city, year_listed
FROM airbnb_listings;
```

### **ORDER BY**: Sort results in ascending or descending order.

```sql
-- Ascending order
SELECT id, city
FROM airbnb_listings
ORDER BY number_of_rooms ASC;

-- Descending order
SELECT id, city
FROM airbnb_listings
ORDER BY number_of_rooms DESC;

-- Multiple columns
SELECT id, city
FROM airbnb_listings
ORDER BY country ASC, number_of_rooms DESC;
```

### **LIMIT & OFFSET**: Restrict or paginate rows returned.

```sql
-- Get the first 5 rows
SELECT *
FROM airbnb_listings
LIMIT 5;

-- Skip the first 5 rows, then get the next 10 rows
SELECT *
FROM airbnb_listings
LIMIT 10 OFFSET 5;
```

### **DISTINCT**: Get a unique list of values.

```sql
SELECT DISTINCT city
FROM airbnb_listings;
```

### **AS**: Rename a column using an alias.

```sql
SELECT city AS location
FROM airbnb_listings;
```

### **CASE**: Label rows conditionally.

```sql
SELECT city,
       CASE
           WHEN number_of_rooms >= 3 THEN 'Large'
           ELSE 'Small'
       END AS size
FROM airbnb_listings;
```

### **Comments**: Add single-line or multi-line comments.

```sql
-- A single-line comment
/* A comment that spans
   several lines */
SELECT *
FROM airbnb_listings;
```

---

## 4. Filtering Data

### Filtering on Numeric Columns

```sql
-- Greater than or equal to 3
SELECT * FROM airbnb_listings WHERE number_of_rooms >= 3;

-- Greater than 3
SELECT * FROM airbnb_listings WHERE number_of_rooms > 3;

-- Equal to 3
SELECT * FROM airbnb_listings WHERE number_of_rooms = 3;

-- Less than or equal to 3
SELECT * FROM airbnb_listings WHERE number_of_rooms <= 3;

-- Less than 3
SELECT * FROM airbnb_listings WHERE number_of_rooms < 3;

-- Between 3 and 6 (inclusive)
SELECT * FROM airbnb_listings WHERE number_of_rooms BETWEEN 3 AND 6;
```

### Filtering on Text Columns

```sql
-- Exact match
SELECT * FROM airbnb_listings WHERE city = 'Paris';

-- Match any value in a list
SELECT * FROM airbnb_listings WHERE country IN ('USA', 'France');

-- Pattern matching with % (zero or more characters)
SELECT * FROM airbnb_listings WHERE city LIKE 'j%' AND city NOT LIKE '%t';

-- Pattern matching with _ (single character)
SELECT * FROM airbnb_listings WHERE city LIKE 'P_ris';
```

### Filtering on Multiple Columns

```sql
-- Both conditions must hold (AND)
SELECT *
FROM airbnb_listings
WHERE city = 'Paris' AND number_of_rooms > 3;

-- Either condition can hold (OR)
SELECT *
FROM airbnb_listings
WHERE city = 'Paris' OR year_listed > 2012;
```

### Filtering on Missing Data

```sql
-- Rows where number_of_rooms is missing
SELECT * FROM airbnb_listings WHERE number_of_rooms IS NULL;

-- Rows where number_of_rooms is not missing
SELECT * FROM airbnb_listings WHERE number_of_rooms IS NOT NULL;
```

---

## 5. Aggregating Data

### Simple Aggregations

```sql
-- Total number of rooms across all listings
SELECT SUM(number_of_rooms) FROM airbnb_listings;

-- Average number of rooms per listing (rounded to 1 decimal)
SELECT ROUND(AVG(number_of_rooms), 1) FROM airbnb_listings;

-- Highest and lowest number of rooms
SELECT MAX(number_of_rooms) FROM airbnb_listings;
SELECT MIN(number_of_rooms) FROM airbnb_listings;

-- Count all rows
SELECT COUNT(*) FROM airbnb_listings;

-- Count non-missing values
SELECT COUNT(number_of_rooms) FROM airbnb_listings;

-- Count unique cities
SELECT COUNT(DISTINCT city) FROM airbnb_listings;
```

### Grouping, Filtering, and Sorting

```sql
-- Total rooms per country
SELECT country, SUM(number_of_rooms)
FROM airbnb_listings
GROUP BY country;

-- Average rooms per country, sorted ascending
SELECT country, ROUND(AVG(number_of_rooms), 1) AS avg_rooms
FROM airbnb_listings
GROUP BY country
ORDER BY avg_rooms ASC;

-- Maximum and minimum rooms per country
SELECT country, MAX(number_of_rooms) FROM airbnb_listings GROUP BY country;
SELECT country, MIN(number_of_rooms) FROM airbnb_listings GROUP BY country;

-- Filter before grouping (WHERE)
SELECT country, ROUND(AVG(number_of_rooms), 1)
FROM airbnb_listings
WHERE country IN ('USA', 'Japan')
GROUP BY country;

-- Count listings per country
SELECT country, COUNT(id) AS number_of_listings
FROM airbnb_listings
GROUP BY country;

-- Filter groups after grouping (HAVING)
SELECT year_listed
FROM airbnb_listings
GROUP BY year_listed
HAVING COUNT(id) > 100;
```

---

## 6. Order of SQL Clauses

Clauses always appear in this order (`WHERE` filters rows before grouping; `HAVING` filters groups after):

```sql
SELECT columns
FROM table
WHERE row_condition
GROUP BY columns
HAVING group_condition
ORDER BY columns
LIMIT n;
```
