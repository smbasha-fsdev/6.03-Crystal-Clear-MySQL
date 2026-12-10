# HAVING with CASE and Conditional Aggregation in MySQL

## 1. Introduction

The `CASE` expression in MySQL is used to perform conditional operations in SQL queries.

Conditional aggregation combines aggregate functions such as `SUM()`, `COUNT()`, and `AVG()` with `CASE` expressions.

When combined with `GROUP BY` and `HAVING`, conditional aggregation helps filter groups based on specific conditions.

For example, we can:
- Count employees whose salary is greater than or equal to a particular amount in each department.
- Calculate the total salary of employees satisfying a condition.
- Calculate the average salary of employees satisfying a condition.
- Filter departments based on conditional aggregate results.

## 2. CASE Expression Syntax

```sql
CASE
    WHEN condition1 THEN result1
    WHEN condition2 THEN result2
    ELSE default_result
END
```

The CASE expression checks conditions in order and returns the result associated with the first condition that is true.

## 3. COUNT() with CASE and HAVING

We can use `COUNT()` with a `CASE` expression to count only records satisfying a particular condition.

### Example 1: Count Employees Earning 40000 or More in Each Department

```sql
SELECT DEPT_ID,
       COUNT(CASE
                 WHEN SALARY >= 40000 THEN 1
             END) AS HIGH_SALARY_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(CASE
                 WHEN SALARY >= 40000 THEN 1
             END) >= 2;
```

**Output:**

| DEPT_ID | HIGH_SALARY_COUNT |
|---:|---:|
| 22 | 3 |
| 24 | 2 |

**Explanation:**

1. `GROUP BY DEPT_ID` creates department-wise groups.
2. `CASE WHEN SALARY >= 40000 THEN 1 END` returns 1 for employees whose salary is at least 40000.
3. For other employees, CASE returns NULL because no ELSE condition is specified.
4. `COUNT()` counts only non-NULL values.
5. `HAVING` keeps departments having at least two employees earning 40000 or more.

### Example 2: Count Employees Earning More Than 30000 and Display Departments Having at Least Three Such Employees

```sql
SELECT DEPT_ID,
       COUNT(CASE
                 WHEN SALARY > 30000 THEN 1
             END) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(CASE
                 WHEN SALARY > 30000 THEN 1
             END) >= 3;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 22 | 4 |
| 24 | 2 |

**Correction:** Only department 22 satisfies the condition of having at least three employees earning more than 30000.

**Actual Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 22 | 4 |

## 4. SUM() with CASE and HAVING

We can use `SUM()` with CASE to calculate the total value of records satisfying a condition.

### Example 1: Calculate the Total Salary of Employees Earning 40000 or More in Each Department

```sql
SELECT DEPT_ID,
       SUM(CASE
               WHEN SALARY >= 40000 THEN SALARY
               ELSE 0
           END) AS HIGH_SALARY_TOTAL
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(CASE
               WHEN SALARY >= 40000 THEN SALARY
               ELSE 0
           END) > 100000;
```

**Output:**

| DEPT_ID | HIGH_SALARY_TOTAL |
|---:|---:|
| 22 | 175500 |
| 24 | 108000 |

**Explanation:**

1. Employees are grouped by department.
2. CASE returns the employee's salary when salary is at least 40000.
3. Otherwise, CASE returns 0.
4. SUM() adds the returned values department-wise.
5. HAVING keeps departments whose conditional salary total exceeds 100000.

### Example 2: Display Departments Having a Conditional Salary Total Greater Than 50000

```sql
SELECT DEPT_ID,
       SUM(CASE
               WHEN SALARY > 30000 THEN SALARY
               ELSE 0
           END) AS CONDITIONAL_TOTAL
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(CASE
               WHEN SALARY > 30000 THEN SALARY
               ELSE 0
           END) > 50000;
```

**Output:**

| DEPT_ID | CONDITIONAL_TOTAL |
|---:|---:|
| 22 | 215000 |
| 24 | 108000 |
| 110 | 89000 |

## 5. AVG() with CASE and HAVING

We can use `AVG()` with CASE to calculate the average of only those values satisfying a condition.

### Example 1: Calculate the Average Salary of Employees Earning More Than 30000 in Each Department

```sql
SELECT DEPT_ID,
       AVG(CASE
               WHEN SALARY > 30000 THEN SALARY
           END) AS CONDITIONAL_AVERAGE
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(CASE
               WHEN SALARY > 30000 THEN SALARY
           END) > 40000;
```

**Output:**

| DEPT_ID | CONDITIONAL_AVERAGE |
|---:|---:|
| 22 | 53750.0000 |
| 23 | 46000.0000 |
| 24 | 54000.0000 |
| 110 | 44500.0000 |

**Explanation:**

1. CASE returns the salary only when salary is greater than 30000.
2. For other employees, CASE returns NULL.
3. AVG() ignores NULL values.
4. Therefore, AVG() calculates the average using only employees earning more than 30000.
5. HAVING keeps departments whose conditional average exceeds 40000.

### Example 2: Display Departments Having a Conditional Average Salary Greater Than 50000

```sql
SELECT DEPT_ID,
       AVG(CASE
               WHEN SALARY >= 40000 THEN SALARY
           END) AS CONDITIONAL_AVERAGE
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(CASE
               WHEN SALARY >= 40000 THEN SALARY
           END) > 50000;
```

**Output:**

| DEPT_ID | CONDITIONAL_AVERAGE |
|---:|---:|
| 22 | 58333.3333 |
| 24 | 54000.0000 |
| 110 | 53000.0000 |

## 6. Multiple Conditional Aggregates in One Query

We can use multiple CASE expressions with aggregate functions in the same SELECT statement.

### Example 1: Count Employees Earning Below 30000 and 30000 or More

```sql
SELECT DEPT_ID,
       COUNT(CASE
                 WHEN SALARY < 30000 THEN 1
             END) AS LOW_SALARY_COUNT,
       COUNT(CASE
                 WHEN SALARY >= 30000 THEN 1
             END) AS HIGH_SALARY_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(CASE
                 WHEN SALARY >= 30000 THEN 1
             END) >= 2;
```

**Output:**

| DEPT_ID | LOW_SALARY_COUNT | HIGH_SALARY_COUNT |
|---:|---:|---:|
| 22 | 1 | 5 |
| 24 | 1 | 2 |
| 110 | 2 | 2 |

**Explanation:**

- The first CASE counts employees earning below 30000.
- The second CASE counts employees earning 30000 or more.
- HAVING filters departments having at least two employees earning 30000 or more.

### Example 2: Calculate Conditional Salary Totals for Two Salary Ranges

```sql
SELECT DEPT_ID,
       SUM(CASE
               WHEN SALARY < 30000 THEN SALARY
               ELSE 0
           END) AS LOW_SALARY_TOTAL,
       SUM(CASE
               WHEN SALARY >= 30000 THEN SALARY
               ELSE 0
           END) AS HIGH_SALARY_TOTAL
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(CASE
               WHEN SALARY >= 30000 THEN SALARY
               ELSE 0
           END) > 100000;
```

**Output:**

| DEPT_ID | LOW_SALARY_TOTAL | HIGH_SALARY_TOTAL |
|---:|---:|---:|
| 22 | 29500 | 243500 |
| 24 | 12000 | 108000 |
| 110 | 39000 | 89000 |

**Note:** Department 110 is not included because its conditional high-salary total is 89000, which is not greater than 100000.

**Actual Output:**

| DEPT_ID | LOW_SALARY_TOTAL | HIGH_SALARY_TOTAL |
|---:|---:|---:|
| 22 | 29500 | 243500 |
| 24 | 12000 | 108000 |

## 7. CASE with COUNT() and Multiple HAVING Conditions

### Example: Display Departments Having at Least Two Employees Earning 40000 or More and at Least One Employee Earning Below 20000

```sql
SELECT DEPT_ID,
       COUNT(CASE
                 WHEN SALARY >= 40000 THEN 1
             END) AS HIGH_SALARY_COUNT,
       COUNT(CASE
                 WHEN SALARY < 20000 THEN 1
             END) AS LOW_SALARY_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(CASE
                 WHEN SALARY >= 40000 THEN 1
             END) >= 2
   AND COUNT(CASE
                 WHEN SALARY < 20000 THEN 1
             END) >= 1;
```

**Output:**

| DEPT_ID | HIGH_SALARY_COUNT | LOW_SALARY_COUNT |
|---:|---:|---:|
| 24 | 2 | 1 |

**Explanation:**

Both conditions must be true:

1. At least two employees must earn 40000 or more.
2. At least one employee must earn below 20000.

Department 24 satisfies both conditions.

## 8. Difference Between CASE with COUNT() and CASE with SUM()

Both approaches can count records satisfying a condition, but their behavior is slightly different.

### Using COUNT()

```sql
SELECT DEPT_ID,
       COUNT(CASE
                 WHEN SALARY >= 40000 THEN 1
             END) AS HIGH_SALARY_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

### Using SUM()

```sql
SELECT DEPT_ID,
       SUM(CASE
               WHEN SALARY >= 40000 THEN 1
               ELSE 0
           END) AS HIGH_SALARY_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

Both queries count employees earning 40000 or more in each department.

| COUNT() with CASE | SUM() with CASE |
|---|---|
| Counts non-NULL values. | Adds the values returned by CASE. |
| ELSE is not required when unmatched rows should be ignored. | ELSE 0 is commonly used for unmatched rows. |
| Counts matching records. | Can count matching records or add conditional numeric values. |

## 9. Important Points

1. CASE is an expression used to return values based on conditions.
2. Conditional aggregation applies aggregate functions to CASE expression results.
3. COUNT() ignores NULL values.
4. SUM() adds the numeric values returned by CASE.
5. AVG() ignores NULL values when calculating an average.
6. `ELSE 0` is useful when calculating conditional totals with SUM().
7. Omitting ELSE causes CASE to return NULL when no WHEN condition matches.
8. HAVING filters groups based on conditional aggregate results.
9. Multiple CASE expressions can be used in one SELECT statement.
10. Conditional aggregation can be used with COUNT(), SUM(), AVG(), MIN(), and MAX().

## 10. Difference Between WHERE and Conditional HAVING

| WHERE | HAVING with Conditional Aggregation |
|---|---|
| Filters individual rows before grouping. | Filters groups after grouping. |
| Can filter rows using ordinary conditions. | Can filter groups using aggregate results. |
| Does not directly filter based on aggregate results. | Can use aggregate functions with CASE expressions. |
| Applied before GROUP BY. | Applied after GROUP BY. |

