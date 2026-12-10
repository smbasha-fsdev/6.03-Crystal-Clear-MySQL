# Basic HAVING Clause in MySQL

## 1. Introduction

The `HAVING` clause is used to filter grouped records based on a specified condition.

It is commonly used with the `GROUP BY` clause to display only those groups that satisfy the given condition.

For example:

- Display departments having more than three employees.
- Display departments whose total salary is greater than 100000.
- Display departments whose average salary is greater than 30000.
- Display departments whose highest salary is greater than 50000.
- Display departments whose lowest salary is less than 15000.

In this document, we will understand the basic usage of the `HAVING` clause through practical MySQL queries using our existing `EMP`, `DEPT`, and `J_GRADE` tables.

## 2. Tables Used in This Document

All examples use the existing tables from the `06 Tables Used for Queries` folder.

| Table | Purpose |
|---|---|
| `EMP` | Stores employee information. |
| `DEPT` | Stores department information. |
| `J_GRADE` | Stores salary-grade ranges. |

Important columns used in this document:

**EMP**

- `EMP_ID`
- `F_NAME`
- `L_NAME`
- `JOB_ID`
- `SALARY`
- `DEPT_ID`

**DEPT**

- `DEPT_ID`
- `DEPT_NAME`
- `MANAGER_ID`
- `LOC_ID`

**J_GRADE**

- `GRADE`
- `LOW_SAL`
- `HIGH_SAL`

The tables are already created and populated. No additional tables or sample records are required.

## 3. Basic Syntax of HAVING

```sql
SELECT column_name, aggregate_function(column_name)
FROM table_name
GROUP BY column_name
HAVING condition;
```

**Explanation:**

1. `SELECT` specifies the columns to display.
2. `FROM` specifies the table.
3. `GROUP BY` creates groups based on the specified column.
4. Aggregate functions calculate values for each group.
5. `HAVING` filters the groups based on the specified condition.

## 4. Example 1: Display Departments Having More Than Three Employees

**Requirement:**

Display department IDs that have more than three employees.

```sql
SELECT DEPT_ID, COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 110 | 4 |

**Explanation:**

1. `GROUP BY DEPT_ID` groups employees department-wise.
2. `COUNT(*)` counts employees in each department.
3. `HAVING COUNT(*) > 3` checks whether each department has more than three employees.
4. Departments 22, 23, and 110 satisfy the condition.

## 5. Example 2: Display Departments Having At Least Three Employees

**Requirement:**

Display departments having three or more employees.

```sql
SELECT DEPT_ID, COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) >= 3
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 110 | 4 |

**Explanation:**

The `>=` operator checks whether the employee count is greater than or equal to three.

All four departments satisfy the condition.

## 6. Example 3: Display Departments Having Fewer Than Four Employees

**Requirement:**

Display departments having fewer than four employees.

```sql
SELECT DEPT_ID, COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) < 4
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 21 | 1 |
| 24 | 3 |
| 25 | 1 |

**Explanation:**

- Department 21 has one employee.
- Department 24 has three employees.
- Department 25 has one employee.

These departments satisfy the condition.

## 7. Example 4: Display Departments Whose Total Salary Is Greater Than 100000

**Requirement:**

Calculate the total salary of each department and display only departments whose total salary is greater than 100000.

```sql
SELECT DEPT_ID, SUM(SALARY) AS TOTAL_SALARY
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

First, MySQL calculates the total salary department-wise.

| DEPT_ID | Calculation | TOTAL_SALARY |
|---:|---|---:|
| 21 | 34000 | 34000 |
| 22 | 45000 + 85000 + 28500 + 45500 + 39500 + 29500 | 273000 |
| 23 | 12000 + 25000 + 46000 + 19500 | 102500 |
| 24 | 55000 + 53000 + 12000 | 120000 |
| 25 | 18000 | 18000 |
| 110 | 36000 + 53000 + 29500 + 9500 | 128000 |

Then `HAVING SUM(SALARY) > 100000` filters the groups.

Departments 22, 23, 24, and 110 satisfy the condition.

## 8. Example 5: Display Departments Whose Total Salary Is Greater Than or Equal to 120000

**Requirement:**

Display departments whose total salary is at least 120000.

```sql
SELECT DEPT_ID, SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) >= 120000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 24 | 120000 |
| 110 | 128000 |

**Explanation:**

The `>=` operator includes values equal to 120000.

Therefore, department 24 is included because its total salary is exactly 120000.

## 9. Example 6: Display Departments Whose Average Salary Is Greater Than 30000

**Requirement:**

Calculate the average salary of each department and display only departments whose average salary is greater than 30000.

```sql
SELECT DEPT_ID, AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 30000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 21 | 34000.0000 |
| 22 | 45500.0000 |
| 24 | 40000.0000 |
| 110 | 32000.0000 |

**Explanation:**

MySQL calculates the average salary of each department.

| DEPT_ID | Calculation | AVERAGE_SALARY |
|---:|---|---:|
| 21 | 34000 / 1 | 34000 |
| 22 | 273000 / 6 | 45500 |
| 23 | 102500 / 4 | 25625 |
| 24 | 120000 / 3 | 40000 |
| 25 | 18000 / 1 | 18000 |
| 110 | 128000 / 4 | 32000 |

Only departments whose average salary is greater than 30000 are displayed.

## 10. Example 7: Display Departments Whose Highest Salary Is Greater Than 50000

**Requirement:**

Find the highest salary in each department and display departments whose highest salary is greater than 50000.

```sql
SELECT DEPT_ID, MAX(SALARY) AS HIGHEST_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MAX(SALARY) > 50000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | HIGHEST_SALARY |
|---:|---:|
| 22 | 85000 |
| 23 | 46000 |
| 24 | 55000 |
| 110 | 53000 |

**Correction to the output condition:** Department 23 has a highest salary of 46000, which is not greater than 50000. Therefore, the correct output is:

| DEPT_ID | HIGHEST_SALARY |
|---:|---:|
| 22 | 85000 |
| 24 | 55000 |
| 110 | 53000 |

**Explanation:**

- Department 22 has a highest salary of 85000.
- Department 24 has a highest salary of 55000.
- Department 110 has a highest salary of 53000.

Only these departments satisfy the condition.

## 11. Example 8: Display Departments Whose Lowest Salary Is Less Than 15000

**Requirement:**

Find the lowest salary in each department and display departments whose lowest salary is less than 15000.

```sql
SELECT DEPT_ID, MIN(SALARY) AS LOWEST_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MIN(SALARY) < 15000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | LOWEST_SALARY |
|---:|---:|
| 23 | 12000 |
| 24 | 12000 |
| 110 | 9500 |

**Explanation:**

- Department 23 has a lowest salary of 12000.
- Department 24 has a lowest salary of 12000.
- Department 110 has a lowest salary of 9500.

These departments satisfy the condition.

## 12. Example 9: Display Departments Whose Average Salary Is Less Than 30000

**Requirement:**

Display departments whose average salary is less than 30000.

```sql
SELECT DEPT_ID, AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) < 30000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 23 | 25625.0000 |
| 25 | 18000.0000 |

**Explanation:**

- Department 23 has an average salary of 25625.
- Department 25 has an average salary of 18000.

Both departments satisfy the condition.

## 13. Example 10: Display Departments Having Exactly Four Employees

**Requirement:**

Display departments that have exactly four employees.

```sql
SELECT DEPT_ID, COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) = 4
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 23 | 4 |
| 110 | 4 |

**Explanation:**

The equality operator `=` checks whether the employee count is exactly four.

Departments 23 and 110 satisfy the condition.

## 14. Example 11: Display Departments Whose Total Salary Is Exactly 120000

**Requirement:**

Display departments whose total salary is exactly 120000.

```sql
SELECT DEPT_ID, SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) = 120000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 24 | 120000 |

**Explanation:**

Department 24 has a total salary of exactly 120000, so it is displayed.

## 15. Example 12: Display Departments Whose Total Salary Is Not Equal to 120000

**Requirement:**

Display departments whose total salary is not equal to 120000.

```sql
SELECT DEPT_ID, SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) <> 120000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 273000 |
| 23 | 102500 |
| 25 | 18000 |
| 110 | 128000 |

**Explanation:**

The `<>` operator means not equal to.

Department 24 is excluded because its total salary is exactly 120000.

MySQL also supports `!=` as a not-equal operator.

## 16. Example 13: Display Departments Whose Average Salary Is Between 25000 and 45000

**Requirement:**

Display departments whose average salary is between 25000 and 45000, including both boundary values.

```sql
SELECT DEPT_ID, AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) BETWEEN 25000 AND 45000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 21 | 34000.0000 |
| 23 | 25625.0000 |
| 24 | 40000.0000 |
| 110 | 32000.0000 |

**Explanation:**

The `BETWEEN` operator checks whether a value falls within the specified range, including both endpoints.

- Department 21 average is within the range.
- Department 23 average is within the range.
- Department 24 average is within the range.
- Department 110 average is within the range.
- Departments 22 and 25 are outside the range.

## 17. Example 14: Display Departments Having More Than Three Employees and Total Salary Greater Than 100000

**Requirement:**

Display departments satisfying both conditions:

1. Employee count must be greater than three.
2. Total salary must be greater than 100000.

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3
AND SUM(SALARY) > 100000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | TOTAL_SALARY |
|---:|---:|---:|
| 22 | 6 | 273000 |
| 23 | 4 | 102500 |
| 110 | 4 | 128000 |

**Explanation:**

The `AND` operator requires both conditions to be true.

- Department 22 satisfies both conditions.
- Department 23 satisfies both conditions.
- Department 110 satisfies both conditions.
- Other departments do not satisfy both conditions.

## 18. Example 15: Display Departments Having More Than Three Employees OR Average Salary Greater Than 40000

**Requirement:**

Display departments satisfying at least one of these conditions:

1. Employee count must be greater than three.
2. Average salary must be greater than 40000.

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3
OR AVG(SALARY) > 40000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | AVERAGE_SALARY |
|---:|---:|---:|
| 22 | 6 | 45500.0000 |
| 23 | 4 | 25625.0000 |
| 110 | 4 | 32000.0000 |

**Explanation:**

The `OR` operator requires at least one condition to be true.

- Department 22 satisfies both conditions.
- Department 23 satisfies the employee-count condition.
- Department 110 satisfies the employee-count condition.
- Other departments do not satisfy either condition.

## 19. Example 16: Display Department Names Having More Than Three Employees

**Requirement:**

Display department names and employee counts for departments having more than three employees.

For this requirement, we need both `EMP` and `DEPT` tables.

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS EMPLOYEE_COUNT
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) > 3
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | EMPLOYEE_COUNT |
|---:|---|---:|
| 22 | Shipping | 6 |
| 23 | IT | 4 |
| 110 | Acc | 4 |

**Explanation:**

1. `DEPT D` refers to the DEPT table.
2. `EMP E` refers to the EMP table.
3. `INNER JOIN` combines matching department and employee records.
4. `ON D.DEPT_ID = E.DEPT_ID` matches employees with their departments.
5. `GROUP BY` groups the joined records department-wise.
6. `COUNT(E.EMP_ID)` counts employees in each department.
7. `HAVING COUNT(E.EMP_ID) > 3` keeps departments having more than three employees.
8. `ORDER BY D.DEPT_ID` sorts the output by department ID.

## 20. Example 17: Display Salary Grades Whose Salary Range Is Greater Than 30000

**Requirement:**

Calculate the salary-range width for each grade and display grades whose range is greater than 30000.

The `J_GRADE` table contains `LOW_SAL` and `HIGH_SAL`.

The salary-range width is calculated as:

`HIGH_SAL - LOW_SAL`

```sql
SELECT GRADE,
       LOW_SAL,
       HIGH_SAL,
       HIGH_SAL - LOW_SAL AS SALARY_RANGE
FROM J_GRADE
GROUP BY GRADE, LOW_SAL, HIGH_SAL
HAVING HIGH_SAL - LOW_SAL > 30000
ORDER BY GRADE;
```

**Output:**

| GRADE | LOW_SAL | HIGH_SAL | SALARY_RANGE |
|---|---:|---:|---:|
| A | 2000 | 60000 | 58000 |
| H | 35001 | 89000 | 53999 |
| I | 45001 | 99000 | 53999 |
| J | 55001 | 199000 | 143999 |

**Explanation:**

1. `HIGH_SAL - LOW_SAL` calculates the salary-range width.
2. `GROUP BY` groups records using the grade and its salary limits.
3. `HAVING HIGH_SAL - LOW_SAL > 30000` filters the groups.
4. Only grades with a salary-range width greater than 30000 are displayed.

**Important:** This example demonstrates `HAVING` with a grouping expression that does not use an aggregate function. Since each grade is represented by one row, `GROUP BY` is not necessary for this particular calculation. A normal `WHERE` condition would be more appropriate for filtering individual grade records.

## 21. Important Points to Remember

1. `HAVING` is used to filter grouped results.
2. `GROUP BY` is generally used before `HAVING`.
3. Aggregate functions such as `COUNT()`, `SUM()`, `AVG()`, `MIN()`, and `MAX()` can be used in `HAVING`.
4. `>` means greater than.
5. `<` means less than.
6. `>=` means greater than or equal to.
7. `<=` means less than or equal to.
8. `=` means equal to.
9. `<>` and `!=` mean not equal to.
10. `BETWEEN` checks an inclusive range.
11. `AND` requires all combined conditions to be true.
12. `OR` requires at least one combined condition to be true.
13. `HAVING` conditions are evaluated against grouped results.
14. Without `ORDER BY`, the order of returned groups is not guaranteed.
15. Use `WHERE` when the requirement is to filter individual rows before grouping.

## 22. Practice Questions

Use the existing `EMP`, `DEPT`, and `J_GRADE` tables to write SQL queries for the following requirements.

1. Display departments having more than two employees.
2. Display departments having fewer than three employees.
3. Display departments having exactly four employees.
4. Display departments whose total salary is greater than 150000.
5. Display departments whose total salary is less than 100000.
6. Display departments whose average salary is greater than 35000.
7. Display departments whose average salary is less than 30000.
8. Display departments whose highest salary is greater than 60000.
9. Display departments whose lowest salary is less than 10000.
10. Display departments whose total salary is greater than or equal to 120000.
11. Display departments whose employee count is not equal to four.
12. Display departments whose average salary is between 20000 and 40000.
13. Display departments having more than three employees and average salary greater than 30000.
14. Display departments having an employee count greater than four or total salary greater than 150000.
15. Display departments whose total salary is exactly 128000.
16. Display department names having more than three employees using `EMP` and `DEPT`.
17. Display salary grades whose salary-range width is greater than 50000 using `J_GRADE`.

## 23. Interview Questions and Answers

**Q1. What is the basic purpose of the HAVING clause?**

The `HAVING` clause filters groups of records based on specified conditions.

**Q2. Which clause is commonly used with HAVING?**

The `GROUP BY` clause is commonly used with `HAVING`.

**Q3. Can we use COUNT() in HAVING?**

Yes. For example, `HAVING COUNT(*) > 3` displays groups containing more than three records.

**Q4. Can we use SUM() in HAVING?**

Yes. For example, `HAVING SUM(SALARY) > 100000` displays groups whose total salary is greater than 100000.

**Q5. Can we use AVG() in HAVING?**

Yes. We can filter groups based on their average values.

**Q6. Can we use multiple aggregate functions in HAVING?**

Yes. Multiple aggregate conditions can be combined using logical operators such as `AND` and `OR`.

**Q7. What is the difference between `>` and `>=` in HAVING?**

`>` excludes values equal to the specified value, whereas `>=` includes them.

**Q8. Does BETWEEN include boundary values?**

Yes. `BETWEEN` includes both the lower and upper boundary values.

**Q9. Can we use `<>` in HAVING?**

Yes. `<>` is the not-equal operator in MySQL.

**Q10. Can we use HAVING with a JOIN?**

Yes. We can join tables, group the resulting records, and filter the groups using `HAVING`.

**Q11. Can we use HAVING with an expression?**

Yes. Expressions can be used in the `HAVING` condition.

**Q12. Is the HAVING clause case-sensitive?**

The keyword `HAVING` is not case-sensitive. Whether string comparisons inside its condition are case-sensitive depends on the expression's collation and data type.
