# 08 – DISTINCT Operator in MySQL

## What Is DISTINCT?

**DISTINCT** is used in MySQL to eliminate duplicate rows from the result of a `SELECT` statement.

In simple words, when a column contains repeated values, `DISTINCT` displays each unique value only once.

It is useful when we want to identify unique values from a table without changing the original table data.

**Important:** `DISTINCT` is a `SELECT` modifier, not a relational comparison operator.

---

## 1. DISTINCT on a Single Column

We can use `DISTINCT` to retrieve unique values from one column.

### Syntax

```sql
SELECT DISTINCT column_name
FROM table_name;
```

### Example

Display all unique department IDs available in the EMP table.

```sql
SELECT DISTINCT DEPT_ID
FROM EMP;
```

### Explanation

- `SELECT` retrieves data.
- `DISTINCT` removes duplicate values from the result.
- `DEPT_ID` is the column from which we want unique values.
- `EMP` is the table name.

If multiple employees belong to the same department, that department ID appears only once in the result.

**Remember:** `DISTINCT` does not delete duplicate records from the actual table. It only removes duplicates from the query result.

---

## 2. DISTINCT on a String Column

We can also retrieve unique string values.

### Example

Display all unique job IDs from the EMP table.

```sql
SELECT DISTINCT JOB_ID
FROM EMP;
```

### Explanation

Suppose multiple employees have the same job ID.

Without `DISTINCT`, the same job ID may appear repeatedly.

With `DISTINCT`, each different job ID is displayed only once.

**Illustrative Output**

| JOB_ID |
|---|
| AD_PRES |
| AD_VP |
| IT_PROG |
| SA_REP |
| ST_CLERK |

*The actual output depends on the job IDs present in your EMP table.*

---

## 3. Difference Between SELECT and SELECT DISTINCT

### Example 1: Without DISTINCT

```sql
SELECT DEPT_ID
FROM EMP;
```

This query displays the department ID for every employee.

If several employees belong to the same department, that department ID appears multiple times.

### Example 2: With DISTINCT

```sql
SELECT DISTINCT DEPT_ID
FROM EMP;
```

This query displays each different department ID only once.

### Difference

| SELECT | SELECT DISTINCT |
|---|---|
| Displays matching rows, including duplicates. | Removes duplicate result rows. |
| Repeated values can appear multiple times. | Each unique result appears once. |
| Does not perform duplicate elimination. | Performs duplicate elimination. |

---

## 4. DISTINCT on Multiple Columns

We can apply `DISTINCT` to more than one column.

When multiple columns are specified, MySQL checks the combination of values across those columns.

A combination is displayed only once if the same combination appears in multiple rows.

### Syntax

```sql
SELECT DISTINCT column1, column2
FROM table_name;
```

### Example

Display unique combinations of department ID and job ID.

```sql
SELECT DISTINCT DEPT_ID, JOB_ID
FROM EMP;
```

### Explanation

MySQL checks both `DEPT_ID` and `JOB_ID` together.

For example, consider these sample records:

| DEPT_ID | JOB_ID |
|---:|---|
| 10 | IT_PROG |
| 10 | IT_PROG |
| 10 | SA_REP |
| 20 | IT_PROG |
| 20 | IT_PROG |

The first two rows have the same combination:

```text
10, IT_PROG
```

Therefore, only one of them is displayed.

**Output**

| DEPT_ID | JOB_ID |
|---:|---|
| 10 | IT_PROG |
| 10 | SA_REP |
| 20 | IT_PROG |

**Important:** `DISTINCT` checks the complete combination of selected columns, not each column independently.

---

## 5. DISTINCT on Three or More Columns

We can apply `DISTINCT` to three or more columns as well.

### Example

```sql
SELECT DISTINCT DEPT_ID, JOB_ID, MANAGER_ID
FROM EMP;
```

### Explanation

MySQL checks the combination of all three columns:

1. `DEPT_ID`
2. `JOB_ID`
3. `MANAGER_ID`

Only completely duplicate combinations are removed.

If two rows have the same department ID and job ID but different manager IDs, both rows are displayed.

---

## 6. DISTINCT with NULL Values

`DISTINCT` also handles NULL values.

If a column contains multiple NULL values, `SELECT DISTINCT` returns only one NULL in the result.

### Example

Consider the following sample values:

| COMMISSION_PCT |
|---:|
| 0.10 |
| 0.10 |
| NULL |
| NULL |
| 0.15 |
| 0.15 |

Execute:

```sql
SELECT DISTINCT COMMISSION_PCT
FROM EMP;
```

**Illustrative Output**

| COMMISSION_PCT |
|---:|
| 0.10 |
| NULL |
| 0.15 |

### Explanation

- Duplicate `0.10` values are reduced to one.
- Duplicate `0.15` values are reduced to one.
- Multiple NULL values are represented by one NULL row.

**Remember:** `DISTINCT` does not treat NULL as an ordinary comparable value. It returns one NULL in the distinct result when NULL is present.

---

## 7. DISTINCT with ORDER BY

We can combine `DISTINCT` with `ORDER BY` to retrieve unique values in a particular order.

### Example

Display unique department IDs in ascending order.

```sql
SELECT DISTINCT DEPT_ID
FROM EMP
ORDER BY DEPT_ID ASC;
```

### Explanation

- `DISTINCT` removes duplicate department IDs.
- `ORDER BY` sorts the resulting unique values.
- `ASC` sorts values in ascending order.

### Descending Order

```sql
SELECT DISTINCT DEPT_ID
FROM EMP
ORDER BY DEPT_ID DESC;
```

Here, unique department IDs are displayed in descending order.

**Remember:** `DISTINCT` removes duplicates, whereas `ORDER BY` sorts the result.

---

## 8. DISTINCT with WHERE Clause

We can use `WHERE` together with `DISTINCT`.

The `WHERE` clause filters rows first, and `DISTINCT` removes duplicate values from the selected result.

### Example

Display unique job IDs of employees whose department ID is 20.

```sql
SELECT DISTINCT JOB_ID
FROM EMP
WHERE DEPT_ID = 20;
```

### Explanation

1. `WHERE DEPT_ID = 20` filters employees belonging to department 20.
2. `SELECT DISTINCT JOB_ID` displays only unique job IDs among those filtered employees.

**Important:** The result contains unique job IDs only from the rows satisfying the `WHERE` condition.

---

## 9. DISTINCT with Multiple Conditions

We can combine `DISTINCT` with multiple conditions using logical operators.

### Example

Display unique job IDs of employees whose salary is greater than 20000 and whose department ID is 20.

```sql
SELECT DISTINCT JOB_ID
FROM EMP
WHERE SALARY > 20000
AND DEPT_ID = 20;
```

### Explanation

- `SALARY > 20000` checks the salary condition.
- `DEPT_ID = 20` checks the department condition.
- `AND` requires both conditions to be true.
- `DISTINCT` removes repeated job IDs from the qualifying rows.

---

## 10. DISTINCT with Aggregate Functions

We can use `DISTINCT` inside aggregate functions such as `COUNT()`.

This is useful when we want to count unique values rather than all rows.

### Example 1: COUNT() Without DISTINCT

```sql
SELECT COUNT(DEPT_ID) AS TOTAL_DEPARTMENT_VALUES
FROM EMP;
```

This counts all non-NULL department ID values, including repeated values.

### Example 2: COUNT() with DISTINCT

```sql
SELECT COUNT(DISTINCT DEPT_ID) AS UNIQUE_DEPARTMENTS
FROM EMP;
```

This counts only the unique, non-NULL department IDs.

### Difference

| COUNT(DEPT_ID) | COUNT(DISTINCT DEPT_ID) |
|---|---|
| Counts all non-NULL values. | Counts unique non-NULL values. |
| Repeated values are counted repeatedly. | Repeated values are counted only once. |

**Important:** `COUNT(DISTINCT column_name)` does not count NULL values.

We will study aggregate functions such as `COUNT()` in the MySQL functions section.

---

## 11. DISTINCT with All Columns

We can also use `DISTINCT` with the asterisk (`*`).

### Syntax

```sql
SELECT DISTINCT *
FROM table_name;
```

### Example

```sql
SELECT DISTINCT *
FROM EMP;
```

### Explanation

Here, MySQL compares all selected columns in each row.

- If two complete rows have identical values in every selected column, only one is returned.
- If even one selected column has a different value, both rows remain in the result.

**Important:** `SELECT DISTINCT *` does not mean that every individual column will contain unique values. It removes only completely duplicate rows.

---

## 12. DISTINCT Does Not Modify the Original Table

`DISTINCT` affects only the query result.

It does not delete or update records in the original table.

### Example

```sql
SELECT DISTINCT JOB_ID
FROM EMP;
```

This query displays unique job IDs, but it does not remove employees who share the same job ID.

The original EMP table remains unchanged.

---

## 13. Difference Between DISTINCT and GROUP BY

Both `DISTINCT` and `GROUP BY` can produce results containing unique values, but their purposes are different.

### Example 1: Using DISTINCT

```sql
SELECT DISTINCT DEPT_ID
FROM EMP;
```

This retrieves unique department IDs.

### Example 2: Using GROUP BY

```sql
SELECT DEPT_ID
FROM EMP
GROUP BY DEPT_ID;
```

This groups employees according to their department IDs.

Without aggregate functions, this query can produce the same set of department IDs as the `DISTINCT` query.

However, `GROUP BY` is mainly used to create groups for aggregate calculations.

### Example 3: GROUP BY with COUNT()

```sql
SELECT DEPT_ID, COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
GROUP BY DEPT_ID;
```

This displays each department ID along with the number of employees in that department.

### Difference

| DISTINCT | GROUP BY |
|---|---|
| Removes duplicate result rows. | Groups rows having the same grouping values. |
| Mainly used to retrieve unique values. | Mainly used for grouping and aggregate calculations. |
| Does not require aggregate functions. | Commonly used with aggregate functions. |
| Example: `SELECT DISTINCT DEPT_ID FROM EMP;` | Example: `SELECT DEPT_ID, COUNT(*) FROM EMP GROUP BY DEPT_ID;` |

---

## 14. Important Rules for DISTINCT

1. `DISTINCT` is used with the `SELECT` statement.
2. It removes duplicate rows from the query result.
3. It does not delete records from the original table.
4. It can be applied to one column or multiple columns.
5. When multiple columns are selected, MySQL checks their complete combination.
6. Multiple NULL values are represented by one NULL in a distinct result.
7. `DISTINCT` can be combined with `WHERE` and `ORDER BY`.
8. `COUNT(DISTINCT column_name)` counts unique non-NULL values.
9. `SELECT DISTINCT *` removes completely duplicate selected rows.
10. `DISTINCT` and `GROUP BY` can sometimes produce similar results, but they serve different purposes.

---

# Interview Questions

### 1. What is DISTINCT in MySQL?

`DISTINCT` is a SELECT modifier used to remove duplicate rows from the query result.

### 2. What is the purpose of DISTINCT?

It is used to retrieve unique values or unique combinations of values from a table.

### 3. Does DISTINCT delete duplicate records from the original table?

No. It removes duplicates only from the result returned by the SELECT query.

### 4. Can we use DISTINCT on multiple columns?

Yes. MySQL checks the combination of all specified columns and removes duplicate combinations.

### 5. What happens when a column contains multiple NULL values?

`SELECT DISTINCT` returns only one NULL in the result if NULL is present.

### 6. Can we use DISTINCT with ORDER BY?

Yes.

Example:

```sql
SELECT DISTINCT DEPT_ID
FROM EMP
ORDER BY DEPT_ID ASC;
```

### 7. Can we use DISTINCT with WHERE?

Yes. The `WHERE` clause filters rows, and `DISTINCT` removes duplicates from the selected result.

### 8. What is COUNT(DISTINCT column_name)?

It counts the number of unique non-NULL values in the specified column.

### 9. What is the difference between DISTINCT and GROUP BY?

`DISTINCT` removes duplicate result rows, whereas `GROUP BY` creates groups of rows and is commonly used with aggregate functions.

### 10. What is the purpose of SELECT DISTINCT *?

It returns unique complete rows by comparing all selected columns.

### 11. Is DISTINCT an operator in MySQL?

It is commonly discussed in operator topics, but technically `DISTINCT` is a modifier of the `SELECT` statement, not a relational comparison operator.

---

# One-Line Revision

> DISTINCT is used with SELECT in MySQL to eliminate duplicate rows from the result and retrieve unique values or unique combinations of values without modifying the original table.
