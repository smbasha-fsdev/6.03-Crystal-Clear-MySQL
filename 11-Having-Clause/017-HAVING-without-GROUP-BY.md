# HAVING without GROUP BY in MySQL

## 1. Introduction

In MySQL, the `HAVING` clause can be used without the `GROUP BY` clause.

When `GROUP BY` is omitted but an aggregate function is used, MySQL treats the selected rows as a single group.

The `HAVING` clause then evaluates the condition against that single group.

**General Syntax:**

```sql
SELECT aggregate_function(column_name)
FROM table_name
HAVING condition;
```

**Important:** Without GROUP BY, an aggregate query generally produces one result row. If the HAVING condition is false, the result contains no rows.

## 2. HAVING without GROUP BY Using COUNT()

### Example 1: Display the Total Number of Employees

```sql
SELECT COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
HAVING COUNT(*) > 0;
```

**Output:**

| TOTAL_EMPLOYEES |
|---:|
| 19 |

**Explanation:**

1. COUNT(*) counts all rows in EMP.
2. Since GROUP BY is not specified, all employees are treated as one group.
3. HAVING checks whether the total employee count is greater than zero.
4. The condition is true, so the result is displayed.

### Example 2: Display the Employee Count Only If It Is Greater Than 20

```sql
SELECT COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
HAVING COUNT(*) > 20;
```

**Output:**

Empty result set.

**Explanation:**

1. COUNT(*) returns 19.
2. HAVING checks whether 19 is greater than 20.
3. The condition is false.
4. Therefore, no result row is returned.

## 3. HAVING without GROUP BY Using SUM()

### Example 1: Display the Total Salary of All Employees

```sql
SELECT SUM(SALARY) AS TOTAL_SALARY
FROM EMP
HAVING SUM(SALARY) > 0;
```

**Output:**

| TOTAL_SALARY |
|---:|
| 675500 |

**Explanation:**

1. SUM(SALARY) calculates the total salary of all employees.
2. All rows are treated as one group.
3. HAVING checks whether the total salary is greater than zero.
4. The condition is true, so the total salary is displayed.

### Example 2: Display the Total Salary Only If It Is Greater Than 700000

```sql
SELECT SUM(SALARY) AS TOTAL_SALARY
FROM EMP
HAVING SUM(SALARY) > 700000;
```

**Output:**

Empty result set.

**Explanation:**

1. SUM(SALARY) returns 675500.
2. HAVING checks whether 675500 is greater than 700000.
3. The condition is false.
4. Therefore, no result row is returned.

## 4. HAVING without GROUP BY Using AVG()

### Example 1: Display the Average Salary of All Employees

```sql
SELECT AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
HAVING AVG(SALARY) > 30000;
```

**Output:**

| AVERAGE_SALARY |
|---:|
| 35552.6316 |

**Explanation:**

1. AVG(SALARY) calculates the average salary of all employees.
2. All employees are treated as one group.
3. HAVING checks whether the average salary is greater than 30000.
4. The condition is true, so the average salary is displayed.

### Example 2: Display the Average Salary Only If It Is Greater Than 40000

```sql
SELECT AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
HAVING AVG(SALARY) > 40000;
```

**Output:**

Empty result set.

**Explanation:**

1. AVG(SALARY) returns approximately 35552.6316.
2. HAVING checks whether this value is greater than 40000.
3. The condition is false.
4. Therefore, no result row is returned.

## 5. HAVING without GROUP BY Using MIN() and MAX()

### Example 1: Display the Minimum and Maximum Employee Salaries

```sql
SELECT MIN(SALARY) AS MINIMUM_SALARY,
       MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
HAVING MIN(SALARY) > 0;
```

**Output:**

| MINIMUM_SALARY | MAXIMUM_SALARY |
|---:|---:|
| 9500 | 85000 |

**Explanation:**

1. MIN(SALARY) finds the lowest salary.
2. MAX(SALARY) finds the highest salary.
3. HAVING checks whether the minimum salary is greater than zero.
4. The condition is true, so both values are displayed.

### Example 2: Display the Minimum and Maximum Salaries Only If the Minimum Salary Is Greater Than 10000

```sql
SELECT MIN(SALARY) AS MINIMUM_SALARY,
       MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
HAVING MIN(SALARY) > 10000;
```

**Output:**

Empty result set.

**Explanation:**

1. MIN(SALARY) returns 9500.
2. HAVING checks whether 9500 is greater than 10000.
3. The condition is false.
4. Therefore, no result row is returned.

## 6. HAVING without GROUP BY Using Multiple Aggregate Conditions

We can use multiple aggregate functions in the same HAVING condition.

### Example 1: Display the Employee Count and Total Salary If Both Conditions Are True

Conditions:
- Employee count must be greater than 10.
- Total salary must be greater than 600000.

```sql
SELECT COUNT(*) AS TOTAL_EMPLOYEES,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
HAVING COUNT(*) > 10
   AND SUM(SALARY) > 600000;
```

**Output:**

| TOTAL_EMPLOYEES | TOTAL_SALARY |
|---:|---:|
| 19 | 675500 |

**Explanation:**

1. COUNT(*) calculates the total number of employees.
2. SUM(SALARY) calculates the total salary.
3. AND requires both conditions to be true.
4. Both conditions are satisfied, so the result is displayed.

### Example 2: Display the Employee Count and Average Salary If Either Condition Is True

Conditions:
- Employee count must be greater than 20.
- Average salary must be greater than 30000.

```sql
SELECT COUNT(*) AS TOTAL_EMPLOYEES,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
HAVING COUNT(*) > 20
    OR AVG(SALARY) > 30000;
```

**Output:**

| TOTAL_EMPLOYEES | AVERAGE_SALARY |
|---:|---:|
| 19 | 35552.6316 |

**Explanation:**

1. COUNT(*) returns 19, so the first condition is false.
2. AVG(SALARY) returns approximately 35552.6316, so the second condition is true.
3. OR requires at least one condition to be true.
4. Therefore, the result is displayed.

## 7. HAVING without GROUP BY with WHERE

We can combine WHERE and HAVING without GROUP BY.

- WHERE filters individual rows before aggregation.
- HAVING filters the aggregate result of the remaining rows.

### Example 1: Calculate the Total Salary of Employees Earning More Than 30000

```sql
SELECT COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
WHERE SALARY > 30000
HAVING SUM(SALARY) > 100000;
```

**Output:**

| EMPLOYEE_COUNT | TOTAL_SALARY |
|---:|---:|
| 10 | 445000 |

**Explanation:**

1. WHERE selects employees whose salary is greater than 30000.
2. COUNT(*) counts the selected employees.
3. SUM(SALARY) calculates their total salary.
4. HAVING checks whether the total exceeds 100000.
5. The condition is true, so the result is displayed.

### Example 2: Calculate the Total Salary Only If It Is Greater Than 500000

```sql
SELECT COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
WHERE SALARY > 30000
HAVING SUM(SALARY) > 500000;
```

**Output:**

Empty result set.

**Explanation:**

1. WHERE selects employees earning more than 30000.
2. Their total salary is 445000.
3. HAVING checks whether 445000 is greater than 500000.
4. The condition is false.
5. Therefore, no result row is returned.

## 8. HAVING without GROUP BY with CASE

We can also use CASE expressions inside aggregate functions with HAVING without GROUP BY.

### Example 1: Count Employees Earning 40000 or More

```sql
SELECT COUNT(CASE
                 WHEN SALARY >= 40000 THEN 1
             END) AS HIGH_SALARY_COUNT
FROM EMP
HAVING COUNT(CASE
                 WHEN SALARY >= 40000 THEN 1
             END) >= 5;
```

**Output:**

| HIGH_SALARY_COUNT |
|---:|
| 8 |

**Explanation:**

1. CASE returns 1 for employees earning at least 40000.
2. For other employees, CASE returns NULL.
3. COUNT() counts only non-NULL values.
4. HAVING checks whether at least five employees satisfy the condition.
5. Eight employees qualify, so the result is displayed.

### Example 2: Calculate the Total Salary of Employees Earning 40000 or More

```sql
SELECT SUM(CASE
               WHEN SALARY >= 40000 THEN SALARY
               ELSE 0
           END) AS HIGH_SALARY_TOTAL
FROM EMP
HAVING SUM(CASE
               WHEN SALARY >= 40000 THEN SALARY
               ELSE 0
           END) > 300000;
```

**Output:**

| HIGH_SALARY_TOTAL |
|---:|
| 407000 |

**Explanation:**

1. CASE returns the salary for employees earning at least 40000.
2. For other employees, CASE returns zero.
3. SUM() adds the returned values.
4. HAVING checks whether the conditional total exceeds 300000.
5. The condition is true, so the result is displayed.

## 9. HAVING without GROUP BY and Empty Input

An aggregate query without GROUP BY still produces one group when its input contains no rows.

Different aggregate functions behave differently when there are no input rows.

- COUNT(*) returns 0.
- SUM() returns NULL.
- AVG() returns NULL.
- MIN() returns NULL.
- MAX() returns NULL.

### Example 1: Count Employees After Filtering Out All Rows

```sql
SELECT COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
WHERE SALARY > 100000
HAVING COUNT(*) = 0;
```

**Output:**

| TOTAL_EMPLOYEES |
|---:|
| 0 |

**Explanation:**

1. WHERE searches for employees earning more than 100000.
2. No employee satisfies the condition.
3. COUNT(*) returns zero.
4. HAVING checks whether the count is equal to zero.
5. The condition is true, so the result is displayed.

### Example 2: Calculate SUM() After Filtering Out All Rows

```sql
SELECT SUM(SALARY) AS TOTAL_SALARY
FROM EMP
WHERE SALARY > 100000
HAVING SUM(SALARY) IS NULL;
```

**Output:**

| TOTAL_SALARY |
|---|
| NULL |

**Explanation:**

1. WHERE selects employees earning more than 100000.
2. No rows satisfy the condition.
3. SUM(SALARY) returns NULL because there are no input values.
4. HAVING checks whether the result is NULL.
5. The condition is true, so the result is displayed.

## 10. Important Points

1. HAVING can be used without GROUP BY.
2. When GROUP BY is omitted in an aggregate query, all selected rows are treated as one group.
3. Aggregate functions can be used in HAVING without GROUP BY.
4. COUNT(*) counts all rows in the input group.
5. SUM(), AVG(), MIN(), and MAX() can be used in HAVING conditions.
6. Multiple aggregate conditions can be combined using AND and OR.
7. WHERE can be used before aggregation to filter individual rows.
8. HAVING can filter the aggregate result after WHERE has been applied.
9. If the HAVING condition is false, the aggregate result row is not returned.
10. If the input contains no rows, COUNT(*) returns zero, while SUM(), AVG(), MIN(), and MAX() return NULL.

## 11. Difference Between HAVING with and without GROUP BY

| HAVING with GROUP BY | HAVING without GROUP BY |
|---|---|
| Rows are divided into multiple groups. | Selected rows are treated as one group in an aggregate query. |
| HAVING filters individual groups. | HAVING filters the single aggregate group. |
| Can return multiple grouped rows. | Returns at most one aggregate result row. |
| Example: department-wise average salary. | Example: overall average salary. |

### Example: HAVING with GROUP BY

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 30000;
```

### Example: HAVING without GROUP BY

```sql
SELECT AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
HAVING AVG(SALARY) > 30000;
```
