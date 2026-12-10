# HAVING with COUNT() and DISTINCT in MySQL

## 1. Introduction

In MySQL, `COUNT()` is an aggregate function used to count rows or non-NULL values.

`DISTINCT` is used to eliminate duplicate values.

We can combine `COUNT()` and `DISTINCT` to count unique values within each group. We can then use `HAVING` to filter groups based on those counts.

**Examples of requirements:**

- Display departments having more than one distinct job designation.
- Display departments having at least three distinct job designations.
- Display departments having exactly one distinct job designation.
- Display departments having more than two employees.
- Display departments having more than one distinct job designation and more than three employees.

All examples use the existing `EMP` and `DEPT` practice tables. No additional tables or sample records are created.

## 2. Understanding COUNT()

The `COUNT()` function counts rows or non-NULL values.

It is commonly used in three forms:

| Syntax | Purpose |
|---|---|
| `COUNT(*)` | Counts all rows in a group. |
| `COUNT(column_name)` | Counts non-NULL values in a column. |
| `COUNT(DISTINCT column_name)` | Counts unique non-NULL values in a column. |

### Example 1: Count All Employees

```sql
SELECT COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP;
```

**Output:**

| TOTAL_EMPLOYEES |
|---:|
| 19 |

**Explanation:**

`COUNT(*)` counts all employee records, including rows containing NULL values in individual columns.

### Example 2: Count Non-NULL Job Designations

```sql
SELECT COUNT(JOB_ID) AS JOB_COUNT
FROM EMP;
```

**Output:**

| JOB_COUNT |
|---:|
| 19 |

**Explanation:**

`COUNT(JOB_ID)` counts only records where `JOB_ID` is not NULL.

In the existing EMP table, all 19 employees have a job designation.

### Example 3: Count Distinct Job Designations

```sql
SELECT COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP;
```

**Output:**

| DISTINCT_JOB_COUNT |
|---:|
| 11 |

**Explanation:**

`COUNT(DISTINCT JOB_ID)` counts each different non-NULL job designation only once.

Although there are 19 employee records, there are 11 distinct job designations.

## 3. Understanding COUNT(DISTINCT) with GROUP BY

When we combine `COUNT(DISTINCT)` with `GROUP BY`, MySQL counts unique values separately within each group.

### Example

Display the number of distinct job designations in each department.

```sql
SELECT DEPT_ID,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | DISTINCT_JOB_COUNT |
|---:|---:|
| 21 | 1 |
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 25 | 1 |
| 110 | 4 |

**Explanation:**

1. `GROUP BY DEPT_ID` creates separate department groups.
2. `COUNT(DISTINCT JOB_ID)` counts unique job designations within each department.
3. `ORDER BY DEPT_ID` sorts the result.

For example, department 22 contains six different job designations. Its two employees with the `ST_CLERK` designation are counted as one distinct job designation.

## 4. Using COUNT(DISTINCT) with HAVING

### Example 1: Display Departments Having More Than One Distinct Job Designation

```sql
SELECT DEPT_ID,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(DISTINCT JOB_ID) > 1
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | DISTINCT_JOB_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 110 | 4 |

**Explanation:**

1. Employees are grouped by department.
2. `COUNT(DISTINCT JOB_ID)` counts unique job designations in each department.
3. `HAVING COUNT(DISTINCT JOB_ID) > 1` keeps departments having more than one distinct job designation.

Departments 21 and 25 are excluded because each has only one distinct job designation.

### Example 2: Display Departments Having At Least Four Distinct Job Designations

```sql
SELECT DEPT_ID,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(DISTINCT JOB_ID) >= 4
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | DISTINCT_JOB_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 110 | 4 |

The `>=` operator includes departments having exactly four distinct job designations.

### Example 3: Display Departments Having Exactly One Distinct Job Designation

```sql
SELECT DEPT_ID,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(DISTINCT JOB_ID) = 1
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | DISTINCT_JOB_COUNT |
|---:|---:|
| 21 | 1 |
| 25 | 1 |

### Example 4: Display Departments Having Fewer Than Four Distinct Job Designations

```sql
SELECT DEPT_ID,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(DISTINCT JOB_ID) < 4
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | DISTINCT_JOB_COUNT |
|---:|---:|
| 21 | 1 |
| 24 | 3 |
| 25 | 1 |

## 5. Using COUNT(*) and COUNT(DISTINCT) Together

We can use both functions in the same query to understand the difference between total records and unique values.

### Example

Display the total number of employees and distinct job designations in each department.

```sql
SELECT DEPT_ID,
       COUNT(*) AS TOTAL_EMPLOYEES,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_EMPLOYEES | DISTINCT_JOB_COUNT |
|---:|---:|---:|
| 21 | 1 | 1 |
| 22 | 6 | 6 |
| 23 | 4 | 4 |
| 24 | 3 | 3 |
| 25 | 1 | 1 |
| 110 | 4 | 4 |

**Explanation:**

- `COUNT(*)` counts all employee records in each department.
- `COUNT(DISTINCT JOB_ID)` counts unique job designations in each department.

For department 22, there are six employees and six distinct job designations.

For department 23, there are four employees and four distinct job designations.

## 6. Using HAVING with COUNT(*) and COUNT(DISTINCT)

We can filter groups using both total employee count and distinct-value count.

### Example 1: More Than Three Employees AND More Than Three Distinct Job Designations

```sql
SELECT DEPT_ID,
       COUNT(*) AS TOTAL_EMPLOYEES,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3
AND COUNT(DISTINCT JOB_ID) > 3
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_EMPLOYEES | DISTINCT_JOB_COUNT |
|---:|---:|---:|
| 22 | 6 | 6 |
| 23 | 4 | 4 |
| 110 | 4 | 4 |

**Explanation:**

Both conditions must be true:

1. The department must have more than three employees.
2. The department must have more than three distinct job designations.

### Example 2: More Than Three Employees OR More Than Four Distinct Job Designations

```sql
SELECT DEPT_ID,
       COUNT(*) AS TOTAL_EMPLOYEES,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3
OR COUNT(DISTINCT JOB_ID) > 4
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_EMPLOYEES | DISTINCT_JOB_COUNT |
|---:|---:|---:|
| 22 | 6 | 6 |
| 23 | 4 | 4 |
| 110 | 4 | 4 |

At least one of the two conditions must be true.

### Example 3: More Than One Distinct Job Designation AND Employee Count Less Than Five

```sql
SELECT DEPT_ID,
       COUNT(*) AS TOTAL_EMPLOYEES,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(DISTINCT JOB_ID) > 1
AND COUNT(*) < 5
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_EMPLOYEES | DISTINCT_JOB_COUNT |
|---:|---:|---:|
| 23 | 4 | 4 |
| 24 | 3 | 3 |
| 110 | 4 | 4 |

## 7. Using COUNT(DISTINCT) with Multiple Grouping Columns

We can count distinct values separately for combinations of grouping columns.

### Example

Display the number of distinct job designations for each department and manager combination.

```sql
SELECT DEPT_ID,
       MANAGER_ID,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID, MANAGER_ID
ORDER BY DEPT_ID, MANAGER_ID;
```

**Explanation:**

1. `GROUP BY DEPT_ID, MANAGER_ID` creates groups based on department and manager combinations.
2. `COUNT(DISTINCT JOB_ID)` counts unique job designations in each combination.
3. Each combination is calculated independently.

### Example 2: Display Department and Manager Combinations Having More Than One Distinct Job Designation

```sql
SELECT DEPT_ID,
       MANAGER_ID,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID, MANAGER_ID
HAVING COUNT(DISTINCT JOB_ID) > 1
ORDER BY DEPT_ID, MANAGER_ID;
```

**Explanation:**

The `HAVING` condition filters the department-manager groups and returns only those containing more than one distinct job designation.

## 8. Using COUNT(DISTINCT) with WHERE and HAVING

We can use `WHERE` to filter employee records before counting distinct values and `HAVING` to filter the resulting groups.

### Example

Display departments having more than one distinct job designation among employees earning more than 20000.

```sql
SELECT DEPT_ID,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
WHERE SALARY > 20000
GROUP BY DEPT_ID
HAVING COUNT(DISTINCT JOB_ID) > 1
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | DISTINCT_JOB_COUNT |
|---:|---:|
| 22 | 5 |
| 23 | 3 |
| 24 | 2 |
| 110 | 3 |

**Explanation:**

1. `WHERE SALARY > 20000` selects employees earning more than 20000.
2. `GROUP BY DEPT_ID` groups the selected employees.
3. `COUNT(DISTINCT JOB_ID)` counts distinct job designations among those employees.
4. `HAVING COUNT(DISTINCT JOB_ID) > 1` keeps departments having more than one distinct job designation.

**Important:** The distinct count is calculated only from employees who pass the WHERE condition.

## 9. Using COUNT(DISTINCT) with EMP and DEPT

We can combine `COUNT(DISTINCT)` with a JOIN to display department names.

### Example

Display department names having more than one distinct job designation.

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(DISTINCT E.JOB_ID) AS DISTINCT_JOB_COUNT
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(DISTINCT E.JOB_ID) > 1
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | DISTINCT_JOB_COUNT |
|---:|---|---:|
| 22 | Shipping | 6 |
| 23 | IT | 4 |
| 24 | Sales | 3 |
| 110 | Acc | 4 |

**Explanation:**

1. `INNER JOIN` combines matching department and employee records.
2. `GROUP BY` creates department-wise groups.
3. `COUNT(DISTINCT E.JOB_ID)` counts distinct job designations.
4. `HAVING` filters departments having more than one distinct job designation.

## 10. Using COUNT(DISTINCT) with Multiple Columns

MySQL supports counting distinct combinations of multiple expressions.

### Syntax

```sql
COUNT(DISTINCT expression1, expression2)
```

This counts distinct combinations in which all specified expressions are non-NULL.

### Example

Display the number of distinct department and job combinations in the EMP table.

```sql
SELECT COUNT(DISTINCT DEPT_ID, JOB_ID) AS DISTINCT_COMBINATIONS
FROM EMP;
```

**Output:**

| DISTINCT_COMBINATIONS |
|---:|
| 19 |

**Explanation:**

1. MySQL considers the combination of `DEPT_ID` and `JOB_ID`.
2. Repeated combinations are counted only once.
3. The result is the number of distinct non-NULL combinations.

**Important:** MySQL's multi-expression form of `COUNT(DISTINCT ...)` ignores combinations containing NULL in any of the specified expressions. This differs from concatenating columns into one string, which can introduce ambiguity and NULL-handling differences.

### Example 2: Count Distinct Department and Job Combinations for Each Department

```sql
SELECT DEPT_ID,
       COUNT(DISTINCT DEPT_ID, JOB_ID) AS DISTINCT_COMBINATIONS
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(DISTINCT DEPT_ID, JOB_ID) > 1
ORDER BY DEPT_ID;
```

**Explanation:**

The query groups employees by department and counts the distinct department-job combinations within each group.

Because `DEPT_ID` is already fixed within each group, the count corresponds to the number of distinct non-NULL job designations in that department.

## 11. Understanding NULL Values with COUNT(DISTINCT)

`COUNT(DISTINCT column_name)` ignores NULL values.

Consider the following rules:

| Expression | NULL Handling |
|---|---|
| `COUNT(*)` | Counts rows, even when columns contain NULL. |
| `COUNT(column_name)` | Ignores NULL values in that column. |
| `COUNT(DISTINCT column_name)` | Counts unique non-NULL values. |

### Example

```sql
SELECT DEPT_ID,
       COUNT(*) AS TOTAL_EMPLOYEES,
       COUNT(JOB_ID) AS NON_NULL_JOB_COUNT,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

**Explanation:**

- `COUNT(*)` counts all employee records.
- `COUNT(JOB_ID)` counts employees whose job designation is not NULL.
- `COUNT(DISTINCT JOB_ID)` counts unique non-NULL job designations.

The existing EMP records contain non-NULL job designations, so the total row count and non-NULL job count are equal for every department.

## 12. Important Points

1. `COUNT(*)` counts all rows.
2. `COUNT(column_name)` counts non-NULL values.
3. `COUNT(DISTINCT column_name)` counts unique non-NULL values.
4. Duplicate values are counted only once by DISTINCT.
5. `COUNT(DISTINCT)` can be combined with `GROUP BY`.
6. `COUNT(DISTINCT)` can be used in the `HAVING` clause.
7. Multiple aggregate conditions can be combined using `AND` and `OR`.
8. `WHERE` filters records before distinct values are counted.
9. `HAVING` filters groups after distinct counts are calculated.
10. MySQL supports multiple expressions in `COUNT(DISTINCT ...)`.
11. In the multi-expression form, combinations containing NULL in any specified expression are ignored.
12. `COUNT()` returns zero when no values qualify for counting.

## 13. Common Mistakes

### Mistake 1: Using COUNT() Instead of COUNT(DISTINCT)

Requirement:

Display departments having more than one distinct job designation.

Incorrect:

```sql
SELECT DEPT_ID,
       COUNT(JOB_ID) AS JOB_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(JOB_ID) > 1;
```

**Reason:**

`COUNT(JOB_ID)` counts all non-NULL job values, including duplicates. It does not count only unique designations.

Correct:

```sql
SELECT DEPT_ID,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(DISTINCT JOB_ID) > 1;
```

### Mistake 2: Using DISTINCT Outside COUNT()

Incorrect:

```sql
SELECT DEPT_ID,
       DISTINCT JOB_ID
FROM EMP;
```

**Reason:**

`DISTINCT` cannot be placed in this position to produce a distinct count.

Correct:

```sql
SELECT DEPT_ID,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

### Mistake 3: Using Aggregate Functions in WHERE

Incorrect:

```sql
SELECT DEPT_ID,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
WHERE COUNT(DISTINCT JOB_ID) > 1
GROUP BY DEPT_ID;
```

Correct:

```sql
SELECT DEPT_ID,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(DISTINCT JOB_ID) > 1;
```

Aggregate conditions must be placed in `HAVING`, not directly in `WHERE`.

## 14. Practice Questions

Write MySQL queries using the existing practice tables.

1. Display the total number of employees using `COUNT(*)`.
2. Display the number of non-NULL job designations using `COUNT(JOB_ID)`.
3. Display the total number of distinct job designations in EMP.
4. Display departments having more than two distinct job designations.
5. Display departments having at least four distinct job designations.
6. Display departments having exactly one distinct job designation.
7. Display departments having fewer than four distinct job designations.
8. Display total employee count and distinct job count department-wise.
9. Display departments having more than three employees and more than three distinct job designations.
10. Display departments having more than one distinct job designation and fewer than five employees.
11. Display department and manager combinations having more than one distinct job designation.
12. Display departments having more than one distinct job designation among employees earning more than 25000.
13. Display department names having more than one distinct job designation using `EMP` and `DEPT`.
14. Count distinct department and job combinations in the EMP table.
15. Display departments having more than two distinct job designations or more than four employees.

## 15. Interview Questions and Answers

**Q1. What is COUNT()?**

`COUNT()` is an aggregate function that counts rows or non-NULL values.

**Q2. What is COUNT(*)?**

`COUNT(*)` counts all rows, including rows containing NULL values in individual columns.

**Q3. What is COUNT(column_name)?**

It counts only rows where the specified column is not NULL.

**Q4. What is COUNT(DISTINCT column_name)?**

It counts unique non-NULL values in the specified column.

**Q5. What is the difference between COUNT(*) and COUNT(DISTINCT column_name)?**

`COUNT(*)` counts all rows, whereas `COUNT(DISTINCT column_name)` counts only unique non-NULL values in the specified column.

**Q6. Can COUNT(DISTINCT) be used with GROUP BY?**

Yes. It calculates distinct counts separately for each group.

**Q7. Can COUNT(DISTINCT) be used with HAVING?**

Yes. It can be used to filter groups based on their distinct-value counts.

**Q8. Does COUNT(DISTINCT column_name) count NULL?**

No. It ignores NULL values.

**Q9. Can we use COUNT(*) and COUNT(DISTINCT) in the same query?**

Yes. They can be used together to compare total row counts and unique-value counts.

**Q10. Can we use multiple columns inside COUNT(DISTINCT) in MySQL?**

Yes. MySQL supports `COUNT(DISTINCT expression1, expression2)` to count distinct combinations of non-NULL expressions.

**Q11. What happens when COUNT(DISTINCT) has no qualifying values?**

It returns zero.

**Q12. What is the difference between DISTINCT in SELECT and COUNT(DISTINCT)?**

`SELECT DISTINCT` removes duplicate result rows, whereas `COUNT(DISTINCT column_name)` returns the number of unique non-NULL values.
