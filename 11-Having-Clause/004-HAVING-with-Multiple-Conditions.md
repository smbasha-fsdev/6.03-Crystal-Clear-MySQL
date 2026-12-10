# HAVING with Multiple Conditions in MySQL

## 1. Introduction

The `HAVING` clause can contain multiple conditions to filter grouped records based on aggregate calculations or grouping columns.

We can combine multiple conditions using logical operators:

| Operator | Purpose |
|---|---|
| `AND` | Returns groups when all specified conditions are true. |
| `OR` | Returns groups when at least one specified condition is true. |
| `NOT` | Reverses the result of a condition. |

We can also use parentheses to control the order in which multiple conditions are evaluated.

**Examples of requirements:**

- Display departments having more than three employees and total salary greater than 100000.
- Display departments having more than three employees or average salary greater than 40000.
- Display departments whose minimum salary is less than 15000 and maximum salary is greater than 40000.
- Display departments satisfying either of two combinations of aggregate conditions.

All examples use the existing `EMP`, `DEPT`, and `J_GRADE` practice tables. No additional tables or sample records are created.

## 2. General Syntax

```sql
SELECT grouping_column,
       AGGREGATE_FUNCTION(column_name) AS alias_name
FROM table_name
GROUP BY grouping_column
HAVING condition1
AND condition2;
```

For multiple conditions using `OR`:

```sql
SELECT grouping_column,
       AGGREGATE_FUNCTION(column_name) AS alias_name
FROM table_name
GROUP BY grouping_column
HAVING condition1
OR condition2;
```

For a combination of `AND` and `OR`:

```sql
SELECT grouping_column,
       AGGREGATE_FUNCTION(column_name) AS alias_name
FROM table_name
GROUP BY grouping_column
HAVING (condition1 AND condition2)
OR (condition3 AND condition4);
```

## 3. Using AND with Multiple Aggregate Conditions

The `AND` operator returns only those groups for which every specified condition is true.

### Example 1: Departments Having More Than Three Employees AND Total Salary Greater Than 100000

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

1. Employees are grouped department-wise.
2. `COUNT(*)` calculates the number of employees in each department.
3. `SUM(SALARY)` calculates the total salary in each department.
4. `COUNT(*) > 3` checks whether the department has more than three employees.
5. `SUM(SALARY) > 100000` checks whether its total salary exceeds 100000.
6. `AND` requires both conditions to be true.

### Example 2: Departments Having More Than Two Employees AND Average Salary Greater Than 30000

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 2
AND AVG(SALARY) > 30000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | AVERAGE_SALARY |
|---:|---:|---:|
| 22 | 6 | 45500.0000 |
| 24 | 3 | 40000.0000 |
| 110 | 4 | 32000.0000 |

**Explanation:**

Both conditions must be satisfied:

- The department must have more than two employees.
- Its average salary must be greater than 30000.

### Example 3: Minimum Salary Less Than 15000 AND Maximum Salary Greater Than 40000

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS LOWEST_SALARY,
       MAX(SALARY) AS HIGHEST_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MIN(SALARY) < 15000
AND MAX(SALARY) > 40000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | LOWEST_SALARY | HIGHEST_SALARY |
|---:|---:|---:|
| 23 | 12000 | 46000 |
| 24 | 12000 | 55000 |
| 110 | 9500 | 53000 |

**Explanation:**

A department is displayed only when:

1. Its minimum salary is less than 15000.
2. Its maximum salary is greater than 40000.

Both conditions must be true.

### Example 4: Total Salary Greater Than 100000 AND Average Salary Less Than 40000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000
AND AVG(SALARY) < 40000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY | AVERAGE_SALARY |
|---:|---:|---:|
| 23 | 102500 | 25625.0000 |
| 110 | 128000 | 32000.0000 |

Departments 23 and 110 satisfy both conditions.

## 4. Using OR with Multiple Aggregate Conditions

The `OR` operator returns a group when at least one specified condition is true.

### Example 1: Departments Having More Than Three Employees OR Average Salary Greater Than 40000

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

A department is displayed if either condition is true:

- Employee count is greater than three.
- Average salary is greater than 40000.

Department 22 satisfies both conditions, while departments 23 and 110 satisfy the employee-count condition.

### Example 2: Total Salary Greater Than 200000 OR Maximum Salary Greater Than 60000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY,
       MAX(SALARY) AS HIGHEST_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 200000
OR MAX(SALARY) > 60000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY | HIGHEST_SALARY |
|---:|---:|---:|
| 22 | 273000 | 85000 |

Department 22 satisfies both conditions.

### Example 3: Minimum Salary Less Than 10000 OR Maximum Salary Greater Than 60000

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS LOWEST_SALARY,
       MAX(SALARY) AS HIGHEST_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MIN(SALARY) < 10000
OR MAX(SALARY) > 60000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | LOWEST_SALARY | HIGHEST_SALARY |
|---:|---:|---:|
| 22 | 28500 | 85000 |
| 110 | 9500 | 53000 |

Department 22 satisfies the maximum-salary condition, and department 110 satisfies the minimum-salary condition.

## 5. Combining AND and OR in HAVING

We can combine `AND` and `OR` in the same `HAVING` clause.

Parentheses help make the intended condition clear.

### Example 1: More Than Three Employees AND Total Salary Greater Than 100000 OR Average Salary Greater Than 40000

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING (COUNT(*) > 3 AND SUM(SALARY) > 100000)
OR AVG(SALARY) > 40000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | TOTAL_SALARY | AVERAGE_SALARY |
|---:|---:|---:|---:|
| 22 | 6 | 273000 | 45500.0000 |
| 23 | 4 | 102500 | 25625.0000 |
| 110 | 4 | 128000 | 32000.0000 |

**Explanation:**

The condition is divided into two parts:

**First part:**

```sql
COUNT(*) > 3 AND SUM(SALARY) > 100000
```

Both conditions must be true.

**Second part:**

```sql
AVG(SALARY) > 40000
```

The average salary condition must be true.

The `OR` operator means that a department can satisfy either the first combination or the second condition.

### Example 2: More Than Three Employees AND Average Salary Greater Than 40000 OR Minimum Salary Less Than 10000

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       AVG(SALARY) AS AVERAGE_SALARY,
       MIN(SALARY) AS LOWEST_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING (COUNT(*) > 3 AND AVG(SALARY) > 40000)
OR MIN(SALARY) < 10000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | AVERAGE_SALARY | LOWEST_SALARY |
|---:|---:|---:|---:|
| 22 | 6 | 45500.0000 | 28500 |
| 110 | 4 | 32000.0000 | 9500 |

**Explanation:**

- Department 22 satisfies both conditions inside the first parentheses.
- Department 110 satisfies the second condition because its minimum salary is less than 10000.

Therefore, both departments are returned.

### Example 3: Total Salary Greater Than 100000 OR Average Salary Greater Than 40000 AND Employee Count Greater Than Five

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000
OR (AVG(SALARY) > 40000 AND COUNT(*) > 5)
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | TOTAL_SALARY | AVERAGE_SALARY |
|---:|---:|---:|---:|
| 22 | 6 | 273000 | 45500.0000 |
| 23 | 4 | 102500 | 25625.0000 |
| 24 | 3 | 120000 | 40000.0000 |
| 110 | 4 | 128000 | 32000.0000 |

**Explanation:**

The condition has two parts:

1. Total salary must be greater than 100000.
2. Average salary must be greater than 40000 AND employee count must be greater than five.

The first condition is sufficient to return departments 22, 23, 24, and 110.

## 6. Using NOT with Aggregate Conditions

The `NOT` operator reverses a condition.

### Example 1: Display Departments That Do Not Have More Than Three Employees

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING NOT (COUNT(*) > 3)
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 21 | 1 |
| 24 | 3 |
| 25 | 1 |

**Explanation:**

`NOT (COUNT(*) > 3)` means the employee count must not be greater than three.

This is equivalent to:

```sql
HAVING COUNT(*) <= 3
```

### Example 2: Display Departments Whose Total Salary Is Not Greater Than 100000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING NOT (SUM(SALARY) > 100000)
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 21 | 34000 |
| 25 | 18000 |

This is equivalent to:

```sql
HAVING SUM(SALARY) <= 100000
```

## 7. Understanding Operator Precedence in HAVING

When `AND`, `OR`, and `NOT` are used together, MySQL follows operator precedence rules.

The relevant precedence order is:

1. `NOT`
2. `AND`
3. `OR`

This means `AND` is evaluated before `OR` when parentheses do not specify a different order.

### Example

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3
OR AVG(SALARY) > 40000
AND DEPT_ID = 22
ORDER BY DEPT_ID;
```

MySQL evaluates the condition as:

```sql
HAVING COUNT(*) > 3
OR (AVG(SALARY) > 40000 AND DEPT_ID = 22)
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | AVERAGE_SALARY |
|---:|---:|---:|
| 22 | 6 | 45500.0000 |
| 23 | 4 | 25625.0000 |
| 110 | 4 | 32000.0000 |

Departments 22, 23, and 110 satisfy `COUNT(*) > 3`.

**Important:** Use parentheses whenever the intended evaluation order might be unclear.

## 8. Using Multiple Conditions with Aggregate Aliases

MySQL permits SELECT-list aliases in the `HAVING` clause.

### Example

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING EMPLOYEE_COUNT > 3
AND TOTAL_SALARY > 100000
AND AVERAGE_SALARY > 30000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | TOTAL_SALARY | AVERAGE_SALARY |
|---:|---:|---:|---:|
| 22 | 6 | 273000 | 45500.0000 |
| 110 | 4 | 128000 | 32000.0000 |

**Explanation:**

All three conditions must be true:

- Employee count must be greater than three.
- Total salary must be greater than 100000.
- Average salary must be greater than 30000.

Departments 22 and 110 satisfy all three conditions.

## 9. Using Multiple Conditions with EMP and DEPT

We can use multiple aggregate conditions after joining the `EMP` and `DEPT` tables.

### Example

Display department names for departments having more than three employees and total salary greater than 100000.

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS EMPLOYEE_COUNT,
       SUM(E.SALARY) AS TOTAL_SALARY
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) > 3
AND SUM(E.SALARY) > 100000
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | EMPLOYEE_COUNT | TOTAL_SALARY |
|---:|---|---:|---:|
| 22 | Shipping | 6 | 273000 |
| 23 | IT | 4 | 102500 |
| 110 | Acc | 4 | 128000 |

**Explanation:**

1. `INNER JOIN` combines matching records from `EMP` and `DEPT`.
2. `GROUP BY` groups the joined records by department ID and name.
3. `COUNT(E.EMP_ID)` counts employees in each department.
4. `SUM(E.SALARY)` calculates the total salary.
5. `HAVING` applies both aggregate conditions.
6. Only departments satisfying both conditions are returned.

## 10. Important Points

1. Multiple conditions can be used in one `HAVING` clause.
2. `AND` requires every connected condition to be true.
3. `OR` requires at least one connected condition to be true.
4. `NOT` reverses a condition.
5. Parentheses can control the evaluation order.
6. MySQL evaluates `AND` before `OR`.
7. Aggregate functions such as `COUNT()`, `SUM()`, `AVG()`, `MIN()`, and `MAX()` can be used in multiple HAVING conditions.
8. SELECT-list aliases can be used in MySQL's `HAVING` clause.
9. `HAVING` can be used with joined tables and aggregate functions.
10. Use `WHERE` to filter individual rows before grouping and `HAVING` to filter groups after aggregation.

## 11. Common Mistakes

### Mistake 1: Using AND When OR Is Required

Requirement:

Display departments having more than three employees or total salary greater than 100000.

Incorrect:

```sql
HAVING COUNT(*) > 3
AND SUM(SALARY) > 100000
```

Correct:

```sql
HAVING COUNT(*) > 3
OR SUM(SALARY) > 100000
```

`OR` is required because either condition is sufficient.

### Mistake 2: Missing Parentheses in Complex Conditions

When multiple `AND` and `OR` conditions are combined, the result may differ from what we intend because of operator precedence.

Use parentheses to make the condition clear.

### Mistake 3: Using Aggregate Functions in WHERE

Incorrect:

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
WHERE COUNT(*) > 3
GROUP BY DEPT_ID;
```

Correct:

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3;
```

Aggregate conditions belong in `HAVING`, not directly in `WHERE`.

## 12. Practice Questions

Write MySQL queries using the existing practice tables.

1. Display departments having more than four employees and total salary greater than 150000.
2. Display departments having fewer than four employees and average salary less than 35000.
3. Display departments having more than three employees or average salary greater than 40000.
4. Display departments whose minimum salary is less than 15000 and maximum salary is greater than 40000.
5. Display departments whose total salary is greater than 200000 or maximum salary is greater than 60000.
6. Display departments whose average salary is greater than 30000 and employee count is greater than three.
7. Display departments whose total salary is greater than 100000 and average salary is less than 40000.
8. Display departments whose minimum salary is less than 10000 or maximum salary is greater than 60000.
9. Display departments that do not have more than three employees.
10. Display departments whose total salary is not greater than 100000.
11. Display departments having more than three employees and total salary greater than 100000, or average salary greater than 40000.
12. Display departments having more than three employees or average salary greater than 40000, but only when their department ID is 22.
13. Display department names for departments having more than three employees and average salary greater than 30000 using `EMP` and `DEPT`.
14. Display departments having more than two employees, total salary greater than 100000, and maximum salary greater than 50000.
15. Display departments whose employee count is greater than three or whose minimum salary is less than 10000, but whose total salary must be less than 200000.

## 13. Interview Questions and Answers

**Q1. Can we use multiple conditions in HAVING?**

Yes. Multiple conditions can be combined using `AND`, `OR`, and `NOT`.

**Q2. What is the purpose of AND in HAVING?**

`AND` returns only groups for which all specified conditions are true.

**Q3. What is the purpose of OR in HAVING?**

`OR` returns groups for which at least one specified condition is true.

**Q4. Can we combine AND and OR in the same HAVING clause?**

Yes. Both operators can be used together. Parentheses can make the intended condition clear.

**Q5. Which operator has higher precedence, AND or OR?**

`AND` has higher precedence than `OR`.

**Q6. What is the purpose of NOT in HAVING?**

`NOT` reverses the result of a condition.

**Q7. Can we use multiple aggregate functions in a single HAVING condition?**

Yes. For example:

```sql
HAVING COUNT(*) > 3
AND SUM(SALARY) > 100000
```

**Q8. Can we use aggregate aliases with multiple conditions in HAVING?**

Yes. MySQL allows SELECT-list aliases in the HAVING clause.

**Q9. Can HAVING be used after joining multiple tables?**

Yes. We can join tables, group the matching records, calculate aggregate values, and filter the groups using HAVING.

**Q10. Why should we use parentheses in complex HAVING conditions?**

Parentheses control the evaluation order and make complex conditions easier to understand.
