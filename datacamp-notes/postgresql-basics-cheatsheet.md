# PostgreSQL Basics Cheat Sheet (DataCamp)

PostgreSQL is an open-source relational database management system (RDBMS) known for its extensibility, standards compliance, and strong data analysis capabilities.

## Table of Contents

1. [Sample Data](#1-sample-data)
2. [Querying Tables](#2-querying-tables)
3. [Filtering Data](#3-filtering-data)
4. [Aggregating Data](#4-aggregating-data)
5. [PostgreSQL-Specific Syntax](#5-postgresql-specific-syntax)

---

## 1. Sample Data

Examples use the `cars` table containing the world's fastest production cars by 0 to 60 mph acceleration time:

| make | model | year | propulsion_type | time_to_60_mph_s | limited_production_count |
| :--- | :--- | :---: | :--- | :---: | :---: |
| Lamborghini | Huracán Performante | 2018 | ICE | 2.2 | NULL |
| Ferrari | SF90 Stradale | 2021 | Hybrid | 2.0 | NULL |
| Tesla | Model S Plaid | 2021 | Electric | 1.98 | NULL |
| Porsche | 918 Spyder | 2015 | Hybrid | 2.1 | 918 |
| Rimac | Nevera | 2021 | Electric | 1.74 | 150 |
| Porsche | 911 Turbo S (992) | 2020 | ICE | 2.1 | NULL |

---

## 2. Querying Tables

```sql
-- Get all columns
SELECT * FROM cars;

-- Get specific columns
SELECT model FROM cars;
SELECT make, model FROM cars;

-- Override column names with aliases
SELECT make, model, propulsion_type AS engine_type
FROM cars;

-- Sort ascending or descending
SELECT make, model, time_to_60_mph_s
FROM cars
ORDER BY time_to_60_mph_s;

SELECT make, model, year
FROM cars
ORDER BY year DESC;

-- Limit rows returned
SELECT * FROM cars LIMIT 2;

-- Get unique values
SELECT DISTINCT propulsion_type FROM cars;
```

---

## 3. Filtering Data

### Numeric Columns

```sql
SELECT make, model, time_to_60_mph_s FROM cars WHERE time_to_60_mph_s > 2.1;
SELECT make, model, time_to_60_mph_s FROM cars WHERE time_to_60_mph_s >= 2.1;
SELECT make, model, time_to_60_mph_s FROM cars WHERE time_to_60_mph_s < 2.1;
SELECT make, model, time_to_60_mph_s FROM cars WHERE time_to_60_mph_s <= 2.1;
SELECT make, model, time_to_60_mph_s FROM cars WHERE time_to_60_mph_s = 2.1;
SELECT make, model, time_to_60_mph_s FROM cars WHERE time_to_60_mph_s <> 2.1;
SELECT make, model, time_to_60_mph_s FROM cars WHERE time_to_60_mph_s BETWEEN 1.9 AND 2.1;
```

### Text Columns

```sql
-- Exact match
SELECT make, model, propulsion_type FROM cars WHERE propulsion_type = 'Hybrid';

-- List match
SELECT make, model, propulsion_type FROM cars WHERE propulsion_type IN ('Electric', 'Hybrid');

-- Case-sensitive pattern match (LIKE)
SELECT make, model, propulsion_type FROM cars WHERE propulsion_type LIKE '%ic%';

-- Case-insensitive pattern match (ILIKE - PostgreSQL)
SELECT make, model, propulsion_type FROM cars WHERE propulsion_type ILIKE '%ic%';
```

### Multiple Columns & Missing Data

```sql
-- AND / OR
SELECT make, model, propulsion_type, year
FROM cars
WHERE propulsion_type = 'Hybrid' AND year < 2020;

SELECT make, model, propulsion_type, year
FROM cars
WHERE propulsion_type = 'Hybrid' OR year < 2020;

-- NULL checks
SELECT make, model, limited_production_count
FROM cars
WHERE limited_production_count IS NULL;

SELECT make, model, limited_production_count
FROM cars
WHERE limited_production_count IS NOT NULL;
```

---

## 4. Aggregating Data

### Simple Aggregations

```sql
SELECT COUNT(*) FROM cars;
SELECT SUM(limited_production_count) FROM cars;
SELECT AVG(time_to_60_mph_s) FROM cars;
SELECT MIN(time_to_60_mph_s) FROM cars;
SELECT MAX(time_to_60_mph_s) FROM cars;
```

### Grouping, Filtering, and Sorting

```sql
-- Group by propulsion_type
SELECT propulsion_type, COUNT(*)
FROM cars
GROUP BY propulsion_type;

-- Group and sort by summary
SELECT propulsion_type, AVG(time_to_60_mph_s) AS mean_time_to_60_mph_s
FROM cars
GROUP BY propulsion_type
ORDER BY mean_time_to_60_mph_s;

-- Filter groups with HAVING
SELECT propulsion_type, AVG(time_to_60_mph_s) AS mean_time_to_60_mph_s
FROM cars
GROUP BY propulsion_type
HAVING AVG(time_to_60_mph_s) > 2;

-- Filter rows before grouping (WHERE) and groups after (HAVING)
SELECT propulsion_type, AVG(time_to_60_mph_s) AS mean_time_to_60_mph_s
FROM cars
WHERE limited_production_count IS NOT NULL
GROUP BY propulsion_type
HAVING AVG(time_to_60_mph_s) > 2;
```

---

## 5. PostgreSQL-Specific Syntax

```sql
-- Limit with offset
SELECT * FROM cars LIMIT 2 OFFSET 3;

-- Text concatenation with ||
SELECT make || ' ' || model AS make_and_model FROM cars;

-- Current date and time functions
SELECT NOW(), CURRENT_DATE, CURRENT_TIME;

-- List available tables from pg_catalog
SELECT * FROM pg_catalog.pg_tables;
```
