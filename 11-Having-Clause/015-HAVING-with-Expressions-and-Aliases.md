# HAVING with Expressions and Aliases in MySQL

## 1. Introduction

In MySQL, expressions and aliases can be used with the `HAVING` clause to filter grouped results.

An **expression** is a combination of column names, operators, constants, and functions that produces a value.

An **alias** is an alternative name given to a column or expression using the `AS` keyword.

For example:

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

Here:
- `SUM(SALARY)` is an aggregate expression.
- `TOTAL_SALARY` is the alias assigned to that expression.

MySQL allows a SELECT-list alias to be referenced in the `HAVING` clause.

## 2. HAVING with Arithmetic Expressions

We can use arithmetic expressions with aggregate functions in the HAVING condition.

### Example 1: Display Departments Where Total Salary Plus 10000 Is Greater Than 130000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) + 10000 > 130000;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 110 | 128000 |

**Explanation:**

1. Employees are grouped by department.
2. `SUM(SALARY)` calculates the total salary of each department.
3. `SUM(SALARY) + 10000` adds 10000 to each department's total salary.
4. HAVING keeps groups where the calculated value is greater than 130000.

### Example 2: Display Departments Where Average Salary Multiplied by 2 Is Greater Than 80000

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) * 2 > 80000;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 45500.0000 |
| 24 | 40000.0000 |

**Explanation:**

1. AVG(SALARY) calculates the average salary of each department.
2. The expression multiplies the average by 2.
3. HAVING keeps departments where the result is greater than 80000.
4. Department 24 qualifies because its calculated value is exactly 80000? No. The condition is strictly greater than 80000, so department 24 does not qualify.

**Actual Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 45500.0000 |

## 3. HAVING with Aliases

MySQL allows the alias of a SELECT-list expression to be referenced in HAVING.

### Example 1: Use an Alias for SUM(SALARY) in HAVING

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

1. `SUM(SALARY)` calculates the department-wise total salary.
2. `TOTAL_SALARY` is the alias assigned to the aggregate expression.
3. HAVING uses the alias to filter the grouped results.
4. Only departments whose total salary is greater than 100000 are returned.

### Example 2: Use an Alias for AVG(SALARY) in HAVING

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVERAGE_SALARY > 30000;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 21 | 34000.0000 |
| 22 | 45500.0000 |
| 24 | 40000.0000 |
| 110 | 32000.0000 |

**Explanation:**

1. AVG(SALARY) calculates the average salary department-wise.
2. AVERAGE_SALARY is the alias of the calculated average.
3. HAVING filters departments using that alias.
4. Only departments with an average salary greater than 30000 are displayed.

## 4. HAVING with Expressions and Aliases Together

We can use an alias in the SELECT list and an expression in the HAVING condition.

### Example 1: Display Departments Where Total Salary Plus 50000 Is Greater Than 150000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING TOTAL_SALARY + 50000 > 150000;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 110 | 128000 |

**Explanation:**

1. SUM(SALARY) calculates the total salary of each department.
2. TOTAL_SALARY represents that aggregate result.
3. The HAVING expression adds 50000 to the alias value.
4. Groups satisfying the condition are returned.

### Example 2: Display Departments Where Average Salary Minus 5000 Is Greater Than 30000

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVERAGE_SALARY - 5000 > 30000;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 45500.0000 |
| 24 | 40000.0000 |

**Explanation:**

1. AVG(SALARY) calculates the average salary.
2. AVERAGE_SALARY - 5000 subtracts 5000 from the calculated average.
3. HAVING keeps groups where the result is greater than 30000.

## 5. HAVING with Multiple Expressions

We can combine multiple expressions using logical operators such as AND and OR.

### Example 1: Display Departments Where Total Salary Is Greater Than 100000 and Average Salary Is Greater Than 30000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000
   AND AVG(SALARY) > 30000;
```

**Output:**

| DEPT_ID | TOTAL_SALARY | AVERAGE_SALARY |
|---:|---:|---:|
| 22 | 273000 | 45500.0000 |
| 24 | 120000 | 40000.0000 |
| 110 | 128000 | 32000.0000 |

**Explanation:**

Both conditions must be true:
1. Total salary must be greater than 100000.
2. Average salary must be greater than 30000.

### Example 2: Use Aliases in Multiple HAVING Conditions

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING EMPLOYEE_COUNT > 2
   AND TOTAL_SALARY > 100000;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | TOTAL_SALARY |
|---:|---:|---:|
| 22 | 6 | 273000 |
| 23 | 4 | 102500 |
| 24 | 3 | 120000 |
| 110 | 4 | 128000 |

**Explanation:**

1. EMPLOYEE_COUNT represents COUNT(*).
2. TOTAL_SALARY represents SUM(SALARY).
3. HAVING checks both aliases.
4. Only departments satisfying both conditions are returned.

## 6. HAVING with Expressions Using Different Aggregate Functions

We can combine different aggregate functions in expressions.

### Example 1: Display Departments Where Maximum Salary Minus Minimum Salary Is Greater Than 40000

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS MINIMUM_SALARY,
       MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MAX(SALARY) - MIN(SALARY) > 40000;
```

**Output:**

| DEPT_ID | MINIMUM_SALARY | MAXIMUM_SALARY |
|---:|---:|---:|
| 22 | 28500 | 85000 |
| 24 | 12000 | 55000 |
| 110 | 9500 | 53000 |

**Explanation:**

1. MIN(SALARY) finds the minimum salary in each department.
2. MAX(SALARY) finds the maximum salary in each department.
3. The expression subtracts the minimum salary from the maximum salary.
4. HAVING keeps departments where the difference is greater than 40000.

### Example 2: Display Departments Where Total Salary Is Greater Than Five Times the Minimum Salary

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY,
       MIN(SALARY) AS MINIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > MIN(SALARY) * 5;
```

**Output:**

| DEPT_ID | TOTAL_SALARY | MINIMUM_SALARY |
|---:|---:|---:|
| 22 | 273000 | 28500 |
| 23 | 102500 | 12000 |
| 24 | 120000 | 12000 |
| 110 | 128000 | 9500 |

**Explanation:**

1. SUM(SALARY) calculates the total salary.
2. MIN(SALARY) finds the minimum salary.
3. The expression multiplies the minimum salary by 5.
4. HAVING compares the total salary with that calculated value.

## 7. Important Points

1. An expression can contain arithmetic operators, column names, constants, and functions.
2. Aggregate functions can be used inside expressions in HAVING.
3. MySQL allows SELECT-list aliases to be referenced in HAVING.
4. An alias is created using the AS keyword.
5. Aliases make queries easier to read.
6. Expressions can be combined using AND and OR.
7. Multiple aggregate functions can be used in the same HAVING condition.
8. The alias must be defined in the SELECT list if it is referenced in HAVING.
9. MySQL's alias support in HAVING is a useful feature, but it is not equally portable across all SQL database systems.
10. Use ORDER BY when you need to sort the filtered grouped results.

## 8. Difference Between Using an Aggregate Expression and Its Alias in HAVING

| Aggregate expression | Alias |
|---|---|
| Uses the aggregate function directly. | Uses the name assigned to the aggregate expression. |
| Example: `HAVING SUM(SALARY) > 100000` | Example: `HAVING TOTAL_SALARY > 100000` |
| Clearly shows the aggregate calculation. | Makes the condition shorter and easier to read. |
| Supported in MySQL. | Supported in MySQL for SELECT-list aliases in HAVING. |
