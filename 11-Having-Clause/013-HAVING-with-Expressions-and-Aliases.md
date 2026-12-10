# HAVING with Expressions and Aliases in MySQL

## 1. Introduction

In MySQL, we can use expressions and column aliases with the `HAVING` clause to filter grouped results.

An **expression** is a combination of columns, operators, values, and functions that produces a result.

An **alias** is a temporary name assigned to a column or calculated expression using `AS`.

For example:

- `SUM(SALARY) / COUNT(*)` is an expression.
- `SUM(SALARY) AS TOTAL_SALARY` assigns an alias to the calculated result.
- `HAVING TOTAL_SALARY > 100000` uses that alias to filter groups.

## 2. HAVING with Arithmetic Expressions

We can use arithmetic operators such as `+`, `-`, `*`, and `/` inside aggregate expressions in HAVING.

### Example 1: Display Departments Having an Average Salary Greater Than 35000 Using an Expression

```sql
SELECT DEPT_ID,
       SUM(SALARY) / COUNT(*) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) / COUNT(*) > 35000;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 45500.0000 |
| 24 | 40000.0000 |

**Explanation:**

1. Employees are grouped department-wise.
2. `SUM(SALARY)` calculates the total salary of each department.
3. `COUNT(*)` counts employees in each department.
4. Dividing the total salary by the employee count calculates the average.
5. HAVING keeps departments whose calculated average is greater than 35000.

### Example 2: Display Departments Where the Difference Between Maximum and Minimum Salary Is Greater Than 40000

```sql
SELECT DEPT_ID,
       MAX(SALARY) - MIN(SALARY) AS SALARY_DIFFERENCE
FROM EMP
GROUP BY DEPT_ID
HAVING MAX(SALARY) - MIN(SALARY) > 40000;
```

**Output:**

| DEPT_ID | SALARY_DIFFERENCE |
|---:|---:|
| 22 | 56500 |
| 24 | 43000 |
| 110 | 43500 |

**Explanation:**

1. Employees are grouped by department.
2. `MAX(SALARY)` finds the highest salary in each department.
3. `MIN(SALARY)` finds the lowest salary in each department.
4. The subtraction calculates the difference between the highest and lowest salaries.
5. HAVING keeps departments where this difference exceeds 40000.

## 3. HAVING with Multiplication Expressions

We can multiply aggregate results by a value and use the calculated result in HAVING.

### Example 1: Display Departments Having Annualized Total Salary Greater Than 1000000

Assume the annualized amount is calculated by multiplying the monthly salary total by 12.

```sql
SELECT DEPT_ID,
       SUM(SALARY) * 12 AS ANNUAL_TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) * 12 > 1000000;
```

**Output:**

| DEPT_ID | ANNUAL_TOTAL_SALARY |
|---:|---:|
| 22 | 3276000 |
| 23 | 1230000 |
| 24 | 1440000 |
| 110 | 1536000 |

**Explanation:**

1. Employees are grouped by department.
2. `SUM(SALARY)` calculates the monthly salary total for each department.
3. Multiplication by 12 calculates the annualized total.
4. HAVING keeps departments whose calculated annualized total exceeds 1000000.

## 4. HAVING with Column Aliases

An alias is a temporary name assigned to a column or expression.

In MySQL, we can refer to a SELECT-list alias in the HAVING clause.

### Example 1: Display Departments Having Total Salary Greater Than 100000 Using an Alias

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING TOTAL_SALARY > 100000;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 110 | 128000 |

**Explanation:**

1. `SUM(SALARY)` calculates the total salary of each department.
2. `AS TOTAL_SALARY` assigns an alias to the calculated column.
3. `HAVING TOTAL_SALARY > 100000` uses the alias to filter groups.
4. Only departments whose total salary exceeds 100000 are displayed.

### Example 2: Display Departments Having More Than Three Employees Using an Alias

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING EMPLOYEE_COUNT > 3;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 110 | 4 |

**Explanation:**

1. Employees are grouped by department.
2. COUNT(*) calculates the number of employees in each department.
3. `AS EMPLOYEE_COUNT` assigns an alias to the count.
4. HAVING uses that alias to select departments having more than three employees.

## 5. HAVING with Aggregate Function Aliases

We can assign aliases to aggregate functions such as SUM(), AVG(), COUNT(), MIN(), and MAX(), and use those aliases in HAVING.

### Example 1: Display Departments Having an Average Salary Greater Than 35000

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVERAGE_SALARY > 35000;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 45500.0000 |
| 24 | 40000.0000 |

### Example 2: Display Departments Having a Maximum Salary Greater Than 50000

```sql
SELECT DEPT_ID,
       MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MAXIMUM_SALARY > 50000;
```

**Output:**

| DEPT_ID | MAXIMUM_SALARY |
|---:|---:|
| 22 | 85000 |
| 24 | 55000 |
| 110 | 53000 |

### Example 3: Display Departments Having a Minimum Salary Less Than 15000

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS MINIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MINIMUM_SALARY < 15000;
```

**Output:**

| DEPT_ID | MINIMUM_SALARY |
|---:|---:|
| 23 | 12000 |
| 24 | 12000 |
| 110 | 9500 |

## 6. HAVING with Multiple Aliases

We can use more than one SELECT-list alias in the HAVING clause.

### Example 1: Display Departments Having at Least Three Employees and an Average Salary Greater Than 30000

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING EMPLOYEE_COUNT >= 3
   AND AVERAGE_SALARY > 30000;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | AVERAGE_SALARY |
|---:|---:|---:|
| 22 | 6 | 45500.0000 |
| 24 | 3 | 40000.0000 |
| 110 | 4 | 32000.0000 |

**Explanation:**

1. COUNT(*) calculates the employee count.
2. AVG(SALARY) calculates the average salary.
3. The aliases EMPLOYEE_COUNT and AVERAGE_SALARY are assigned to these results.
4. HAVING checks both conditions.
5. AND requires both conditions to be true.

## 7. HAVING with an Expression Alias

We can assign an alias to a calculated expression and use that alias in HAVING.

### Example 1: Display Departments Having a Salary Difference Greater Than 40000 Using an Alias

```sql
SELECT DEPT_ID,
       MAX(SALARY) - MIN(SALARY) AS SALARY_DIFFERENCE
FROM EMP
GROUP BY DEPT_ID
HAVING SALARY_DIFFERENCE > 40000;
```

**Output:**

| DEPT_ID | SALARY_DIFFERENCE |
|---:|---:|
| 22 | 56500 |
| 24 | 43000 |
| 110 | 43500 |

**Explanation:**

1. MAX(SALARY) finds the highest salary.
2. MIN(SALARY) finds the lowest salary.
3. Their difference is assigned the alias SALARY_DIFFERENCE.
4. HAVING uses the alias to filter departments.

## 8. HAVING with ROUND() and an Alias

We can use functions inside SELECT expressions, assign aliases, and filter the calculated values using HAVING.

### Example 1: Display Departments Having an Average Salary Greater Than 30000 After Rounding

```sql
SELECT DEPT_ID,
       ROUND(AVG(SALARY), 2) AS ROUNDED_AVERAGE
FROM EMP
GROUP BY DEPT_ID
HAVING ROUNDED_AVERAGE > 30000;
```

**Output:**

| DEPT_ID | ROUNDED_AVERAGE |
|---:|---:|
| 21 | 34000.00 |
| 22 | 45500.00 |
| 24 | 40000.00 |
| 110 | 32000.00 |

**Explanation:**

1. AVG(SALARY) calculates the department-wise average salary.
2. ROUND(..., 2) rounds the average to two decimal places.
3. ROUNDED_AVERAGE is the alias assigned to the expression.
4. HAVING filters groups whose rounded average is greater than 30000.

## 9. Difference Between Using an Expression and an Alias in HAVING

Both approaches can produce the same result.

**Using the expression directly:**

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000;
```

**Using the alias:**

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING TOTAL_SALARY > 100000;
```

Both queries return the same department groups.

| Expression in HAVING | Alias in HAVING |
|---|---|
| Uses the aggregate expression directly. | Uses the alias assigned in SELECT. |
| Can make a long condition repetitive. | Can make the condition easier to read. |
| `HAVING SUM(SALARY) > 100000` | `HAVING TOTAL_SALARY > 100000` |

## 10. Important Points

1. An expression can contain arithmetic operators, aggregate functions, and other SQL functions.
2. Aliases are assigned using `AS`.
3. MySQL permits SELECT-list aliases to be used in HAVING.
4. Aliases can represent aggregate results or calculated expressions.
5. Multiple aliases can be used in the same HAVING condition.
6. Expressions can be used directly in HAVING without assigning aliases.
7. Using aliases can improve readability when expressions are lengthy.
8. An alias created in SELECT cannot generally be used in WHERE because WHERE is processed before the SELECT list is calculated.
9. HAVING is processed after grouping and can filter groups using aggregate expressions.
10. Use ORDER BY when the final grouped results must be sorted.

## 11. Difference Between WHERE and HAVING with Aliases

| WHERE | HAVING |
|---|---|
| Filters individual rows before grouping. | Filters groups after grouping. |
| Cannot directly use aggregate functions in its condition. | Can use aggregate functions in its condition. |
| Cannot generally refer to a SELECT-list alias. | MySQL permits SELECT-list aliases in HAVING. |
| Applied before GROUP BY. | Applied after GROUP BY. |
