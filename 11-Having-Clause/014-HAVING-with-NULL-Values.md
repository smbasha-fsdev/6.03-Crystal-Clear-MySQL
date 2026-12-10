# HAVING with NULL Values in MySQL

## 1. Introduction

In MySQL, `NULL` represents a missing or unknown value.

When using `GROUP BY` and `HAVING`, NULL values can affect aggregate calculations and group filtering.

Important points:

- `COUNT(*)` counts all rows, including rows containing NULL values.
- `COUNT(column_name)` counts only non-NULL values.
- `SUM()` ignores NULL values.
- `AVG()` ignores NULL values.
- `MIN()` and `MAX()` ignore NULL values.
- `HAVING` can filter groups based on aggregate results involving NULL values.

We will use the existing `DEPT` table to understand these concepts.

## 2. Difference Between COUNT(*) and COUNT(column_name)

`COUNT(*)` counts every row in a group.

`COUNT(column_name)` counts only the rows where the specified column is not NULL.

### Example 1: Count All Departments and Non-NULL Manager IDs

```sql
SELECT COUNT(*) AS TOTAL_DEPARTMENTS,
       COUNT(MANAGER_ID) AS DEPARTMENTS_WITH_MANAGER
FROM DEPT;
```

**Output:**

| TOTAL_DEPARTMENTS | DEPARTMENTS_WITH_MANAGER |
|---:|---:|
| 9 | 8 |

**Explanation:**

1. `COUNT(*)` counts all nine rows in DEPT.
2. `COUNT(MANAGER_ID)` counts only non-NULL manager IDs.
3. Department 190 has a NULL value in MANAGER_ID.
4. Therefore, the second count is 8.

## 3. HAVING with COUNT(column_name)

We can use `COUNT(column_name)` in HAVING to filter groups based on the number of non-NULL values.

### Example 1: Display Department Names Having at Least One Non-NULL Manager ID

```sql
SELECT DEPT_NAME,
       COUNT(MANAGER_ID) AS MANAGER_COUNT
FROM DEPT
GROUP BY DEPT_NAME
HAVING COUNT(MANAGER_ID) >= 1;
```

**Output:**

| DEPT_NAME | MANAGER_COUNT |
|---|---:|
| Admin | 2 |
| Marketing | 1 |
| Shipping | 1 |
| IT | 1 |
| Sales | 1 |
| Executive | 1 |
| Acc | 1 |

**Explanation:**

1. `GROUP BY DEPT_NAME` creates groups based on department names.
2. `COUNT(MANAGER_ID)` counts only non-NULL manager IDs.
3. `HAVING COUNT(MANAGER_ID) >= 1` keeps groups containing at least one non-NULL manager ID.
4. Contracting is excluded because its only row has a NULL manager ID.

### Example 2: Display Department Names Having No Non-NULL Manager IDs

```sql
SELECT DEPT_NAME,
       COUNT(*) AS TOTAL_ROWS,
       COUNT(MANAGER_ID) AS MANAGER_COUNT
FROM DEPT
GROUP BY DEPT_NAME
HAVING COUNT(MANAGER_ID) = 0;
```

**Output:**

| DEPT_NAME | TOTAL_ROWS | MANAGER_COUNT |
|---|---:|---:|
| Contracting | 1 | 0 |

**Explanation:**

- `COUNT(*)` counts all rows in each group.
- `COUNT(MANAGER_ID)` ignores NULL values.
- Contracting has one row, but its MANAGER_ID is NULL.
- Therefore, its manager count is zero.

## 4. HAVING with COUNT(*) and NULL Values

Remember that `COUNT(*)` counts rows regardless of whether individual column values are NULL.

### Example 1: Display Department Names Having Exactly One Row

```sql
SELECT DEPT_NAME,
       COUNT(*) AS TOTAL_ROWS
FROM DEPT
GROUP BY DEPT_NAME
HAVING COUNT(*) = 1;
```

**Output:**

| DEPT_NAME | TOTAL_ROWS |
|---|---:|
| Marketing | 1 |
| Shipping | 1 |
| IT | 1 |
| Sales | 1 |
| Executive | 1 |
| Acc | 1 |
| Contracting | 1 |

**Explanation:**

1. Rows are grouped by DEPT_NAME.
2. COUNT(*) counts every row in each group.
3. HAVING keeps department-name groups containing exactly one row.
4. Contracting is included because COUNT(*) counts its row even though MANAGER_ID is NULL.

## 5. HAVING with SUM() and NULL Values

`SUM()` ignores NULL values when calculating the total.

If all values in a group are NULL, `SUM()` returns NULL.

### Example 1: Display Department Names Having a Manager ID Total Greater Than 600

```sql
SELECT DEPT_NAME,
       SUM(MANAGER_ID) AS TOTAL_MANAGER_ID
FROM DEPT
GROUP BY DEPT_NAME
HAVING SUM(MANAGER_ID) > 600;
```

**Output:**

| DEPT_NAME | TOTAL_MANAGER_ID |
|---|---:|
| Admin | 607 |
| Marketing | 301 |
| Shipping | 302 |
| IT | 303 |
| Sales | 304 |
| Executive | 305 |
| Acc | 306 |

**Explanation:**

1. Rows are grouped by DEPT_NAME.
2. SUM(MANAGER_ID) adds the non-NULL manager IDs.
3. For Admin, the total is 300 + 307 = 607.
4. HAVING keeps groups whose total exceeds 600.
5. Contracting is excluded because its SUM(MANAGER_ID) is NULL.

## 6. HAVING with AVG() and NULL Values

`AVG()` ignores NULL values while calculating the average.

It calculates the average using only non-NULL values.

### Example 1: Display Department Names Having an Average Manager ID Greater Than 300

```sql
SELECT DEPT_NAME,
       AVG(MANAGER_ID) AS AVERAGE_MANAGER_ID
FROM DEPT
GROUP BY DEPT_NAME
HAVING AVG(MANAGER_ID) > 300;
```

**Output:**

| DEPT_NAME | AVERAGE_MANAGER_ID |
|---|---:|
| Admin | 303.5000 |
| Marketing | 301.0000 |
| Shipping | 302.0000 |
| IT | 303.0000 |
| Sales | 304.0000 |
| Executive | 305.0000 |
| Acc | 306.0000 |

**Explanation:**

1. Rows are grouped by department name.
2. AVG(MANAGER_ID) calculates the average using non-NULL manager IDs.
3. Admin has two manager IDs: 300 and 307.
4. Its average is 303.5.
5. Contracting has no non-NULL manager ID, so its average is NULL.
6. HAVING keeps only groups whose average is greater than 300.

## 7. HAVING with MIN() and MAX() and NULL Values

`MIN()` and `MAX()` ignore NULL values.

If every value in a group is NULL, both functions return NULL.

### Example 1: Display Department Names Having a Maximum Manager ID Greater Than 303

```sql
SELECT DEPT_NAME,
       MIN(MANAGER_ID) AS MIN_MANAGER_ID,
       MAX(MANAGER_ID) AS MAX_MANAGER_ID
FROM DEPT
GROUP BY DEPT_NAME
HAVING MAX(MANAGER_ID) > 303;
```

**Output:**

| DEPT_NAME | MIN_MANAGER_ID | MAX_MANAGER_ID |
|---|---:|---:|
| Admin | 300 | 307 |
| Sales | 304 | 304 |
| Executive | 305 | 305 |
| Acc | 306 | 306 |

**Explanation:**

1. Rows are grouped by department name.
2. MIN() finds the smallest non-NULL manager ID.
3. MAX() finds the largest non-NULL manager ID.
4. HAVING keeps groups whose maximum manager ID is greater than 303.
5. Contracting is excluded because its maximum manager ID is NULL.

## 8. HAVING with IS NULL

We can use `IS NULL` in HAVING to filter groups based on whether an aggregate result is NULL.

### Example 1: Display Department Names Where SUM(MANAGER_ID) Is NULL

```sql
SELECT DEPT_NAME,
       SUM(MANAGER_ID) AS TOTAL_MANAGER_ID
FROM DEPT
GROUP BY DEPT_NAME
HAVING SUM(MANAGER_ID) IS NULL;
```

**Output:**

| DEPT_NAME | TOTAL_MANAGER_ID |
|---|---|
| Contracting | NULL |

**Explanation:**

1. Rows are grouped by department name.
2. SUM(MANAGER_ID) calculates the sum of non-NULL values.
3. Contracting has only a NULL manager ID.
4. Its SUM() result is therefore NULL.
5. `HAVING SUM(MANAGER_ID) IS NULL` selects that group.

### Example 2: Display Department Names Where COUNT(MANAGER_ID) Is Zero

```sql
SELECT DEPT_NAME,
       COUNT(MANAGER_ID) AS MANAGER_COUNT
FROM DEPT
GROUP BY DEPT_NAME
HAVING COUNT(MANAGER_ID) = 0;
```

**Output:**

| DEPT_NAME | MANAGER_COUNT |
|---|---:|
| Contracting | 0 |

**Explanation:**

COUNT(MANAGER_ID) returns zero because the group contains no non-NULL manager IDs.

## 9. HAVING with IS NOT NULL

We can use `IS NOT NULL` to select groups whose aggregate result is not NULL.

### Example 1: Display Department Names Where SUM(MANAGER_ID) Is Not NULL

```sql
SELECT DEPT_NAME,
       SUM(MANAGER_ID) AS TOTAL_MANAGER_ID
FROM DEPT
GROUP BY DEPT_NAME
HAVING SUM(MANAGER_ID) IS NOT NULL;
```

**Output:**

| DEPT_NAME | TOTAL_MANAGER_ID |
|---|---:|
| Admin | 607 |
| Marketing | 301 |
| Shipping | 302 |
| IT | 303 |
| Sales | 304 |
| Executive | 305 |
| Acc | 306 |

**Explanation:**

- SUM() returns NULL when all values in a group are NULL.
- IS NOT NULL selects groups whose SUM() result is not NULL.
- Contracting is excluded.

## 10. Difference Between WHERE IS NULL and HAVING with IS NULL

Both WHERE and HAVING can work with NULL conditions, but they are applied at different stages.

### Example 1: Using WHERE IS NULL

```sql
SELECT DEPT_NAME,
       COUNT(*) AS TOTAL_ROWS
FROM DEPT
WHERE MANAGER_ID IS NULL
GROUP BY DEPT_NAME;
```

**Output:**

| DEPT_NAME | TOTAL_ROWS |
|---|---:|
| Contracting | 1 |

**Explanation:**

1. WHERE filters individual rows before grouping.
2. Only rows having a NULL MANAGER_ID are selected.
3. The remaining rows are grouped by DEPT_NAME.
4. COUNT(*) counts the selected rows.

### Example 2: Using HAVING with COUNT()

```sql
SELECT DEPT_NAME,
       COUNT(MANAGER_ID) AS MANAGER_COUNT
FROM DEPT
GROUP BY DEPT_NAME
HAVING COUNT(MANAGER_ID) = 0;
```

**Output:**

| DEPT_NAME | MANAGER_COUNT |
|---|---:|
| Contracting | 0 |

**Explanation:**

1. All rows are grouped by DEPT_NAME.
2. COUNT(MANAGER_ID) counts non-NULL manager IDs.
3. HAVING filters groups whose non-NULL manager count is zero.

**Important Difference:**

- WHERE filters individual rows before grouping.
- HAVING filters groups after grouping.

## 11. Important Points

1. NULL represents a missing or unknown value.
2. Use `IS NULL` to check for NULL values.
3. Use `IS NOT NULL` to check for non-NULL values.
4. Do not use `= NULL` or `!= NULL` to check NULL values.
5. COUNT(*) counts all rows, including rows containing NULL values.
6. COUNT(column_name) ignores NULL values.
7. SUM() ignores NULL values.
8. AVG() ignores NULL values.
9. MIN() and MAX() ignore NULL values.
10. If all values in a group are NULL, SUM(), AVG(), MIN(), and MAX() return NULL.
11. `COUNT(column_name)` returns zero when a group contains no non-NULL values.
12. HAVING can filter groups using aggregate results and NULL conditions.
13. WHERE filters individual rows before GROUP BY, whereas HAVING filters groups after GROUP BY.

## 12. Difference Between COUNT(*) and Other Aggregate Functions

| Function | Treatment of NULL |
|---|---|
| COUNT(*) | Counts every row. |
| COUNT(column_name) | Ignores NULL values. |
| SUM(column_name) | Ignores NULL values. |
| AVG(column_name) | Ignores NULL values. |
| MIN(column_name) | Ignores NULL values. |
| MAX(column_name) | Ignores NULL values. |
