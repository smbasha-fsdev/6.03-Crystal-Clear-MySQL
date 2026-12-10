# HAVING with SUM(), AVG(), MIN() and MAX() in MySQL

## 1. Introduction

MySQL provides aggregate functions to perform calculations on groups of records.

The four important aggregate functions covered in this document are:

| Function | Purpose |
|---|---|
| `SUM()` | Calculates the total of numeric values. |
| `AVG()` | Calculates the average of numeric values. |
| `MIN()` | Returns the minimum value. |
| `MAX()` | Returns the maximum value. |

The `HAVING` clause is used with these functions to filter groups based on their calculated results.

For example:

- Display departments whose total salary is greater than 100000.
- Display departments whose average salary is greater than 40000.
- Display departments whose minimum salary is less than 15000.
- Display departments whose maximum salary is greater than 50000.

All examples use the existing `EMP` practice table and its original records.

## 2. Understanding SUM()

`SUM()` calculates the total of numeric values in a column.

### Syntax

```sql
SELECT SUM(column_name)
FROM table_name;
```

### Example 1: Calculate the Total Salary of All Employees

```sql
SELECT SUM(SALARY) AS TOTAL_SALARY
FROM EMP;
```

**Output:**

| TOTAL_SALARY |
|---:|
| 675500 |

**Explanation:**

1. `SUM(SALARY)` adds the salary values of all employees.
2. `TOTAL_SALARY` is the alias for the calculated result.

### Example 2: Calculate Department-Wise Total Salary

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 25 | 18000 |
| 110 | 128000 |

**Explanation:**

1. `GROUP BY DEPT_ID` divides employee records into department-wise groups.
2. `SUM(SALARY)` calculates the total salary in each department.
3. `ORDER BY DEPT_ID` sorts the result by department ID.

## 3. Using HAVING with SUM()

The `HAVING` clause can filter groups according to their total salary.

### Example 1: Departments Having Total Salary Greater Than 100000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 110 | 128000 |

**Explanation:**

1. Employees are grouped by department.
2. `SUM(SALARY)` calculates each department's total salary.
3. `HAVING SUM(SALARY) > 100000` returns only departments whose total salary exceeds 100000.

### Example 2: Departments Having Total Salary Less Than 100000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) < 100000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 21 | 34000 |
| 25 | 18000 |

### Example 3: Departments Having Total Salary Between 100000 and 200000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) BETWEEN 100000 AND 200000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 23 | 102500 |
| 24 | 120000 |
| 110 | 128000 |

`BETWEEN` includes both boundary values.

### Example 4: Departments Having Total Salary Not Equal to 120000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) <> 120000
ORDER BY DEPT_ID;
```

**Explanation:**

The query returns every department group except the department whose total salary is exactly 120000.

## 4. Understanding AVG()

`AVG()` calculates the average of numeric values.

### Syntax

```sql
SELECT AVG(column_name)
FROM table_name;
```

### Example 1: Calculate the Average Salary of All Employees

```sql
SELECT AVG(SALARY) AS AVERAGE_SALARY
FROM EMP;
```

**Output:**

| AVERAGE_SALARY |
|---:|
| 35552.6316 |

**Explanation:**

The average is calculated by dividing the total salary by the number of non-NULL salary values.

\[
\text{Average Salary} = \frac{675500}{19}
\]

### Example 2: Calculate Department-Wise Average Salary

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 21 | 34000.0000 |
| 22 | 45500.0000 |
| 23 | 25625.0000 |
| 24 | 40000.0000 |
| 25 | 18000.0000 |
| 110 | 32000.0000 |

## 5. Using HAVING with AVG()

### Example 1: Departments Having Average Salary Greater Than 40000

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 40000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 45500.0000 |

**Explanation:**

Only department 22 has an average salary greater than 40000.

Department 24 has an average salary of exactly 40000, so it is excluded by the `>` operator.

### Example 2: Departments Having Average Salary Less Than 35000

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) < 35000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 21 | 34000.0000 |
| 23 | 25625.0000 |
| 25 | 18000.0000 |
| 110 | 32000.0000 |

### Example 3: Departments Having Average Salary Between 30000 and 50000

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) BETWEEN 30000 AND 50000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 21 | 34000.0000 |
| 22 | 45500.0000 |
| 24 | 40000.0000 |
| 110 | 32000.0000 |

### Example 4: Departments Having Average Salary Greater Than or Equal to 40000

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >= 40000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 45500.0000 |
| 24 | 40000.0000 |

## 6. Understanding MIN()

`MIN()` returns the smallest value from a set of values.

### Syntax

```sql
SELECT MIN(column_name)
FROM table_name;
```

### Example 1: Find the Minimum Salary

```sql
SELECT MIN(SALARY) AS MINIMUM_SALARY
FROM EMP;
```

**Output:**

| MINIMUM_SALARY |
|---:|
| 9500 |

**Explanation:**

`MIN(SALARY)` returns the smallest salary present in the EMP table.

### Example 2: Find Department-Wise Minimum Salary

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS MINIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | MINIMUM_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 28500 |
| 23 | 12000 |
| 24 | 12000 |
| 25 | 18000 |
| 110 | 9500 |

## 7. Using HAVING with MIN()

### Example 1: Departments Having Minimum Salary Less Than 15000

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS MINIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MIN(SALARY) < 15000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | MINIMUM_SALARY |
|---:|---:|
| 23 | 12000 |
| 24 | 12000 |
| 110 | 9500 |

### Example 2: Departments Having Minimum Salary Greater Than 15000

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS MINIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MIN(SALARY) > 15000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | MINIMUM_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 28500 |
| 25 | 18000 |

### Example 3: Departments Having Minimum Salary Between 10000 and 30000

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS MINIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MIN(SALARY) BETWEEN 10000 AND 30000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | MINIMUM_SALARY |
|---:|---:|
| 22 | 28500 |
| 23 | 12000 |
| 24 | 12000 |
| 25 | 18000 |

Department 110 is excluded because its minimum salary is 9500.

## 8. Understanding MAX()

`MAX()` returns the largest value from a set of values.

### Syntax

```sql
SELECT MAX(column_name)
FROM table_name;
```

### Example 1: Find the Maximum Salary

```sql
SELECT MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP;
```

**Output:**

| MAXIMUM_SALARY |
|---:|
| 85000 |

### Example 2: Find Department-Wise Maximum Salary

```sql
SELECT DEPT_ID,
       MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | MAXIMUM_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 85000 |
| 23 | 46000 |
| 24 | 55000 |
| 25 | 18000 |
| 110 | 53000 |

## 9. Using HAVING with MAX()

### Example 1: Departments Having Maximum Salary Greater Than 50000

```sql
SELECT DEPT_ID,
       MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MAX(SALARY) > 50000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | MAXIMUM_SALARY |
|---:|---:|
| 22 | 85000 |
| 24 | 55000 |
| 110 | 53000 |

### Example 2: Departments Having Maximum Salary Less Than 50000

```sql
SELECT DEPT_ID,
       MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MAX(SALARY) < 50000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | MAXIMUM_SALARY |
|---:|---:|
| 21 | 34000 |
| 23 | 46000 |
| 25 | 18000 |

### Example 3: Departments Having Maximum Salary Between 30000 and 60000

```sql
SELECT DEPT_ID,
       MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MAX(SALARY) BETWEEN 30000 AND 60000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | MAXIMUM_SALARY |
|---:|---:|
| 21 | 34000 |
| 23 | 46000 |
| 24 | 55000 |
| 110 | 53000 |

## 10. Using Multiple Aggregate Functions Together

We can use `SUM()`, `AVG()`, `MIN()` and `MAX()` together in a single query.

### Example 1: Display All Four Calculations Department-Wise

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY,
       AVG(SALARY) AS AVERAGE_SALARY,
       MIN(SALARY) AS MINIMUM_SALARY,
       MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY | AVERAGE_SALARY | MINIMUM_SALARY | MAXIMUM_SALARY |
|---:|---:|---:|---:|---:|
| 21 | 34000 | 34000.0000 | 34000 | 34000 |
| 22 | 273000 | 45500.0000 | 28500 | 85000 |
| 23 | 102500 | 25625.0000 | 12000 | 46000 |
| 24 | 120000 | 40000.0000 | 12000 | 55000 |
| 25 | 18000 | 18000.0000 | 18000 | 18000 |
| 110 | 128000 | 32000.0000 | 9500 | 53000 |

### Example 2: Departments Having Total Salary Greater Than 100000 AND Average Salary Greater Than 30000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000
AND AVG(SALARY) > 30000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY | AVERAGE_SALARY |
|---:|---:|---:|
| 22 | 273000 | 45500.0000 |
| 24 | 120000 | 40000.0000 |
| 110 | 128000 | 32000.0000 |

### Example 3: Departments Having Minimum Salary Less Than 15000 OR Maximum Salary Greater Than 80000

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS MINIMUM_SALARY,
       MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MIN(SALARY) < 15000
OR MAX(SALARY) > 80000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | MINIMUM_SALARY | MAXIMUM_SALARY |
|---:|---:|---:|
| 22 | 28500 | 85000 |
| 23 | 12000 | 46000 |
| 24 | 12000 | 55000 |
| 110 | 9500 | 53000 |

### Example 4: Departments Having Average Salary Greater Than 30000 AND Maximum Salary Greater Than 50000

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY,
       MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 30000
AND MAX(SALARY) > 50000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY | MAXIMUM_SALARY |
|---:|---:|---:|
| 22 | 45500.0000 | 85000 |
| 24 | 40000.0000 | 55000 |
| 110 | 32000.0000 | 53000 |

## 11. Combining WHERE with SUM(), AVG(), MIN() and MAX()

`WHERE` filters individual records before grouping. `HAVING` filters the calculated groups.

### Example 1: Total Salary of Employees Earning More Than 20000, Display Departments Having Total Greater Than 100000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
WHERE SALARY > 20000
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 24 | 108000 |
| 110 | 118500 |

**Explanation:**

1. `WHERE SALARY > 20000` removes employees whose salary is 20000 or less.
2. `GROUP BY DEPT_ID` groups the remaining employees.
3. `SUM(SALARY)` calculates the total salary of the filtered employees.
4. `HAVING SUM(SALARY) > 100000` keeps departments whose filtered total exceeds 100000.

### Example 2: Average Salary of Employees Earning More Than 30000

Display departments whose average salary among qualifying employees is greater than 40000.

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
WHERE SALARY > 30000
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 40000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 53750.0000 |
| 24 | 54000.0000 |
| 110 | 44500.0000 |

### Example 3: Maximum Salary Among Employees Earning More Than 20000

Display departments whose maximum qualifying salary is greater than 50000.

```sql
SELECT DEPT_ID,
       MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
WHERE SALARY > 20000
GROUP BY DEPT_ID
HAVING MAX(SALARY) > 50000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | MAXIMUM_SALARY |
|---:|---:|
| 22 | 85000 |
| 24 | 55000 |
| 110 | 53000 |

## 12. Important Differences Between Aggregate Functions

| Function | Calculation | Example |
|---|---|---|
| `SUM(SALARY)` | Adds salary values | 675500 |
| `AVG(SALARY)` | Calculates average salary | 35552.6316 |
| `MIN(SALARY)` | Finds smallest salary | 9500 |
| `MAX(SALARY)` | Finds largest salary | 85000 |

### NULL Handling

All four functions ignore NULL values in the expression being evaluated.

For example:

- `SUM(SALARY)` adds only non-NULL salary values.
- `AVG(SALARY)` calculates the average using only non-NULL salary values.
- `MIN(SALARY)` ignores NULL values when finding the minimum.
- `MAX(SALARY)` ignores NULL values when finding the maximum.

If there are no non-NULL values to aggregate, these functions return NULL.

## 13. Important Points

1. `SUM()` calculates the total of numeric values.
2. `AVG()` calculates the average of numeric values.
3. `MIN()` returns the smallest value.
4. `MAX()` returns the largest value.
5. These aggregate functions can be used with `GROUP BY`.
6. These aggregate functions can be used in `HAVING`.
7. Multiple aggregate functions can be used in the same SELECT statement.
8. Multiple aggregate conditions can be combined using `AND` and `OR`.
9. `WHERE` filters individual records before grouping.
10. `HAVING` filters groups after aggregate calculations.
11. All four functions ignore NULL values in their input expression.
12. `SUM()` and `AVG()` are intended for numeric expressions.
13. `MIN()` and `MAX()` can also operate on non-numeric comparable values, such as dates and strings.
14. If no non-NULL values are available, these aggregate functions return NULL.

## 14. Common Mistakes

### Mistake 1: Using SUM() in WHERE

Incorrect:

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
WHERE SUM(SALARY) > 100000
GROUP BY DEPT_ID;
```

**Reason:**

`WHERE` cannot directly filter groups using aggregate calculations.

Correct:

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000;
```

### Mistake 2: Using AVG() When SUM() Is Required

If the requirement asks for total salary, use `SUM()` instead of `AVG()`.

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

### Mistake 3: Confusing MIN() and MAX()

- `MIN()` returns the smallest value.
- `MAX()` returns the largest value.

They are not interchangeable.

### Mistake 4: Applying HAVING Before GROUP BY

Incorrect:

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
HAVING SUM(SALARY) > 100000
GROUP BY DEPT_ID;
```

Correct:

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000;
```

The correct clause order places `GROUP BY` before `HAVING`.

## 15. Practice Questions

Write MySQL queries using the existing EMP table.

1. Calculate the total salary of all employees.
2. Calculate the average salary of all employees.
3. Find the minimum salary in EMP.
4. Find the maximum salary in EMP.
5. Display department-wise total salary.
6. Display department-wise average salary.
7. Display department-wise minimum salary.
8. Display department-wise maximum salary.
9. Display departments whose total salary is greater than 150000.
10. Display departments whose average salary is less than 30000.
11. Display departments whose minimum salary is less than 10000.
12. Display departments whose maximum salary is greater than 50000.
13. Display departments whose total salary is between 100000 and 200000.
14. Display departments whose average salary is greater than or equal to 40000.
15. Display departments whose minimum salary is greater than 15000.
16. Display departments whose maximum salary is between 30000 and 60000.
17. Display departments whose total salary is greater than 100000 and average salary is greater than 30000.
18. Display departments whose minimum salary is less than 15000 or maximum salary is greater than 80000.
19. Calculate department-wise total salary only for employees earning more than 20000.
20. Display departments whose average salary is greater than 40000 among employees earning more than 30000.

## 16. Interview Questions and Answers

**Q1. What is SUM()?**

`SUM()` is an aggregate function that calculates the total of numeric values.

**Q2. What is AVG()?**

`AVG()` calculates the average of numeric values.

**Q3. What is MIN()?**

`MIN()` returns the smallest value in a set of values.

**Q4. What is MAX()?**

`MAX()` returns the largest value in a set of values.

**Q5. Can SUM() be used with GROUP BY?**

Yes. It calculates the total separately for each group.

**Q6. Can AVG() be used with HAVING?**

Yes. It can filter groups based on their average values.

**Q7. What is the difference between WHERE and HAVING?**

`WHERE` filters individual records before grouping, whereas `HAVING` filters groups after aggregate calculations.

**Q8. Can we use multiple aggregate functions in one query?**

Yes. We can use `SUM()`, `AVG()`, `MIN()` and `MAX()` together in the same query.

**Q9. Do aggregate functions consider NULL values?**

These four functions ignore NULL values in the expression being evaluated.

**Q10. What happens when all values supplied to SUM(), AVG(), MIN() or MAX() are NULL?**

The result is NULL.

**Q11. Can MIN() and MAX() work with dates?**

Yes. They can return the earliest and latest date values, respectively.

**Q12. Can we combine multiple aggregate conditions in HAVING?**

Yes. We can combine them using logical operators such as `AND` and `OR`.
